"""Check the three China-platform research models and their public source metadata."""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path

import z3

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src"))
from termswitness.corpus import extract  # noqa: E402

HERE = Path(__file__).resolve().parent
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
SERVICES = ("taobao", "wechat", "douyin")


def digest(data: bytes) -> str:
    return sha256(data).hexdigest()


def check_sources(full: bool) -> dict:
    record = json.loads((HERE / "evidence.json").read_text(encoding="utf-8"))
    versions = record["source_versions"]
    passages = record["passages"]
    if {v["service"] for v in versions} != set(SERVICES) or len(versions) != 3:
        raise ValueError("exactly three distinct official source versions required")
    by_id = {v["id"]: v for v in versions}
    if len(by_id) != 3 or len({p["id"] for p in passages}) != len(passages):
        raise ValueError("duplicate source or passage ID")
    if len(passages) != 12:
        raise ValueError("selected clause coverage changed")
    for v in versions:
        expected_hosts = {"taobao": "terms.alicdn.com", "wechat": "weixin.qq.com",
                          "douyin": "www.douyin.com"}
        if not v["official_url"].startswith("https://" + expected_hosts[v["service"]] + "/"):
            raise ValueError("official source host mismatch")
        if v["language"] != "zh-CN" or v["country_version"] != "CN":
            raise ValueError("source locale mismatch")
        if any(not re.fullmatch(r"[0-9a-f]{64}", v[k]) for k in
               ("raw_sha256", "normalized_sha256")):
            raise ValueError("source digest malformed")
        if v["service"] == "wechat" and any(v[k] is not None for k in
                                            ("published_on", "effective_on", "last_updated_on")):
            raise ValueError("unlabeled WeChat date must remain unknown")
        if full:
            cache = ROOT / ".cache/sources" / (v["id"] + ".html")
            raw = cache.read_bytes()
            normalized = extract(raw).encode("utf-8")
            if (len(raw), digest(raw), len(normalized), digest(normalized)) != (
                v["raw_bytes"], v["raw_sha256"],
                v["normalized_bytes"], v["normalized_sha256"]
            ):
                raise ValueError("private capture differs: " + v["service"])
            text = normalized.decode("utf-8")
            for p in passages:
                if p["source_version_id"] == v["id"] and text[p["start"]:p["end"]] != p["excerpt"]:
                    raise ValueError("clause locator differs: " + p["id"])
    for p in passages:
        if p["source_version_id"] not in by_id or not p["clause"]:
            raise ValueError("unmapped passage")
        if digest(p["excerpt"].encode("utf-8")) != p["excerpt_sha256"]:
            raise ValueError("passage digest differs: " + p["id"])
    return {"status": "passed", "versions": 3, "passages": len(passages),
            "full_private_capture_checked": full}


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


def check_lean(run_dir: Path) -> dict:
    dependencies = {}
    for service, module in (("taobao", "Taobao"), ("wechat", "WeChat"),
                            ("douyin", "Douyin")):
        path = HERE / (module + ".lean")
        source = path.read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", source):
            raise ValueError("forbidden Lean construct: " + module)
        names = set(re.findall(r"^theorem\s+(\w+)", source, re.M))
        audited = set(re.findall(r"^#print axioms TermsWitness\.Research\.\w+\.(\w+)",
                                 source, re.M))
        if not names or names != audited:
            raise ValueError("theorem audit coverage differs: " + module)
        proc = subprocess.run(["lake", "env", "lean", path.relative_to(ROOT).as_posix()],
                              cwd=ROOT, text=True, encoding="utf-8", errors="replace",
                              capture_output=True)
        raw_log = proc.stdout + proc.stderr
        (run_dir / (service + ".raw.log")).write_text(raw_log, encoding="utf-8")
        (run_dir / (service + ".log")).write_text(
            raw_log.replace(str(ROOT), "<checkout>"), encoding="utf-8")
        if proc.returncode:
            raise RuntimeError(f"Lean {module} failed: {run_dir / (service + '.log')}")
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
    payload = {"status": "passed", "sources": check_sources(args.full_source),
               "z3": {"version": z3.get_version_string(), "results": check_models(),
                      "independent_python_replay": "passed"},
               "lean_axioms": check_lean(run_dir),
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
