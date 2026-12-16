"""Bound a Windows verification process tree without changing host settings."""
import argparse
import ctypes as ct
from ctypes import wintypes as w
from hashlib import sha256
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
EXTENDED_LIMITS = 9  # JobObjectExtendedLimitInformation
JOB_MEMORY = 0x200  # JOB_OBJECT_LIMIT_JOB_MEMORY
GIB = 1 << 30


class MemoryStatus(ct.Structure):
    _fields_ = [("length", w.DWORD), ("load", w.DWORD), ("total", ct.c_uint64),
                ("remaining", ct.c_uint64 * 6)]


class BasicLimits(ct.Structure):
    _fields_ = [("times", ct.c_int64 * 2), ("flags", w.DWORD),
                ("min_ws", ct.c_size_t), ("max_ws", ct.c_size_t),
                ("active", w.DWORD), ("affinity", ct.c_size_t),
                ("priority", w.DWORD), ("scheduling", w.DWORD)]


class Limits(ct.Structure):
    _fields_ = [("basic", BasicLimits), ("io", ct.c_uint64 * 6),
                ("process", ct.c_size_t), ("job", ct.c_size_t),
                ("peak_process", ct.c_size_t), ("peak_job", ct.c_size_t)]


def api():
    dll = ct.WinDLL("kernel32", use_last_error=True)
    signatures = {
        "GlobalMemoryStatusEx": (w.BOOL, ct.POINTER(MemoryStatus)),
        "CreateJobObjectW": (w.HANDLE, w.LPVOID, w.LPCWSTR),
        "GetCurrentProcess": (w.HANDLE,),
        "SetInformationJobObject": (w.BOOL, w.HANDLE, w.DWORD, ct.POINTER(Limits), w.DWORD),
        "QueryInformationJobObject": (w.BOOL, w.HANDLE, w.DWORD, ct.POINTER(Limits), w.DWORD, w.LPVOID),
        "AssignProcessToJobObject": (w.BOOL, w.HANDLE, w.HANDLE),
        "CloseHandle": (w.BOOL, w.HANDLE),
    }
    for name, (result, *args) in signatures.items():
        fn = getattr(dll, name)
        fn.restype, fn.argtypes = result, args
    return dll


def checked(value):
    if not value:
        raise ct.WinError(ct.get_last_error())
    return value


def info(dll, job):
    limits = Limits()
    checked(dll.QueryInformationJobObject(job, EXTENDED_LIMITS, ct.byref(limits), ct.sizeof(limits), None))
    return limits


def job_name():
    key = sha256(os.fsencode(os.path.normcase(ROOT))).hexdigest()[:24]
    return "Local\\Lean4Terms-" + key


def run(argv, percent):
    """Set and read back the budget before starting any children."""
    dll = api()
    status = MemoryStatus()
    status.length = ct.sizeof(status)
    checked(dll.GlobalMemoryStatusEx(ct.byref(status)))
    limit = status.total * percent // 100
    # Never attach to, or reconfigure, an existing job.
    name = job_name()
    ct.set_last_error(0)
    job = checked(dll.CreateJobObjectW(None, name))
    try:
        if ct.get_last_error() == 183:  # ERROR_ALREADY_EXISTS
            raise SystemExit("A budgeted run is already active for this checkout.")
        limits = Limits()
        limits.basic.flags = JOB_MEMORY
        limits.job = limit
        checked(dll.SetInformationJobObject(job, EXTENDED_LIMITS, ct.byref(limits), ct.sizeof(limits)))
        checked(dll.AssignProcessToJobObject(job, dll.GetCurrentProcess()))
        current = info(dll, job)
        if not current.basic.flags & JOB_MEMORY or current.job != limit:
            raise SystemExit("Could not confirm the job limit. No command was started.")
        env = os.environ.copy()
        for key in ("LEAN_NUM_THREADS", "LEAN4TERMS_JOBS"):
            if env.get(key) != "1":
                env[key] = "2"
        print(f"Windows job commit limit {limit / GIB:.2f} GiB ({percent}%), "
              f"Lean threads {env['LEAN_NUM_THREADS']}, audit workers {env['LEAN4TERMS_JOBS']}", flush=True)
        try:
            return subprocess.call(argv, cwd=ROOT, env=env)
        finally:
            print(f"Peak job commit {info(dll, job).peak_job / GIB:.2f} GiB", flush=True)
    finally:
        dll.CloseHandle(job)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--percent", type=int, default=40, help="Percent of usable physical RAM (default 40)")
    parser.add_argument("task", nargs="?", default="gate", choices=("gate", "build", "studies"))
    parser.add_argument("args", nargs=argparse.REMAINDER, help="Arguments to the chosen task")
    args = parser.parse_args()
    if sys.platform != "win32" or ct.sizeof(ct.c_void_p) != 8:
        parser.error("requires 64-bit Windows and 64-bit Python")
    if not 1 <= args.percent <= 100:
        parser.error("--percent must be between 1 and 100")
    commands = {"gate": [sys.executable, "scripts/clean_gate.py"],
                "build": ["lake", "build"],
                "studies": [sys.executable, "research/studies/check.py"]}
    return run(commands[args.task] + args.args, args.percent)


if __name__ == "__main__":
    sys.exit(main())
