"""Standalone import, candidate search, independent replay, then post-search controls."""
from collections import Counter
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import sys

from . import agreements, analyzers, certify, discovery, discovery_replay, inventory, projection, studies
from .corpus import ROOT, digest
from .studies import module_path, require

FOLLOWUP = "Lean4Terms.Analysis.ByteDance.CounterNotice"
LINKS = {
    "boundary": ["first", "second"], "minimal":["burden", "second"],
    "conservative":["burden", "second"], "lost":["burden", "second"],
    "noClassifier":["second", "visible"], "withDissent":["second", "documents"],
    "witness":["first", "second"],
}


def structure():
    path = module_path(FOLLOWUP)
    names = re.findall(r"^theorem (\w+)", path.read_text(encoding="utf-8"), re.M)
    require(names == list(LINKS), "Unexpected follow-up declarations")
    return {path.relative_to(ROOT).as_posix()}


def controls(rules, meta):
    """Only after discovery, remove one exception on a grounded opposite pair.
    A control lineage has no real-world version or date."""
    for i, a in enumerate(rules):
        if a["force"] != "ban" or not a["excluded"]:
            continue
        for j, b in enumerate(rules):
            if (a["edition"] != b["edition"] or b["force"] not in discovery.POSITIVE or
                    discovery.key(a) != discovery.key(b)):
                continue
            for atom in a["excluded"]:
                old = [dict(r, edition=0) for r in (a, b)]
                new = [dict(r, edition=1) for r in old]
                new[0]["excluded"] = [x for x in a["excluded"] if x != atom]
                frames = [dict(lineage=0, effective=d) for d in (1, 2)]
                refs = [meta["refs"][k] for k in (i, j)]
                shadow = dict(editions=meta["editions"],
                              refs=[*refs, dict(refs[0], omit=atom), refs[1]])
                yield old+new, shadow, discovery.analyze(old+new, frames)


def certify_run(rules, meta, out, folder, name, log):
    discovery_replay.replay(rules, out)
    src, names = certify.render(meta, out)
    (folder/(name+".lean")).write_bytes(src.encode())
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], src, folder, name, log)
    out["axioms"] = analyzers.audit(raw, names)
    require(all(t.get("proof") in names for t in out["tables"] if "active" in t),
            "Unverified gate")


def followup(folder, log):
    structure()
    source = f"import Lean\nimport {FOLLOWUP}\n" + agreements.REACH
    names = {FOLLOWUP+"."+k:{FOLLOWUP+"."+d for d in links} for k, links in LINKS.items()}
    for name in names:
        source += f"#print axioms {name}\nrun_cmd logInfo (traceClaim (← getEnv) `{name} true).compress\n"
    stdout = agreements.invoke(["lake", "env", "lean", "--stdin"], source, folder, "followup", log)
    reach = studies.unique(json.loads(line) for line in stdout.splitlines() if line.startswith("["))
    for name, required in names.items():
        require(required <= set(reach[name]), "Missing dependency " + name)
    basis = {agreements.namespace("B")+".art5_4", agreements.namespace("D")+".art6_2"}
    require(basis <= set(reach[FOLLOWUP+".boundary"]), "Counter-notice mapping")
    return dict(origin="post_search_model", sources=sorted(basis),
                axioms=analyzers.audit(stdout, set(names)))


def summarize(out):
    counts = Counter()
    for q in out["tasks"]:
        label = q["family"]
        if "certificate" in q:
            status = q["certificate"]["results"][0]["status"]
        else:
            status = q.get("status", "sensitive" if q.get("pivots") else "constant")
        if label == "contrast":
            status = "guards_" + status
        counts[("control/" if q.get("controlOnly") else "")+label+"/"+status] += 1
    return dict(queries=dict(sorted(counts.items())), proofs=len(out["axioms"]),
                slices=len(out["tables"]), pivots=sum(len(q.get("pivots", [])) for q in out["tasks"]),
                skipped=dict(Counter(x["reason"] for x in out["excluded"])))


def questions(out):
    """Generate a short reading order from machine-selected pairs and exclusions."""
    lines = ["# 自动提出的待证问题", "",
             "仅在给出的事实、同一对象与共同期间假设内比较。未确认的外部优先条款仍需核实。", ""]
    meta = out["source"]

    def cite(i):
        x = meta["refs"][i]
        version = meta["editions"][x["edition"]]["version"]
        return f'{version} §{x["locator"]}'

    for j, q in enumerate(out["tasks"]):
        t = out["tables"][q["table"]]
        ids = t["ids"]
        a = out["rules"][ids[0]]
        family = q["family"]
        if family == "contrast" and q["common"]:
            b = out["rules"][ids[1]]
            title = f'同一触发条件下，{a["action"]}为何分别记为 {a["force"]} 与 {b["force"]}？'
        elif family == "conflict":
            title = f'{a["action"]}的正反规则能否同时触发？'
        elif family == "reading":
            title = f'{a["action"]}在两种解释下的适用域相同吗？'
        elif family == "delegation" and not q["basis"] and q["authority"] == "unverified":
            title = f'{a["action"]}适用时，上游权利承诺也一定触发吗？'
        else:
            continue
        mask = next((q[k] for k in ("witness", "lostWitness", "gainedWitness")
                     if q.get(k) is not None), None)
        state = [] if mask is None else [("" if mask >> i & 1 else "¬") + atom
                                           for i, atom in enumerate(t["atoms"])]
        lines.extend([f"## {title}", "", "、".join(dict.fromkeys(cite(i) for i in ids)), "",
                      f'查询 {j} · {family} · 条件表 {q["table"]} · {t["proof"]}。'])
        if state:
            lines.append("一组模型输入为 " + "、".join(state) + "。")
        if family == "reading":
            lines.append(f'按 {" → ".join(q["views"])} 比较，减少 {len(q["lost"])} 种，'
                         f'增加 {len(q["gained"])} 种。')
        elif family == "conflict":
            lines.append(f'共同赋值有 {len(q["overlap"])} 种。')
        elif family == "delegation":
            lines.append("存在承诺未触发的赋值，实际权源仍待核实。")
        elif family == "contrast":
            lines.append("这是不同合同的对照，不能合并为同一方的两项规范。")
        lines.append("")
    return "\n".join(lines)


def audit(folder, docs):
    log = {}
    rules, profiles, meta = projection.project(docs)
    discovery_replay.check_sources(docs, rules, meta)
    frozen = digest(analyzers.encode([rules, profiles]).encode())
    engine = {p.name: digest(p.read_bytes()) for p in (
        Path(__file__), Path(projection.__file__), Path(discovery.__file__),
        Path(discovery_replay.__file__), Path(certify.__file__), Path(__file__).with_name("finite.py"),
        module_path("Lean4Terms.Domains.Terms.Probe"), module_path("Lean4Terms.Analysis.Finite"))}
    (folder/"search-input.json").write_bytes(analyzers.encode([rules, profiles]).encode())
    out = discovery.analyze(rules, profiles)
    out.update(origin="automatic", engine=engine, rules=rules, source=meta, profiles=profiles, input=frozen,
               limits=dict(facts=discovery.LIMIT, time="one event, receipt and response in order",
                           assignment="one personal actor per role, one transaction per slice",
                           scope="same item, purpose, channel and tick conditional, no outside override",
                           amount=None, review="draft", timeout=None))
    agreements.invoke(["lake", "build", "Lean4Terms.Domains.Terms.Probe",
                       "Lean4Terms.Analysis.Finite", FOLLOWUP], folder=folder, name="probe-build", log=log)
    certify_run(rules, meta, out, folder, "discovery", log)
    payload = (analyzers.encode(out)+"\n").encode()
    (folder/"results.json").write_bytes(payload)
    (folder/"questions.md").write_bytes(questions(out).encode())
    trials = []
    for n, (rs, shadow, result) in enumerate(controls(rules, meta)):
        certify_run(rs, shadow, result, folder, f"mutation-{n}", log)
        trials.append(dict(origin="hypothetical", source=shadow, rules=rs, result=result))
    (folder/"controls.json").write_bytes(analyzers.encode(trials).encode())
    return dict(input=frozen, engine=engine, results_sha256=digest(payload), rules=len(rules),
                omitted=sum(s["size"] for s in meta["pending"]), automatic=summarize(out),
                mutations=[summarize(x["result"]) for x in trials], followup=followup(folder, log),
                runs=log)


def run(replay=None):
    now = datetime.now(timezone.utc)
    folder = ROOT/"artifacts/runs"/("discover-"+now.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(argv=sys.argv, python=sys.version, cwd=".", started_at=now.isoformat(), exit_code=1)
    try:
        modules = [agreements.namespace(k)+".Agreement" for k in agreements.REGISTRY]
        imports = log["imports"] = {}
        agreements.structure()
        agreements.invoke(["lake", "build", *modules], folder=folder, name="editions", log=imports)
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"], folder=folder,
                                        name="version", log=imports).strip()
        records = inventory.load_all()
        docs = [agreements.extract(k, records[k], folder, imports) for k in agreements.REGISTRY]
        log["result"] = result = audit(folder, docs)
        if replay:
            analyzers.check_replay(Path(replay), studies.load(folder/"results.json"))
        log["exit_code"] = 0
        return dict(folder=folder.relative_to(ROOT).as_posix(), review="draft", replayed=bool(replay),
                    rules=result["rules"], pending=result["omitted"], **result["automatic"])
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder/"execution.json").write_bytes(json.dumps(log, indent=2).encode())
