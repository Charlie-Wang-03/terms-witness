"""Search the compiled agreements without source names or hand-selected pairs."""
from collections import Counter
from datetime import datetime, timezone
import json
from pathlib import Path
import sys

from . import (agreements, analyzers, certify, constraints, derive_proof, derive_replay,
               discovery_replay, inventory, projection, relate, studies)
from .corpus import ROOT, digest
from .studies import require

DOMAIN = "Lean4Terms.Domains.Terms.Derivation"


def questions(out):
    rows, source = out["rules"], out["source"]
    lines = ["# 从协议规则推导出的条件边界", "",
             "研究草稿。假定主体、事项及对象可以对应，未决的特别条款和外部授权仍需核实。"
             "同一条款可能产生多个解释、事件或后果。以下序号仅用于本次复算。", ""]
    for n, q in enumerate(out["candidates"]):
        positions = []
        for i in q["ids"]:
            ref = source["refs"][i]
            version = source["editions"][ref["edition"]]["version"]
            positions.append(f'{version} {ref["locator"]} {rows[i]["action"]}')
        lines.extend([f'## {n}　' + "、".join(dict.fromkeys(rows[i]["action"] for i in q["ids"])),
                      "", " → ".join(positions), ""])
        family = q["family"]
        if family == "residual":
            lines.append(f'加入「{q["atom"]}」后，第一条依据退出，第二条仍适用。')
        if family == "propagation":
            cuts = " 或 ".join("＋".join(c) for c in q["cuts"])
            lines.append(f'在「{q["event"]}」可对应的解释下，解除限制的最小组合为 {cuts}。'
                         f'经「{q["bridge"]}」仍可触发末项。已检验 {len(q["lattice"])} 种例外组合。')
        if family == "money":
            for case in q["cases"]:
                signs = "、".join({-1: "小于", 0: "等于", 1: "大于"}[v] for v in case["allowed"])
                goals = [rows[q["ids"][q["roles"].index(k)]]["action"] for k in case["goals"]]
                lines.append("＋".join(goals) + "要求抵扣前余额" + signs + "账单" +
                             ("且未出账用量为零。" if case["unposted_zero"] else "。"))
        if family == "time":
            unit = "距届满整小时数" if q["unit"] == "hours_remaining" else "终止后相对日"
            lines.append(f'{unit}须落在 [{q["lower"]}, {q["upper"] or "∞"}) 内，且满足外部给定窗口。')
        if family == "grant":
            lines.append(f'假设同一素材随作品转授且用途相符，各级最小剩余转授深度为 {q["required"]}。'
                         f'上游按 {q["depth"]} 级计算。文件不全时，单条路径失败保留未知。')
        for k, label in (("on", "假设成立"), ("off", "假设不成立")):
            if q["support"][k]:
                lines.extend(["", label + "的条件有 " + "、".join(q["support"][k]) + "。"])
        lines.extend(["", "证明 " + "、".join(out["proofs"][str(n)]), ""])
    return "\n".join(lines)


def controls(data, found):
    """Perturb anonymous dependencies *after* discovery. No contract text is edited."""
    trials = []

    def test(q, change, edit, prediction):
        ids = q["ids"]
        subset = [data["rows"][i] for i in ids]
        altered = edit(subset.copy())
        result = relate.search(altered, data["events"])
        derive_replay.replay(altered, result, data["events"])
        chosen = [r for r in result["candidates"] if r["family"] == q["family"]]
        require(prediction(chosen), "Failed control " + change)
        trials.append(dict(origin="hypothetical", ids=ids, change=change, rows=altered,
                           family=q["family"], candidates=chosen))

    for group in ("propagation", "money", "time", "grant"):
        pool = [q for q in found["candidates"] if q["family"] == group]
        if not pool:
            continue
        q = max(pool, key=lambda q: len(q["ids"]))
        if group == "propagation":
            test(q, "remove_classifier", lambda rs: rs[:-2]+rs[-1:], lambda xs: not xs)
            test(q, "withhold_equivalence",
                 lambda rs: [*rs[:-2], dict(rs[-2], action="unrelated"), rs[-1]], lambda xs: not xs)
        if group == "money":
            test(q, "separate_invoice",
                 lambda rs: [dict(r, space=-1) if r["tags"]["money"] == "invoice" else r
                             for r in rs], lambda xs: not xs)
            if "pending" in q["roles"]:
                test(q, "remove_pending_test",
                     lambda rs: [r for r in rs if r["tags"]["money"] != "pending"],
                     lambda xs: xs and all(not x["indistinguishable"] for x in xs))
        if group == "time":
            def shift(rs):
                for i, r in enumerate(rs):
                    obj, kind, n = r["tags"]["time"]
                    if kind in ("floor", "lastHours"):
                        rs[i] = dict(r, tags=dict(time=[obj, kind, n + 7]))
                return rs

            test(q, "shift_boundary", shift, lambda xs: any(
                x["lower"] == q["lower"] + 7 or
                (q["upper"] is not None and x["upper"] == q["upper"] + 7) for x in xs))
        if group == "grant":
            test(q, "remove_limit", lambda rs: rs[:-1], lambda xs: not xs)
            test(q, "different_component", lambda rs: [rs[0], dict(rs[1], object="other"), *rs[2:]],
                 lambda xs: not xs)
    return trials


def audit(folder, docs):
    folder.mkdir(parents=True, exist_ok=True)
    rules, _, meta = projection.project(docs)
    discovery_replay.check_sources(docs, rules, meta)
    rows = list(relate.inputs(rules, meta["editions"]))
    data, labels = relate.blind(rows)
    payload = analyzers.encode(data).encode()
    (folder / "search-input.json").write_bytes(payload)
    found = relate.search(**json.loads(payload))
    out = relate.restore(found, labels)
    derive_replay.replay(rows, out, relate.EVENT)
    src, names, claims = derive_proof.render(out, meta)
    require(len(claims) == len(out["candidates"]) and
            names == {n for ns in claims.values() for n in ns}, "Missing proof mapping")
    (folder / "derivation.lean").write_bytes(src.encode())
    log = {}
    agreements.invoke(["lake", "build", DOMAIN], folder=folder, name="domain", log=log)
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], src, folder, "derivation", log)
    deps = analyzers.audit(raw, names)
    paths = [Path(m.__file__) for m in (projection, relate, constraints, derive_proof, derive_replay,
                                       discovery_replay, certify, analyzers)]
    paths += [Path(__file__), *(studies.module_path(m) for m in studies.sources(DOMAIN))]
    engine = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in paths}
    ids = {i for q in out["candidates"] for i in q["ids"]}
    positions = {(rows[i]["edition"], meta["refs"][i]["start"]) for i in ids}
    metrics = dict(families=dict(Counter(q["family"] for q in out["candidates"])),
                   proofs=len(names), used=len(ids), positions=len(positions),
                   direct=sum(r["way"] == "direct" for r in rows),
                   excluded=dict(Counter(q["reason"] for q in out["excluded"])))
    out.update(origin="automatic", review="draft", engine=engine, source=meta, rules=rows,
               events=relate.EVENT, input=digest(payload), proofs=claims, axioms=deps, metrics=metrics)
    result = (analyzers.encode(out) + "\n").encode()
    (folder / "results.json").write_bytes(result)
    (folder / "questions.md").write_bytes(questions(out).encode())
    trials = controls(data, found)
    record = analyzers.encode(trials).encode()
    (folder / "controls.json").write_bytes(record)
    return dict(input=digest(payload), engine=engine, results_sha256=digest(result),
                controls_sha256=digest(record), controls=len(trials),
                certificate_sha256=digest(src.encode()), rules=len(rows),
                omitted=sum(s["size"] for s in meta["pending"]), metrics=metrics, runs=log)


def run(replay=None):
    now = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / ("derive-" + now.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(argv=sys.argv, python=sys.version, cwd=".", started_at=now.isoformat(), exit_code=1)
    try:
        imports = log["imports"] = {}
        modules = [agreements.namespace(k) + ".Agreement" for k in agreements.REGISTRY]
        agreements.structure()
        agreements.invoke(["lake", "build", *modules], folder=folder, name="editions", log=imports)
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"], folder=folder,
                                        name="version", log=imports).strip()
        records = inventory.load_all()
        docs = [agreements.extract(k, records[k], folder, imports) for k in agreements.REGISTRY]
        log["result"] = result = audit(folder, docs)
        if replay:
            analyzers.check_replay(Path(replay), studies.load(folder / "results.json"))
        log["exit_code"] = 0
        return dict(folder=folder.relative_to(ROOT).as_posix(), review="draft",
                    replayed=bool(replay), rules=result["rules"], pending=result["omitted"],
                    results=result["results_sha256"], controls=result["controls"], **result["metrics"])
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_bytes(json.dumps(log, indent=2).encode())
