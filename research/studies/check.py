"""Verify cross-agreement studies. Only --full-source reads private captures."""
import argparse
import json
import os
import re
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path
from urllib.parse import urlsplit

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / "src")]
from research.inventory import paired_rules  # noqa: E402
from research.studies import origins  # noqa: E402
from lean4terms import agreements, benchmark, china, derive, history, inventory, semantics, studies  # noqa: E402
from lean4terms.corpus import digest, extract, load_versions, rule_source  # noqa: E402
from lean4terms.partition import hongguo_text  # noqa: E402

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def feishu_text(raw):
    """Select the unique current legal text field in the captured Feishu page, without JS."""
    s = raw.decode("utf-8")
    candidates = [json.JSONDecoder().raw_decode(s[m.end():])[0]
                  for m in re.finditer('"Id3cZpabXU":', s)]
    item, = [c for c in candidates if c["text"].startswith("更新日期：2026年11月18日")]
    return item["text"]


def check_rules(data, full, edition=None):
    versions = studies.unique((v["id"], v) for v in load_versions() + china.load()["source_versions"]
                              + studies.EXTRA)
    require(versions.keys() == set(data["version_ids"].values()), "Source coverage")
    origins.verify(versions)
    for v in studies.EXTRA:
        vid = v["id"]
        rendered = v["normalizer"] == origins.DOM
        require(re.fullmatch("[a-z0-9-]+", vid)
                and vid == v["agreement_id"] + "-" + v["rendered_sha256" if rendered else "raw_sha256"][:16]
                and datetime.fromisoformat(v["observed_at"]).tzinfo and v["date_evidence"]
                and all(re.fullmatch("[a-f0-9]{64}", v[k + "_sha256"]) and v[k + "_bytes"] > 0
                        for k in ("raw", "normalized")), vid + " version")
    texts, rules, sources = {}, {}, {}
    for key, vid in data["version_ids"].items():
        v = versions[vid]
        sources[key] = {k: v[k] for k in ("id", "raw_sha256", "normalized_sha256")}
        if "rendered_sha256" in v:
            sources[key]["rendered_sha256"] = v["rendered_sha256"]
        if full and (edition is None or key == edition):
            hongguo = v["normalizer"] == "hongguo_document_v1"
            raw = (ROOT / ".cache/sources" / (vid + (".json" if hongguo else ".html"))).read_bytes()
            require(len(raw) == v["raw_bytes"] and digest(raw) == v["raw_sha256"], vid + " raw")
            if "rendered_sha256" in v:
                dom = (ROOT / ".cache/sources" / (vid + ".dom.html")).read_bytes()
                require(len(dom) == v["rendered_bytes"] and digest(dom) == v["rendered_sha256"],
                        vid + " DOM")
                texts[key] = extract(dom)
            elif hongguo:
                texts[key], _ = hongguo_text(raw)
            else:
                texts[key] = feishu_text(raw) if v["normalizer"] == "feishu_embedded_text_v1" else extract(raw)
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
        if full and (edition is None or rule_source(rid) == edition):
            text = texts[rule_source(rid)]
            require(hi <= len(text) and digest(text[lo:hi].encode()) == r["span_sha256"], rid)
        rules[rid] = r
    require(sources and {rule_source(r) for r in rules} == set(sources), "missing rules")
    return rules, sources


def check_outline(alias, create):
    docs = inventory.editions()
    path, version = docs[alias]
    profile = studies.load(inventory.HOME / "profiles.json")[alias]
    spans = inventory.evidence(docs)[alias]
    doc, text = inventory.outline(alias, version, profile, spans)
    inventory.validate(doc, version, profile, spans, text)
    target = ROOT / "corpus" / path / "outline.json"
    if create:
        with target.open("x", encoding="utf-8", newline="\n") as out:
            out.write(inventory.serialize(doc))
    require(studies.load(target) == doc, alias + " outline drift")


def check_links():
    names = studies.check_graph()
    for key, item in studies.INTERPRETATIONS.items():
        for ref in item.get("supplements", []):
            require(urlsplit(ref["url"]).netloc in {"store.epicgames.com", "www.epicgames.com"}
                    and ref["url"].startswith("https://") and ref["section"] and ref["scope"]
                    and datetime.fromisoformat(ref["checked_on"])
                    and any("def " + ref["symbol"] + " " in studies.model_text(m)
                            for m, v in studies.MODELS.items() if key in v["interpretations"]),
                    key + " online supplement")
    return names


def check_volcengine(full, log):
    """Bind the account inventory, event controllers and proof imports without a reader."""
    folder = HERE / "volcengine"
    sections = studies.load(folder / "sections.json")
    transitions = studies.load(folder / "transitions.json")
    paths = {item["alias"]: path for path, item in studies.CATALOG.items()
             if path.startswith("ByteDance/Volcengine/")}
    require(paths.keys() == sections.keys(), "Volcengine document inventory")
    refs = {studies.NORMS[n]["id"] for key, item in studies.INTERPRETATIONS.items()
            if key.startswith("ByteDance/Volcengine/") for n in item["norms"]}
    counts = {}
    for key, path in paths.items():
        v = studies.load(ROOT / "corpus" / path / "source.json")
        body = sections[key]
        starts = [lo for lo, _, _ in body["sections"]]
        require(starts and starts[0] == body["start"] and starts == sorted(set(starts))
                and 0 <= starts[0] <= starts[-1] < body["end"] <= v["normalized_bytes"], path)
        for lo, status, reason in body["sections"]:
            require(status in {"域", "模", "疑", "外", "非", "注", "缺"} and reason.strip(), path)
            counts[status] = counts.get(status, 0) + 1
        for rid, norm in studies.RULES.items():
            if rule_source(rid) == key:
                require(rid in refs and body["start"] <= norm["start"] < norm["end"] <= body["end"],
                        "Unmapped rule or out of body: " + rid)
        if full:
            text = (ROOT / ".cache/sources" / (v["id"] + ".txt")).read_text(encoding="utf-8")
            require(body["start"] == text.rindex("问问助手") + len("问问助手")
                    and body["end"] == text.rindex("最近更新时间："), path + " body")
            require(text[body["end"]:].startswith("最近更新时间：" + v["last_updated_on"].replace("-", ".")),
                    path + " update")
            for field, label in (("effective_on", "生效日期"), ("published_on", "发布日期")):
                m = re.search(label + r"：(\d{4})年\s*(\d+) *月\s*(\d+) *日", text[body["start"]:])
                value = datetime(*map(int, m.groups())).date().isoformat() if m else None
                require(value == v[field], path + " " + field)

    domain = "Lean4Terms.Domains.Cloud"
    code = studies.module_path(domain + ".Account").read_text(encoding="utf-8")
    block = code.split("inductive Event where", 1)[1].split("deriving", 1)[0]
    events = dict(re.findall(r"\|\s*(\w+)(?: \(\w+ : (\w+)\))?", block))
    require(events.keys() == transitions.keys(), "Event inventory mismatch")
    audit = ["open " + domain]
    for name, typ in events.items():
        row = transitions[name]
        require(row["basis"].strip() and row["rules"] and set(row["rules"]) <= refs, name)
        require(re.fullmatch("[a-zA-Z]+", row["actor"]), name + " actor")
        binder = f" (x : {typ})" if typ else ""
        arg = " x" if typ else ""
        audit.append(f"example{binder} : actor (.{name}{arg}) = .{row['actor']} := by rfl")
    log["volcengine"] = dict(documents=len(paths), sections=counts, events=len(events))
    return "\n".join(audit) + "\n"


def check_matrix(full, log):
    """Match operators to product editions, independent of the shared login list."""
    index = studies.load(HERE / "matrix/products.json")
    roots = ("ByteDance/Matrix/", "USDS/")
    chains = index["chains"]
    models = {k for group in chains.values() for k in group}
    require(chains.keys() == {"identity", "content", "data", "transactions"}
            and all(chains.values()) and models == {k for k in studies.MODELS if k.startswith(roots)},
            "Missing product analysis")
    for key in models:
        region = "US" if key.startswith("USDS/") else "CN"
        refs = studies.references(studies.ANALYSES[key])
        imports = studies.sources(studies.MODELS[key]["module"])
        require(all(p.split("/")[2] == region for p in refs) and
                all(m.split(".")[4] == region for m in imports
                    if m.startswith("Lean4Terms.Corporations.")), key + " mixes regions")

    refs = {n for k, v in studies.INTERPRETATIONS.items() if k.startswith(roots) for n in v["norms"]}
    docs = {n.rsplit("/", 2)[0] for n in refs}
    products = index["products"]
    require(products.keys() == {p.rsplit("/", 2)[0] for p in docs}, "Unidentified product")
    roles = list(index["other_roles"])
    for key, row in products.items():
        require(row["basis"].startswith(key + "/"), key + " operator from wrong product")
        roles.append(row)
    mentions = index["mentions_only"]
    for row in roles + [mentions]:
        ref = row["basis"]
        require(ref in refs, ref + " missing interpretation")
        if row is mentions:
            require("/FeishuLogin/" in ref and ref.split("/")[1] == "Doubao", ref)
            labels = row["names"]
        else:
            require(row["scope"].strip(), ref)
            labels = [row["named_entity"]]
        require(labels and all(x.strip() for x in labels), ref)
        if full:
            norm = studies.NORMS[ref]
            vid = studies.CATALOG[ref.rsplit("/", 2)[0]]["version_id"]
            text = (ROOT / ".cache/sources" / (vid + ".txt")).read_text(encoding="utf-8")
            require(all(x in text[norm["start"]:norm["end"]] for x in labels), ref + " name")

    versions = {v["id"]: v for v in load_versions() + china.load()["source_versions"] + studies.EXTRA}
    audit = []
    for path in docs:
        v = versions[studies.CATALOG[path]["version_id"]]
        future = v.get("effective_on") and v["effective_on"] > v["observed_at"][:10]
        require(bool(future) == (path in index["prospective"]), path + " timing")
    for path, predicate in index["prospective"].items():
        require(path in docs and predicate in {"newPrivacy", "newLite"}, path)
        v = versions[studies.CATALOG[path]["version_id"]]
        day = datetime.fromisoformat(v["effective_on"])
        if full:
            text = (ROOT / ".cache/sources" / (v["id"] + ".txt")).read_text(encoding="utf-8")
            require(re.search("生效日期：" + day.strftime("%Y[年/]%m[月/]%d"), text), path)
        for d, value in ((day - timedelta(days=1), "false"), (day, "true")):
            name = "Lean4Terms.Analysis.ByteDance.Matrix.Ledger." + predicate
            audit.append(f"example : {name} {d:%Y%m%d} = {value} := by decide")
    log["matrix"] = dict(products=len(products), direct_versions=len(docs), direct_norms=len(refs),
                         models=len(models), prospective=len(index["prospective"]))
    return "\n".join(audit) + "\n"


def check_lean(names, folder, log):
    build = ["lake", "build", "Lean4Terms.Analysis"]
    result = subprocess.run(build, cwd=ROOT, capture_output=True)
    (folder / "build.log").write_bytes(result.stdout + result.stderr)
    log.update(build=build, build_exit=result.returncode)
    require(result.returncode == 0, "Build failed, see " + str(folder / "build.log"))
    source = "import Lean4Terms.Analysis\n" + "\n".join("#print axioms " + n for n in sorted(names)) + "\n"
    source += check_volcengine(log["full_source"], log)
    source += check_matrix(log["full_source"], log)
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
    parser.add_argument("--sources-only", action="store_true",
                        help="Check origin policy, version metadata and selected ranges without running Lean")
    parser.add_argument("--edition", choices=studies.SOURCES,
                        help="With --sources-only --full-source, read just this capture and check its outline")
    parser.add_argument("--init-outline", action="store_true", help="Create a missing outline for --edition")
    args = parser.parse_args()
    if args.edition and not (args.sources_only and args.full_source):
        parser.error("--edition requires --sources-only --full-source")
    if args.init_outline and not args.edition:
        parser.error("--init-outline requires --edition")
    start = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / ("studies-" + start.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(started_at=start.isoformat(), cwd=".", argv=sys.argv, python=sys.version,
               full_source=args.full_source, exit_code=1)
    try:
        paths = [Path(__file__).resolve(), Path(origins.__file__), Path(paired_rules.__file__), ROOT / "src/lean4terms/studies.py",
                 *(ROOT / "src/lean4terms" / (m + ".py") for m in (
                     "probes", "projection", "discovery", "discovery_replay", "certify", "analyzers", "finite",
                     "derive", "relate", "constraints", "derive_proof", "derive_replay")),
                 ROOT / "src/lean4terms/inventory.py", ROOT / "src/lean4terms/partition.py",
                 ROOT / "research/inventory/profiles.json",
                 ROOT / "research/inventory/combinations.json",
                 ROOT / "research/inventory/discovery-baseline.json",
                 ROOT / "research/inventory/discovery-transfer.json", ROOT / "src/lean4terms/benchmark.py",
                 ROOT / "research/inventory/agreements.json", ROOT / "src/lean4terms/agreements.py",
                 ROOT / "research/semantics/registry.json", ROOT / "src/lean4terms/semantics.py",
                 *(ROOT / "data/sources").glob("*.json"), *(ROOT / "data/clauses").glob("*.json"),
                 *(ROOT / "data/findings").glob("*.json"),
                 ROOT / "src/lean4terms/history.py", ROOT / "lean-toolchain", ROOT / "lakefile.toml",
                 ROOT / "research/china-platforms/evidence.json", *HERE.rglob("*.json"),
                 *(ROOT / "data/versions").glob("*.json"), *(ROOT / "corpus").rglob("*.json"),
                 *(ROOT / "Lean4Terms").rglob("*.lean")]
        log["inputs"] = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in sorted(paths)}
        rules, log["sources"] = check_rules(studies.DATA, args.full_source, args.edition)
        if args.sources_only:
            if args.edition:
                check_outline(args.edition, args.init_outline)
            log.update(exit_code=0, scope="sources-only", capture_alias=args.edition)
            print(folder.relative_to(ROOT), len(log["sources"]), "sources,", len(rules),
                  "rules, captures:", args.edition or ("all" if args.full_source else "none"))
            return
        log["online_only"] = {k: i["supplements"] for k, i in studies.INTERPRETATIONS.items()
                              if i.get("supplements")}
        names = check_links()
        log["history"] = history.check(args.full_source)
        log["inventory"] = inventory.audit(args.full_source)
        check_lean(names, folder, log)
        workers = int(os.environ.get("LEAN4TERMS_JOBS", min(4, os.cpu_count() or 1)))
        require(1 <= workers <= 4, "LEAN4TERMS_JOBS must be between 1 and 4")
        log["workers"] = workers
        log["agreements"] = agreements.audit(folder, workers=workers)
        log["paired_rules"] = paired_rules.audit(folder)
        log["semantics"] = semantics.audit(folder)
        docs = [studies.load(folder / ("agreement-" + k + ".json")) for k in agreements.REGISTRY]
        log["discovery"] = benchmark.transfer(folder, docs, studies.load(benchmark.BASE),
                                              current=True, workers=workers)
        log["derivation"] = derive.audit(folder / "derivation", docs)
        spans = {(rule_source(r["id"]), r["start"], r["end"]) for r in rules.values()}
        log["counts"] = dict(rules=len(rules), spans=len(spans), analyses=len(studies.ANALYSES),
                             models=len(studies.MODELS), declarations=len(names))
        log["exit_code"] = 0
        print(folder.relative_to(ROOT).as_posix(), log["counts"], "full_source", args.full_source)
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_text(json.dumps(log, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
