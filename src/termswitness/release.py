"""Local technical gate and review candidate; no remote operations."""
import json
import subprocess
import sys
from datetime import datetime, timezone
from .corpus import ROOT, digest
from .coverage import calculate
from .validation import records


def release_check():
    run_dir = ROOT / "artifacts/runs" / ("release-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ"))
    run_dir.mkdir(parents=True)
    commands = []
    steps = [
        ("doctor", ["doctor"]), ("public_corpus", ["corpus", "verify", "--mode", "public"]),
        ("validation", ["validate"]), ("generation", ["generate", "--check"]),
        ("search", ["search", "--all", "--check"]), ("kernel", ["verify", "--all"]),
        ("report", ["report", "build", "--check"]), ("site", ["site", "build", "--check"]),
    ]
    for step, args in steps:
        argv = [sys.executable, "-m", "termswitness.cli", *args]
        started = datetime.now(timezone.utc).isoformat()
        result = subprocess.run(argv, cwd=ROOT, text=True, encoding="utf-8", errors="replace", capture_output=True)
        finished = datetime.now(timezone.utc).isoformat()
        log = result.stdout + result.stderr
        (run_dir / (step + ".log")).write_text(log, encoding="utf-8", newline="\n")
        commands.append({"step": step, "argv": argv, "cwd": str(ROOT), "started_at": started,
                         "finished_at": finished, "exit_code": result.returncode,
                         "stdout_sha256": digest(result.stdout.encode("utf-8")),
                         "stderr_sha256": digest(result.stderr.encode("utf-8")),
                         "log_sha256": digest(log.encode("utf-8"))})
    argv = [sys.executable, "-m", "unittest", "discover", "-s", "tests", "-v"]
    started = datetime.now(timezone.utc).isoformat()
    result = subprocess.run(argv, cwd=ROOT, text=True, encoding="utf-8", errors="replace", capture_output=True)
    finished = datetime.now(timezone.utc).isoformat()
    log = result.stdout + result.stderr
    (run_dir / "tests.log").write_text(log, encoding="utf-8", newline="\n")
    commands.append({"step": "tests", "argv": argv, "cwd": str(ROOT), "started_at": started,
                     "finished_at": finished, "exit_code": result.returncode,
                     "stdout_sha256": digest(result.stdout.encode("utf-8")), "stderr_sha256": digest(result.stderr.encode("utf-8")),
                     "log_sha256": digest(log.encode("utf-8"))})
    full = subprocess.run([sys.executable, "-m", "termswitness.cli", "corpus", "verify", "--mode", "full"], cwd=ROOT, text=True, encoding="utf-8", errors="replace", capture_output=True)
    (run_dir / "full_corpus.log").write_text(full.stdout + full.stderr, encoding="utf-8", newline="\n")
    git = subprocess.run(["git", "status", "--short", "--branch"], cwd=ROOT, text=True, encoding="utf-8", errors="replace", capture_output=True)
    findings = records("findings")
    pending = [f["id"] for f in findings if f["status_axes"]["publication"] not in ("approved", "published")]
    technical = "passed" if all(c["exit_code"] == 0 for c in commands) else "failed"
    payload = {"technical_public_gate": technical,
               "technical_public_gate_scope": "local CLI and tests only; clean Windows and WSL runs are recorded separately",
               "hosted_ci": "not_verified_by_local_gate",
               "full_source_gate": "passed" if full.returncode == 0 else "blocked",
               "full_source_scope": "local cached response bytes, extracted text and selected source spans; no independent semantic review",
               "public_release_approval": "pending", "independent_semantic_review": "pending",
               "professional_legal_review": "not_assessed", "coverage": calculate(),
               "pending_publication_ids": pending,
               "git_status": git.stdout.strip(), "git_status_exit_code": git.returncode,
               "commands": commands,
               "input_sha256": {p: digest((ROOT / p).read_bytes()) for p in ("uv.lock", "lean-toolchain", "models/registry.json", "proofs/registry.json", "smt/results.json")},
               "run_dir": str(run_dir)}
    (run_dir / "execution.json").write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
    (ROOT / "reports/release-candidate.json").write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
    return payload
