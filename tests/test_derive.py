import copy
import json
import unittest

from lean4terms import constraints, derive_proof, derive_replay, relate


def row(force="duty", action="x", **extra):
    return dict(force=force, action=action, way="direct", space=0, edition=0, actor="user",
                counterpart="provider", reading="common", any_of=[], required=[],
                excluded=[], tags={}) | extra


def check(rows, family):
    data, labels = relate.blind(rows)
    result = relate.restore(relate.search(**data), labels)
    derive_replay.replay(rows, result, relate.EVENT)
    return [q for q in result["candidates"] if q["family"] == family]


class DerivationTests(unittest.TestCase):
    def test_unseen_vocabulary_and_independent_cuts(self):
        a = row("ban", "行为甲", excluded=["a", "b"])
        b = row("ban", "行为甲", excluded=["b", "c"])
        p = row("effect", "分类乙", any_of=["行为甲", "第二事由"])
        end = row("power", "后果丙", required=["分类乙", "独立条件"])
        rows = [end, b, p, a]
        self.assertNotIn("行为甲", json.dumps(relate.blind(rows)[0], ensure_ascii=False))
        q, = check(rows, "propagation")
        self.assertEqual(q["cuts"], [["b"], ["a", "c"]])
        self.assertEqual(len(q["lattice"]), 8)
        self.assertNotIn("分类乙", q["support"]["on"])
        self.assertIn("独立条件", q["support"]["on"])
        changed, = check([end, a, b, dict(p, excluded=["b"])], "propagation")
        self.assertEqual(changed["cuts"], [["a", "c"]])
        self.assertFalse(check([end, a, b, dict(p, excluded=["a", "b"])], "propagation"))
        self.assertFalse(check([end, a, b, dict(p, required=["分类乙"])], "propagation"))
        q["lattice"].pop()
        with self.assertRaises(ValueError):
            derive_replay.replay(rows, {"candidates": [q]})

    def test_domain_and_reading_separation(self):
        a = row("ban", excluded=["x"], reading="first")
        b = row("ban")
        self.assertTrue(check([a, b], "residual"))
        for key in ("object", "channel", "purpose", "period", "actor", "space",
                    "counterpart", "edition", "reading", "way"):
            self.assertFalse(check([a, dict(b, **{key: "other"})], "residual"), key)
        for act in ("按账单扣余额", "保留十五日", "多层再许可"):
            self.assertFalse(relate.annotate(row(action=act, actor="external")))

    def test_money_invariants_and_partial_visibility(self):
        rows = [row(tags=dict(money=k)) for k in ("debit", "invoice", "empty", "debt", "pending")]
        q, = check(rows, "money")
        self.assertTrue(q["indistinguishable"])
        self.assertEqual(q["cases"][-1]["allowed"], [0])
        self.assertTrue(q["cases"][-1]["unposted_zero"])
        self.assertEqual({frozenset(x["fields"]) for x in q["invariants"]},
                         {frozenset(("cash", "held", "debited", "paid")),
                          frozenset(("metered", "invoiced", "debited", "paid", "returned"))})
        self.assertFalse(check(rows[2:], "money"))
        self.assertFalse(check(rows[:-1], "money")[0]["indistinguishable"])
        for field in ("invariants", "cases", "traces"):
            bad = copy.deepcopy(q)
            if field == "invariants":
                bad[field][0]["fields"].remove("returned")
            elif field == "cases":
                bad[field][-1]["allowed"].append(-1)
            else:
                bad[field][0]["state"]["cash"] += 1
            with self.assertRaises(ValueError):
                derive_replay.replay(rows, {"candidates": [bad]})

    def test_new_periods_and_disjoint_objects(self):
        def span(k, n=0, obj="archive"):
            return row(tags=dict(time=[obj, k, n]))
        for n in (1, 32, 501):
            rows = [span("inside"), span("expiry"), span("floor", n)]
            strict, broad = sorted(check(rows, "time"), key=lambda q: -len(q["ids"]))
            self.assertEqual((strict["lower"], strict["upper"]), (n, n + 1))
            self.assertIsNone(constraints.interval(strict["bounds"] + [[n+1, n+2]]))
            self.assertEqual(constraints.interval(broad["bounds"] + [[n+1, n+2]]), n+1)
            self.assertIn("max s " + str(n), next(derive_proof.arithmetic(strict)))
            self.assertFalse(check(rows[:2], "time"))
            self.assertFalse(check([rows[0], span("floor", n, "backup")], "time"))
        self.assertEqual(check([span("before"), span("lastHours", 48)], "time")[0]["upper"], 49)

    def test_longer_route_gaps_and_missing_evidence(self):
        actors = ("owner", "maker", "middle", "platform", "end")
        rows = [row("permission", tags=dict(edge=[a, b, "scope"]))
                for a, b in zip(actors, actors[1:])]
        self.assertFalse(check(rows, "grant"))
        rows.append(row("ban", tags=dict(limit=1)))
        q = max(check(rows, "grant"), key=lambda c: c["hops"])
        self.assertEqual(q["required"], [3, 2, 1, 0])
        local, independent = q["cases"][:2]
        self.assertEqual(local["gap"], [0, "depth"])
        self.assertIsNone(independent["gap"])
        for mode in ("issuer", "revoked", "component"):
            self.assertEqual([c["gap"] for c in q["cases"] if c["mode"] == mode],
                             [[i, mode] for i in range(4)])
        self.assertFalse(check(rows[1:], "grant"))
        local["gap"] = None
        with self.assertRaises(ValueError):
            derive_replay.replay(rows, {"candidates": [q]})
