"""Falsify empty, ambiguous and over-broad readings without private captures."""
from collections import Counter
from copy import deepcopy
import unittest

from research.inventory import paired_rules as paired


def ban(way):
    return dict(actor="userOrThird", counterpart="provider", action="use", way=way,
                reading="common", force="ban", required=["in_scope"], any_of=["a", "b"],
                excluded=["letter"])


class PairedRulesTests(unittest.TestCase):
    def test_unknown_and_alternatives(self):
        state = {"in_scope": 1, "letter": 0, "a": -1, "b": 1}
        self.assertEqual(paired.evaluate(ban("direct"), state), 0)
        self.assertEqual(paired.evaluate(ban("direct"), dict(state, letter=-1)), 1)
        self.assertEqual(paired.evaluate(ban("direct"), dict(state, b=-1)), -1)

    def test_no_empty_or_wrong_subject_group(self):
        row = dict(symbol="unit", rules=[ban("direct")])
        for index in ({}, {"5": row}, {"5": dict(row, rules=[])}):
            with self.assertRaises(ValueError):
                paired.select(index, "5", "user")

    def test_routes_must_agree_on_more_than_one_witness(self):
        clause = dict(symbol="unit", rules=[ban("direct"), ban("assist")])
        ways = {"direct", "assist"}
        counts = Counter()
        paired.routes(clause, ways, counts, "letter")
        self.assertEqual(counts["information_cases"], 3 ** 4)
        for edit in ("missing", "duplicate", "gate", "impossible", "exception"):
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                changed = deepcopy(clause)
                rules = changed["rules"]
                if edit == "missing":
                    rules.pop()
                elif edit == "duplicate":
                    rules.append(ban("direct"))
                elif edit == "gate":
                    rules[1]["required"].append("new")
                else:
                    for rule in rules:
                        if edit == "impossible":
                            rule["excluded"].append("in_scope")
                        else:
                            rule["excluded"].clear()
                paired.routes(changed, ways, Counter(), "letter")

    def test_conduct_has_no_blanket_exception(self):
        rule = dict(ban("direct"), actor="user", excluded=[])
        clause = dict(symbol="conduct", rules=[rule])
        paired.conduct(clause, "letter", False, Counter())
        with self.assertRaises(ValueError):
            paired.conduct(clause, "letter", True, Counter())
        rule["excluded"] = ["事先书面许可", "法律允许"]
        paired.conduct(clause, "letter", True, Counter())
        with self.assertRaises(ValueError):
            paired.conduct(clause, "letter", False, Counter())

    def test_loss_exception_carries_through_unknowns(self):
        def clause(action, actor, force, required=(), excluded=()):
            return {"rules": [dict(actor=actor, counterpart="user" if actor == "provider" else "provider",
                                   action=action, force=force, way="direct", reading="common",
                                   required=list(required), excluded=list(excluded), any_of=[])]}

        trigger = "违反数据保密或知识产权"
        docs = {"VP": {
            "2.4": clause("补充订单工作说明专用服务等级主协议规则依序", "provider", "priority", ["同一事项冲突"], ["另有约定"]),
            "2.5": clause("遵守网站及产品条款", "user", "duty", ["使用服务"]),
            "15.4": clause("排除间接损失限制", "parties", "effect", [trigger]),
            "10.4": clause("间接偶然特殊惩罚性损失", "parties", "disclaimer", excluded=[trigger, "另有书面约定"]),
        }, "VT": {"7.4": clause("间接损失", "provider", "disclaimer", excluded=["另有书面约定"])}}
        self.assertEqual(paired.loss(docs, Counter()),
                         {"yes_to_unknown": 1, "yes_to_no": 1, "unknown_to_no": 3})
        docs["VP"]["10.4"]["rules"][0]["excluded"].remove(trigger)
        with self.assertRaises(ValueError):
            paired.loss(docs, Counter())
