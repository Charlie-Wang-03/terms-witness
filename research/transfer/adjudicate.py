"""Independent follow-up to the sealed run. No discovery code imports this module."""
from collections import Counter
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "inference"))
import run
from run import model, trial
from lean4terms import agreements, analyzers, certify, relate, studies
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require


def measurements(mapping, result, proof):
    refs = mapping["source"]["refs"]
    baseline = result["baseline"]
    finite = baseline["finite"]
    controls = sum(t["origin"] == "capacity_control" for t in finite["tasks"])
    stats = dict(rules=len(refs), units_with_rules=len({r["locator"] for r in refs}),
                 primary=Counter(x["family"] for x in baseline["primary"]["candidates"]),
                 finite=len(finite["tasks"])-controls, controls=controls,
                 over_budget=[len(t["atoms"]) for t in finite["tables"] if t["status"] == "budget"],
                 baseline_proofs={s: len(p["axioms"]) for s, p in proof["baseline"].items()},
                 typed_proofs=len(proof["axioms"]), readings={})
    decoded = {}
    for name, view in result["views"].items():
        queries = relate.restore(view["queries"], mapping["labels"])
        paths = [q for q in queries if q["kind"] == "path" and q["status"] == "supported"]
        stats["readings"][name] = dict(
            supported=Counter(q["kind"] for q in queries if q["status"] == "supported"),
            inconsistent=Counter(q["kind"] for q in queries if q["status"] == "inconsistent"),
            exclusions=Counter(x[0] for x in view["excluded"]),
            cross=sum(len({refs[i]["locator"] for i in q["ids"]}) > 1 for q in paths),
            distinct_cross=len({tuple(refs[i]["locator"] for i in q["ids"]) for q in paths
                                if len({refs[i]["locator"] for i in q["ids"]}) > 1}),
            aliased=sum(any(q["aliases"]) for q in paths),
            contingent=sum(q["assumed_event"] for q in paths))
        for j, q in enumerate(queries):
            claim = f"Check_{name}_{j}"
            require(proof["claims"][claim]["ids"] == q["ids"], claim)
            decoded[claim] = dict(q, route=[[refs[i]["locator"], mapping["rules"][i]["action"]]
                                            for i in q["ids"]])
    return stats, decoded


def review(folder, dest):
    first = studies.load(HERE / "first.json")
    log = studies.load(folder / "execution.json")
    require(log["engine"] == run.check_seal()["engine"] and log["exit_code"] == 0 and
            log["hashes"] == first["hashes"] and log["inputs"] == first["inputs"], "Unsealed run")
    for path, sha in first["inputs"].items():
        require(digest((ROOT / path).read_bytes()) == sha, path)
    sources = [(run.HERE/"Evidence.lean").read_text(encoding="utf8")]
    book, summary, names, links = {}, {}, set(), {}
    model.HOME = HERE
    for path, doc in studies.load(HERE / "sources.json").items():
        key = doc["cache"]
        for part, sha in first["hashes"][key].items():
            require(digest((folder/f"{key}-{part}.json").read_bytes()) == sha, key + part)
        mapping, result, proof = [run.get(folder, key, p) for p in ("mapping", "result", "proof")]
        summary[key], decoded = measurements(mapping, result, proof)
        trial.save(dest/f"{key}-decoded.json", decoded)
        records = model.units(path, doc, False)
        slots = model.symbols(records)
        ns, module = model.module(path, doc, records, slots)
        require((folder/ns.replace(".", "/")/"Agreement.lean").read_bytes() == module.encode()
                and run.get(folder, key, "slots") == slots, "Inputs differ")
        sources.append(module.removeprefix("import Lean4Terms.Domains.Terms.Agreement\n"))
        book[key] = mapping, slots
    trial.save(dest/"summary.json", summary)
    sources.extend(["open Transfer Lean4Terms.Agreements Lean4Terms.Agreements.Derivation",
                    "set_option maxRecDepth 8000", "set_option maxHeartbeats 10000000"])
    used = []

    def gate(key, index, **assignments):
        m, slots = book[key]
        rule = m["rules"][index]
        ref = m["source"]["refs"][index]
        used.append([key, index, ref["locator"], rule["action"]])
        require(set(assignments) == {x for k in model.FIELDS for x in rule[k]}, rule["action"])

        def facts(sign):
            parts = []
            for term, expr in assignments.items():
                a = certify.atom(slots[term])
                if type(expr) is bool:
                    if expr == sign:
                        parts.append(f"[{a}]")
                else:
                    parts.append(f"(if {expr} = {str(sign).lower()} then [{a}] else [])")
            return "(" + " ++ ".join(parts or ["[]"]) + ")"

        return f"(fires {certify.ref(ref)} (observe {facts(True)} {facts(False)}) = .yes)"

    def prove(name, variables, formula):
        names.add(name)
        links[name] = used.copy()
        used.clear()
        args = f" ({variables} : Bool)" if variables else ""
        cases = "".join(f"cases {x} <;> " for x in variables.split())
        sources.extend([f"theorem {name}{args} : {formula} := by\n  {cases}decide +kernel",
                        "#print axioms " + name])

    # Account recovery is a power. Only its exercise supplies the next fact.
    power = gate("Mta", 50, 违规借售=True)
    end = gate("Mta", 137, 收回账号="exercise", 注销账号=False)
    data = gate("Mta", 143, 终止协议="exercise")
    ip = gate("Mta", 144, 终止协议="exercise")
    prove("RecoveryBranch", "exercise",
          f"{power} ∧ ({end} ↔ exercise = true) ∧ (({data} ∧ {ip}) ↔ exercise = true)")

    stop = gate("Pdd", 12, 修订生效="active", 不接受修订=True)
    end = gate("Pdd", 162, 生效前="(!active)", 停止使用=True, 明示拒绝修订=True)
    prove("SingleRevision", "active", f"({stop} ∨ {end}) ∧ ¬ ({stop} ∧ {end})")
    shared = dict(身份交叉="overlap", 设备支付等近似=False, 其他同类交叉=False)
    link = gate("Pdd", 124, 好友等相关=True, **shared)
    same = gate("Pdd", 125, 认定关联=True, **shared)
    control = gate("Pdd", 126, 关联用户=True)
    prove("FriendAfterRecognition", "overlap",
          f"{link} ∧ {control} ∧ ({same} ↔ overlap = true)")

    common = dict(责任风险="risk", 社群危害=False, 系统风险=False, 技术受限=False, 法律禁止告知=False)
    post = gate("Fbm", 64, 删除内容=True, 违反社群标准=True, 严重或反复违约="serious", **common)
    account = gate("Fbm", 107, 暂停访问=False, 永久禁止访问=False, 停用账户=True, 平台删除账户=False, **common)
    prove("SeparateReviewNotices", "risk serious",
          f"(¬ {post} ∧ {account}) ↔ serious = true ∧ risk = false")

    # A different retention ground can satisfy both gates under the sealed laws.
    # Test it with the actual aligned packet, not a relaxed copy of the exclusions.
    m, slots = book["Fbm"]
    packet = run.get(folder, "Fbm", "input")["views"]["aligned"]

    def atom(token):
        return certify.atom(slots[m["labels"][token]])

    def arcs(kind):
        return certify.values(f"({atom(a)}, {atom(b)})" for k, a, b in packet["laws"] if k == kind)

    def facts(words):
        return certify.values(certify.atom(slots[w]) for w in words)

    seed = facts(["从系统删除", "删除开始", "妨碍证据保存"])
    no = facts(["完全删除", "他人依约使用且未删", "技术无法按期", "妨碍调查", "妨碍安全防卫", "妨碍机关要求"])
    consistent = f"checkWorld {arcs('implies')} {arcs('apart')} {seed} {no} {seed} true = true"
    ended = gate("Fbm", 74, 从系统删除=True)
    survives = gate("Fbm", 86, 删除开始=True, 完全删除=False, 他人依约使用且未删=False,
                    技术无法按期=False, 妨碍调查=False, 妨碍安全防卫=False, 妨碍证据保存=True, 妨碍机关要求=False)
    prove("PreservationAlternative", "", f"{consistent} ∧ {ended} ∧ {survives}")
    ended = gate("Fbm", 74, 从系统删除="deleted")
    survives = gate("Fbm", 86, 删除开始=True, 完全删除="deleted", 他人依约使用且未删=False,
                    技术无法按期=False, 妨碍调查=False, 妨碍安全防卫=False, 妨碍证据保存=True, 妨碍机关要求=False)
    prove("IdenticalDeletionBoundary", "deleted", f"({ended} ∨ {survives}) ∧ ¬ ({ended} ∧ {survives})")

    # Consider an already cancelled first-party order. Vary whether cancellation
    # took the higher-true-price branch. No claim that a pricing error forces cancellation.
    general = gate("Ama", 35)
    pricing = gate("Ama", 70, 自营=True, 正价高于标价="mispriced")
    notice = gate("Ama", 71, 错价取消订单="mispriced")
    prove("PriceCancellationOnly", "mispriced",
          f"{general} ∧ ({pricing} ↔ mispriced = true) ∧ ({notice} ↔ mispriced = true)")
    physical = gate("Ama", 72, 通常情况=True, 实物="physical", 开始发货=False)
    digital = gate("Ama", 73, 通常情况=True, 数字产品="(!physical)", 可用=False)
    prove("OneItem", "physical", f"({physical} ∨ {digital}) ∧ ¬ ({physical} ∧ {digital})")

    body = "\n".join(sources) + "\n"
    (dest/"followup.lean").write_bytes(body.encode())
    runs = {}
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], body, dest, "followup", runs)
    return dict(links=links, axioms=analyzers.audit(raw, names), runs=runs,
                certificate=digest(body.encode()))


if __name__ == "__main__":
    root = Path(sys.argv[1]).resolve()
    require(root.is_relative_to(ROOT / "artifacts/runs"), "Expected a local run")
    start = trial.now()
    dest = root/("review-"+start.strftime("%Y%m%dT%H%M%S%fZ"))
    dest.mkdir()
    record = dict(argv=sys.argv, started_at=start.isoformat(), cwd=str(ROOT), python=sys.version,
                  script=digest(Path(__file__).read_bytes()), exit_code=1)
    print(dest.relative_to(ROOT))
    try:
        record["manual_after_search"] = review(root, dest)
        record["exit_code"] = 0
        print("verified", len(record["manual_after_search"]["axioms"]))
    finally:
        record["finished_at"] = trial.now().isoformat()
        trial.save(dest/"execution.json", record)
