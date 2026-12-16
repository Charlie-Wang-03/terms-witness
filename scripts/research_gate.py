"""Resolve registered research targets and verify their proofs without an umbrella build."""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
import traceback

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / "src")]
from lean4terms import agreements, inventory, studies
from lean4terms.studies import load, require
from research.articles import check as articles
from scripts import journal, trace_reports as trace

# Only these reviewed replay commands are executable. The matrix and netdisk share one.
REPLAYS = {
    "baidu": [("baidu/replay.py",)],
    "baidu-dumate": [("baidu-dumate/replay.py",)],
    "baidu-notice": [("baidu-notice/replay.py", "--check"), ("baidu-notice/controls.py",)],
}


def lean(module):
    return module.replace(".", "/") + ".lean"


def plan(targets):
    books = trace.catalog(load(ROOT / "web/journal.json"))
    graph = trace.resolve(books)
    db = trace.Resolver()
    owners = {lean(row["module"]): k for k, row in agreements.REGISTRY.items()}
    combos = {lean(m): m for m in agreements.COMBINATIONS}
    packages, dependencies = {}, {}
    by_target, by_edition = defaultdict(set), defaultdict(set)
    for name, (file, registry, refs) in db.proofs.items():
        by_target[name].add(file)
        if file not in dependencies:
            dependencies[file] = {}
            trace.sources(file, dependencies[file])
            by_target[file].add(file)
            by_target[registry].add(file)
            if file.startswith("research/articles/"):
                packages[file] = Path(file).parent.name
                for k in load(ROOT / registry)["sources"]:
                    by_edition[k].add(file)  # Includes context outside the quoted spans.
            else:
                by_target[file[:-5].replace("/", ".")].add(file)
        for k, _, _ in refs:
            if k in db.editions:
                by_edition[k].add(file)
            else:
                by_target[k].add(file)

    for k, row in agreements.REGISTRY.items():
        directory, edition = db.editions[k]
        source = lean(agreements.namespace(k) + ".Agreement")
        by_edition[k].update(f for f, imports in dependencies.items() if source in imports)
        for path in dependencies[lean(row["module"])]:
            if path.startswith("Lean4Terms/Corporations/" + directory + "/"):
                by_target[path].update(by_edition[k])
        for key in (k, edition["id"], directory.split("/")[0]):
            by_target[key].update(by_edition[k])
        for file in ("source.json", "outline.json", "reading.json", "norms.json"):
            path = "corpus/" + directory + "/" + file
            if (ROOT / path).is_file():
                by_target[path].update(by_edition[k])

    for fid, point in graph["findings"].items():
        report = fid.split("/")[0]
        for key in (fid, report, point["report"], "research/reports/" + report + ".json"):
            by_target[key].update(db.proofs[name][0] for name in point["proofs"])

    roots = set()
    targets = sorted({s.replace("\\", "/").removeprefix("./") for s in targets})
    for target in targets:
        require(by_target.get(target), "Unknown or unsupported research target: " + target)
        roots.update(by_target[target])
    require(roots, "Empty research selection")
    # Only the roots are changed. Do not fan out again from unchanged prerequisites.
    selected = {f for f, imports in dependencies.items() if roots.intersection(imports)}
    if {"baidu", "baidu-netdisk"}.intersection(packages.get(f) for f in selected):
        selected.update(f for f, p in packages.items() if p in {"baidu", "baidu-netdisk"})
    inputs = {path for f in selected for path in dependencies[f]}
    selected.update(inputs.intersection(dependencies))
    groups = {combos[f] for f in selected if f in combos}
    keys = {owners[f] for f in selected if f in owners}
    for m in groups:
        keys.update(ref.split(".")[0] for refs in agreements.COMBINATIONS[m].values() for ref in refs)
    selected.update(lean(agreements.REGISTRY[k]["module"]) for k in keys)
    proofs = {n for n, (f, _, _) in db.proofs.items() if f in selected}
    require(proofs and selected <= owners.keys() | combos.keys() | packages.keys(), "Missing proof owner")
    findings = sorted(fid for fid, item in graph["findings"].items() if proofs.intersection(item["proofs"]))
    handoff = trace.handoff(graph, findings)
    for report in {fid.split("/")[0] for fid in findings}:
        journal.Article(books, books[report]).body()

    article_ids = sorted(packages[f] for f in selected if f in packages)
    replays = [list(cmd) for package in article_ids for cmd in REPLAYS.get(package, [])]
    inputs.update(path for f in selected for path in dependencies[f])
    imported = sorted(k for k in agreements.REGISTRY
                      if lean(agreements.namespace(k) + ".Agreement") in inputs)
    if any(p.startswith("research/repair/") for p in inputs):
        bundle = {}
        trace.sources("research/repair/Results.lean", bundle)
        inputs.update(bundle)
        inputs.update(("research/repair/sources.json", "research/repair/verify.py"))
    inputs.update(reg for f, reg, _ in db.proofs.values() if f in selected)
    inputs.update(handoff["inputs"])
    inputs.update(("uv.lock", "lean-toolchain", "lakefile.toml", "web/journal.json", "research/studies/catalog.json",
                   "scripts/clean_gate.py", "scripts/journal.py", "research/inventory/profiles.json",
                   "src/lean4terms/inventory.py", "src/lean4terms/studies.py", "src/lean4terms/analyzers.py",
                   "scripts/research_gate.py", "scripts/trace_reports.py", "src/lean4terms/agreements.py",
                   "research/articles/check.py", "research/articles/case_evidence.py",
                   "research/studies/check.py"))
    inputs.update("research/articles/" + cmd[0] for cmd in replays)
    if "baidu-notice" in article_ids:
        inputs.add("research/articles/baidu-notice/search.md")
    for k, files in by_edition.items():
        if files & selected:
            directory = ROOT / "corpus" / db.editions[k][0]
            inputs.update(p.relative_to(ROOT).as_posix() for p in directory.glob("*.json"))
    for k in keys:
        for adapter in agreements.REGISTRY[k]["adapters"]:
            inputs.update(map(lean, studies.sources(studies.MODELS[adapter]["module"])))
    scope = dict(tier="research", targets=targets, editions=sorted(keys), combinations=sorted(groups),
                 imported_editions=imported, articles=article_ids, proofs=sorted(proofs), findings=findings,
                 related=handoff["related"], replays=replays, input_sha256=hashes(inputs))
    scope["fingerprint"] = sha256(json.dumps(scope, sort_keys=True).encode()).hexdigest()
    return scope


def hashes(paths):
    return {p: sha256((ROOT / p).read_bytes()).hexdigest() for p in sorted(paths)}


def verify(scope, folder, log):
    log["runs"] = {}
    for path in scope["input_sha256"]:
        if path.endswith(".lean"):
            require(not re.search(r"\b(sorry|admit|axiom|native_decide)\b", trace.text(path)), path)
    agreements.invoke([sys.executable, "-B", "-X", "utf8", "research/studies/check.py", "--sources-only"],
                      folder=folder, name="sources", log=log["runs"])
    audited = set()
    if scope["editions"]:
        selection = scope["editions"], scope["combinations"]
        log["agreements"] = agreements.audit(folder, selection=selection)
        audited.update(log["agreements"]["axioms"])
    if scope["articles"]:
        log["articles"] = articles.check(scope["articles"], folder / "articles")
        audited.update(log["articles"]["proofs"])
    missing = set(scope["proofs"]) - audited
    require(audited and not missing, "Missing audits: " + str(sorted(missing)))
    for script, *args in scope["replays"]:
        agreements.invoke([sys.executable, "-B", "-X", "utf8", "research/articles/" + script, *args],
                          folder=folder, name=script.replace("/", "-"), log=log["runs"])
    require(hashes(scope["input_sha256"]) == scope["input_sha256"], "Research inputs changed during verification")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("targets", nargs="+")
    parser.add_argument("--plan", action="store_true")
    parser.add_argument("--base")
    parser.add_argument("--require-no-private-cache", action="store_true")
    args = parser.parse_args()
    cache = any((ROOT / ".cache" / name).exists() for name in ("sources", "versions", "disputes"))
    if args.require_no_private_cache and cache:
        parser.error("private source cache present")
    if args.plan:
        scope = plan(args.targets)
        scope.pop("input_sha256")
        scope["proof_count"] = len(scope["proofs"])
        print(json.dumps(scope, indent=2))
        return
    start = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / start.strftime("research-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    log = dict(started_at=start.isoformat(), cwd=".", argv=sys.argv, python=sys.version, base=args.base,
               source_cache_present=cache, require_no_private_cache=args.require_no_private_cache,
               lean_toolchain=trace.text("lean-toolchain").strip(),
               tier="research", status="failed", exit_code=1, full_source=False)
    try:
        scope = plan(args.targets)
        log.update(scope)
        print("Research:", len(scope["editions"]), "agreements,", len(scope["proofs"]), "proofs", flush=True)
        verify(scope, folder, log)
        log.update(status="passed", exit_code=0)
    except Exception:
        log["error"] = traceback.format_exc()
        raise
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_text(json.dumps(log, indent=2) + "\n", encoding="utf8")
        print(folder.relative_to(ROOT), log["status"])


if __name__ == "__main__":
    main()
