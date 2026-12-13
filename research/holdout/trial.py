"""Offline holdout. Compile every input before starting either frozen engine."""
import argparse
from datetime import datetime, timezone
import json
import sys

import model
from lean4terms import (agreements, analyzers, benchmark, certify, derive_proof, derive_replay,
                        discovery, discovery_replay, projection, relate, studies)
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require


def now():
    return datetime.now(timezone.utc)


def save(path, obj):
    content = (analyzers.encode(obj) + "\n").encode()
    path.write_bytes(content)
    return digest(content)


def prepare(name, doc):
    # Supply the existing adapter with just the new edition identifier. No other
    # document, answer or selection is passed to either search.
    require(name not in studies.CATALOG, "Edition is not held out")
    studies.CATALOG[name] = {"version_id": doc["version"]}
    try:
        rs, profiles, meta = projection.project([doc])
    finally:
        del studies.CATALOG[name]
    discovery_replay.check_sources([doc], rs, meta)
    require(len(rs) == sum(len(c["rules"]) for c in doc["clauses"]), "Unexpected filtering")
    rows = list(relate.inputs(rs, meta["editions"]))
    primary, labels = relate.blind(rows)
    # The finite engine also uses one-action hints. Preserve their equivalences.
    terms = set(labels.values())
    for r in rs:
        for field in ("emits", "implies"):
            terms.update(x for pair in r[field] for x in pair if isinstance(x, str))
        terms.update(x for hints in r["facets"].values() for x in hints)
    ids = {x: f"W{i:05}" for i, x in enumerate(sorted(terms))}
    aux = []
    for r in rs:
        aux.append({**r, "action": ids[r["action"]],
                    **{k: [ids[v] for v in r[k]] for k in model.FIELDS},
                    "facets": {k: [ids[v] for v in vs] for k, vs in r["facets"].items()},
                    "emits": [(ids[x], b) for x, b in r["emits"]],
                    "implies": [(ids[x], ids[y]) for x, y in r["implies"]]})
    return (dict(primary=primary, finite=aux, profiles=[dict(lineage=0, effective=None)]),
            dict(source=meta, rules=rs, labels=labels, finite_labels={v: k for k, v in ids.items()}))


def search(packet):
    # No evidence and no decoding table in this function.
    return dict(primary=relate.search(**packet["primary"]),
                finite=discovery.analyze(packet["finite"], packet["profiles"]))


def inline(src, doc, root):
    # Keep the generated declarations intact. Lean resolves the repository root before
    # temporary modules with the same top namespace, so supply the model text in place.
    m = doc["module"]
    marker = "import " + m + "\n"
    require(src.count(marker) == 1, "Mismatched proof module")
    body = (root / (m.replace(".", "/")+".lean")).read_text(encoding="utf-8")
    return src.replace(marker, body)


def audit(root, log, key, inputs, decoded, result, doc, slots):
    main, finite = result["primary"], result["finite"]
    derive_replay.replay(inputs["primary"]["rows"], main, inputs["primary"]["events"])
    discovery_replay.replay(inputs["finite"], finite)
    proofs = {}
    source = decoded["source"]
    for family, out, names in (("primary", main, decoded["labels"]),
                               ("finite", finite, decoded["finite_labels"])):
        if family == "primary" and not out["candidates"]:
            proofs[family] = dict(status="no_candidates", claims={}, axioms={})
            continue
        bindings = {token: slots[s] for token, s in names.items() if s in slots}
        encoded = relate.restore(out, bindings)
        if family == "primary":
            src, expected, claims = derive_proof.render(encoded, source)
            require(len(claims) == len(out["candidates"]) and
                    {n for ns in claims.values() for n in ns} == expected, "Proof mapping")
        else:
            src, expected = certify.render(source, encoded)
            benchmark.bind_batches(encoded, src, expected)
            claims = {str(i): [encoded["tables"][q["table"]]["proof"]] +
                      ([q["finiteProof"]] if "sample" in q else [])
                      for i, q in enumerate(encoded["tasks"])}
            require(all(set(v) <= expected for v in claims.values()), "Unbound certificate")
        src = inline(src, doc, root)
        label = key+"-"+family
        (root/(label+".lean")).write_bytes(src.encode())
        raw = agreements.invoke(["lake", "env", "lean", "--stdin"], src, root, label, log["runs"])
        proofs[family] = dict(status="verified", claims=claims, axioms=analyzers.audit(raw, expected))
    return proofs


def execute(inputs, root, log):
    # Persist *all* first-pass outputs before adjudication or certificate generation.
    hashes = log["hashes"] = {}
    for key, (name, doc, _) in inputs.items():
        packet, mapping = prepare(name, doc)
        h = hashes[key] = {}
        for kind, payload in (("input", packet), ("mapping", mapping)):
            h[kind] = save(root/(key+"-"+kind+".json"), payload)
    for key in inputs:
        packet = studies.load(root/(key+"-input.json"))
        hashes[key]["result"] = save(root/(key+"-result.json"), search(packet))
    for key, (_, doc, slots) in inputs.items():
        def read(kind):
            return studies.load(root/(key+"-"+kind+".json"))
        proof = audit(root, log, key, read("input"), read("mapping"), read("result"), doc, slots)
        hashes[key]["proof"] = save(root/(key+"-proof.json"), proof)
        print(key, "replayed")
    for key, h in hashes.items():
        for kind, sha in h.items():
            require(digest((root/(key+"-"+kind+".json")).read_bytes()) == sha, "Trial drift")
    baseline = model.HOME/"first.json"
    if baseline.exists():
        require(hashes == studies.load(baseline)["hashes"], "First pass differs")


def run():
    parser = argparse.ArgumentParser()
    parser.add_argument("--full-source", action="store_true")
    parser.add_argument("--inputs-only", action="store_true")
    args = parser.parse_args()
    start = now()
    root = ROOT / "artifacts/runs" / ("blind-" + start.strftime("%Y%m%dT%H%M%S%fZ"))
    root.mkdir(parents=True)
    print(root.relative_to(ROOT))
    log = dict(started_at=start.isoformat(), cwd=str(ROOT), argv=sys.argv, python=sys.version,
               full_source=args.full_source, inputs_only=args.inputs_only, exit_code=1, runs={})
    try:
        log["base"] = model.freeze()
        log["inputs"] = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes())
                         for p in sorted(model.HOME.rglob("*")) if p.suffix in (".py", ".json", ".rules")}
        build = ["lake", "build", "Lean4Terms.Domains.Terms.Derivation",
                 "Lean4Terms.Domains.Terms.Probe", "Lean4Terms.Analysis.Finite"]
        agreements.invoke(build, folder=root, name="build", log=log["runs"])
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"],
                                        folder=root, name="lean", log=log["runs"]).strip()
        inputs = {}
        for name, data in model.SOURCES.items():
            key = data["cache"]
            doc, slots = model.compile_one(name, data, root, log["runs"], args.full_source)
            save(root/(key+"-compiled.json"), doc)
            inputs[key] = (name, doc, slots)
            print(key, "roundtrip OK")
        if not args.inputs_only:
            execute(inputs, root, log)
        model.freeze()
        log["exit_code"] = 0
    finally:
        log["finished_at"] = now().isoformat()
        save(root/"execution.json", log)


if __name__ == "__main__":
    run()
