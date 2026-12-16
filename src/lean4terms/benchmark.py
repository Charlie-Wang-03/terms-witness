"""Repeat the original sample or transfer the same search to another fixed sample."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import sys

from . import agreements, analyzers, inventory, probes, studies
from . import certify, discovery, discovery_replay, finite, projection
from .corpus import ROOT, digest
from .studies import require

BASE = inventory.HOME / "discovery-baseline.json"
TRANSFER = inventory.HOME / "discovery-transfer.json"


def select(cohort):
    baseline = studies.load(BASE)
    sample = baseline if cohort == "baseline" else studies.load(TRANSFER)
    require(cohort in ("baseline", "transfer") and sample["versions"], "Empty or unknown cohort")
    if cohort == "transfer":
        require(not set(sample["versions"]).intersection(baseline["versions"]), "Overlapping cohorts")
    keys = [next((k for k in agreements.REGISTRY if studies.SOURCES[k] == v), None)
            for v in sample["versions"]]
    require(None not in keys and len(keys) == len(set(keys)), "Missing or duplicate benchmark edition")
    return keys, sample, baseline


def verify(result, sample, baseline):
    require(result["engine"] == baseline["engine"], "Benchmark engine drift")
    require(result["input"] == sample["input"], "Projected facts or rules changed")
    if "certificate" in sample:
        require(result["certificate_sha256"] == sample["certificate"], "Lean certificate drift")
    require(result["results_sha256"] == sample["results"], "Discovery result drift")


def bind_batches(out, src, names):
    """Read actual verification terms. A skipped batch boundary defers earlier checks."""
    bindings = {}
    for name, body in re.findall(r"^theorem (GuardBatch\d+) : (.+)$", src, re.M):
        require(name in names, "Unregistered batch")
        for n in map(int, re.findall(r"\bverify slice(\d+) ", body)):
            require(n not in bindings, "Duplicate verification")
            bindings[n] = name
    require(bindings.keys() == {i for i, t in enumerate(out["tables"]) if "active" in t},
            "Incomplete verification coverage")
    changed = {}
    for i, actual in bindings.items():
        table = out["tables"][i]
        if actual != table["proof"]:
            changed[i] = [table["proof"], actual]
            table["proof"] = actual
    return changed


def prepare(docs, engine):
    rules, profiles, meta = projection.project(docs)
    discovery_replay.check_sources(docs, rules, meta)
    payload = analyzers.encode([rules, profiles]).encode()
    out = discovery.analyze(rules, profiles)
    discovery_replay.replay(rules, out)
    src, names = certify.render(meta, out)
    fixed = bind_batches(out, src, names)
    out.update(origin="automatic", engine=engine, rules=rules, source=meta, profiles=profiles,
               input=digest(payload), binding_changes=fixed, review="draft")
    return payload, out, src, names


def leads(docs, out):
    """After certification only, distinguish new source positions from earlier selections."""
    previous = {(e, c["start"]) for e, doc in enumerate(docs) for c in doc["clauses"] if c["selections"]}
    rows = []
    for n, q in enumerate(out["tasks"]):
        family = q["family"]
        if family in ("contrast", "conflict"):
            if not q.get("common", q.get("overlap")):
                continue
        elif family != "observation" or not q["pivots"]:
            continue
        t = out["tables"][q["table"]]
        refs = [out["source"]["refs"][i] for i in t["ids"]]
        unique = {(r["edition"], r["start"]): r["locator"] for r in refs}
        if len(unique) < 2:
            continue
        actions = sorted({out["rules"][i]["action"] for i in t["ids"]})
        rows.append(dict(query=n, family=family, actions=actions, proof=t["proof"],
                         positions=[dict(version=docs[e]["version"], locator=loc, start=start,
                                         selected=(e, start) in previous)
                                    for (e, start), loc in unique.items()],
                         pivots=[p["hidden"] for p in q.get("pivots", [])]))
    return rows


def certificate_parts(src, workers):
    """Cut only after an actual guard audit, never at a nominal table number."""
    if workers == 1:
        return [src]
    first = re.search(r"^def slice\d+ :", src, re.M)
    ends = [m.end() for m in re.finditer(r"^#print axioms GuardBatch\d+\n", src, re.M)]
    if not first or not ends or ends[-1] != len(src):
        return [src]
    start = first.start()
    header = src[:start]
    # Later batches have many more sample theorems. Balance by source length.
    target = max(1, (len(src) - start) // (4 * workers))
    parts = []
    for end in ends:
        if end - start >= target or end == len(src):
            parts.append(header + src[start:end])
            start = end
    require(header + "".join(p[len(header):] for p in parts) == src, "Certificate partition drift")
    return parts


def check_certificate(src, names, folder, log, workers):
    parts = certificate_parts(src, workers)
    cmd = ["lake", "env", "lean", "--stdin"]
    if len(parts) == 1:
        return analyzers.audit(agreements.invoke(cmd, src, folder, "discovery", log), names)

    def check(i):
        part = parts[i]
        key = f"discovery-{i}"
        record = {}
        raw = agreements.invoke([*cmd, "-j1"], part, folder, key, record)
        expected = set(re.findall(r"^#print axioms (\w+)$", part, re.M))
        analyzers.audit(raw, expected)
        return raw, record

    # Long kernel reductions can take several GiB each. Line lengths are
    # scheduling hints only. All parts go through exactly the same checks.
    lengths = [max(map(len, part.splitlines())) for part in parts]
    dense = [i for i, size in enumerate(lengths) if 7000 <= size < 24000]
    dense.sort(key=lengths.__getitem__, reverse=True)
    groups = [dense[::2], dense[1::2]] + [[i] for i, size in enumerate(lengths) if size < 7000]

    def check_group(indices):
        return {i: check(i) for i in indices}

    # Run the largest parts alone, before starting any other Lean processes.
    done = {i: check(i) for i, size in enumerate(lengths) if size >= 24000}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for records in pool.map(check_group, groups):
            done.update(records)
    results = [done[i] for i in range(len(parts))]
    for _, record in results:
        log.update(record)
    combined = "".join(raw for raw, _ in results)
    (folder / "discovery.log").write_bytes(combined.encode())
    return analyzers.audit(combined, names)


def transfer(folder, docs, baseline, *, current=False, workers=1):
    # Keep the search implementation and its emitted Lean source byte-for-byte frozen.
    paths = [Path(m.__file__) for m in (probes, projection, discovery, discovery_replay, certify, finite)]
    paths.extend(studies.module_path("Lean4Terms." + m) for m in ("Domains.Terms.Probe", "Analysis.Finite"))
    engine = {p.name: digest(p.read_bytes()) for p in paths}
    require(engine == baseline["engine"], "Benchmark engine drift")
    payload, out, src, names = prepare(docs, engine)
    (folder / "search-input.json").write_bytes(payload)
    (folder / "discovery.lean").write_bytes(src.encode())
    log = {}
    args = ["lake", "build", "Lean4Terms.Domains.Terms.Probe", "Lean4Terms.Analysis.Finite"]
    agreements.invoke(args, folder=folder, name="probe-build", log=log)
    out["axioms"] = check_certificate(src, names, folder, log, workers if current else 1)
    extra = {}
    if current:
        # Keep the live post-search controls separate from the fixed transfer cohort.
        out["limits"] = dict(facts=discovery.LIMIT, time="one event, receipt and response in order",
                             assignment="one personal actor per role, one transaction per slice",
                             scope="same item, purpose, channel and tick conditional, no outside override",
                             amount=None, review="draft", timeout=None)
        trials = []
        for n, (rules, meta, control) in enumerate(probes.controls(out["rules"], out["source"])):
            probes.certify_run(rules, meta, control, folder, f"mutation-{n}", log)
            trials.append(dict(origin="hypothetical", source=meta, rules=rules, result=control))
        (folder / "controls.json").write_bytes(analyzers.encode(trials).encode())
        agreements.invoke(["lake", "build", probes.FOLLOWUP], folder=folder, name="followup-build", log=log)
        extra.update(mutations=[probes.summarize(x["result"]) for x in trials],
                     followup=probes.followup(folder, log))
    result = (analyzers.encode(out) + "\n").encode()
    (folder / "results.json").write_bytes(result)
    (folder / "questions.md").write_bytes(probes.questions(out).encode())
    candidates = leads(docs, out)
    (folder / "leads.json").write_bytes(analyzers.encode(candidates).encode())
    return dict(input=digest(payload), engine=engine, results_sha256=digest(result),
                certificate_sha256=digest(src.encode()), leads=len(candidates),
                binding_changes=len(out["binding_changes"]),
                rules=len(out["rules"]), omitted=sum(s["size"] for s in out["source"]["pending"]),
                automatic=probes.summarize(out), runs=log, **extra)


def run(cohort, replay=None):
    if cohort == "current":
        keys, baseline = list(agreements.REGISTRY), studies.load(BASE)
        sample = {"versions": [studies.SOURCES[key] for key in keys]}
    else:
        keys, sample, baseline = select(cohort)
    now = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / (cohort + "-" + now.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(argv=sys.argv, python=sys.version, cwd=".", started_at=now.isoformat(), exit_code=1,
               cohort=cohort, versions=sample["versions"], benchmark=baseline["commit"],
               baseline_sha256=digest(BASE.read_bytes()))
    try:
        imports = log["imports"] = {}
        modules = [agreements.namespace(k) + ".Agreement" for k in keys]
        agreements.structure()
        agreements.invoke(["lake", "build", *modules], folder=folder, name="editions", log=imports)
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"], folder=folder,
                                        name="version", log=imports).strip()
        records = inventory.load_all()
        docs = [agreements.extract(k, records[k], folder, imports) for k in keys]
        log["result"] = result = (probes.audit(folder, docs) if cohort == "baseline" else
                                  transfer(folder, docs, baseline, current=cohort == "current"))
        if cohort != "current":
            verify(result, sample, baseline)
        if replay:
            analyzers.check_replay(Path(replay), studies.load(folder / "results.json"))
        log["exit_code"] = 0
        return dict(folder=folder.relative_to(ROOT).as_posix(), review="draft", cohort=cohort,
                    replayed=bool(replay), rules=result["rules"], pending=result["omitted"],
                    results=result["results_sha256"], **result["automatic"])
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_bytes(json.dumps(log, indent=2).encode())
