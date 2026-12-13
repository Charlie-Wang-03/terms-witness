"""Finite searches over typed projections exported by the Lean rulebooks."""
from collections import deque
from itertools import product


def explore(edges, start, target, *, possible=False, controller=None):
    """Breadth-first search to closure. Tree indices refer to the unfiltered input."""
    outgoing, excluded = {}, {}
    for i, e in enumerate(edges):
        if controller is not None and e["control"] != controller:
            excluded[str(i)] = "other_controller"
        elif e["enabled"] is False:
            excluded[str(i)] = "disabled"
        elif e["enabled"] is None and not possible:
            excluded[str(i)] = "unconfirmed"
        else:
            outgoing.setdefault(e["src"], []).append((i, e["dst"]))
    paths = {start: []}
    queue, tree = deque([start]), []
    while queue:
        src = queue.popleft()
        for index, dst in outgoing.get(src, ()):
            if dst not in paths:
                paths[dst] = paths[src] + [index]
                queue.append(dst)
                tree.append(index)
    for src in outgoing.keys() - paths.keys():
        for i, _ in outgoing[src]:
            excluded[str(i)] = "source_unreachable"
    return dict(start=start, target=target, possible=possible, controller=controller, tree=tree,
                closure=list(paths), path=paths.get(target), excluded=excluded)


def conflict(positions):
    positive = {"permit": "forbid", "require": "forbid", "assure": "deny"}
    for (i, a), (j, b) in product(enumerate(positions), repeat=2):
        if positive.get(a["kind"]) != b["kind"]:
            continue
        for field in ("actor", "action", "object", "window"):
            if a[field] != b[field]:
                status = "different_" + field
                break
        else:
            guards = a["applies"], b["applies"]
            status = "inactive" if False in guards else "unknown" if None in guards else "overlap"
        yield dict(family="conflict", status=status, indices=[i, j])


def joint(domain, duties):
    """Intersect active constraints. Minimize a failure by deletion, not cardinality."""
    active = [i for i, d in enumerate(duties) if d["applies"] is True]
    possible = [i for i, d in enumerate(duties) if d["applies"] is not False]

    def choices(ids):
        return [p for p in domain if all(p in duties[i]["accepts"] for i in ids)]

    row = dict(family="joint", active=active, possible=possible, plans=[])
    if len(possible) < 2:
        row.update(status="inactive")
    elif len(active) >= 2 and not choices(active):
        core = active.copy()
        for i in active:
            if not choices([j for j in core if j != i]):
                core.remove(i)
        row.update(status="infeasible", core=core,
                   without={str(i): choices([j for j in core if j != i])[0] for i in core})
    elif len(active) < 2 or not choices(possible):
        row.update(status="unknown")
    else:
        row.update(status="feasible", plans=choices(possible))
    return row


def chain(grants, demand):
    """An onward chain needs use AND delegation for the exact same scoped component."""
    edges, reasons = [], {}
    for i, grant in enumerate(grants):
        flags = grant["use"], grant["delegate"]
        if grant["scope"] != demand["scope"]:
            reasons[str(i)] = "different_scope"
            enabled = False
        elif False in flags:
            reasons[str(i)] = "no_base_use" if flags[0] is False else "no_delegation"
            enabled = False
        elif None in flags:
            reasons[str(i)] = "unknown_authority"
            enabled = None
        else:
            enabled = True
        edges.append(dict(src=grant["issuer"], dst=grant["recipient"], enabled=enabled,
                          control=grant["scope"], norm=grant["norm"]))
    return edges, reasons


def solve(sample):
    """No company, clause ID or expected outcome enters the matching logic."""
    proofs = []

    def classify(edges, start, target, yes, no, holder=None):
        bounds = [(yes, explore(edges, start, target)),
                  ("unknown", explore(edges, start, target, possible=True))]
        if holder is not None:
            bounds.insert(0, ("unilateral", explore(edges, start, target, controller=holder)))
        proofs.append([b["tree"] for _, b in bounds])
        status = next((name for name, b in bounds if b["path"] is not None), no)
        return status, dict(bounds)

    start, trace = classify(sample["introSteps"], "initial", "trigger", "active", "unreachable")
    rows = []
    if start != "active":
        rows.append(dict(family="trigger", status=start))
    else:
        rows.extend(conflict(sample["positions"]))
        if sample["duties"]:
            rows.append(joint(sample["domain"], sample["duties"]))
        for i, g in enumerate(sample["goals"]):
            status, checks = classify(sample["edges"], "trigger", g["target"],
                                      "cooperative", "blocked", g["holder"])
            rows.append(dict(family="reachability", status=status, indices=[i], graphs=checks))
        for i, d in enumerate(sample["demands"]):
            edges, reasons = chain(sample["grants"], d)
            status, checks = classify(edges, d["root"], d["target"], "covered", "gap")
            rows.append(dict(family="delegation", status=status, indices=[i],
                             graphs=checks, exclusions=reasons))
    if not rows:
        raise ValueError("No property candidates for " + sample["name"])
    return dict(trigger=trace, trees=proofs, results=rows)
