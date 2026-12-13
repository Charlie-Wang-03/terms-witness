"""Synthesis over facts, nonnegative account units, discrete intervals and directed grants."""
from itertools import combinations, product


def financial(goals, cash, billed, unposted):
    offset = min(cash, billed)
    left = {"debt": billed - offset, "empty": cash - offset, "pending": unposted}
    return all(left[g] == 0 for g in goals)


def account(needs):
    # Infer the admissible cells, then prove the partition on *unbounded* naturals in Lean.
    cases = []
    for n in range(1, len(needs) + 1):
        for subset in combinations(needs, n):
            cells = {}
            for cash, billed, unposted in product(range(4), range(1, 4), range(3)):
                sign = (cash > billed) - (cash < billed)
                key = sign, unposted == 0
                result = financial(subset, cash, billed, unposted)
                if key in cells and cells[key] != result:
                    raise ValueError("insufficient balance partition")
                cells[key] = result
            signs = [s for s in (-1, 0, 1) if cells[s, True]]
            cases.append(dict(goals=list(subset), allowed=signs,
                              unposted_zero=not any(cells[s, False] for s in signs)))
    return cases


def invariants():
    """Search binary linear forms on ledger movements, including metering inflow.
    Unit impulses propose candidates only. Lean checks all actual book transitions."""
    fields = ("cash", "held", "metered", "invoiced", "debited", "paid", "returned")
    moves = [(("cash",), ("held",)), (("metered",), ("invoiced",)),
             (("debited",), ("paid",)), (("paid",), ("cash", "returned")),
             (("cash", "invoiced"), ("debited",)), (("held", "invoiced"), ("debited",))]
    found = []
    for bits in product((0, 1), repeat=len(fields)):
        w = dict(zip(fields, bits))
        if not any(bits):
            continue
        if all(sum(w[k] for k in left) == sum(w[k] for k in right) for left, right in moves):
            found.append(dict(fields=[k for k in fields if w[k]], consumption=bool(w["metered"])))
    return found


def traces(needs):
    """Finite reachability, one bill. Never debit partially in the execution model."""
    found = {}
    for cash, billed, pending in product(range(4), range(1, 4), range(3)):
        path = ["authorize", f"consume {billed}", "post"]
        if pending:
            path.append(f"consume {pending}")
        path.append("instruct")
        ok = cash >= billed
        if ok:
            path.extend(("debit", "settle"))
        gap = ("insufficient" if not ok else "surplus" if cash > billed else "exact")
        state = dict(cash=cash - billed if ok else cash, invoiced=0 if ok else billed,
                     metered=pending, paid=billed if ok else 0, ordered=0 if ok else billed)
        closed = financial(needs, cash, billed, pending)
        found.setdefault((gap, bool(pending)), dict(initial=cash, bill=billed, path=path,
                         blocked=None if ok else "debit", state=state, meets_offsets=closed))
    result = list(found.values())
    hidden = [[i, j] for i, j in combinations(range(len(result)), 2)
              if all(result[i]["state"][k] == result[j]["state"][k] for k in ("cash", "invoiced"))
              and result[i]["meets_offsets"] != result[j]["meets_offsets"]]
    return dict(traces=result, indistinguishable=hidden, invariants=invariants())


def interval(bounds):
    lower = max([0] + [a for a, _ in bounds])
    ends = [b for _, b in bounds if b is not None]
    upper = min(ends, default=None)
    return lower if upper is None or lower < upper else None


def timing(spans):
    floors = [v for _, k, v in spans if k == "floor"]
    bounds = []
    for _, k, value in spans:
        if k == "floor":
            bounds.append([value, None])
        elif k == "expiry":
            at = max(floors) + value
            bounds.append([at, at + 1])
        elif k == "before":
            bounds.append([value + 1, None])
        elif k == "lastHours":
            bounds.append([1, value + 1])
    lo = max(a for a, _ in bounds)
    hi = min((b for _, b in bounds if b is not None), default=None)
    # Discover distinguishing schedules near changes of membership, not from calendar examples.
    endpoints = {0, lo, *([hi] if hi is not None else [])}
    points = sorted({n + d for n in endpoints for d in (-1, 0, 1, 2) if n + d >= 0})
    samples = {}
    for start, stop in combinations(points, 2):
        plan = interval(bounds + [[start, stop]])
        position = "before" if stop <= lo else "after" if hi is not None and hi <= start else "inside"
        if position in samples:
            continue
        conflict = []
        if plan is None:
            conflict = bounds + [[start, stop]]
            for b in conflict.copy():
                test = conflict.copy()
                test.remove(b)
                if interval(test) is None:
                    conflict = test
        samples[position] = dict(window=[start, stop], first=plan, minimal=conflict)
    return dict(lower=lo, upper=hi, bounds=bounds, samples=list(samples.values()),
                unit="relative_day" if floors else "hours_remaining")


def first_gap(edges, demand, owner, target):
    current = owner
    for j, e in enumerate(edges):
        if e["issuer"] != current:
            return [j, "issuer"]
        for key in ("work", "component", "region", "platform"):
            if e[key] != demand[key]:
                return [j, key]
        if demand["adapt"] and not e["adapt"]:
            return [j, "adapt"]
        if e["embedded"] and not demand["embedded"]:
            return [j, "embedded"]
        if not (e["start"] <= demand["time"] < e["end"]):
            return [j, "period"]
        if e["revoked"] is not None and e["revoked"] <= demand["time"]:
            return [j, "revoked"]
        if e["depth"] < len(edges) - j - 1:
            return [j, "depth"]
        current = e["holder"]
    return None if current == target else [len(edges), "target"]


def routes(hops, depth):
    """Normalize a request, then vary one property at a time on a sufficient path.
    These certificates are conditional comparisons, not evidence of a real grant."""
    use = dict(work=1, component=1, platform=1, region="CN", adapt=False, embedded=True, time=1)
    path = [dict(issuer=i, holder=i + 1, work=1, component=1, platform=1, region="CN",
                 adapt=False, embedded=True, start=0, end=2, revoked=None, depth=hops - i - 1)
            for i in range(hops)]
    local = [dict(path[0], depth=depth), *path[1:]]
    cases = []

    def add(mode, edges, demand=use):
        cases.append(dict(mode=mode, path=edges, demand=demand,
                          gap=first_gap(edges, demand, 0, hops)))

    add("local", local)
    add("independent", path)
    for i in range(hops):
        for field, value in (("revoked", use["time"]), ("component", 2), ("issuer", hops + 1)):
            variant = path.copy()
            variant[i] = dict(variant[i], **{field: value})
            add(field, variant)
    for field, val in (("platform", 2), ("region", "Other"), ("adapt", True),
                       ("embedded", False), ("time", 2)):
        add(field, path, dict(use, **{field: val}))
    # Find least sufficient depth per grant by varying it independently.
    required = []
    for i in range(hops):
        for d in range(hops + 1):
            variant = path.copy()
            variant[i] = dict(variant[i], depth=d)
            if first_gap(variant, use, 0, hops) is None:
                required.append(d)
                break
    return dict(cases=cases, required=required, unknown_if_incomplete=cases[0]["gap"] is not None)
