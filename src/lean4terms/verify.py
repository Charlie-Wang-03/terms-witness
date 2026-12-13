"""Lean kernel build and per-declaration axiom audit."""
import json
import re
import subprocess
from datetime import datetime, timezone
from .corpus import ROOT, digest
from .validation import validate

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def verify():
    validate(require_evidence=False)
    registry = json.loads((ROOT / "proofs/registry.json").read_text(encoding="utf-8"))["declarations"]
    names = [x["name"] for x in registry]
    if not names or len(names) != len(set(names)):
        raise ValueError("empty or duplicate proof registry")
    source_files = sorted({"Lean4Terms.lean"} | {entry["file"] for entry in registry} |
                          {path.relative_to(ROOT).as_posix() for path in (ROOT / "Lean4Terms").rglob("*.lean")})
    for path in source_files:
        content = (ROOT / path).read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", content):
            raise ValueError("forbidden proof construct in " + path)
    registered = {(entry["file"], entry["name"]) for entry in registry}
    formal_paths = {entry["file"] for entry in registry}
    discovered = set()
    for path in source_files:
        if path not in formal_paths:
            continue
        scopes = []
        for line in (ROOT / path).read_text(encoding="utf-8").splitlines():
            match = re.match(r"^\s*(namespace|section|end|theorem)\b\s*([\w.]*)", line)
            if not match:
                continue
            kind, ident = match.groups()
            if kind == "theorem":
                discovered.add((path, ".".join([s for s in scopes if s] + [ident])))
            elif kind == "end":
                if scopes:
                    scopes.pop()
            else:
                scopes.append(ident if kind == "namespace" else "")
    if discovered != registered:
        raise ValueError("missing or unregistered formal theorem: " + str(sorted(discovered ^ registered)))
    audit_path = ROOT / "Lean4Terms/AxiomAudit.lean"
    audit_names = re.findall(r"^#print axioms (Lean4Terms\.\S+)", audit_path.read_text(encoding="utf-8"), re.M)
    if len(audit_names) != len(names) or set(audit_names) != set(names):
        raise ValueError("axiom audit does not match registry")
    run_dir = ROOT / "artifacts/runs" / ("verify-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ"))
    run_dir.mkdir(parents=True)
    commands = []
    for step, argv in (("build", ["lake", "build"]), ("axioms", ["lake", "env", "lean", "Lean4Terms/AxiomAudit.lean"])):
        started = datetime.now(timezone.utc).isoformat()
        proc = subprocess.run(argv, cwd=ROOT, text=True, encoding="utf-8", errors="replace", capture_output=True)
        finished = datetime.now(timezone.utc).isoformat()
        raw_log = proc.stdout + proc.stderr
        # Keep the unmodified output locally; public attestations use checkout-relative paths.
        (run_dir / (step + ".raw.log")).write_text(raw_log, encoding="utf-8", newline="\n")
        log = raw_log.replace(str(ROOT), "<checkout>").replace(ROOT.as_posix(), "<checkout>")
        (run_dir / (step + ".log")).write_text(log, encoding="utf-8", newline="\n")
        commands.append({"step": step, "argv": argv, "cwd": ".", "started_at": started,
                         "finished_at": finished, "exit_code": proc.returncode,
                         "log_sha256": digest(log.encode("utf-8"))})
        if proc.returncode:
            raise RuntimeError(f"Lean {step} failed; see {run_dir / (step + '.log')}")
        if step == "axioms":
            output = proc.stdout
    seen = {}
    for line in output.splitlines():
        match = re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[(.*)\])", line.strip())
        if match:
            dependencies = [] if match.group(2) is None else [x.strip() for x in match.group(2).split(",")]
            seen[match.group(1)] = dependencies
    if set(seen) != set(names):
        raise RuntimeError("actual axiom output differs from registry")
    for name, dependencies in seen.items():
        if not set(dependencies) <= ALLOWED:
            raise RuntimeError("unapproved axiom for " + name + ": " + repr(dependencies))
    payload = {"status": "passed", "declarations": len(names), "axioms": seen,
               "commands": commands, "input_sha256": {p: digest((ROOT / p).read_bytes()) for p in source_files + ["Lean4Terms/AxiomAudit.lean", "proofs/registry.json", "lean-toolchain"]},
               "scope": "model-level kernel results; independent semantic review pending",
               "public_log_path_policy": "checkout path replaced with <checkout>; unmodified output is retained in ignored *.raw.log"}
    (run_dir / "execution.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8", newline="\n")
    return {"status": "passed", "declarations": len(names), "run_dir": run_dir.relative_to(ROOT).as_posix(), "axiom_dependency_counts": {"none": sum(not x for x in seen.values()), "allowed_nonempty": sum(bool(x) for x in seen.values())}}
