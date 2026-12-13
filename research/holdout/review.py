"""Adjudication after unblinding. Never imported by either engine or the trial."""
from collections import Counter
import sys
from pathlib import Path

import model
from trial import now, save
from lean4terms import agreements, analyzers, certify, relate, studies
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require


def summarize(root, key):
    def read(kind):
        return studies.load(root / f"{key}-{kind}.json")

    mapping, result, proof = read("mapping"), read("result"), read("proof")
    refs, rows = mapping["source"]["refs"], mapping["rules"]
    main = relate.restore(result["primary"], mapping["labels"])
    aux = result["finite"]
    tasks = aux["tasks"]
    pairs = []
    for i, q in enumerate(tasks):
        if q["family"] == "conflict":
            pairs.append(dict(query=i, ids=aux["tables"][q["table"]]["ids"], overlap=q["overlap"]))
    return dict(rules=len(rows), blocks=len(read("compiled")["clauses"]),
                represented=len({x["start"] for x in refs}), candidates=main["candidates"],
                excluded=main["excluded"], opposite=pairs,
                finite=dict(Counter(q["family"] for q in tasks)),
                controls=sum(q["origin"] == "capacity_control" for q in tasks),
                over_budget=[len(t["atoms"]) for t in aux["tables"] if t["status"] == "budget"],
                proofs={f: len(p["axioms"]) for f, p in proof.items()})


def adjudicate(root, run):
    # Independently chosen readings. All source references are indices in the sealed projection.
    sources = ["import Lean", "import Lean4Terms.Domains.Terms.Derivation"]
    book = {}
    for entry in model.SOURCES.values():
        key = entry["cache"]
        mapping = studies.load(root / f"{key}-mapping.json")
        book[key] = (mapping, studies.load(root / f"{key}-slots.json"))
        path = mapping["source"]["editions"][0]["module"].replace(".", "/")
        body = (root/(path+".lean")).read_text(encoding="utf-8")
        sources.append(body.removeprefix("import Lean4Terms.Domains.Terms.Agreement\n"))
    sources += ["open Lean4Terms.Agreements Lean4Terms.Agreements.Derivation",
                "set_option maxRecDepth 8000", "set_option maxHeartbeats 8000000"]
    names = set()
    links = {}

    def theorem(name, statement, ids):
        names.add(name)
        links[name] = ids
        sources.extend([f"theorem {name} {statement}", "#print axioms " + name])

    def gate(key, i, args):
        mapping, slots = book[key]
        r = mapping["rules"][i]
        ref = certify.ref(mapping["source"]["refs"][i])
        require(set(args) == {x for k in model.FIELDS for x in r[k]}, f"Check assignments {i}")
        def facts(sign):
            terms = []
            for x, expr in args.items():
                atom = certify.atom(slots[x])
                if expr in ("true", "false"):
                    if expr == sign:
                        terms.append("[" + atom + "]")
                else:
                    terms.append(f"(if {expr} = {sign} then [{atom}] else [])")
            return "(" + " ++ ".join(terms or ["[]"]) + ")"
        return f"fires {ref} (observe {facts('true')} {facts('false')}) = .yes"

    def boolean(name, variables, formula, links):
        cases = " <;> ".join("cases " + x for x in variables.split())
        theorem(name, f"({variables} : Bool) :\n    {formula} := by\n  {cases} <;> decide +kernel", links)

    # Holding the submission and assent fixed, test what 'completed' includes.
    def registration(done):
        return dict(填写资料="true", 已同意="true", 完成注册=done)
    first = gate("Aj", 13, dict(registration("true"), 产品单独注册要求="special"))
    common = gate("Aj", 20, registration("true"))
    strict = gate("Aj", 20, registration("(!special || extra)"))
    boolean("CompletionReading", "special extra",
            f"(({first} ∨ {common}) ∧ ¬ ({first} ∨ {strict})) ↔ "
            "special = true ∧ extra = false", {"Aj": [13, 20]})
    allow = gate("Aj", 57, dict(终止需求="true", 本人账号="own", 按流程="true"))
    ban = gate("Aj", 59, dict(本人账号="own"))
    boolean("HolderOnly", "own", f"({allow} ↔ own = true) ∧ ({ban} ↔ own = false)", {"Aj": [57, 59]})

    # Same dispute and same instant. Non-applicability and mandatory arbitration
    # are mutually exclusive here. Test a separate inheritance of localRight venue.
    def forum(mandatory, localRight, nc):
        return gate("D", 101, dict(司法程序="true", 强制仲裁=mandatory,
                                   当地强制管辖=localRight, 北卡模板争议=nc))
    def fallback(nc):
        return gate("D", 117, dict(仲裁不适用="free", 北卡模板争议=nc))
    boolean("ConsistentArbitration", "mandatory free",
            f"¬ (mandatory = true ∧ free = true) → ¬ "
            f"(¬ ({forum('mandatory', 'false', 'false')}) ∧ {fallback('false')})",
            {"D": [101, 117]})
    boolean("LocalVenueReading", "localRight free nc",
            f"(¬ ({forum('false', 'localRight', 'nc')}) ∧ {fallback('nc')}) ↔ "
            "localRight = true ∧ free = true ∧ nc = false", {"D": [101, 117]})

    # A surviving permission and restrictions on the channel and purpose are distinct.
    survive = gate("Bm", 96, dict(取消二创="true", 先前授权="prior"))
    channel = gate("Bm", 94, dict(适用功能="true", 文字二创="true", 平台内="inside", 合作平台="partner"))
    commercial = gate("Bm", 93, dict(适用功能="true", 文字二创="true"))
    boolean("RemixAfterCancellation", "prior inside partner",
            f"({survive} ∧ {channel} ∧ {commercial}) ↔ "
            "prior = true ∧ inside = false ∧ partner = false", {"Bm": [93, 94, 96]})

    public = gate("G", 55, dict(许可涵盖内容="true", 许可目的="true", 用户已使他人可见="visible"))
    removal = gate("G", 65, dict(许可涵盖内容="true", 移除内容="true",
                                 先前分享="shared", 其他公司服务提供="externalUse"))
    boolean("PublicityAndRemoval", "visible shared externalUse",
            f"({public} ∧ {removal}) ↔ visible = true ∧ shared = false ∧ externalUse = false",
            {"G": [55, 65]})
    boolean("VisibilityImpliesSharing", "visible shared externalUse",
            f"(visible = true → shared = true) → ¬ ({public} ∧ {removal})", {"G": [55, 65]})
    user = gate("G", 58, dict(许可涵盖内容="true", 其他用户="true", 服务按设计运行所需="true"))
    contractor = gate("G", 59, dict(许可涵盖内容="true", 承包人="true",
                                    已签一致协议="signed", 许可目的="limited"))
    boolean("IndependentRecipients", "signed limited",
            f"({user}) ∧ (({contractor}) ↔ signed = true ∧ limited = true)", {"G": [58, 59]})

    # Two independent examples under separately established scope. Amounts in US cents.
    db = gate("D", 96, dict(法律禁止限制="false", 北卡消费者使用模板="false"))
    gg = gate("G", 112, dict(允许限制="true", 重大过失="false", 故意不当="false"))
    theorem("CapScopes", f": {db} ∧ {gg} := by decide +kernel", {"D": [96], "G": [112]})
    theorem("CapComparison", """(plan trailing : Nat) :
    (max 2000 plan > max 20000 trailing ↔ plan > 20000 ∧ plan > trailing) ∧
    max 2000 30000 > max 20000 10000 ∧ max 2000 0 < max 20000 0 := by omega""",
            {"D": [96], "G": [112]})
    text = "\n".join(sources) + "\n"
    (run/"review.lean").write_bytes(text.encode())
    log = {}
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], text, run, "review", log)
    return dict(origin="manual_after_search", links=links, axioms=analyzers.audit(raw, names), runs=log)


def main():
    root = Path(sys.argv[1]).resolve()
    require(root.is_relative_to(ROOT/"artifacts/runs"), "Use a local trial")
    first = studies.load(model.HOME/"first.json")
    require(first["base"] == model.freeze(), "Wrong baseline")
    for p, sha in first["inputs"].items():
        require(digest((ROOT/p).read_bytes()) == sha, "Changed experiment file " + p)
    log = studies.load(root/"execution.json")
    require(log["exit_code"] == 0 and log["hashes"] == first["hashes"], "Not the sealed run")
    for key, files in first["hashes"].items():
        for field, sha in files.items():
            require(digest((root/f"{key}-{field}.json").read_bytes()) == sha, "Changed output")
        # Reconstruct the source directly from the locked inputs before importing it.
        name, = [n for n, d in model.SOURCES.items() if d["cache"] == key]
        d = model.SOURCES[name]
        rs = model.units(name, d, False)
        slots = model.symbols(rs)
        ns, body = model.module(name, d, rs, slots)
        require(slots == studies.load(root/f"{key}-slots.json") and
                (root/ns.replace(".", "/")/"Agreement.lean").read_bytes() == body.encode(), "Model drift")
    start = now()
    run = root/("review-"+start.strftime("%Y%m%dT%H%M%S%fZ"))
    run.mkdir()
    record = dict(argv=sys.argv, started_at=start.isoformat(), cwd=str(ROOT), python=sys.version,
                  script=digest(Path(__file__).read_bytes()), exit_code=1)
    try:
        summary = {k: summarize(root, k) for k in first["hashes"]}
        save(run/"counts.json", summary)
        record["proofs"] = adjudicate(root, run)
        record["exit_code"] = 0
        print(run.relative_to(ROOT), "post-search proofs", len(record["proofs"]["axioms"]))
    finally:
        record["finished_at"] = now().isoformat()
        save(run/"execution.json", record)


if __name__ == "__main__":
    main()
