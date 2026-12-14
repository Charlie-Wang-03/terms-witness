"""Offline cross-agreement patch synthesis, counterexamples and kernel audit."""
import argparse
import io
import json
from pathlib import Path
import re
import subprocess
import sys
import tarfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent / "inference"), str(HERE.parents[1] / "src")]
import run
from run import trial
from lean4terms import agreements, analyzers, studies
from lean4terms.corpus import ROOT, digest, extract
from lean4terms.studies import require


def historical_engine(log):
    """Verify the two original seals without treating today's contracts as trial inputs.

    Read Git blobs in memory only. Never extract files or execute code from history.
    The repair proofs below still build against today's actual agreement modules.
    """
    lock = studies.load(run.OLD / "lock.json")
    transfer = studies.load(run.NEW / "engine.json")
    commit = lock["commit"]
    require(re.fullmatch("[0-9a-f]{40}", commit), "Invalid holdout commit")
    require(digest((run.OLD / "protocol.md").read_bytes()) == lock["protocol"]
            and digest((run.NEW / "protocol.md").read_bytes()) == transfer["protocol"],
            "Trial protocol drift")
    paths = [*run.HERE.glob("*.py"), run.HERE / "Evidence.lean", run.HERE / "calibration.json",
             *run.OLD.glob("*.py"), run.OLD / "lock.json", run.OLD / "first.json"]
    engine = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in paths}
    require(engine == transfer["engine"], "Transfer engine drift")
    args = ["git", "--no-replace-objects", "archive", "--format=tar", commit,
            "Lean4Terms.lean", "Lean4Terms", "src/lean4terms", "lakefile.toml", "lean-toolchain", "uv.lock"]
    result = subprocess.run(args, cwd=ROOT, capture_output=True)
    require(result.returncode == 0, "Frozen engine history required at " + commit)
    with tarfile.open(fileobj=io.BytesIO(result.stdout), mode="r:") as archive:
        files = {entry.name: digest(archive.extractfile(entry).read())
                 for entry in archive if entry.isfile()}
    require(files == lock["files"], "Historical engine drift")
    # Keep drift detection for the live replay too. Only registered contract and
    # proof modules may be added. Changes to an existing file need a separate pin.
    current = {p: digest((ROOT / p).read_bytes()) for p in files}
    changed = {p: h for p, h in current.items() if h != files[p]}
    require(changed == studies.load(HERE / "replay.json")["changes"], "Replay input drift")
    roots = list(agreements.COMBINATIONS) + [r["module"] for r in agreements.REGISTRY.values()]
    registered = {studies.module_path(m).relative_to(ROOT).as_posix()
                  for root in roots for m in studies.sources(root)
                  if m.startswith(("Lean4Terms.Corporations.", "Lean4Terms.Analysis."))}
    added = {p.relative_to(ROOT).as_posix() for directory, ext in
             [("src/lean4terms", "*.py"), ("Lean4Terms", "*.lean")]
             for p in (ROOT / directory).rglob(ext)} - files.keys()
    require(added <= registered, "Unregistered engine extension")
    log["baseline"] = dict(commit=commit, command=args, verified=len(files), changed=changed,
                           additions={p: digest((ROOT / p).read_bytes()) for p in sorted(added)})
    return engine


def check_inputs(spec, full):
    paths = {r["alias"]: ROOT / "corpus" / p for p, r in studies.CATALOG.items()}
    bindings = {}
    for key, entry in spec["documents"].items():
        folder = paths[key]
        v = studies.load(folder / "source.json")
        vid = entry["version"]
        outline = studies.load(folder / "outline.json")
        require(vid == studies.SOURCES[key] == v["id"] == outline["version"]
                and v["normalized_sha256"] == outline["text_sha256"], "Edition " + key)
        if full:
            cache = ROOT / ".cache/sources"
            raw = (cache / (vid + ".html")).read_bytes()
            saved = (cache / (vid + ".txt")).read_bytes()
            text = extract(raw)
            require(digest(raw) == v["raw_sha256"] and saved == text.encode()
                    and digest(saved) == v["normalized_sha256"], "Snapshot " + key)
        for ref, sha in entry["spans"].items():
            if "@" in ref:
                row, = [r for r in outline["rows"] if ref == f"{key}@{r[0]}"]
                a, b, expected = row[0], row[1], row[-1]
            else:
                norm = studies.RULES[ref]
                a, b, expected = norm["start"], norm["end"], norm["span_sha256"]
            require(ref.startswith(key) and ref not in bindings and sha == expected
                    and 0 <= a < b <= outline["length"], "Evidence " + ref)
            if full:
                require(sha == digest(text[a:b].encode()), "Source span " + ref)
            bindings[ref] = dict(edition=vid, url=v["official_url"], start=a, end=b, sha256=sha)
    refs = {r for groups in spec["models"].values() for group in groups.values() for r in group}
    require(refs == bindings.keys(), "Unmapped spans")
    return bindings


def bundle(spec, log):
    # Keep the frozen research modules byte-identical on disk. As in reasoning/runner.py,
    # concatenate the research modules in dependency order for a single Lean invocation.
    src = []
    imports = set()
    proofs = {}
    for stem in ["inference/Evidence", "reasoning/Search", "reasoning/Rights",
                 "repair/Engine", "repair/Epic", "repair/Jianying", "repair/Results"]:
        path = HERE.parent / (stem + ".lean")
        text = path.read_text(encoding="utf-8")
        log["inputs"][path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
        imports.update(re.findall(r"^import (Lean\S*)$", text, re.M))
        src.append(text[text.index("\nnamespace "):])
        if not stem.startswith("repair/"):
            continue
        require(not re.search(r"\b(sorry|admit|axiom|native_decide)\b", text), "Proof escape")
        ns = re.search(r"^namespace (\S+)", text, re.M)[1]
        model = path.stem
        groups = {} if model in {"Engine", "Results"} else spec["models"][model]
        for symbol, refs in groups.items():
            require(refs and (symbol == "scope" or re.search(r"^def " + symbol + r" ", text, re.M)),
                    "Unbound symbol " + symbol)
        for name in re.findall(r"^theorem (\w+)", text, re.M):
            proofs[ns + "." + name] = dict(file=path.name, sources=groups)
    for model in spec["models"]:
        for prop in ("binding", "synthesized", "allRepairs", "concrete", "displaced", "clearScan"):
            require(f"Repair.{model}.{prop}" in proofs, "Incomplete model " + model)
    modules = sorted(m for m in imports if m.startswith("Lean4Terms."))
    source = "\n".join([*("import " + m for m in sorted(imports)), *src,
                        *("#print axioms " + p for p in proofs)]) + "\n"
    return modules, source, proofs


def check_results(results, spec):
    require(results.keys() == spec["models"].keys(), "Models")
    for model, r in results.items():
        rows = r["samples"]
        masks = {tuple(c["fields"]) for c in r["candidates"]}
        require(len(r["retained"]) == 1 and len(masks) == len(r["candidates"])
                == 2 ** len(r["retained"][0]), "Enumeration " + model)
        require(any(x["exact"]["targetBefore"] for x in rows)
                and any(x["broad"]["introduced"] for x in rows), "Missing witness " + model)
        for row in rows:
            priority = row["priority"]
            require(not priority["introduced"] and priority["targetAfter"] ==
                    (priority["targetBefore"] and priority["decisionBefore"] == "Scoped.Decision.unknown"),
                    "Priority exception " + model)
            fixed = row["exact"]
            require(not fixed["new"] and not fixed["introduced"]
                    and fixed["changed"] == fixed["targetBefore"], "Repair " + model)
        for c in r["candidates"]:
            idx = c["firstFailure"]
            if idx is None:
                require(c["fields"] in r["retained"] and c["counterexample"] is None,
                        "Missing rejection")
            else:
                witness = c["counterexample"]
                require(not rows[idx]["exact"]["targetBefore"] and c["fields"] not in r["retained"]
                        and witness["changed"] and witness["old"] == rows[idx]["exact"]["old"]
                        and not witness["targetAfter"] and not witness["introduced"],
                        "Invalid rejection")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full-source", action="store_true")
    args = parser.parse_args(argv)
    start = trial.now()
    folder = ROOT / "artifacts/runs" / start.strftime("repair-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    print(folder, flush=True)
    log = dict(start=start.isoformat(), python=sys.version, cwd=str(Path.cwd()), argv=sys.argv,
               full_source=args.full_source, calls={}, inputs={}, exit_code=1)
    try:
        for path in [HERE / "sources.json", HERE / "replay.json", Path(__file__), ROOT / "lean-toolchain"]:
            log["inputs"][path.name] = digest(path.read_bytes())
        log["engine"] = historical_engine(log)
        spec = studies.load(HERE / "sources.json")
        log["bindings"] = check_inputs(spec, args.full_source)
        modules, source, proofs = bundle(spec, log)
        calls = log["calls"]
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"], "", folder,
                                        "version", calls).strip()
        agreements.invoke(["lake", "build", *modules], "", folder, "build", calls)
        (folder / "Proofs.lean").write_bytes(source.encode())
        output = agreements.invoke(["lake", "env", "lean", "--stdin"], source, folder, "proofs", calls)
        deps = analyzers.audit(output, set(proofs))
        for p in proofs:
            proofs[p]["axioms"] = deps[p]
        log["proofs"] = proofs
        line, = [s.removeprefix("RESULT ") for s in output.splitlines() if s.startswith("RESULT ")]
        results = json.loads(line, object_pairs_hook=studies.unique)
        check_results(results, spec)
        log["result_sha256"] = trial.save(folder / "results.json", results)
        require(log["result_sha256"] == studies.load(HERE / "replay.json")["result_sha256"],
                "Repair result differs from the original run")
        print(len(proofs), "theorems,", len(log["bindings"]), "spans")
        for name, r in results.items():
            print(name, len(r["samples"]), "controls,", len(r["candidates"]), "guards,", r["retained"])
        log["exit_code"] = 0
        return results, log
    finally:
        log["end"] = trial.now().isoformat()
        trial.save(folder / "execution.json", log)


if __name__ == "__main__":
    main()
