"""Finite cross-check of three rule families on validated Lean agreement exports."""
import argparse
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import product
import json
from pathlib import Path

CATALOG = Path(__file__).resolve().parents[1] / "studies/catalog.json"
NO, UNKNOWN, YES = -1, 0, 1
PARTICIPATION = {"CT": ("5.2(", "5.4("), "TRC": ("5.1(", "5.3("), "B": ("5.2.2(",)}
# Information clause, conduct clause, permission limited to information use.
CONSENT = {
    "B": ("6.1(", "5.1.2(", "书面许可"),
    "Z": ("6.1.", "5.1.2(", "公司书面许可"),
    "D": ("5.3(", "5.2(", "书面许可"),
    "X": ("5.3(", "5.2(", "书面许可"),
    "U": ("5.3(", "5.2(", "公司书面同意"),
    "HG": ("4.1.3(", "4.1.2(", "书面许可"),
}


def require(ok, where):
    if not ok:
        raise ValueError(f"Rule comparison failed at {where}")


def facts(rule):
    return set(rule["required"] + rule["excluded"] + rule["any_of"])


def states(keys):
    keys = sorted(keys)
    for values in product((NO, UNKNOWN, YES), repeat=len(keys)):
        yield dict(zip(keys, values))


def evaluate(rule, state):
    """Strong three-valued conjunction, with an optional disjunction."""
    return min(min((state[f] for f in rule["required"]), default=YES),
               min((-state[f] for f in rule["excluded"]), default=YES),
               max((state[f] for f in rule["any_of"]), default=YES))


def select(clauses, prefix, actor):
    found = [c for loc, c in clauses.items() if loc.startswith(prefix)]
    require(found, prefix)
    for clause in found:
        require(clause["rules"] and all(
            (r["actor"], r["counterpart"], r["force"], r["reading"]) ==
            (actor, "provider", "ban", "common") for r in clause["rules"]), clause["symbol"])
    return found


def routes(clause, expected, counts, letter=None):
    """Vary every relevant fact while keeping the clause and action fixed."""
    family = "information" if letter else "participation"
    groups = defaultdict(dict)
    for rule in clause["rules"]:
        group = groups[rule["action"]]
        require(rule["way"] not in group, clause["symbol"])
        group[rule["way"]] = rule
    for action, group in groups.items():
        label = (clause["symbol"], action)
        require(group.keys() == expected, label)
        keys = set().union(*(facts(rule) for rule in group.values()))
        if letter:
            keys.add(letter)
        possible = False
        for state in states(keys):
            value = evaluate(group["direct"], state)
            require(all(evaluate(r, state) == value for r in group.values()), (label, state))
            if letter:
                base = evaluate(group["direct"], {**state, letter: NO, "法律允许": NO, "事先书面许可": NO})
                require(value == min(base, -state[letter]), (label, state))
            possible |= value == YES
            counts[family + "_cases"] += 1
        require(possible, label)
        counts[family + "_actions"] += 1


def conduct(clause, letter, inherited, counts):
    for rule in clause["rules"]:
        require(rule["way"] == "direct", clause["symbol"])
        possible = False
        for state in states(facts(rule) | {letter, "事先书面许可", "法律允许"}):
            base = evaluate(rule, {**state, letter: NO, "事先书面许可": NO, "法律允许": NO})
            expected = min(base, -state["事先书面许可"], -state["法律允许"]) if inherited else base
            require(evaluate(rule, state) == expected, (clause["symbol"], rule["action"], state))
            possible |= expected == YES
            counts["conduct_cases"] += 1
        require(possible, (clause["symbol"], rule["action"]))
        counts["conduct_rows"] += 1


def loss(docs, counts):
    changes = Counter()
    def one(key, loc, action, actor, force):
        rows = [r for r in docs[key][loc]["rules"] if r["action"] == action]
        require(len(rows) == 1, (key, loc, action))
        r = rows[0]
        require((r["actor"], r["counterpart"], r["force"], r["reading"], r["way"]) ==
                (actor, "user" if actor == "provider" else "provider", force, "common", "direct"), (key, loc, action))
        return r

    priority = one("VP", "2.4", "补充订单工作说明专用服务等级主协议规则依序", "provider", "priority")
    applies = one("VP", "2.5", "遵守网站及产品条款", "user", "duty")
    exception = one("VP", "15.4", "排除间接损失限制", "parties", "effect")
    product_rule = one("VP", "10.4", "间接偶然特殊惩罚性损失", "parties", "disclaimer")
    site_rule = one("VT", "7.4", "间接损失", "provider", "disclaimer")
    # Same service and conflict, no separate override of the priority order.
    require(evaluate(priority, {"同一事项冲突": YES, "另有约定": NO}) == YES, "VP 2.4")
    require(evaluate(applies, {"使用服务": YES}) == YES, "VP 2.5")
    for special, written, lower in product((NO, UNKNOWN, YES), repeat=3):
        carve = evaluate(exception, {"违反数据保密或知识产权": special})
        exclusion = evaluate(product_rule, {"违反数据保密或知识产权": special, "另有书面约定": NO})
        remaining = min(evaluate(site_rule, {"另有书面约定": written}), -lower)
        before = max(exclusion, remaining)
        after = max(exclusion, min(remaining, -carve))
        require(carve == special and after == exclusion == -special, (special, written, lower))
        require(remaining == min(-written, -lower), (written, lower))
        counts["loss_cases"] += 1
        if before != after:
            counts["loss_changed"] += 1
            label = {YES: "yes", NO: "no", UNKNOWN: "unknown"}
            changes[f"{label[before]}_to_{label[after]}"] += 1
    return dict(changes)


def compare(docs):
    counts = Counter()
    for key, prefixes in PARTICIPATION.items():
        for prefix in prefixes:
            for clause in select(docs[key], prefix, "user"):
                routes(clause, {"direct", "allow", "assist"}, counts)
    for key, (info, behavior, letter) in CONSENT.items():
        extended = key in {"B", "Z"}
        ways = {"direct", "assist"} | ({"allow", "authorize"} if extended else set())
        for clause in select(docs[key], info, "userOrThird"):
            routes(clause, ways, counts, letter)
        for clause in select(docs[key], behavior, "user"):
            conduct(clause, letter, extended, counts)
    changes = loss(docs, counts)
    return {"counts": dict(counts), "loss_transitions": changes}


def audit(folder):
    versions = {v["alias"]: v["version_id"] for v in json.loads(CATALOG.read_bytes()).values()}
    docs, inputs = {}, {}
    for key in sorted(PARTICIPATION.keys() | CONSENT.keys() | {"VP", "VT"}):
        raw = (folder / f"agreement-{key}.json").read_bytes()
        doc = json.loads(raw)
        rows = doc["clauses"]
        index = {c["locator"]: c for c in rows}
        require(doc["version"] == versions[key] and doc["checked"] is True, key)
        require(len(index) == len(rows) == doc["summary"]["units"] and
                sum(len(c["rules"]) for c in rows) == doc["summary"]["effects"], key)
        docs[key] = index
        inputs[key] = {"version": doc["version"], "sha256": sha256(raw).hexdigest()}
    return {"inputs": inputs, **compare(docs)}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path, help="output directory from research/studies/check.py")
    print(json.dumps(audit(parser.parse_args().folder), indent=2, sort_keys=True))
