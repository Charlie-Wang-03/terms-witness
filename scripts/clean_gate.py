"""Run the public technical gate locally or in a clean checkout.

Usage: python scripts/clean_gate.py [checkout-path] [--research TARGET ...] [--plan] [--require-no-private-cache]
Install locked dependencies first. Verification runs offline and never downloads source text.
"""
import argparse
import json
import os
import subprocess
import sys
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path
from ci_scope import clean_inputs, same_studies, selection


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkout", nargs="?", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--require-no-private-cache", action="store_true")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--base", help="Full SHA of a verified main ancestor for scoped checks")
    group.add_argument("--studies-from", help="Full main replay verified by the CI planner (or the local caller)")
    group.add_argument("--research", action="append", metavar="TARGET",
                       help="Check a registered agreement, proof, module or report. Repeat for a union.")
    parser.add_argument("--plan", action="store_true", help="Print the selected tier without running it")
    args = parser.parse_args()
    root = args.checkout.resolve()
    if not (root / ".git").exists() or not (root / "uv.lock").exists():
        raise SystemExit("not a project checkout")
    source_cache_present = any((root / ".cache" / name).exists() for name in ("sources", "versions", "disputes"))
    if args.require_no_private_cache and source_cache_present:
        raise SystemExit("private source cache present")
    tier, targets = ("research", args.research) if args.research else selection(root, args.base)
    if args.studies_from:
        fingerprint = clean_inputs(root)
        if not same_studies(root, args.studies_from, fingerprint):
            parser.error("Study inputs or ancestry differ")
        tier = "review"
    if args.plan and tier != "research":
        print(tier, *targets)
        return 0
    env = os.environ.copy()
    env["UV_OFFLINE"] = "1"
    for key in ("HTTP_PROXY", "HTTPS_PROXY", "ALL_PROXY"):
        env[key] = "http://127.0.0.1:9"
    if tier in ("research", "combined"):
        python = root / ".venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
        argv = [str(python) if python.is_file() else sys.executable, "-B", "-X", "utf8", "scripts/research_gate.py"]
        if args.plan:
            argv.append("--plan")
        if args.require_no_private_cache:
            argv.append("--require-no-private-cache")
        if args.base:
            argv.extend(["--base", args.base])
        status = subprocess.call([*argv, "--", *targets], cwd=root, env=env)
        if status or tier == "research":
            return status
    print("Verification tier:", tier, flush=True)
    prefix = "clean" if tier == "full" else tier
    run_dir = root / "artifacts/runs" / (prefix + "-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ"))
    run_dir.mkdir(parents=True)
    commands = [
        ("sync", ["uv", "sync", "--frozen", "--offline"]),
        ("doctor", ["uv", "run", "--frozen", "--offline", "lean4terms", "doctor"]),
        ("public", ["uv", "run", "--frozen", "--offline", "lean4terms", "corpus", "verify", "--mode", "public"]),
        ("validate", ["uv", "run", "--frozen", "--offline", "lean4terms", "validate"]),
        ("generate", ["uv", "run", "--frozen", "--offline", "lean4terms", "generate", "--check"]),
        ("search", ["uv", "run", "--frozen", "--offline", "lean4terms", "search", "--all", "--check"]),
        ("verify", ["uv", "run", "--frozen", "--offline", "lean4terms", "verify", "--all"]),
        ("china_research", ["uv", "run", "--frozen", "--offline", "python", "research/china-platforms/check.py"]),
        ("studies", ["uv", "run", "--frozen", "--offline", "python", "research/studies/check.py"]),
        ("articles", ["uv", "run", "--frozen", "--offline", "python", "research/articles/check.py"]),
        ("analyze", ["uv", "run", "--frozen", "--offline", "lean4terms", "analyze", "--check"]),
        ("report_build", ["uv", "run", "--frozen", "--offline", "lean4terms", "report", "build"]),
        ("report_check", ["uv", "run", "--frozen", "--offline", "lean4terms", "report", "build", "--check"]),
        ("site_build", ["uv", "run", "--frozen", "--offline", "lean4terms", "site", "build"]),
        ("site_check", ["uv", "run", "--frozen", "--offline", "lean4terms", "site", "build", "--check"]),
        ("pages", ["uv", "run", "--frozen", "--offline", "python", "scripts/publish_site.py"]),
        ("pages_check", ["uv", "run", "--frozen", "--offline", "python", "scripts/publish_site.py", "--check"]),
        ("coverage", ["uv", "run", "--frozen", "--offline", "lean4terms", "coverage"]),
        ("tests", ["uv", "run", "--frozen", "--offline", "python", "-m", "unittest", "discover", "-s", "tests", "-v"]),
        ("release", ["uv", "run", "--frozen", "--offline", "lean4terms", "release-check", "--local"]),
    ]
    if tier == "review":
        # Only replace the cross-agreement replay. Still check all sources and
        # run the complete article, test, publication and release checks.
        commands = [("study_sources", [*argv, "--sources-only"]) if name == "studies" else (name, argv)
                    for name, argv in commands]
    elif tier != "full":
        keep = {"sync"}
        suites = ["docs", "research_pages"]
        if tier in ("site", "combined"):
            keep.update({"pages", "pages_check"})
            suites.extend(["journal", "publication", "company_index"])
        commands = [(name, argv) for name, argv in commands if name in keep]
        for suite in suites:
            commands.append((suite, ["uv", "run", "--frozen", "--offline", "python", "-m",
                                     "unittest", "discover", "-s", "tests", "-p", f"test_{suite}.py", "-v"]))
    steps = []
    for name, argv in commands:
        start = datetime.now(timezone.utc).isoformat()
        proc = subprocess.run(argv, cwd=root, env=env, text=True, encoding="utf-8", errors="replace", capture_output=True)
        end = datetime.now(timezone.utc).isoformat()
        (run_dir / (name + ".stdout.log")).write_text(proc.stdout, encoding="utf-8", newline="\n")
        (run_dir / (name + ".stderr.log")).write_text(proc.stderr, encoding="utf-8", newline="\n")
        steps.append({"name": name, "argv": argv, "cwd": ".", "started_at": start,
                      "finished_at": end, "exit_code": proc.returncode,
                      "stdout_sha256": sha256(proc.stdout.encode()).hexdigest(),
                      "stderr_sha256": sha256(proc.stderr.encode()).hexdigest()})
        seconds = (datetime.fromisoformat(end) - datetime.fromisoformat(start)).total_seconds()
        print(name, proc.returncode, f"{seconds:.1f}s", flush=True)
        if proc.returncode:
            break
    payload = {"status": "passed" if len(steps) == len(commands) and all(s["exit_code"] == 0 for s in steps) else "failed",
               "tier": tier, "base": args.base if tier != "full" else None,
               "source_cache_present": source_cache_present, "require_no_private_cache": args.require_no_private_cache,
               "uv_offline": True, "proxy_disabled": True,
               "network_namespace_isolated": False,
               "input_sha256": {p: sha256((root / p).read_bytes()).hexdigest() for p in ("uv.lock", "lean-toolchain", "models/registry.json", "proofs/registry.json")},
               "steps": steps}
    if tier == "review":
        payload.update(studies_from=args.studies_from, study_inputs=fingerprint)
        if clean_inputs(root) != fingerprint:
            payload["status"] = "failed"
            payload["error"] = "Study inputs changed during verification"
    (run_dir / "execution.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8", newline="\n")
    print(run_dir.relative_to(root).as_posix(), payload["status"])
    return 0 if payload["status"] == "passed" else 1


if __name__ == "__main__":
    sys.exit(main())
