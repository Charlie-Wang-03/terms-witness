"""Verify cross-agreement studies. Only --full-source reads private captures."""
import argparse
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path
from urllib.parse import urlsplit

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "src"))
from termswitness import china, history  # noqa: E402
from termswitness.corpus import digest, extract, load_versions, rule_source  # noqa: E402

PREFIX = "TermsWitness.Research.Phase2."
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_rules(data, full, stores, bytedance):
    versions = {v["id"]: v for v in load_versions() + china.load()["source_versions"]}
    cdn = "lf9-cdn-tos.draftstatic.com"
    targets = {"lv.ulikecam.com": cdn, cdn: cdn, "www.douyin.com": "www.douyin.com",
               "sf1-cdn-tos.douyinstatic.com": "sf1-cdn-tos.douyinstatic.com"}
    for host in ("www.doubao.com", "www.toutiao.com", "docs.volcengine.com",
                 "www.ixigua.com", "h5.ixigua.com", "studio.ixigua.com", "lf3-cdn-tos.draftstatic.com"):
        targets[host] = host
    for v in bytedance:
        entry, final = (urlsplit(v[k]) for k in ("official_url", "retrieval_url"))
        require(entry.scheme == final.scheme == "https" and targets.get(entry.netloc) == final.netloc
                and v["country_version"] == "CN" and v["language"] == "zh-CN", v["id"] + " scope")
    for v in stores:
        vid = v["id"]
        url = urlsplit(v["official_url"])
        require(url.scheme == "https" and url.netloc in
                {"store.steampowered.com", "legal.epicgames.com", "www.playstation.com"}
                and v["retrieval_url"] == v["official_url"]
                and v["country_version"] == "US" and v["language"] == "en", vid + " scope")
    for v in stores + bytedance:
        vid = v["id"]
        rendered = v["normalizer"] == "rendered_htmlparser_text_nfc_v1"
        require(rendered == ("rendered_sha256" in v), vid + " extraction mode")
        if rendered:
            require(urlsplit(v["official_url"]).netloc in
                    {"www.ixigua.com", "h5.ixigua.com", "studio.ixigua.com"}
                    and v["rendered_bytes"] > 0 and v["capture_note"]
                    and re.fullmatch("[a-f0-9]{64}", v["rendered_sha256"]), vid + " DOM")
        require(vid not in versions and vid in data["version_ids"].values()
                and re.fullmatch("[a-z0-9-]+", vid)
                and vid == v["agreement_id"] + "-" + v["rendered_sha256" if rendered else "raw_sha256"][:16]
                and (rendered or v["normalizer"] == "htmlparser_text_nfc_v1")
                and datetime.fromisoformat(v["observed_at"]).tzinfo and v["date_evidence"]
                and all(re.fullmatch("[a-f0-9]{64}", v[k + "_sha256"]) and v[k + "_bytes"] > 0
                        for k in ("raw", "normalized")), vid + " version")
        versions[vid] = v
    texts, rules, sources = {}, {}, {}
    for key, vid in data["version_ids"].items():
        v = versions[vid]
        sources[key] = {k: v[k] for k in ("id", "raw_sha256", "normalized_sha256")}
        if "rendered_sha256" in v:
            sources[key]["rendered_sha256"] = v["rendered_sha256"]
        if full:
            raw = (ROOT / ".cache/sources" / (vid + ".html")).read_bytes()
            require(len(raw) == v["raw_bytes"] and digest(raw) == v["raw_sha256"], vid + " raw")
            if "rendered_sha256" in v:
                dom = (ROOT / ".cache/sources" / (vid + ".dom.html")).read_bytes()
                require(len(dom) == v["rendered_bytes"] and digest(dom) == v["rendered_sha256"],
                        vid + " DOM")
                texts[key] = extract(dom)
            else:
                texts[key] = extract(raw)
            saved = (ROOT / ".cache/sources" / (vid + ".txt")).read_bytes()
            require(saved == texts[key].encode() and len(saved) == v["normalized_bytes"]
                    and digest(saved) == v["normalized_sha256"], vid + " normalized")
    for r in data["rules"]:
        rid, lo, hi = r["id"], r["start"], r["end"]
        require(re.fullmatch(r"[A-Z]+\d+", rid) and rid not in rules, rid)
        v = versions[sources[rule_source(rid)]["id"]]
        require(0 <= lo < hi <= v["normalized_bytes"] and
                re.fullmatch(r"[0-9a-f]{64}", r["span_sha256"]), rid + " locator")
        require(all(r[k].strip() for k in ("article", "actor", "when", "modality", "effect")), rid)
        if full:
            text = texts[rule_source(rid)]
            require(hi <= len(text) and digest(text[lo:hi].encode()) == r["span_sha256"], rid)
        rules[rid] = r
    require(sources and {rule_source(r) for r in rules} == set(sources), "missing rules")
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
            for ref in q.get("supplements", []):
                body = lean.split("namespace " + model + "\n", 1)[-1].split("end " + model, 1)[0]
                require(urlsplit(ref["url"]).netloc in {"store.epicgames.com", "www.epicgames.com"}
                        and ref["url"].startswith("https://") and ref["section"] and ref["scope"]
                        and datetime.fromisoformat(ref["checked_on"])
                        and ("def " + ref["symbol"] + " ") in body, key + " online supplement")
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
                  ("rules.json", "questions.json", "Interactions.lean", "check.py",
                   "store-versions.json", "stores.md", "bytedance-versions.json", "bytedance.md",
                   "matrix-versions.json", "matrix.md")}
        log["inputs"] = {k: digest(v) for k, v in inputs.items()}
        rules, log["sources"] = check_rules(json.loads(inputs["rules.json"]), args.full_source,
                                            json.loads(inputs["store-versions.json"]),
                                            json.loads(inputs["bytedance-versions.json"]) +
                                            json.loads(inputs["matrix-versions.json"]))
        questions = json.loads(inputs["questions.json"])
        log["online_only"] = {q["id"]: q["supplements"] for q in questions if q.get("supplements")}
        lean = inputs["Interactions.lean"].decode().replace("\r\n", "\n")
        names, models = check_links(questions, rules, lean)
        log["history"] = history.check(args.full_source)
        check_lean(lean, names, folder, log)
        spans = {(rule_source(r["id"]), r["start"], r["end"]) for r in rules.values()}
        log["counts"] = dict(rules=len(rules), spans=len(spans), questions=len(questions),
                             models=models, declarations=len(names))
        log["exit_code"] = 0
        print(folder.relative_to(ROOT).as_posix(), log["counts"], "full_source", args.full_source)
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_text(json.dumps(log, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
