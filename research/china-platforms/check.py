"""Check the China-platform research models and their public source metadata."""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

import z3

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src"))
from termswitness import china  # noqa: E402
from termswitness.corpus import digest  # noqa: E402

HERE = Path(__file__).resolve().parent
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def solve(name: str, constraints: list, variables: list, expected: str) -> dict:
    solver = z3.Solver()
    solver.set(timeout=10000, random_seed=0)
    solver.add(*constraints)
    status = solver.check()
    if status == z3.unknown or str(status) != expected:
        raise RuntimeError(f"{name}: expected {expected}, got {status}")
    values = {}
    if status == z3.sat:
        model = solver.model()
        for var in variables:
            value = model.eval(var, model_completion=True)
            values[str(var)] = z3.is_true(value) if z3.is_bool(value) else value.as_long()
        if not replay(name, values):
            raise ValueError("independent Python replay failed: " + name)
    return {"id": name, "status": str(status), "values": values,
            "query_sha256": digest(solver.to_smt2().encode("utf-8"))}


def replay(name: str, v: dict) -> bool:
    if name == "taobao_cross_platform":
        return (not v["verifiedAlipay"] and v["sixMonthsNoAliLogin"] and
                not v["unexpiredBusiness"] and v["recover"] and
                v["ali1688"] and not v["taobao1688"])
    if name == "taobao_power_not_duty":
        return (not v["verifiedAlipay"] and v["sixMonthsNoAliLogin"] and
                not v["unexpiredBusiness"] and not v["recover"])
    if name == "wechat_scope_divergence":
        return v["phoneCopies"] == 1 and v["desktopCopies"] == 1
    if name == "douyin_nonpublic_grant":
        return (v["published"] and not v["publicVisible"] and
                not v["synced"] and not v["promoted"])
    raise ValueError("unexpected SAT query")


def check_models() -> list[dict]:
    verified, inactive, business, recover, ali1688, taobao1688 = z3.Bools(
        "verifiedAlipay sixMonthsNoAliLogin unexpiredBusiness recover ali1688 taobao1688")
    eligible = z3.And(z3.Not(verified), inactive, z3.Not(business))
    taobao = solve("taobao_cross_platform", [eligible, recover, ali1688,
        z3.Not(taobao1688)], [verified, inactive, business, recover, ali1688, taobao1688], "sat")
    no_duty = solve("taobao_power_not_duty", [eligible, z3.Not(recover)],
                    [verified, inactive, business, recover], "sat")
    phone, desktop = z3.Ints("phoneCopies desktopCopies")
    qr = z3.And(phone >= 1, desktop >= 1)
    per_version = z3.And(phone <= 1, desktop <= 1)
    global_single = phone + desktop <= 1
    wechat = solve("wechat_scope_divergence", [qr, per_version, z3.Not(global_single)],
                   [phone, desktop], "sat")
    impossible = solve("wechat_global_qr_impossible", [qr, global_single], [], "unsat")
    published, visible, synced, promoted = z3.Bools(
        "published publicVisible synced promoted")
    broad = published
    public_only = z3.And(published, visible)
    douyin = solve("douyin_nonpublic_grant", [broad, z3.Not(public_only),
        z3.Not(visible), z3.Not(synced), z3.Not(promoted)],
        [published, visible, synced, promoted], "sat")
    return [taobao, no_duty, wechat, impossible, douyin]


def check_lean(run_dir: Path, record: dict) -> dict:
    dependencies = {}
    for module in china.modules(record):
        path = HERE / (module + ".lean")
        names = china.theorem_names(module)
        proc = subprocess.run(["lake", "env", "lean", path.relative_to(ROOT).as_posix()],
                              cwd=ROOT, text=True, encoding="utf-8", errors="replace",
                              capture_output=True)
        raw_log = proc.stdout + proc.stderr
        (run_dir / (module + ".raw.log")).write_text(raw_log, encoding="utf-8")
        (run_dir / (module + ".log")).write_text(
            raw_log.replace(str(ROOT), "<checkout>"), encoding="utf-8")
        if proc.returncode:
            raise RuntimeError(f"Lean {module} failed: {run_dir / (module + '.log')}")
        found = {}
        for name, _, listed in re.findall(
            r"'TermsWitness\.Research\." + module +
            r"\.(\w+)' (does not depend on any axioms|depends on axioms: \[([^]]*)\])",
            proc.stdout):
            found[name] = [] if not listed else [x.strip() for x in listed.split(",")]
        if set(found) != names:
            raise ValueError("Lean axiom output incomplete: " + module)
        for name, axioms in found.items():
            if not set(axioms) <= ALLOWED_AXIOMS:
                raise ValueError("unapproved Lean dependency: " + name)
            dependencies[f"TermsWitness.Research.{module}.{name}"] = axioms
    return dependencies


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full-source", action="store_true")
    args = parser.parse_args()
    run_dir = ROOT / "artifacts/runs" / ("china-platforms-" +
        datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ"))
    run_dir.mkdir(parents=True, exist_ok=False)
    record = china.load()
    sources = china.check_sources(record, args.full_source)
    results = check_models()
    queries = {q for case in record["cases"] for q in case["query_ids"]}
    if len(results) != len(queries) or queries != {r["id"] for r in results}:
        raise ValueError("China query coverage differs")
    payload = {"status": "passed", "sources": sources,
               "z3": {"version": z3.get_version_string(), "results": results,
                      "independent_python_replay": "passed"},
               "lean_axioms": check_lean(run_dir, record),
               "scope": "bounded interpretation models; no company defect or legal conclusion"}
    (run_dir / "execution.json").write_text(json.dumps(payload, indent=2) + "\n",
                                              encoding="utf-8", newline="\n")
    print(json.dumps({"status": "passed", "run_dir": run_dir.relative_to(ROOT).as_posix(),
                      "queries": len(payload["z3"]["results"]),
                      "declarations": len(payload["lean_axioms"]),
                      "full_source": args.full_source}))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
