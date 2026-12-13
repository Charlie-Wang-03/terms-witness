"""Structural questions and complete positive branches over their explicit alternatives."""
from collections import defaultdict
from itertools import product

from lean4terms import relate
from lean4terms.studies import require


def match_context(left, right, ground=None, observed=None, performed=None):
    """None is unknown. An unobserved exercise is never inferred from a power."""
    require(len(left) == len(right) == 4, "party, object, occasion and purpose required")
    pairs = list(zip(left, right, strict=True))
    if ground is not None:
        pairs.append((ground, observed))
    verdicts = [None if a is None or b is None else a == b for a, b in pairs]
    verdicts.append(performed)
    return False if False in verdicts else None if None in verdicts else True


def locate(mapping, pos, action):
    refs = mapping["source"]["refs"]
    matches = [i for i, row in enumerate(mapping["rules"])
               if refs[i]["locator"] == f"P{pos}" and row["action"] == action]
    require(len(matches) == 1, f"Ambiguous or missing P{pos} {action}")
    return matches[0]


def bridges(mapping, packet, records):
    code = {v: k for k, v in mapping["labels"].items()}
    terms = packet["terms"]["concept"]
    rows, refs = packet["rows"], mapping["source"]["refs"]
    links = {}
    for serial, (p, act, q, fact, target, reason, *guard) in enumerate(records, 1):
        i, token = locate(mapping, p, act), code[fact]
        anchor = locate(mapping, *guard) if guard else None
        require(reason and terms[code[act]] == terms[token], "Undocumented mapping")
        if anchor is not None:
            require(rows[anchor]["action"] == token and rows[anchor]["actor"] == rows[i]["actor"]
                    and relate.compatible([rows[anchor], rows[i]]), "Wrong ground")
        found = False
        for j, r in enumerate(rows):
            if refs[j]["locator"] != f"P{q}" or token not in r["required"] + r["any_of"]:
                continue
            if target != "*" and code[target] != r["action"]:
                continue
            require((i, j, token) not in links, "Duplicate mapping")
            links[i, j, token] = dict(guard=anchor, ground=serial, premise=reason)
            found = True
        require(found, "Mapping has no destination")
    return links


def questions(rows, links, previous):
    """Rebuild paths before testing any witness, even if a shorter path previously failed."""
    graph = defaultdict(list)
    for i, r in enumerate(rows):
        if r["force"] not in ("permission", "power", "effect", "duty"):
            continue
        for j, t in enumerate(rows):
            if i == j or not relate.compatible([r, t]) or r["edition"] != t["edition"]:
                continue
            for x in sorted(set(t["required"] + t["any_of"])):
                if x == r["action"] or (i, j, x) in links:
                    graph[i].append((j, x))

    prior = {}
    for idx, q in enumerate(previous["queries"]):
        if q["kind"] == "path":
            prior[tuple(q["ids"]), tuple(q["links"])] = idx
        else:
            require(q["kind"] in {"residual", "opposite", "coexistence", "window", "cap",
                                  "intersection", "cap_order", "delegation"}, "Unknown trial question")
            yield dict(kind=q["kind"], ids=q["ids"], cut=q.get("edit", []), edges=[], prior=idx)

    def walk(ids, edges):
        if len(ids) >= 4:
            return
        for j, x in graph[ids[-1]]:
            if j in ids or any(e["token"] == x for e in edges):
                continue
            spec = links.get((ids[-1], j, x), dict(guard=None, ground=None, premise=None))
            edge = dict(token=x, **spec)
            path = ids + [j]
            more = edges + [edge]
            idx = prior.get((tuple(path), tuple(e["token"] for e in more)))
            yield dict(kind="path", ids=path, cut=[], edges=more, prior=idx)
            if rows[j]["force"] == "effect":
                yield from walk(path, more)

    for i in sorted(graph):
        yield from walk([i], [])
    # Include comparisons previously rejected at gate selection rather than dropping them.
    for reason, *ids in previous["excluded"]:
        if reason == "disjoint_gates":
            yield dict(kind="gate_overlap", ids=ids, edges=[], prior=None, cut=[])


def domain(rows, q):
    rules = [rows[i] for i in q["ids"]]
    rules.extend(rows[e["guard"]] for e in q["edges"] if e["guard"] is not None)
    later = {e["token"] for e in q["edges"]}
    base = {x for r in rules for x in r["required"]} - later
    off = {x for r in rules for x in r["excluded"]}
    choices = list(dict.fromkeys(x for r in rules for x in r["any_of"]
                                 if x not in later and x not in base))
    return base, off, choices


def closure(seed, off, laws):
    yes = set(seed)
    while True:
        extra = {b for k, a, b in laws if k == "implies" and a in yes} - yes
        if not extra:
            break
        yes.update(extra)
    if yes & off or any(a in yes and b in yes for k, a, b in laws if k == "apart"):
        return None
    return yes


def active(rule, on, off):
    return (on.issuperset(rule["required"]) and off.issuperset(rule["excluded"]) and
            (not rule["any_of"] or not on.isdisjoint(rule["any_of"])))


def check(packet, q, selected, *, contexts=None, evidence=None):
    """Check a supplied scenario. A scoped bridge requires an actual qualifying event."""
    rows, laws = packet["rows"], packet["laws"]
    ids = q["ids"]
    base, off, _ = domain(rows, q)
    positive = base | set(selected)
    if evidence is not None:
        # Concrete observations are not completed with the assumptions of a witness.
        positive, off = map(set, evidence)
    yes = closure(positive, off, laws)
    if yes is None:
        return "inconsistent"
    if contexts is not None:
        require(len(contexts) == len(q["edges"]), "Incomplete trace")
    if not q["edges"]:
        if not all(active(rows[i], yes, off) for i in ids):
            return "not_triggered"
        if q["cut"]:
            x, = q["cut"]
            after = closure(yes | {x}, off - {x}, laws)
            if after is None:
                return "inconsistent"
            if x not in off or not active(rows[ids[1]], after, off - {x}):
                return "inactive"
        return "supported"
    def blocked(r):
        negative = (not off.isdisjoint(r["required"]) or not yes.isdisjoint(r["excluded"]) or
                    (r["any_of"] and off.issuperset(r["any_of"])))
        return "inactive" if negative else "unknown"

    for n, e in enumerate(q["edges"]):
        a, b = rows[ids[n]], rows[ids[n+1]]
        if contexts is None:
            return "unknown"
        origin, dest, observed, done = contexts[n]
        state = match_context(origin, dest, e["ground"], observed,
                              True if a["force"] == "effect" else done)
        if state is not True:
            return "unknown" if state is None else "outside"
        if e["guard"] is not None and not active(rows[e["guard"]], yes, off):
            return blocked(rows[e["guard"]])
        x = e["token"]
        if not active(a, yes, off):
            return blocked(a)
        if x in yes or active(b, yes, off):
            return "inactive"
        yes = closure(yes | {x}, off, laws)
        if yes is None:
            return "inconsistent"
        if not active(b, yes, off):
            return blocked(b)
    return "supported"


def scenarios(q):
    # Existential scenarios only. These assumptions are exported alongside every result.
    shared = (0, 0, 0, 0)
    return [(shared, shared, e["ground"], True) for e in q["edges"]]


def solve(packet, q):
    base, off, choices = domain(packet["rows"], q)
    outcomes = defaultdict(list)
    for flags in product((False, True), repeat=len(choices)):
        branch = [x for x, keep in zip(choices, flags) if keep]
        status = check(packet, q, branch, contexts=scenarios(q))
        outcomes[status].append(branch)
    hits = outcomes.get("supported", [])
    minimal = [b for b in hits if not any(set(y) < set(b) for y in hits)]
    return dict(base=sorted(base), off=sorted(off), choices=choices, cases=2**len(choices),
                reasons={s: len(xs) for s, xs in outcomes.items()}, hits=hits, minimal=minimal,
                assumes_performance=bool(q["edges"] and
                                         packet["rows"][q["ids"][0]]["force"] != "effect"))
