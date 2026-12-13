"""Anonymous, per-edition inferences. Every relation carries a context and a reading."""
from collections import defaultdict
from itertools import combinations

from lean4terms import relate


def closure(positive, negative, laws):
    yes, no = set(positive), set(negative)
    why = []
    while True:
        count = len(yes)
        for i, (kind, a, b) in enumerate(laws):
            if kind == "implies" and a in yes and b not in yes:
                why.append(i)
                yes.add(b)
        if len(yes) == count:
            break
    clash = sorted(yes & no)
    incompatible = [i for i, (k, a, b) in enumerate(laws) if k == "apart" and {a, b} <= yes]
    return dict(on=sorted(yes), off=sorted(no), steps=why, clash=clash, incompatible=incompatible,
                valid=not (clash or incompatible))


def evaluate(rows, laws, terms):
    """Search only from locally expressed event, scope and type information."""
    output, excluded = [], []
    by_kind = defaultdict(list)
    for i, r in enumerate(rows):
        for kind in r.get("types", {}):
            by_kind[kind].append(i)

    def world(support, add=()):
        return closure(set(support["on"]) | set(add), set(support["off"])-set(add), laws)

    def emit(kind, ids, frames, **detail):
        output.append(dict(kind=kind, ids=ids, frames=frames,
                           status="supported" if all(f["valid"] for f in frames) else "inconsistent",
                           **detail))

    def base(rs):
        return relate.witness([rows[i] for i in rs])

    # Recheck existing exception witnesses under closure. The classification is derived,
    # never silently supplied by the support set.
    plain = [dict(r, tags={}) for r in rows]
    for q in relate.search(plain, terms["events"])["candidates"]:
        s, ids = q["support"], q["ids"]
        for edit in ([[q["atom"]]] if q["family"] == "residual" else q["cuts"]):
            frames = [world(s), world(s, edit)]
            if q["family"] == "propagation":
                frames.append(world(s, edit + [q["bridge"]]))
            emit(q["family"], ids, frames, edit=edit, seed=s, event=q.get("event"),
                 bridge=q.get("bridge"))

    # Distinct statements about the same performance. A power is not a permission.
    for i, j in combinations(range(len(rows)), 2):
        a, b = rows[i], rows[j]
        if {a["force"], b["force"]} not in ({"ban", "permission"}, {"ban", "duty"}):
            continue
        if any(a[k] != b[k] for k in ("actor", "counterpart", "way", "object", "channel", "purpose", "period")):
            continue
        if a["action"] != b["action"] and not equivalent(a["action"], b["action"], terms):
            continue
        w = base([i, j])
        if w:
            emit("opposite", [i, j], [world(w)], seed=w)
        else:
            excluded.append(["disjoint_gates", i, j])

    # Each intermediate step must be an effect. To follow a permission, duty or power
    # at the start we explicitly assume performance, never infer it from its gate.
    graph = defaultdict(list)
    for i, a in enumerate(rows):
        if a["force"] not in ("permission", "power", "duty", "effect"):
            continue
        for j, b in enumerate(rows):
            if i == j or not relate.compatible([a, b]):
                continue
            for x in sorted(set(b["required"]+b["any_of"])):
                if a["action"] == x or equivalent(a["action"], x, terms):
                    graph[i].append((j, x))

    def extend(ids, links):
        if len(ids) == 4:
            return
        for j, x in graph[ids[-1]]:
            if j in ids or x in links:
                continue
            path, bridge = ids+[j], links+[x]
            gates = [rows[path[0]]]
            for idx, token in zip(path[1:], bridge):
                r = rows[idx]
                alt = token in r["any_of"]
                gates.append(dict(r, required=[y for y in r["required"] if y != token],
                                  any_of=[] if alt else r["any_of"],
                                  excluded=r["excluded"]+([y for y in r["any_of"] if y != token]
                                                         if alt else [])))
            s = relate.witness(gates)
            if not s or set(bridge) & set(s["on"]+s["off"]):
                excluded.append(["circular_or_blocked", *path])
                continue
            frames = [world(s, bridge[:n]) for n in range(len(path))]
            if any(t in f["on"] for t, f in zip(bridge, frames)):
                excluded.append(["already_implied", *path])
                continue
            emit("path", path, frames, seed=s, links=bridge,
                 aliases=[rows[i]["action"] != t for i, t in zip(path, bridge)],
                 assumed_event=rows[path[0]]["force"] != "effect")
            if rows[j]["force"] == "effect":
                extend(path, bridge)
    for i in sorted(graph):
        extend([i], [])

    for i, j in combinations(by_kind["scope"], 2):
        if rows[i]["types"]["scope"] != rows[j]["types"]["scope"]:
            continue
        s = base([i, j])
        if s:
            emit("coexistence", [i, j], [world(s)], seed=s)
        else:
            excluded.append(["disjoint_gates", i, j])

    for kind in ("window", "cap"):
        for i in by_kind[kind]:
            s = base([i])
            emit(kind, [i], [world(s)], seed=s, formula=rows[i]["types"][kind])
        for i, j in combinations(by_kind[kind], 2):
            a, b = [rows[n]["types"][kind] for n in (i, j)]
            if a[:2] != b[:2] or not relate.compatible([rows[i], rows[j]]):
                excluded.append(["different_frame", i, j])
                continue
            s = base([i, j])
            if not s:
                excluded.append(["disjoint_gates", i, j])
                continue
            if kind == "window":
                low = max(a[2], b[2])
                high = min((n for n in (a[3], b[3]) if n is not None), default=None)
                emit("intersection", [i, j], [world(s)], seed=s, ranges=[a,b],
                     first=low if high is None or low < high else None)
            else:
                emit("cap_order", [i, j], [world(s)], seed=s, amounts=[a, b],
                     same_base=a[3:] == b[3:])

    def edge(i):
        return rows[i]["types"]["grant"]

    def follow(ids):
        last = edge(ids[-1])
        for j in by_kind["grant"]:
            grant = edge(j)
            if j in ids or last[1] != grant[0] or grant[1] in {edge(i)[0] for i in ids}:
                continue
            if last[2] != grant[2]:
                excluded.append(["different_component", ids[-1], j])
                continue
            path = ids+[j]
            s = base(path)
            if not s:
                excluded.append(["disjoint_gates", *path])
                continue
            chain = [edge(i) for i in path]
            needs = list(reversed(range(len(path))))
            gaps = [i for i, e in enumerate(chain) if e[4] is not None and e[4] < needs[i]]
            allowed = sorted(set.intersection(*(set(e[3]) for e in chain)))
            unknown = [i for i, e in enumerate(chain) if e[4] is None and needs[i]]
            emit("delegation", path, [world(s)], seed=s, chain=chain, needs=needs,
                 gaps=gaps, unknown=unknown, purposes=allowed)
            if len(path) < 5:
                follow(path)
    for i in by_kind["grant"]:
        follow([i])
    for i, j in combinations(by_kind["grant"], 2):
        a, b = edge(i), edge(j)
        if a[0] != b[0] or a[2] != b[2] or a[1] == b[1]:
            continue
        for first, second in ((i, j), (j, i)):
            r = rows[second]
            variants = [(set(), {x}) for x in r["required"]]
            variants += [({x}, set()) for x in r["excluded"]]
            if r["any_of"]:
                variants.append((set(), set(r["any_of"])))
            for yes, no in variants:
                test = dict(r, required=sorted(yes), excluded=sorted(no), any_of=[])
                s = relate.witness([rows[first], test])
                if not s:
                    continue
                f = world(s)
                emit("recipient", [first, second], [f], seed=s,
                     grants=[edge(first), edge(second)])
                if f["valid"]:
                    break
    return dict(queries=output, excluded=excluded)


def equivalent(a, b, terms):
    return a in terms["concept"] and terms["concept"][a] == terms["concept"].get(b)
