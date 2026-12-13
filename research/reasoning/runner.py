"""Post-freeze research. Produce auditable Lean certificates without changing either trial."""
import argparse
from collections import Counter
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "inference"))
import run
from run import trial, model, infer
from lean4terms import agreements, analyzers, certify, relate, studies
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require
from search import bridges, questions, solve
from policies import policies

HOME = HERE.parent / "transfer"
RUNS = ROOT / "artifacts/runs"
load, save, values = studies.load, trial.save, certify.values


def inputs(root):
    first = load(HOME/"first.json")
    log = load(root/"execution.json")
    require(log["engine"] == run.check_seal()["engine"] and log["exit_code"] == 0 and
            log["hashes"] == first["hashes"] and log["inputs"] == first["inputs"], "Unsealed run")
    for path, sha in first["inputs"].items():
        require(digest((ROOT/path).read_bytes()) == sha, "Drift " + path)
    for key, hashes in first["hashes"].items():
        for kind, sha in hashes.items():
            require(digest((root/f"{key}-{kind}.json").read_bytes()) == sha, "Changed " + kind)
    return first


def model_source(path, doc):
    old = model.HOME
    try:
        model.HOME = HOME
        records = model.units(path, doc, False)
        slots = model.symbols(records)
        ns, source = model.module(path, doc, records, slots)
        return slots, ns, source.split("\n", 1)[1]
    finally:
        model.HOME = old


def opt(n):
    return "none" if n is None else f"(some {n})"


def search_proofs(packet, mapping, slots, spec):
    previous = infer.evaluate(**packet)
    links = bridges(mapping, packet, spec["links"])
    labels = mapping["labels"]
    rows = packet["rows"]

    def atom(x):
        return certify.atom(slots[labels[x]])

    def facts(xs):
        return values(map(atom, xs))

    def arcs(kind):
        return values(f"({atom(a)}, {atom(b)})" for k, a, b in packet["laws"] if k == kind)

    def ref(i):
        return "none" if i is None else certify.ref(mapping["source"]["refs"][i])

    lines = ["open Scoped", f"def laws : Laws := ⟨{arcs('implies')}, {arcs('apart')}⟩",
             "def here : Context := ⟨some 0, some 0, some 0, some 0⟩"]
    variants = {}
    codes = {s: t for t, s in labels.items()}
    for tag, kind, pos, x, other, y, reason in spec.get("readings", []):
        require(tag.isalpha() and reason and kind in ("apart", "implies"), "Reading")
        for locator, token in [(pos, x), (other, y)]:
            require(any(a["locator"] == f"P{locator}" and any(token in b[k] for k in model.FIELDS)
                        for a, b in zip(mapping["source"]["refs"], mapping["rules"], strict=True)),
                    "Unsupported assumption")
        change = [kind, codes[x], codes[y]]
        variants[tag] = dict(packet, laws=packet["laws"] + [change])
        field = "imp" if kind == "implies" else "apart"
        lines.append(f"def {tag} : Laws := {{ laws with {field} := laws.{field} ++ "
                     f"[({atom(codes[x])},{atom(codes[y])})] }}")
    claims, covered = {}, set()
    for j, q in enumerate(questions(rows, links, previous)):
        idx = q["prior"]
        if idx is not None:
            covered.add(idx)
        w = solve(packet, q)
        edges = []
        for i, link in zip(q["ids"], q["edges"]):
            g = opt(link["ground"])
            edges.append(f"⟨{atom(rows[i]['action'])},{atom(link['token'])},{g},"
                         f"{ref(link['guard'])},here,here,{g}⟩")
        cut = "(some " + atom(q["cut"][0]) + ")" if q["cut"] else "none"
        performed = str(w["assumes_performance"]).lower()
        lines.append(f"def q{j} : Query := ⟨{values(map(ref, q['ids']))},"
                     f"{values(edges)},{cut},{performed}⟩")
        name = f"Branches_{j}"
        # The kernel derives the finite domain and every satisfying branch from the rules.
        lines.append(f"theorem {name} : (q{j}.choices == {facts(w['choices'])} && "
                     f"answers q{j} laws == {values(map(facts, w['hits']))}) = true := by decide +kernel")
        lines.append("#print axioms " + name)
        claims[name] = relate.restore(dict(q, **w), labels)
        if any(e["ground"] is not None for e in q["edges"]):
            controls = [f"(answers (withoutGround q{j}) laws).isEmpty",
                        f"(answers (shifted q{j}) laws).isEmpty"]
            if w["assumes_performance"]:
                controls.append(f"(answers {{ q{j} with performed := false }} laws).isEmpty")
            for e in q["edges"]:
                if e["guard"] is not None:
                    for x in rows[e["guard"]]["required"]:
                        reduced = facts(y for y in w["base"] if y != x)
                        controls.append(f"!(queryAt q{j} laws {reduced} {facts(w['off'])})")
                        controls.append(f"!(queryAt q{j} laws {reduced} {facts(w['off']+[x])})")
            negative = f"Controls_{j}"
            lines.append(f"theorem {negative} : {values(controls)}.all id = true := by decide +kernel")
            lines.append("#print axioms " + negative)
            claims[name]["controls"] = negative
        for tag, alt in variants.items():
            test = solve(alt, q)
            changed = f"{name}_{tag}"
            lines.append(f"theorem {changed} : (answers q{j} {tag} == "
                         f"{values(map(facts, test['hits']))}) = true := by decide +kernel")
            lines.append("#print axioms " + changed)
            claims[name].setdefault("readings", {})[tag] = relate.restore(test, labels)
    omitted = {}
    for i, old in enumerate(previous["queries"]):
        if i in covered:
            continue
        require(old["kind"] == "path" and any(
            alias and (a, b, x) not in links for a, b, x, alias in zip(
                old["ids"], old["ids"][1:], old["links"], old["aliases"])), "Lost comparison")
        omitted[i] = old["ids"]
    return lines, claims, omitted


def execute(root, dest, log):
    first = inputs(root)
    log["baseline"] = digest((HOME/"first.json").read_bytes())
    docs, context = load(HOME/"sources.json"), load(HERE/"context.json")
    require(set(context) == set(first["hashes"]) == {d["cache"] for d in docs.values()}, "Cohort")
    calls = log["runs"]
    agreements.invoke(["lake", "build", "Lean4Terms.Domains.Terms.Derivation"],
                      folder=dest, name="build", log=calls)
    log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"],
                                    folder=dest, name="version", log=calls).strip()
    common = (run.HERE/"Evidence.lean").read_text(encoding="utf8")
    common += "\n" + (HERE/"Search.lean").read_text(encoding="utf8").split("\n", 1)[1]
    common += "\n" + (HERE/"Rights.lean").read_text(encoding="utf8").split("\n", 1)[1]
    general = {"Scoped." + name for name in
               ["missingGround", "noPerformance", "differentObject", "withinBranches", "answerIff",
                "jointRecipients", "withinLicense", "separateLayers", "expiry", "noImplicitPriority",
                "onlyWithinConflict", "tieBreakRequiresTie", "dateWins", "unresolvedGrant",
                "absentPreference", "cyclicRules", "noInferredEdge"]}
    for path, doc in docs.items():
        key = doc["cache"]
        slots, ns, module = model_source(path, doc)
        m = run.get(root, key, "mapping")
        packet = run.get(root, key, "input")["views"]["aligned"]
        require(infer.evaluate(**packet) == run.get(root, key, "result")["views"]["aligned"],
                "Different comparison set")
        code, claims, omitted = search_proofs(packet, m, slots, context[key])
        policy_code, bindings = policies(m, packet, slots, context[key])
        stats = Counter(questions=len(claims), cases=sum(w["cases"] for w in claims.values()),
                        hits=sum(len(w["hits"]) for w in claims.values()),
                        minimal=sum(len(w["minimal"]) for w in claims.values()),
                        empty=sum(not w["hits"] for w in claims.values()), omitted=len(omitted))
        print(key, stats, flush=True)
        names = general | {ns + ".inputsChecked"}
        header = [common, module, "set_option maxHeartbeats 80000000",
                  *("#print axioms " + n for n in sorted(names))]
        source = "\n".join(header + code + policy_code) + "\n"
        (dest/f"{key}.lean").write_bytes(source.encode())
        report = dict(version=doc["version"], claims=claims, omitted=omitted, stats=stats, policy=bindings,
                      locations=[[r["locator"], row["action"]] for r, row in
                                 zip(m["source"]["refs"], m["rules"], strict=True)])
        log["outputs"][key] = save(dest/f"{key}.json", report)
        raw = agreements.invoke(["lake", "env", "lean", "--stdin"], source, dest, key, calls)
        alts = {f"{n}_{tag}" for n, w in claims.items() for tag in w.get("readings", {})}
        controls = {w["controls"] for w in claims.values() if "controls" in w}
        expected = names | claims.keys() | alts | bindings.keys() | controls
        log["audit"][key] = analyzers.audit(raw, expected)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("trial", type=Path, nargs="?", help="Directory printed by research/inference/run.py")
    args = parser.parse_args()
    start = trial.now()
    dest = RUNS/("reason-"+start.strftime("%Y%m%dT%H%M%S%fZ"))
    dest.mkdir()
    print(dest.relative_to(ROOT), flush=True)
    hashes = {p.name: digest(p.read_bytes()) for p in HERE.iterdir()
              if p.suffix in {".json", ".py", ".lean"}}
    log = dict(argv=sys.argv, cwd=str(ROOT), python=sys.version, started_at=start.isoformat(),
               exit_code=1, inputs=hashes, outputs={}, runs={}, audit={})
    try:
        if args.trial is None:
            raw = agreements.invoke([sys.executable, "-u", "research/inference/run.py"],
                                    folder=dest, name="baseline", log=log["runs"])
            root = (ROOT / raw.splitlines()[0]).resolve()
        else:
            root = args.trial.resolve()
        require(root.is_relative_to(RUNS), "Local trial required")
        log["trial"] = str(root.relative_to(ROOT))
        print(log["trial"], flush=True)
        execute(root, dest, log)
        log["exit_code"] = 0
    finally:
        log["finished_at"] = trial.now().isoformat()
        save(dest/"execution.json", log)


if __name__ == "__main__":
    main()
