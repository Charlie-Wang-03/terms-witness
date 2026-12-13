"""Single-clause annotations. No question, pair, adjudication or predicted result is an input."""
from copy import deepcopy

from lean4terms import relate
from lean4terms.studies import require


def bind(raw, mapping, annotations, reading):
    data = deepcopy(raw)
    concept, laws, labels = {}, [], mapping["labels"]
    code = {x: k for k, x in labels.items()}
    types = {}
    def tag(x):
        require(type(x) is str and x, "Invalid category")
        return types.setdefault(x, len(types))
    def number(n):
        require(type(n) is int and n >= 0, "Unsigned coordinate")
        return n
    def optional(n):
        return None if n is None else number(n)
    def typed(kind, spec):
        if kind == "window":
            anchor, unit, lo, hi = spec
            require(unit in ("day", "hour", "workday", "month", "year", "minute") and
                    (hi is None or hi > lo), "Invalid half-open interval")
            return [tag(anchor), tag(unit), number(lo), optional(hi)]
        if kind == "cap":
            currency, measure, floor, basis, period = spec
            return [tag(currency), tag(measure), number(floor), tag(basis), tag(period)]
        if kind == "grant":
            issuer, recipient, item, purposes, depth = spec
            require(issuer != recipient and type(purposes) is list and purposes, "Empty grant")
            return [tag(issuer), tag(recipient), tag(item), sorted({tag(x) for x in purposes}),
                    optional(depth)]
        require(kind == "scope" and len(spec) == 1, "Unknown annotation")
        return tag(spec[0])
    for r in data["rows"]:
        r["types"] = {}
    for note in annotations:
        pos, term, kind, spec, authority, reason = note
        require(authority in ("text", "reading") and reason.strip(), "Unexplained annotation")
        ids = [i for i, ref in enumerate(mapping["source"]["refs"]) if ref["locator"] == f"P{pos}"]
        require(ids and term in code, "Unbound term " + term)
        atom = code[term]
        def present(i):
            r = data["rows"][i]
            return atom in [r["action"], *r["required"], *r["any_of"], *r["excluded"]]
        require(any(map(present, ids)), "Unrelated annotation " + term)
        if reading == "plain" or (authority == "reading" and reading == "text"):
            continue
        if kind == "concept":
            require(atom not in concept, "Ambiguous alias")
            concept[atom] = tag(spec)
        elif kind in ("apart", "implies"):
            facts = {x for r in data["rows"] for k in ("required", "any_of", "excluded") for x in r[k]}
            require(atom in facts and code[spec] in facts and term != spec, "Unbound law")
            laws.append([kind, atom, code[spec]])
        else:
            selected = [i for i in ids if data["rows"][i]["action"] == atom]
            require(len(selected) == 1, "Use one directed rule per typed annotation " + term)
            r = data["rows"][selected[0]]
            require(kind not in r["types"] and (kind != "grant" or r["force"] == "permission"),
                    "Invalid typed role")
            r["types"][kind] = typed(kind, spec)
    return dict(rows=data["rows"], laws=laws, terms=dict(concept=concept, events=data["events"])), types


def replay(packet, result):
    # Independently expand the transitive relation and re-evaluate the original gates.
    rows, terms = packet["rows"], packet["terms"]["concept"]
    implies = {(x, y) for k, x, y in packet["laws"] if k == "implies"}
    apart = {(x, y) for k, x, y in packet["laws"] if k == "apart"}
    for z in sorted({a for pair in implies for a in pair}):
        implies |= {(a, b) for a, u in implies for v, b in implies if u == v == z}
    for q in result["queries"]:
        rs = [rows[i] for i in q["ids"]]
        fs, kind, seed = q["frames"], q["kind"], q["seed"]
        require(relate.compatible(rs) and fs, "Disconnected query")
        require((q["status"] == "supported") == all(f["valid"] for f in fs), "Invalid verdict")
        for j, f in enumerate(fs):
            add = addition(q, j)
            known = set(seed["on"]) | set(add)
            no = set(seed["off"]) - set(add)
            yes = known | {b for a, b in implies if a in known}
            valid = not yes & no and not any(a in yes and b in yes for a, b in apart)
            require(yes == set(f["on"]) and no == set(f["off"]) and valid == f["valid"], "Closure drift")
        if q["status"] != "supported":
            continue

        def active(r, n=0):
            on, off = set(fs[n]["on"]), set(fs[n]["off"])
            return (on.issuperset(r["required"]) and off.issuperset(r["excluded"]) and
                    (not r["any_of"] or bool(on.intersection(r["any_of"]))))

        if kind == "path":
            for n, atom in enumerate(q["links"]):
                action = rs[n]["action"]
                require(action == atom or (action in terms and terms[action] == terms.get(atom)), "Alias")
                require(active(rs[n], n) and not active(rs[n+1], n) and active(rs[n+1], n+1)
                        and (not n or rs[n]["force"] == "effect"), "Unreachable step")
        elif kind == "recipient":
            require(active(rs[0]) and not active(rs[1]), "No recipient difference")
        elif kind == "propagation":
            require(all(active(r) and not active(r, 1) for r in rs[:-2]) and active(rs[-2], 1)
                    and active(rs[-1], 2), "Invalid propagation")
        else:
            require(all(active(r) for r in rs), "Bad joint assignment")
            if kind == "residual":
                require(not active(rs[0], 1) and active(rs[1], 1), "Residual drift")
            if kind == "intersection":
                points = sorted({a for _, _, a, _ in q["ranges"]})
                expected = next((d for d in points if all(d >= lo and (hi is None or d < hi)
                                for _, _, lo, hi in q["ranges"])), None)
                require(expected == q["first"], "Earliest tick drift")
            if kind == "delegation":
                es = [r["types"]["grant"] for r in rs]
                require(es == q["chain"] and all(x[1] == y[0] and x[2] == y[2]
                        for x, y in zip(es, es[1:])), "Broken principals")


def addition(q, j):
    if not j:
        return []
    if q["kind"] == "path":
        return q["links"][:j]
    return q["edit"] + ([q["bridge"]] if j == 2 else [])
