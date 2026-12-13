"""Relational searches. Inputs are directed rules and local semantic annotations only."""
from collections import defaultdict
from itertools import combinations, product

from . import constraints

# One action or one factual atom per entry. No edition, clause, result or pair identifiers.
# Treating service and entitlement as the same object is conditional throughout.
EVENT = {"转让付费服务": "transfer", "转让权益": "transfer",
         "许可他人使用已购权益": "license", "许可权益": "license",
         "转移权益": "transfer", "转移许可": "assign_license"}
# Each role describes a single leg or predicate. A money amount is never a Boolean fact.
ACCOUNT = {"按周期计量出账": "invoice", "按账单扣余额": "debit", "足额支付": "pay",
           "清空余额": "empty", "清偿欠款": "debt", "结清待付费用": "pending"}
# All offsets share an externally supplied origin. Relative days are discrete, excluding
# the upper endpoint. Same-day automatic purge is an explicit, stricter interpretation.
CLOCK = {"保留十五日": ("copy", "floor", 15),
         "自动清除客户内容": ("copy", "expiry", 0),
         "自动清除客户数据": ("data", "expiry", 0),
         "清除缓存": ("cache", "expiry", 0), "清除备份": ("backup", "expiry", 0),
         "届满前退订": ("cancel", "before", 0),
         "延至下期届满": ("cancel", "lastHours", 24)}
# A permission is a candidate offer. Delegation restrictions are separate evidence.
EDGE = {"个人使用素材": ("owner", "creator", "personal"),
        "有限商用素材": ("owner", "creator", "commercial"),
        "多层再许可": ("creator", "provider", "onward"),
        "分许可": ("creator", "provider", "onward"),
        "再许可": ("creator", "provider", "onward"),
        "授权第三方使用": ("provider", "third", "related")}


def annotate(r):
    act, force = r["action"], r["force"]
    tags = {}
    if r["way"] != "direct":
        return tags
    user = (r["actor"], r["counterpart"]) == ("user", "provider")
    provider = (r["actor"], r["counterpart"]) == ("provider", "user")
    if not (user or provider):
        return tags
    if act in ACCOUNT and force == "duty" and provider == (ACCOUNT[act] in {"invoice", "debit"}):
        tags["money"] = ACCOUNT[act]
    if (act in CLOCK and user == (CLOCK[act][0] == "cancel")
            and force == ("effect" if CLOCK[act][1] == "lastHours" else "duty")):
        if CLOCK[act][1] != "lastHours" or "最后二十四小时退订" in r["required"]:
            tags["time"] = list(CLOCK[act])
    if provider and act == "删除内容" and force == "duty" and "静默期" in r["required"]:
        tags["time"] = ["copy", "inside", 0]
    if act in EDGE and force == "permission" and user == (EDGE[act][0] == "owner"):
        tags["edge"] = list(EDGE[act])
    if user and act == "再许可" and force == "ban":
        tags["limit"] = 0
    return tags


def inputs(rules, editions):
    # A shared namespace is a candidate join, never evidence of account or actor identity.
    products = {}
    for r in rules:
        service = editions[r["edition"]]["service"].rsplit("/", 1)[0]
        yield {k: r[k] for k in ("edition", "actor", "counterpart", "force", "action", "way",
                                  "reading", "required", "excluded", "any_of",
                                  "object", "purpose", "channel", "period")} | dict(
            space=products.setdefault(service, len(products)), tags=annotate(r))


def blind(rows):
    """Intern action and factual symbols together. Keep only equality and local types."""
    fields = ("required", "excluded", "any_of")
    vocab = {x for r in rows for x in [r["action"], *(v for k in fields for v in r[k])]}
    codes = {x: f"@{i:06d}" for i, x in enumerate(sorted(vocab))}
    anon = [dict(r, action=codes[r["action"]], **{k: [codes[x] for x in r[k]] for k in fields})
            for r in rows]
    events = {codes[x]: label for x, label in EVENT.items() if x in codes}
    return dict(rows=anon, events=events), {v: k for k, v in codes.items()}


def restore(value, labels):
    if isinstance(value, list):
        return [restore(v, labels) for v in value]
    if isinstance(value, dict):
        return {k: restore(v, labels) for k, v in value.items()}
    return labels.get(value, value)


def compatible(rs):
    return (len({r["reading"] for r in rs} - {"common"}) <= 1 and
            all(len({r.get(k) for r in rs}) == 1 for k in ("space", "object", "purpose", "channel", "period")))


def witness(rs, extra=()):
    """Least positive support for a conjunction of open gates, with explicit negatives."""
    if not compatible(rs):
        return None
    off = {x for r in rs for x in r["excluded"]}
    fixed = set(extra).union(*(r["required"] for r in rs))
    if fixed & off:
        return None
    choices = [sorted(set(r["any_of"]) - off) for r in rs
               if r["any_of"] and not fixed.intersection(r["any_of"])]
    best = min((sorted(fixed.union(c)) for c in product(*choices)), default=None,
               key=lambda s: (len(s), s))
    if best is not None:
        return dict(on=best, off=sorted(off))


def minimal_sets(family):
    """Inclusion-minimal transversals of all disjunctive sets of exceptions."""
    cuts = {frozenset()}
    for choices in family:
        expanded = {cut | {x} for cut in cuts for x in choices}
        cuts = {cut for cut in expanded if not any(other < cut for other in expanded)}
    return sorted((sorted(t) for t in cuts), key=lambda xs: (len(xs), xs))


def exceptions(rows, emit, skip, events):
    groups, consumers, classifiers = defaultdict(list), defaultdict(list), defaultdict(list)
    for i, r in enumerate(rows):
        if r["way"] != "direct":
            continue
        e = r["edition"]
        if r["force"] in ("ban", "effect", "power", "duty"):
            groups[e, r["actor"], r["counterpart"], r["force"], r["action"]].append(i)
        if r["force"] == "effect":
            for atom in r["any_of"] + r["required"]:
                classifiers[e, atom].append(i)
        if r["force"] in ("effect", "power", "duty"):
            for atom in r["required"]:
                consumers[e, atom].append(i)

    for (e, actor, _, force, act), group in groups.items():
        if not any(rows[i]["excluded"] for i in group):
            continue
        views = sorted({rows[i]["reading"] for i in group} - {"common"}) or ["common"]
        for view in views:
            ids = [i for i in group if rows[i]["reading"] in ("common", view)]
            rules = [rows[i] for i in ids]
            if len(ids) > 1:
                # Does lifting just one ground leave a different active ground?
                for a in ids:
                    for atom in rows[a]["excluded"]:
                        for b in ids:
                            if a == b:
                                continue
                            w = witness([rows[a], rows[b]])
                            if not w or atom in rows[b]["excluded"]:
                                skip("exception", [a, b], "not_separable", atom)
                                continue
                            emit("residual", [a, b], w, atom=atom)
            if force != "ban":
                continue
            # Exception cuts, performed event -> classification -> consequence.
            # Isolate the event by keeping competing disjuncts false in this explanation.
            for (edition, atom), sources in classifiers.items():
                if e != edition or events.get(atom, atom) != events.get(act, act):
                    continue
                for source in sources:
                    c = rows[source]
                    if (c["actor"], c["counterpart"]) != (actor, rows[ids[0]]["counterpart"]):
                        continue
                    for end in consumers[e, c["action"]]:
                        chain = [*ids, source, end]
                        if end == source or {rows[end]["actor"], rows[end]["counterpart"]} != {
                                actor, c["counterpart"]}:
                            continue
                        others = sorted(set(c["any_of"]) - {atom}) if atom in c["any_of"] else []
                        guard = dict(c, excluded=c["excluded"] + others)
                        w = witness(rules + [guard, rows[end]], [atom])
                        if not w:
                            skip("propagation", chain, "incompatible_gates", atom)
                            continue
                        cuts = minimal_sets(r["excluded"] for r in rules)
                        viable = [cut for cut in cuts if not set(cut).intersection(guard["excluded"]
                                  + rows[end]["excluded"] + w["on"])]
                        if not viable:
                            skip("propagation", chain, "no_independent_cut", atom)
                            continue
                        if c["action"] in guard["required"] + guard["any_of"] + [atom] or any(
                                c["action"] in r["required"] + r["any_of"] for r in rules):
                            skip("propagation", chain, "circular_support")
                            continue
                        w["on"].remove(c["action"])
                        # Predict the entire Boolean boundary under the chosen event.
                        # A cut blocks this ground only, leaving independent grounds intact.
                        variables = sorted(set().union(*(r["excluded"] for r in rules)) -
                                           set(guard["excluded"] + rows[end]["excluded"]))
                        lattice = [dict(change=list(xs), blocked=any(set(c) <= set(xs) for c in viable))
                                   for n in range(len(variables)+1) for xs in combinations(variables, n)]
                        emit("propagation", chain, w, event=atom, cuts=viable, lattice=lattice,
                             bridge=c["action"], other_disjuncts=others)


def money(rows, idx, emit, skip):
    for space, nodes in idx.items():
        roles = defaultdict(list)
        for i in nodes:
            roles[rows[i]["tags"]["money"]].append(i)
        # Infer the constraints independently; a surplus may be allowed, or a deficit.
        needs = [k for k in ("debt", "empty", "pending") if roles[k]]
        if not roles["debit"] or not roles["invoice"] or not needs:
            skip("money", nodes, "missing_flow_or_target")
            continue
        origins = [k for k in ("invoice", "debit", "pay") if roles[k]]
        for ids in product(*(roles[k] for k in origins + needs)):
            w = witness([rows[i] for i in ids])
            if not w:
                skip("money", list(ids), "incompatible_gates")
                continue
            # Generate every single objective and the intersection, without assuming
            # sufficient cash. pending refers to unposted charges, a disclosed reading.
            emit("money", list(ids), w, roles=origins + needs, cases=constraints.account(needs),
                 **constraints.traces(needs))


def windows(rows, idx, emit, skip):
    for space, nodes in idx.items():
        for i, j in combinations(nodes, 2):
            a, b = [rows[n]["tags"]["time"] for n in (i, j)]
            if a[0] != b[0] or rows[i]["actor"] != rows[j]["actor"]:
                skip("time", [i, j], "distinct_object_or_actor")
                continue
            kinds = {a[1], b[1]}
            if kinds not in ({"inside", "floor"}, {"inside", "expiry"}, {"before", "lastHours"}):
                skip("time", [i, j], "no_independent_window")
                continue
            ids = [i, j]
            if "expiry" in kinds:
                floors = [x for x in nodes if rows[x]["tags"]["time"][:2] == [a[0], "floor"]
                          and rows[x]["actor"] == rows[i]["actor"]]
                if len(floors) != 1:
                    skip("time", ids, "unbound_expiry")
                    continue
                ids.append(floors[0])
            w = witness([rows[x] for x in ids])
            if not w:
                skip("time", ids, "incompatible_gates")
                continue
            spans = [rows[x]["tags"]["time"] for x in ids]
            emit("time", ids, w, **constraints.timing(spans))


def grants(rows, idx, emit, skip):
    for space, nodes in idx.items():
        edges = defaultdict(list)
        limits = []
        for i in nodes:
            tags = rows[i]["tags"]
            if "edge" in tags:
                edges[tags["edge"][0]].append(i)
            if "limit" in tags:
                limits.append(i)

        def extend(at, path, seen):
            for i in edges[at]:
                target = rows[i]["tags"]["edge"][1]
                ids = [*path, i]
                if target in seen:
                    skip("grant", ids, "cycle")
                    continue
                w = witness([rows[x] for x in ids])
                if not w:
                    skip("grant", ids, "incompatible_gates")
                    continue
                if len(ids) >= 2:
                    relevant = [j for j in limits if rows[j]["edition"] == rows[ids[0]]["edition"]
                                and rows[j]["actor"] == rows[ids[0]]["actor"]]
                    if not relevant:
                        skip("grant", ids, "upstream_depth_unknown")
                    for j in relevant:
                        support = witness([rows[x] for x in ids + [j]])
                        if support:
                            emit("grant", ids + [j], support, hops=len(ids),
                                 scope=rows[ids[0]]["tags"]["edge"][2], depth=rows[j]["tags"]["limit"],
                                 **constraints.routes(len(ids), rows[j]["tags"]["limit"]))
                        else:
                            skip("grant", ids + [j], "limit_not_established")
                extend(target, ids, seen | {target})

        if not edges["owner"]:
            skip("grant", nodes, "owner_evidence_missing")
        extend("owner", [], {"owner"})


def search(rows, events=EVENT):
    results, excluded = [], []
    index = {t: defaultdict(list) for t in ("money", "time", "grant")}
    for i, r in enumerate(rows):
        for tag in r["tags"]:
            family = "grant" if tag in ("edge", "limit") else tag
            index[family][r["space"]].append(i)

    def emit(family, ids, support, **payload):
        results.append(dict(family=family, ids=ids, support=support, **payload))

    def skip(family, ids, reason, atom=None):
        excluded.append(dict(family=family, ids=ids, reason=reason, atom=atom))

    exceptions(rows, emit, skip, events)
    money(rows, index["money"], emit, skip)
    windows(rows, index["time"], emit, skip)
    grants(rows, index["grant"], emit, skip)
    return dict(candidates=results, excluded=excluded)
