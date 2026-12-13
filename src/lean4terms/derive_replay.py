"""Second evaluator. Does not import the solver or consult a hand-written conclusion."""
from itertools import combinations, product

from .studies import require


def active(r, yes, no):
    return (set(r["required"]) <= yes and set(r["excluded"]) <= no and
            (not r["any_of"] or bool(yes.intersection(r["any_of"]))))


def replay_cut(q, rules, yes, no, events):
    bans, source, end = rules[:-2], rules[-2], rules[-1]
    bridge, event = q["bridge"], q["event"]
    require(source["action"] == bridge and bridge in end["required"] and
            bridge not in yes | no and event in yes and
            not active(source, yes - {event}, no | {event}), "Circular or unnecessary classification")
    require(all(r["force"] == "ban" and r["action"] == bans[0]["action"] for r in bans),
            "Unrelated exception")
    origin = bans[0]["action"]
    require(events.get(origin, origin) == events.get(event, event) and source["force"] == "effect"
            and source["actor"] == bans[0]["actor"] and len({r["edition"] for r in rules}) == 1,
            "Disconnected event")
    permitted = set.union(*(set(r["excluded"]) for r in bans)) - set(
        source["excluded"] + end["excluded"] + q["other_disjuncts"])
    seen = set()
    for cell in q["lattice"]:
        xs = frozenset(cell["change"])
        seen.add(xs)
        on, off = yes | xs, no - xs
        require(xs <= permitted and active(source, on, off) and active(end, on | {bridge}, off)
                and cell["blocked"] == (not any(active(b, on, off) for b in bans))
                and cell["blocked"] == any(set(c) <= xs for c in q["cuts"]), "Exception boundary")
    require(len(seen) == 2**len(permitted), "Incomplete exception combinations")
    require(not active(end, yes, no) and q["cuts"], "Consequence assumed")
    for cut in q["cuts"]:
        extra = set(cut)
        pos, neg = yes | extra, no - extra
        require(extra <= no and active(source, pos, neg) and active(end, pos | {bridge}, neg),
                "Lost classification or consequence")
        require(all(set(r["excluded"]) & extra for r in bans), "Not a cut")
        for x in cut:
            require(any(active(r, pos - {x}, neg | {x}) for r in bans), "Redundant exception")


def replay_cash(q, rules):
    require(q["roles"] == [r["tags"]["money"] for r in rules], "Mismatched balance role")
    goals = set(q["roles"]) & {"debt", "empty", "pending"}
    require({frozenset(c["goals"]) for c in q["cases"]} ==
            {frozenset(g) for n in range(1, len(goals) + 1) for g in combinations(goals, n)},
            "Missing balance constraint")
    for cash, bill, later in product(range(6), range(6), range(4)):
        diff = cash - bill
        sign = -1 if diff < 0 else (1 if diff > 0 else 0)
        valid = {"debt": diff >= 0, "empty": diff <= 0, "pending": later == 0}
        for c in q["cases"]:
            prediction = sign in c["allowed"] and (not c["unposted_zero"] or not later)
            require(prediction == all(valid[k] for k in c["goals"]), "Bad monetary partition")
    # Compute the deltas from individual operations including refund and held cash.
    deltas = [dict(cash=-3, held=3), dict(metered=2), dict(metered=-2, invoiced=2),
              dict(held=-1, cash=-2, debited=3, invoiced=-3),
              dict(debited=-3, paid=3), dict(paid=-2, returned=2, cash=2)]
    require(q["invariants"], "Missing conservation test")
    for inv in q["invariants"]:
        for d in deltas:
            expected = (2 if inv["consumption"] and d == {"metered": 2} else 0)
            require(sum(d.get(k, 0) for k in inv["fields"]) == expected, "Failed movement")
    for t in q["traces"]:
        cash, used, billed, order, debited, paid = t["initial"], 0, 0, 0, 0, 0
        auth = False
        for event in t["path"]:
            if event == "authorize":
                auth = True
            elif event.startswith("consume "):
                amount = int(event.split()[1])
                require(amount > 0, "Invalid consumption")
                used += amount
            elif event == "post":
                billed, used = billed + used, 0
                require(billed == t["bill"], "Posting mismatch")
            elif event == "instruct":
                require(auth and order == 0 and billed > 0, "Unauthorized instruction")
                order = billed
            elif event == "debit":
                require(0 < order <= min(cash, billed), "Insufficient funds")
                cash, billed, debited, order = cash - order, billed - order, debited + order, 0
            elif event == "settle":
                require(debited > 0, "Nothing to settle")
                paid, debited = paid + debited, 0
            else:
                raise ValueError("Unknown event")
            require(cash + debited + paid == t["initial"], "Conservation violated")
        require(t["state"] == dict(cash=cash, metered=used, invoiced=billed, ordered=order,
                                   paid=paid) and not debited, "Ledger mismatch")
        require(t["blocked"] == ("debit" if order > cash else None), "Debit status")
        require(t["meets_offsets"] == (("empty" not in goals or cash <= billed) and
                ("debt" not in goals or billed <= cash) and ("pending" not in goals or not used)),
                "Incorrect terminal test")
    for i, j in q["indistinguishable"]:
        a, b = (q["traces"][n] for n in (i, j))
        require(all(a["state"][k] == b["state"][k] for k in ("cash", "invoiced")) and
                a["meets_offsets"] != b["meets_offsets"], "Bad hidden state")


def replay_time(q, rules):
    spans = [r["tags"]["time"] for r in rules]
    require(len({x[0] for x in spans}) == 1, "Different resources")
    floor = max((n for _, k, n in spans if k == "floor"), default=0)

    def allows(d, kind, n):
        return {"inside": True, "floor": d >= n, "expiry": d == floor + n,
                "before": d > n, "lastHours": 0 < d <= n}[kind]

    def contains(x, d):
        a, b = x
        return a <= d and (b is None or d < b)

    points = {0, floor, q["lower"]}
    points.update(x for pair in q["bounds"] for x in pair if x is not None)
    points.update(n + delta for _, _, n in spans for delta in (0, 1, floor, floor + 1))
    if q["upper"] is not None:
        points.add(q["upper"])
    for d in points:
        expect = all(allows(d, k, n) for _, k, n in spans)
        require(all(contains(x, d) for x in q["bounds"]) == expect ==
                contains((q["lower"], q["upper"]), d), "Window drift")

    def first(xs):
        return next((d for d in sorted({0, *(a for a, _ in xs)})
                     if all(contains(x, d) for x in xs)), None)

    for probe in q["samples"]:
        xs = q["bounds"] + [probe["window"]]
        require(first(xs) == probe["first"], "Wrong execution date")
        if probe["first"] is None:
            core = probe["minimal"]
            require(all(x in xs for x in core) and first(core) is None, "Unrelated time core")
            for i in range(len(core)):
                require(first(core[:i] + core[i+1:]) is not None, "Nonminimal time core")


def replay_grants(q, rules):
    links = [r["tags"]["edge"] for r in rules[:-1]]
    require(q["scope"] == links[0][2] and rules[0]["edition"] == rules[-1]["edition"]
            and links[0][0] == "owner" and all(a[1] == b[0] for a, b in zip(links, links[1:]))
            and q["hops"] == len(links) and q["depth"] == rules[-1]["tags"]["limit"],
            "Unconnected grants")
    require(q["required"] == list(reversed(range(len(links)))), "Missing grant depth")
    for c in q["cases"]:
        path, u = c["path"], c["demand"]
        require(len(path) == len(links), "Hop count")
        if c["mode"] == "local":
            require(path[0]["depth"] == q["depth"], "Invented delegation")
        violations = []
        for i, edge in enumerate(path):
            check = dict(issuer=edge["issuer"] == (path[i-1]["holder"] if i else 0),
                         **{k: edge[k] == u[k] for k in ("work", "component", "region", "platform")},
                         adapt=edge["adapt"] or not u["adapt"],
                         embedded=u["embedded"] or not edge["embedded"],
                         period=edge["start"] <= u["time"] < edge["end"],
                         revoked=edge["revoked"] is None or u["time"] < edge["revoked"],
                         depth=edge["depth"] + i + 1 >= len(links))
            violations.extend([i, k] for k, ok in check.items() if not ok)
        if path[-1]["holder"] != len(links):
            violations.append([len(path), "target"])
        require(c["gap"] == next(iter(violations), None), "Incorrect first gap")


def replay(rows, result, events=None):
    for q in result["candidates"]:
        rs = [rows[i] for i in q["ids"]]
        yes, no = (set(q["support"][k]) for k in ("on", "off"))
        require(rs and not yes.intersection(no) and all(len({r.get(k) for r in rs}) == 1
                for k in ("space", "object", "purpose", "channel", "period")) and
                len({r["reading"] for r in rs} - {"common"}) <= 1, "Inconsistent context")
        family = q["family"]
        require(all(active(r, yes, no) for r in (rs[:-1] if family == "propagation" else rs)),
                "Unreachable gate")
        if family == "propagation":
            replay_cut(q, rs, yes, no, events or {})
        elif family == "residual":
            x = q["atom"]
            require(all(rs[0][k] == rs[1][k] for k in ("edition", "force", "actor", "counterpart", "action"))
                    and x in rs[0]["excluded"] and active(rs[1], yes | {x}, no - {x}),
                    "No residual branch")
        elif family == "money":
            replay_cash(q, rs)
        elif family == "time":
            replay_time(q, rs)
        elif family == "grant":
            replay_grants(q, rs)
        else:
            raise ValueError("Unrecognized family")
