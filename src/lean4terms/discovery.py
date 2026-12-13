"""Finite discovery over anonymous, individually sourced rules.

Only the adapter knows document identities. Each fact is one Boolean coordinate in
a local slice. No assertion that all valuations occur in a deployed product.
"""
from collections import defaultdict
from itertools import combinations

from .finite import solve

LIMIT = 10
FIELDS = ("required", "excluded", "any_of")
POSITIVE = {"permission": "permit", "duty": "require", "claim": "require"}


def parties(r):
    if r["force"] == "claim":
        return r["counterpart"], r["actor"]
    return r["actor"], r["counterpart"]


def key(r):
    return (*parties(r), r["action"], r["way"])


def facts(r):
    return {a for field in FIELDS for a in r[field]}


def accepts(r, on):
    return (set(r["required"]) <= on and not on.intersection(r["excluded"]) and
            (not r["any_of"] or bool(on.intersection(r["any_of"]))))


def compatible(x, y):
    return x == y or "common" in (x, y)


def index(rules):
    fields = defaultdict(lambda: defaultdict(list))
    for i, r in enumerate(rules):
        for attr, term in zip(("actor", "toward", "action", "way"), key(r)):
            fields[attr][term].append(i)
        for attr in ("edition", "force", "reading", "object", "purpose", "period", "channel"):
            fields[attr][r[attr]].append(i)
        for axis, terms in r.get("facets", {}).items():
            for term in terms:
                fields[axis][term].append(i)
        for fact in sorted(facts(r)):
            fields["fact"][fact].append(i)
    return {k: dict(v) for k, v in fields.items()}


def table(rules, ids):
    atoms = sorted(set().union(*(facts(rules[i]) for i in ids)))
    t = dict(ids=list(ids), atoms=atoms)
    if len(atoms) > LIMIT:
        return dict(t, status="budget")
    active = [[] for _ in ids]
    invalid = []
    laws = sorted({tuple(pair) for i in ids for pair in rules[i].get("implies", [])
                   if pair[1] in atoms})
    for mask in range(1 << len(atoms)):
        on = {a for j, a in enumerate(atoms) if mask & (1 << j)}
        if any(a in on and b not in on for a, b in laws):
            invalid.append(mask)
            continue
        for p, i in enumerate(ids):
            if accepts(rules[i], on):
                active[p].append(mask)
    return dict(t, status="enumerated", active=active, laws=laws, invalid=invalid)


def least(xs):
    return min(xs, key=lambda m: (m.bit_count(), m), default=None)


def relation(before, after):
    lost, gained = sorted(before - after), sorted(after - before)
    kind = ("incomparable" if lost and gained else "narrower" if lost else
            "wider" if gained else "equivalent")
    return dict(status=kind, lost=lost, gained=gained, retained=sorted(before & after),
                lostWitness=least(lost), gainedWitness=least(gained))


def differences(t, before, after):
    def union(positions):
        return set().union(*(t["active"][i] for i in positions))
    return dict(left=before, right=after, **relation(union(before), union(after)))


def pivots(t, positions):
    active = set().union(*(t["active"][i] for i in positions))
    for j, atom in enumerate(t["atoms"]):
        signal = 1 << j
        pairs = [(m, m ^ signal) for m in sorted(active) if m ^ signal not in active and m ^ signal not in t["invalid"]]
        if pairs:
            a, b = min(pairs, key=lambda p: (sum(x.bit_count() for x in p), p))
            yield dict(hidden=atom, yes=a, no=b, pairs=len(pairs))


def sample():
    return dict(introSteps=[dict(src="initial", dst="trigger", control="context",
                                 enabled=True, norm="input")], positions=[], goals=[], edges=[],
                duties=[], domain=[], grants=[], demands=[])


def edge(i, src, dst, controller, enabled=True):
    return dict(norm=str(i), src=src, dst=dst, control=controller, enabled=enabled)


def analyze(rules, profiles):
    idx = index(rules)
    tables, tasks, excluded = [], [], []
    cache = {}

    def slice_for(ids):
        ids = tuple(ids)
        if ids not in cache:
            cache[ids] = len(tables)
            tables.append(table(rules, ids))
        return cache[ids], tables[cache[ids]]

    def skip(family, ids, reason):
        excluded.append(dict(family=family, ids=list(ids), reason=reason))

    def add(family, ids, **data):
        n, t = slice_for(ids)
        if t["status"] != "enumerated":
            skip(family, ids, "budget")
            return
        task = dict(family=family, table=n,
                    origin="capacity_control" if data.get("controlOnly") else "generated", **data)
        if "sample" in task:
            task["certificate"] = solve(task["sample"])
        tasks.append(task)

    def comparable(i, j):
        a, b = rules[i], rules[j]
        if a["edition"] != b["edition"]:
            return "separate_bindings"
        if a["way"] != b["way"]:
            return "different_way"
        if parties(a) != parties(b):
            return "party_identity_unproved"
        if not compatible(a["reading"], b["reading"]):
            return "alternative_readings"
        for field in ("object", "period", "channel", "purpose"):
            if a[field] != b[field]:
                return field + "_identity_unproved"

    # Closed comparisons are conditional on no verified superseding authority.
    # A priority instruction without the competing rule cannot settle a collision.
    for i in idx["force"].get("priority", []):
        skip("priority", [i], "competing_rule_unbound")

    # Every rule enters a policy group, even if it has no opposite or peer.
    groups = defaultdict(list)
    for i, r in enumerate(rules):
        groups[(r["edition"], key(r), r["force"])].append(i)
    for ids in groups.values():
        _, t = slice_for(ids)
        if "active" not in t:
            skip("policy", ids, "budget")
            continue
        views = sorted({rules[i]["reading"] for i in ids} - {"common"}) or ["common"]
        branches = {v: [p for p, i in enumerate(ids) if compatible(v, rules[i]["reading"])]
                    for v in views}
        for view, ps in branches.items():
            add("observation", ids, reading=view, positions=ps, pivots=list(pivots(t, ps)))
            # Deleting one ground tests redundancy of the disjunction, not legal equivalence.
            if len(ps) > 1:
                for p in ps:
                    add("revision", ids, reading=view, edit="drop_ground", removed=ids[p],
                        **differences(t, ps, [q for q in ps if q != p]))
        for x, y in combinations(views, 2):
            add("reading", ids, views=[x, y], **differences(t, branches[x], branches[y]))

    # Different contracts can be compared structurally, never merged as one binding.
    for ids in idx["action"].values():
        for i, j in combinations(ids, 2):
            a, b = rules[i], rules[j]
            forces = {a["force"], b["force"]}
            if "ban" in forces and forces.intersection(POSITIVE):
                reason = comparable(i, j)
                if reason:
                    skip("conflict", [i, j], reason)
                else:
                    _, t = slice_for([i, j])
                    if "active" not in t:
                        skip("conflict", [i, j], "budget")
                        continue
                    u, v = map(set, t["active"])
                    overlap = u & v
                    w = least(overlap or u or v)
                    if w is None:
                        skip("conflict", [i, j], "empty_guards")
                        continue
                    s = sample()
                    for p, r in enumerate((a, b)):
                        s["positions"].append(dict(norm=str((i, j)[p]),
                            kind=POSITIVE.get(r["force"], "forbid"), actor=parties(r)[0],
                            action=r["action"], object=r["object"], window=r["period"],
                            applies=w in t["active"][p]))
                    add("conflict", [i, j], sample=s, witness=w, overlap=sorted(overlap),
                        status="conditional_overlap" if overlap else "disjoint_guards",
                        core=[i, j] if overlap else [], without=[[j], [i]] if overlap else [])
                    if overlap:
                        ban = v if b["force"] == "ban" else u
                        plus = u if b["force"] == "ban" else v
                        # Hypothetical exception for precisely the overlap.
                        add("repair", [i, j], edit="except_positive", banIndex=int(b["force"] == "ban"), residual=sorted((ban-plus)&plus),
                            **relation(ban, ban-plus))
            if forces == {"duty", "disclaimer"}:
                skip("conflict", [i, j], "no_guarantee_is_not_prohibition")
            if a["edition"] == b["edition"] or key(a) != key(b):
                continue
            if forces == {"permission", "duty"} or forces == {"permission", "ban"}:
                _, t = slice_for([i, j])
                if "active" not in t:
                    skip("contrast", [i, j], "budget")
                    continue
                common = set.intersection(*map(set, t["active"]))
                add("contrast", [i, j], context="different_contracts", common=sorted(common),
                    witness=least(common), **differences(t, [0], [1]))

    # Same product, region and operator, with explicit effective dates only.
    for e, profile in enumerate(profiles):
        earlier = [j for j, p in enumerate(profiles) if p["lineage"] == profile["lineage"]
                   and p["effective"] and profile["effective"] and p["effective"] < profile["effective"]]
        if not earlier:
            skip("version", idx.get("edition", {}).get(e, []), "no_comparable_predecessor")
        for prev in earlier:
            for (edition, sig, force), right in groups.items():
                if edition != e:
                    continue
                left = groups.get((prev, sig, force))
                if not left or any(rules[i]["reading"] != "common" for i in left + right):
                    skip("version", right, "unpaired_or_reading_unresolved")
                    continue
                ids = left + right
                _, t = slice_for(ids)
                if "active" not in t:
                    skip("version", ids, "budget")
                    continue
                add("version", ids, **differences(t, list(range(len(left))),
                                                  list(range(len(left), len(ids)))))
            for (edition, sig, force), left in groups.items():
                if edition == prev and (e, sig, force) not in groups:
                    skip("version", left, "unpaired_old_ground")

    # Join duties on an explicit common trigger. Plans 0..4 are empty, first,
    # second, first-then-second and reverse. No inferred deadline or cost.
    pairs = set()
    for ids in idx.get("fact", {}).values():
        eligible = [i for i in ids if rules[i]["force"] in ("duty", "claim")]
        pairs.update(combinations(eligible, 2))
    for i, j in sorted(pairs):
        a, b = rules[i], rules[j]
        if a["edition"] != b["edition"] or not compatible(a["reading"], b["reading"]):
            skip("joint", [i, j], "different_context")
            continue
        if key(a) == key(b):
            skip("joint", [i, j], "same_performance")
            continue
        _, t = slice_for([i, j])
        if "active" not in t:
            skip("joint", [i, j], "budget")
            continue
        w = least(set.intersection(*map(set, t["active"])))
        if w is None:
            skip("joint", [i, j], "disjoint_guards")
            continue
        for stress in (False, True):
            s = sample()
            s["domain"] = [0, 1, 2] if stress else [0, 1, 2, 3, 4]
            s["duties"] = [dict(norm=str(k), applies=True, accepts=[p, 3, 4])
                           for p, k in enumerate((i, j), 1)]
            add("joint", [i, j], sample=s, witness=w, controlOnly=stress,
                capacity=1 if stress else 2, controllers=[parties(a)[0], parties(b)[0]])

    # Generate chains from event vocabulary, never from clause numbers.
    for i, a in enumerate(rules):
        if a["force"] not in ("permission", "duty", "claim") or a["way"] != "direct":
            continue
        if a["force"] == "claim":
            s = sample()
            s["edges"] = [edge(i, "trigger", "performed", a["counterpart"], None)]
            s["goals"] = [dict(norm=str(i), target="performed", holder=a["actor"])]
            _, t = slice_for([i])
            if "active" not in t or not t["active"][0]:
                skip("reach", [i], "budget_or_empty_guard")
                continue
            add("reach", [i], sample=s, witness=least(t["active"][0]),
                link="claim", delivery="capability_unspecified")
            continue
        linked = False
        for signal, receipt in [(a["action"], False), *a["emits"]]:
            for j in idx.get("fact", {}).get(signal, []):
                b = rules[j]
                if i == j or b["force"] != "duty" or signal not in b["required"]:
                    continue
                if a["edition"] != b["edition"] or not compatible(a["reading"], b["reading"]):
                    skip("reach", [i, j], "different_context")
                    continue
                _, t = slice_for([i, j])
                if "active" not in t:
                    skip("reach", [i, j], "budget")
                    continue
                flag = 1 << t["atoms"].index(signal)
                start = set(t["active"][0])
                before = least({m for m in t["active"][1] if m ^ flag in start
                                and m ^ flag not in t["active"][1]})
                if before is None:
                    skip("reach", [i, j], "no_fresh_trigger")
                    continue
                linked = True
                for mode in (["delivered", "unknown", "failed"] if receipt else ["local"]):
                    s = sample()
                    s["edges"] = [edge(i, "trigger", "sent", a["actor"])]
                    if receipt:
                        enabled = dict(delivered=True, unknown=None, failed=False)[mode]
                        s["edges"].append(edge(j, "sent", "received", "channel", enabled))
                    s["edges"].append(edge(j, "received" if receipt else "sent",
                                           "performed", b["actor"]))
                    s["goals"] = [dict(norm=str(j), target="performed", holder=a["actor"])]
                    add("reach", [i, j], sample=s, link=signal, delivery=mode,
                        initial=before ^ flag, witness=before)
        if not linked and a["force"] == "permission":
            skip("reach", [i], "no_matched_duty_transition")

    # Scope is a single alleged component, purpose and instant. A warranty can be
    # relevant to the demand without itself being a grant of upstream authority.
    for i, a in enumerate(rules):
        if "onward" not in a["roles"] or a["force"] != "permission":
            continue
        bases = [j for j in idx["edition"][a["edition"]] if "basis" in rules[j]["roles"]
                 and rules[j]["actor"] == a["counterpart"] and rules[j]["force"] == "duty"]
        if not bases:
            skip("delegation", [i], "no_matching_basis")
        for j in bases:
            b = rules[j]
            _, t = slice_for([i, j])
            if "active" not in t:
                skip("delegation", [i, j], "budget")
                continue
            u, v = map(set, t["active"])
            for basis, mask in [(True, least(u & v)), (False, least(u-v))]:
                if mask is None:
                    continue
                for authority in ("unverified", "independent", "revoked_before_transfer"):
                    s = sample()
                    scope = "same_component"
                    ok = dict(unverified=None, independent=True, revoked_before_transfer=False)[authority]
                    s["grants"] = [
                        dict(norm="input", issuer="owner", recipient=a["counterpart"],
                             scope=scope, use=ok, delegate=ok),
                        dict(norm=str(i), issuer=a["counterpart"], recipient=a["actor"],
                             scope=scope, use=True, delegate=True)]
                    s["demands"] = [dict(norm=str(i), root="owner", target=a["actor"],
                                         recipient="next", scope=scope)]
                    add("delegation", [i, j], sample=s, witness=mask, basis=basis,
                        authority=authority, outsideBasis=sorted(u-v))
    covered = {i for q in tasks if q["family"] == "joint" for i in tables[q["table"]]["ids"]}
    for i, r in enumerate(rules):
        if r["force"] in ("duty", "claim") and i not in covered:
            skip("joint", [i], "no_coactive_distinct_partner_on_shared_fact")
    return dict(index=idx, tables=tables, tasks=tasks, excluded=excluded)
