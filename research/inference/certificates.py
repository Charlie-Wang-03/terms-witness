"""Generate checks on the compiled gates, closure and conditional arithmetic."""
from pathlib import Path

from binding import addition
from lean4terms.certify import atom, ref, values
from lean4terms.derive_proof import flag, nat, opt, spans

HOME = Path(__file__).resolve().parent


def arithmetic(q):
    kind = q["kind"]
    if kind in ("intersection", "window"):
        intervals = q["ranges"] if kind == "intersection" else [q["formula"]]
        terms = ["s ≤ d", "d < e"]
        for _, _, a, b in intervals:
            terms.append(nat(a)+" ≤ d")
            if b is not None:
                terms.append("d < "+nat(b))
        lo = max(a for _, _, a, _ in intervals)
        hi = min((b for _, _, _, b in intervals if b is not None), default=None)
        end = "e" if hi is None else "min e "+nat(hi)
        yield (f"(s e : Nat) : (∃ d : Nat, {' ∧ '.join(terms)}) ↔ max s {lo} < {end} := by\n"
               f"  constructor\n  · rintro ⟨d, h⟩; omega\n  · intro h; exact ⟨max s {lo}, by omega⟩")
    if kind == "cap":
        floor = nat(q["formula"][2])
        yield (f"(basis loss : Nat) : loss ≤ max {floor} basis ↔ "
               f"loss ≤ {floor} ∨ loss ≤ basis := by omega")
    if kind == "cap_order":
        a, b = [nat(c[2]) for c in q["amounts"]]
        args, y = ("x", "x") if q["same_base"] else ("x y", "y")
        yield (f"({args} : Nat) : max {a} x > max {b} {y} ↔ "
               f"({a} > {b} ∧ {a} > {y}) ∨ (x > {b} ∧ x > {y}) := by omega")


def render(cases, mapping, slots, module):
    source = (HOME/"Evidence.lean").read_text(encoding="utf-8")
    code = [source, module.removeprefix("import Lean4Terms.Domains.Terms.Agreement\n"),
            "open Transfer Lean4Terms.Agreements.Derivation",
            "set_option maxRecDepth 8000", "set_option maxHeartbeats 10000000"]
    names, links = set(), {}

    def sym(token):
        return atom(slots[mapping["labels"][token]])

    def facts(xs):
        return values(map(sym, xs))

    def numbers(xs):
        return values(map(nat, xs))

    def grant(g):
        a, b, obj, ps, depth = g
        return f"⟨{nat(a)}, {nat(b)}, {nat(obj)}, {numbers(ps)}, {opt(depth)}⟩"

    for reading, (packet, result) in cases.items():
        def arcs(want):
            return values(f"({sym(a)}, {sym(b)})" for k, a, b in packet["laws"] if k == want)
        for n, q in enumerate(result["queries"]):
            kind, frames = q["kind"], q["frames"]
            refs = [ref(mapping["source"]["refs"][i]) for i in q["ids"]]
            tests = []
            for i, f in enumerate(frames):
                initial = sorted(set(q["seed"]["on"] + addition(q, i)))
                tests.append(f"checkWorld {arcs('implies')} {arcs('apart')} {facts(initial)} "
                             f"{facts(f['off'])} {facts(f['on'])} {flag(f['valid'])}")

            def gate(i, tick=0, expect="yes"):
                f = frames[tick]
                tests.append(f"atGate {refs[i]} {facts(f['on'])} {facts(f['off'])} .{expect}")

            if q["status"] == "supported":
                if kind == "path":
                    for i, token in enumerate(q["links"]):
                        a, b = frames[i:i+2]
                        action = packet["rows"][q["ids"][i]]["action"]
                        tests.append(f"step {refs[i]} {refs[i+1]} {sym(action)} {sym(token)} "
                                     f"{facts(a['on'])} {facts(b['on'])} {facts(a['off'])} "
                                     f"{flag(i == 0 and q['assumed_event'])}")
                elif kind == "recipient":
                    gate(0)
                    gate(1, 0, "no")
                elif kind == "propagation":
                    for i in range(len(refs)-2):
                        gate(i)
                        gate(i, 1, "no")
                    gate(-2, 1)
                    gate(-1, 2)
                else:
                    for i in range(len(refs)):
                        gate(i)
                    if kind == "residual":
                        gate(0, 1, "no")
                        gate(1, 1)
                    if kind == "intersection":
                        intervals = spans([x[2:] for x in q["ranges"]])
                        tests.append(f"schedule {intervals} == {opt(q['first'])}")
                    if kind == "delegation":
                        tests.append(f"checkChain {values(map(grant, q['chain']))} "
                                     f"{numbers(q['needs'])} {numbers(q['gaps'])} "
                                     f"{numbers(q['unknown'])} {numbers(q['purposes'])}")
            name = f"Check_{reading}_{n}"
            claims = [name]
            code.append(f"theorem {name} : {values(tests)}.all id = true := by decide +kernel")
            if q["status"] == "supported":
                for j, claim in enumerate(arithmetic(q)):
                    law = f"{name}_law{j}"
                    code.append(f"theorem {law} {claim}")
                    claims.append(law)
            names.update(claims)
            links[name] = dict(ids=q["ids"], proofs=claims)
            code.extend("#print axioms "+x for x in claims)
    return "\n".join(code)+"\n", names, links
