"""Run the Windows job test in a disposable interpreter, never in the test runner."""
import ctypes
from pathlib import Path
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]


@unittest.skipUnless(sys.platform == "win32" and ctypes.sizeof(ctypes.c_void_p) == 8, "64-bit Windows")
class WindowsBudgetTests(unittest.TestCase):
    def test_child_inherits_budget_and_status_is_preserved(self):
        # Use a separate job name when the suite itself is under the launcher.
        child = """
import ctypes as ct
from ctypes import wintypes as w
import os
import sys
from scripts import windows_budget as budget
api = budget.api()
budget.ROOT = budget.Path.cwd()
api.OpenJobObjectW.argtypes = [w.DWORD, w.BOOL, w.LPCWSTR]
api.OpenJobObjectW.restype = w.HANDLE
api.IsProcessInJob.argtypes = [w.HANDLE, w.HANDLE, ct.POINTER(w.BOOL)]
job = budget.checked(api.OpenJobObjectW(4, False, budget.job_name()))
member = w.BOOL()
budget.checked(api.IsProcessInJob(api.GetCurrentProcess(), job, ct.byref(member)))
assert member.value
limit = budget.info(api, job)
api.CloseHandle(job)
status = budget.MemoryStatus()
status.length = ct.sizeof(status)
budget.checked(api.GlobalMemoryStatusEx(ct.byref(status)))
assert limit.basic.flags & budget.JOB_MEMORY
assert limit.job == status.total * 20 // 100, (limit.job, status.total * 20 // 100)
assert os.environ["LEAN_NUM_THREADS"] == "1"
assert os.environ["LEAN4TERMS_JOBS"] == "2"
sys.exit(17)
"""
        program = f"""
from scripts import windows_budget as budget
import os, sys
os.environ.update(LEAN_NUM_THREADS="1", LEAN4TERMS_JOBS="4")
os.environ["PYTHONPATH"] = str(budget.ROOT)
budget.ROOT = budget.ROOT / "tests"
sys.exit(budget.run([sys.executable, "-c", {child!r}], 20))
"""
        result = subprocess.run([sys.executable, "-c", program], cwd=ROOT, capture_output=True)
        self.assertEqual(result.returncode, 17, result.stderr)
        self.assertIn(b"Peak job commit", result.stdout)

    def test_invalid_budget_does_not_start_build(self):
        result = subprocess.run([sys.executable, "scripts/windows_budget.py", "--percent", "0", "build"],
                                cwd=ROOT, capture_output=True)
        self.assertEqual(result.returncode, 2)
        self.assertIn(b"--percent must be between", result.stderr)
