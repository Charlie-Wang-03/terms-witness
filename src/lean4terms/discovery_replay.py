"""Independent replay of slice truth assignments, interventions and witness paths."""
from itertools import product

from .studies import require


def enabled(r, w):
    for x in r["required"]:
        if not w[x]:
            return False
    for x in r["excluded"]:
        if w[x]:
            return False
    return not r["any_of"] or any(w[x] for x in r["any_of"])


def check_sources(docs, rules, meta):
    seen = set()
    for r, x in zip(rules, meta["refs"], strict=True):
        d = docs[x["edition"]]
        c, = [c for c in d["clauses"] if c["start"] == x["start"]]
        require(all(c[k] == x[k] for k in ("locator", "symbol", "sha256", "end", "needs")),
                "Disconnected source")
        original = c["rules"][x["offset"]]
        require(all(r[k] == v for k, v in original.items()), "Projection changed")
        require(r["edition"] == x["edition"], "Edition mismatch")
        seen.add((r["edition"], x["start"], x["offset"]))
    total = sum(len(c["rules"]) for d in docs for c in d["clauses"])
    require(len(seen) == len(rules) and total == len(seen) + sum(x["size"] for x in meta["pending"]),
            "Unaccounted rules")


def replay_graph(edges, graph):
    path = graph["path"]
    if path is None:
        return  # absent paths are checked by the Lean closure verifier
    state = graph["start"]
    for i in path:
        edge = edges[i]
        require(edge["src"] == state and (edge["enabled"] is True or
                (graph["possible"] and edge["enabled"] is None)) and
                graph["controller"] in (None, edge["control"]), "Not a valid path")
        state = edge["dst"]
    require(state == graph["target"], "Unreached goal")


def replay(rules, output):
    for t in output["tables"]:
        if t["status"] == "budget":
            continue
        rs = [rules[i] for i in t["ids"]]
        cols = [[] for _ in rs]
        invalid = []
        for m, bits in enumerate(product([False, True], repeat=len(t["atoms"]))):
            w = dict(zip(reversed(t["atoms"]), bits))
            if any(w[a] and not w[b] for a, b in t["laws"]):
                invalid.append(m)
                continue
            for k, r in enumerate(rs):
                if enabled(r, w):
                    cols[k].append(m)
        require(cols == t["active"] and invalid == t["invalid"], "Guard replay mismatch")
    for q in output["tasks"]:
        t = output["tables"][q["table"]]
        rs = [rules[i] for i in t["ids"]]
        family = q["family"]
        cols = [set(row) for row in t["active"]]
        if "left" in q:
            old, new = [set().union(*(cols[i] for i in q[k])) for k in ("left", "right")]
            require(set(q["lost"]) == old-new and set(q["gained"]) == new-old and
                    set(q["retained"]) == old & new, "Difference mismatch")
        if family == "observation":
            yes = set().union(*(cols[i] for i in q["positions"]))
            for p in q["pivots"]:
                u, v = p["yes"], p["no"]
                require(u in yes and v not in yes and v not in t["invalid"] and
                        u ^ v == 2 ** t["atoms"].index(p["hidden"]), "Bad witness pair")
        if "sample" not in q:
            continue
        s, cert = q["sample"], q["certificate"]
        replay_graph(s["introSteps"], cert["trigger"]["active"])
        result, = cert["results"]
        w = q["witness"]
        require(w not in t["invalid"], "Excluded world")
        if family == "conflict":
            require(q["overlap"] == sorted(cols[0] & cols[1]) and
                    [p["applies"] for p in s["positions"]] == [w in col for col in cols],
                    "Conflict mismatch")
            require((result["status"] == "overlap") == bool(cols[0] & cols[1]),
                    "Wrong conflict verdict")
        elif family == "joint":
            require(all(w in col for col in cols), "No simultaneous trigger")
            valid = [p for p in s["domain"] if p in (3, 4)]
            require(result["plans"] == valid and (valid or result["core"] == [0, 1]),
                    "Plan mismatch")
        elif family == "reach":
            if "initial" in q:
                m = q["initial"]
                require(q["link"] in rs[1]["required"] and
                        (q["link"] == rs[0]["action"] or
                         any(x == q["link"] for x, _ in rs[0]["emits"])), "Missing event binding")
                if q["delivery"] != "local":
                    require(s["edges"][1]["enabled"] is {"delivered": True, "failed": False,
                                                          "unknown": None}[q["delivery"]],
                            "Delivery assumption changed")
                require(m in cols[0] and m not in cols[1] and w in cols[1] and
                        m ^ w == 2 ** t["atoms"].index(q["link"]) and
                        s["edges"][0]["control"] == rs[0]["actor"] and
                        s["edges"][-1]["control"] == rs[1]["actor"], "Unreachable trigger")
            else:
                require(w in cols[0] and rs[0]["force"] == "claim", "No claim")
            for g in result["graphs"].values():
                replay_graph(s["edges"], g)
        elif family == "delegation":
            require(w in cols[0] and (w in cols[1]) == q["basis"] and
                    rs[1]["actor"] == rs[0]["counterpart"], "Disconnected transfer")
            g1, g2 = s["grants"]
            require(g1["recipient"] == g2["issuer"] == rs[1]["actor"] and
                    g2["recipient"] == rs[0]["actor"] and
                    g1["use"] is g1["delegate"] is {"unverified": None, "independent": True,
                        "revoked_before_transfer": False}[q["authority"]], "Unbound authority")
            edges = [dict(src=g["issuer"], dst=g["recipient"], control=g["scope"],
                          enabled=g["use"] and g["delegate"]) for g in s["grants"]]
            for g in result["graphs"].values():
                replay_graph(edges, g)
