"""Verify the six-agreement study. Only --full-source reads private captures."""
import argparse
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "src"))
from termswitness import china, history  # noqa: E402
from termswitness.corpus import digest, extract, load_versions  # noqa: E402

PREFIX = "TermsWitness.Research.Phase2."
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_rules(data, full):
    versions = {v["id"]: v for v in load_versions() + china.load()["source_versions"]}
    texts, rules, sources = {}, {}, {}
    for key, vid in data["version_ids"].items():
        v = versions[vid]
        sources[key] = {k: v[k] for k in ("id", "raw_sha256", "normalized_sha256")}
        if full:
            raw = (ROOT / ".cache/sources" / (vid + ".html")).read_bytes()
            require(digest(raw) == v["raw_sha256"], vid + " raw")
            texts[key] = extract(raw)
            require(digest(texts[key].encode()) == v["normalized_sha256"], vid + " normalized")
    for r in data["rules"]:
        rid, lo, hi = r["id"], r["start"], r["end"]
        require(re.fullmatch(r"[A-Z]\d+", rid) and rid not in rules, rid)
        v = versions[sources[rid[0]]["id"]]
        require(0 <= lo < hi <= v["normalized_bytes"] and
                re.fullmatch(r"[0-9a-f]{64}", r["span_sha256"]), rid + " locator")
        require(all(r[k].strip() for k in ("article", "actor", "when", "modality", "effect")), rid)
        if full:
            text = texts[rid[0]]
            require(hi <= len(text) and digest(text[lo:hi].encode()) == r["span_sha256"], rid)
        rules[rid] = r
    require(sources and {r[0] for r in rules} == set(sources), "missing rules")
    return rules, sources


def check_links(questions, rules, lean):
    ids, models, names = set(), set(), set()
    for q in questions:
        key = q["id"]
        require(key not in ids and all(q[k].strip() for k in
                ("question", "assessment", "analysis", "follow_up")), key)
        ids.add(key)
        require(q["rules"] and set(q["rules"]) <= rules.keys(), key + " sources")
        if "rewrite_checks" in q:
            checks = q["rewrite_checks"]
            require("model" in q and checks and set(checks) <= set(q["theorems"]) - {"witness"},
                    key + " rewrite checks")
        if "model" in q:
            model = q["model"]
            require(model not in models and "witness" in q["theorems"], key + " model")
            models.add(model)
            names.update(PREFIX + model + "." + n for n in q["theorems"])
    require(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", lean),
            "unsupported proof construct")
    declared = set()
    for model, body in re.findall(r"^namespace (\w+)\n(.*?)^end \1$", lean, re.M | re.S):
        declared.update(PREFIX + model + "." + n
                        for n in re.findall(r"^theorem (\w+)", body, re.M))
    require(names and names == declared and len(names) == len(re.findall(r"\btheorem\b", lean)),
            "unmapped declaration " + str(names ^ declared))
    return names, len(models)


def check_lean(lean, names, folder, log):
    source = lean + "\n" + "\n".join("#print axioms " + n for n in sorted(names)) + "\n"
    cmd = ["lake", "env", "lean", "--stdin"]
    log["lean"] = subprocess.check_output(["lake", "env", "lean", "--version"],
                                          cwd=ROOT, text=True).strip()
    result = subprocess.run(cmd, cwd=ROOT, input=source.encode(), capture_output=True)
    output = result.stdout + result.stderr
    (folder / "lean.log").write_bytes(output)
    log.update(command=cmd, stdin_sha256=digest(source.encode()), output_sha256=digest(output),
               lean_exit=result.returncode)
    require(result.returncode == 0, "Lean failed, see " + str(folder / "lean.log"))
    deps = {}
    for name, axioms in re.findall(
            r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^]]*)\])",
            result.stdout.decode()):
        deps[name] = [a.strip() for a in axioms.split(",")] if axioms else []
        require(set(deps[name]) <= ALLOWED, "unexpected dependency " + name)
    require(names == deps.keys(), "missing axiom output " + str(names ^ deps.keys()))
    log["dependencies"] = deps


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full-source", action="store_true")
    args = parser.parse_args()
    start = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / ("phase2-" + start.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(started_at=start.isoformat(), cwd=".", argv=sys.argv, python=sys.version,
               full_source=args.full_source, exit_code=1)
    try:
        inputs = {f: (HERE / f).read_bytes() for f in
                  ("rules.json", "questions.json", "Interactions.lean", "check.py")}
        log["inputs"] = {k: digest(v) for k, v in inputs.items()}
        rules, log["sources"] = check_rules(json.loads(inputs["rules.json"]), args.full_source)
        questions = json.loads(inputs["questions.json"])
        lean = inputs["Interactions.lean"].decode().replace("\r\n", "\n")
        names, models = check_links(questions, rules, lean)
        log["history"] = history.check(args.full_source)
        check_lean(lean, names, folder, log)
        spans = {(r["id"][0], r["start"], r["end"]) for r in rules.values()}
        log["counts"] = dict(rules=len(rules), spans=len(spans), questions=len(questions),
                             models=models, declarations=len(names))
        log["exit_code"] = 0
        print(folder.relative_to(ROOT).as_posix(), log["counts"], "full_source", args.full_source)
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_text(json.dumps(log, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
