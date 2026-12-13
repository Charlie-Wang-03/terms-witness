"""Emit source-bound witnesses and symbolic statements. Lean verifies each result."""
import re

from .certify import ref, atom, values, quote
from .studies import require


def facts(xs):
    return values(map(atom, xs))


def nat(n):
    require(type(n) is int and n >= 0, "Expected a natural number")
    return str(n)


def opt(n):
    return "none" if n is None else "some " + nat(n)


def flag(b):
    require(type(b) is bool, "Expected a boolean")
    return str(b).lower()


def spans(xs):
    return values(f"({nat(a)}, {opt(b)})" for a, b in xs)


def grant(g, depth=None):
    term = f'⟨{nat(g["start"])}, some {nat(g["end"])}, true, false⟩'
    return "⟨" + ", ".join([*(nat(g[k]) for k in ("issuer", "holder", "work", "component")),
                           f'[{nat(g["platform"])}]', f'[{quote(g["region"])}]',
                           flag(g["adapt"]), flag(g["embedded"]), term,
                           opt(g["revoked"]), depth or nat(g["depth"])]) + "⟩"


def request(u):
    return "⟨" + ", ".join([*(nat(u[k]) for k in ("work", "component", "platform")),
                           quote(u["region"]), flag(u["adapt"]), flag(u["embedded"]),
                           nat(u["time"])]) + "⟩"


def route_check(c, hops):
    use = request(c["demand"])
    gap = c["gap"]
    answer = "none" if gap is None else f"(some ({nat(gap[0])}, {quote(gap[1])}))"
    return f'routeCheck {use} {nat(hops)} {values(map(grant, c["path"]))} {answer}'


def entries(t):
    for e in t["path"]:
        require(re.fullmatch(r"authorize|consume [0-9]+|post|instruct|debit|settle", e), e)
    return values("." + e for e in t["path"])


def trace_check(t):
    path = entries(t)
    state = t["state"]
    fields = [f"{k} := {nat(state[k])}" for k in ("cash", "invoiced", "metered", "paid", "ordered")]
    book = "{" + ", ".join(fields + ["authorized := true"]) + "}"
    return f'traceCheck {nat(t["initial"])} {path} {book} {flag(t["blocked"] is not None)}'


def arithmetic(q):
    """Claim shapes come from the actual constraint list and solver output."""
    if q["family"] == "time":
        terms = ["s ≤ d", "d < e"]
        for a, b in q["bounds"]:
            terms.append(nat(a) + " ≤ d")
            if b is not None:
                terms.append("d < " + nat(b))
        earliest = "max s " + nat(q["lower"])
        upper = "e" if q["upper"] is None else "min e " + nat(q["upper"])
        yield (f"(s e : Nat) : (∃ d : Nat, {' ∧ '.join(terms)}) ↔ {earliest} < {upper} := by\n"
               f"  constructor\n  · rintro ⟨d, h⟩\n    omega\n  · intro h\n"
               f"    exact ⟨{earliest}, by omega⟩")
    if q["family"] == "money":
        tests = {"debt": "bill - cash = 0", "empty": "cash - bill = 0", "pending": "pending = 0"}
        compare = {-1: "cash < bill", 0: "cash = bill", 1: "bill < cash"}
        for c in q["cases"]:
            spec = " ∧ ".join(tests[g] for g in c["goals"])
            pred = " ∨ ".join(compare[s] for s in c["allowed"]) or "False"
            rhs = "(" + pred + ")" + (" ∧ pending = 0" if c["unposted_zero"] else "")
            args = "cash bill pending" if "pending" in c["goals"] else "cash bill"
            yield f"({args} : Nat) : ({spec}) ↔ {rhs} := by omega"
        yield ("(cash bill : Nat) : let offset := min cash bill\n"
               "    (cash - offset) + offset = cash ∧ (bill - offset) + offset = bill ∧\n"
               "    min (cash - offset) (bill - offset) = 0 := by dsimp; omega")
        for i, j in q["indistinguishable"]:
            # A single two-field classifier cannot fit both reachable outcomes.
            equations = []
            for n in (i, j):
                t = q["traces"][n]
                run = f'run postEntry {{cash := {nat(t["initial"])}}} {entries(t)}'
                equations.append(f'({run}).map (fun b ↦ f b.cash b.invoiced) = some {flag(t["meets_offsets"])}')
            yield (f'(f : Nat → Nat → Bool) : ¬ ({" ∧ ".join(equations)}) := by\n'
                   f'  rintro ⟨h, k⟩\n  exact Bool.noConfusion (Option.some.inj (h.symm.trans k))')
        for inv in q["invariants"]:
            fs = inv["fields"]
            require(fs and set(fs) <= {"cash", "held", "metered", "invoiced", "debited",
                    "paid", "ordered", "returned"}, "Unknown field")
            left = " + ".join("c." + x for x in fs)
            right = " + ".join("b." + x for x in fs)
            if inv["consumption"]:
                right += " + (match e with | .consume n => n | _ => 0)"
            yield (f"(b c : Book) (e : Entry) (h : postEntry b e = some c) :\n"
                   f"    {left} = {right} := by\n"
                   "  cases e <;> simp [postEntry] at h\n"
                   "  all_goals try have guard := And.left h; have update := And.right h\n"
                   "  all_goals subst c; simp <;> omega")
    if q["family"] == "grant":
        alt = next(c for c in q["cases"] if c["mode"] == "independent")
        for i, required in enumerate(q["required"]):
            path = values(grant(g, "depth" if j == i else None) for j, g in enumerate(alt["path"]))
            need = nat(required)
            yield (f'(depth : Nat) : Lean4Terms.Semantics.route {request(alt["demand"])} '
                   f'{nat(q["hops"])} 0 {path} = true ↔ {need} ≤ depth := by\n'
                   f'  change (decide ({need} ≤ depth) && true) = true ↔ _\n'
                   f'  simp')


def checks(q, meta):
    refs = [ref(meta["refs"][i]) for i in q["ids"]]
    s = q["support"]
    world = "((⟨" + facts(s["on"]) + ", " + facts(s["off"]) + "⟩ : World))"
    family = q["family"]
    if family == "residual":
        yield f'residual {refs[0]} {refs[1]} {world} {atom(q["atom"])}'
    elif family == "propagation":
        bans = values(refs[:-2])
        for cut in q["cuts"]:
            yield f'minimalCut {bans} {world} {facts(cut)}'
            yield (f'reaches {refs[-2]} {refs[-1]} {world} {facts(cut)} '
                   f'{atom(q["event"])} {atom(q["bridge"])} {atom(q["bridge"])}')
        for cell in q["lattice"]:
            yield (f'aligned {bans} {world} {facts(cell["change"])} {refs[-2]} {refs[-1]} '
                   f'{atom(q["bridge"])} {flag(cell["blocked"])}')
    else:
        yield f'{values(refs)}.all (fun r ↦ fires r ({world}.atCut []) == .yes)'
        if family == "time":
            for c in q["samples"]:
                yield f'schedule {spans(q["bounds"] + [c["window"]])} == {opt(c["first"])}'
                if c["minimal"]:
                    yield "core " + spans(c["minimal"])
        elif family == "money":
            yield from map(trace_check, q["traces"])
        elif family == "grant":
            for case in q["cases"]:
                yield route_check(case, q["hops"])
        else:
            raise ValueError("Unknown family")


def render(out, meta):
    code = ["import Lean", "import Lean4Terms.Domains.Terms.Derivation"]
    for edition in meta["editions"]:
        m = edition["module"]
        require(re.fullmatch(r"Lean4Terms(\.\w+)+", m), "Invalid module")
        code.append("import " + m)
    code += ["open Lean4Terms.Agreements Lean4Terms.Agreements.Derivation Lean4Terms.Semantics",
             "set_option maxRecDepth 8000", "set_option maxHeartbeats 8000000"]
    names, claims = set(), {}
    for n, q in enumerate(out["candidates"]):
        name = "Relational" + str(n)
        checks_ = list(checks(q, meta))
        require(checks_, "Empty certificate")
        code.append(f"theorem {name} : {values(checks_)}.all id = true := by decide +kernel")
        links = [name]
        for j, statement in enumerate(arithmetic(q)):
            sym = name + "Law" + str(j)
            links.append(sym)
            code.append(f"theorem {sym} {statement}")
        code.extend("#print axioms " + sym for sym in links)
        names.update(links)
        claims[str(n)] = links
    return "\n".join(code) + "\n", names, claims
