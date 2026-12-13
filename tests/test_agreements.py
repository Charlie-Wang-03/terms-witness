"""Check agreement anchors against compiled Lean, without any private cache."""
from copy import deepcopy
import unittest
from unittest.mock import patch

from lean4terms import agreements, inventory, studies


class AgreementTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = inventory.load_all()["D"]
        agreements.invoke(["lake", "build", agreements.namespace("D") + ".Agreement"])
        cls.doc = agreements.extract("D", cls.record)

    def test_no_analysis_dependency(self):
        for key in agreements.REGISTRY:
            modules = studies.sources(agreements.namespace(key) + ".Agreement")
            self.assertFalse(any(n.startswith("Lean4Terms.Analysis") for n in modules))
        with patch.object(studies, "sources", return_value={"Lean4Terms.Analysis": ""}):
            with self.assertRaisesRegex(ValueError, "Unexpected agreement dependency"):
                agreements.structure()

    def test_compiled_anchor_drift(self):
        for change, message in [
            (lambda d: d["clauses"].pop(), "missing or additional unit"),
            (lambda d: d.update(version="other"), "identity"),
            (lambda d: d.update(checked=False), "witness"),
            (lambda d: d["clauses"][1].update(hash="0" * 16), "stale anchor"),
            (lambda d: d["clauses"][1].update(locator="9.99"), "locator"),
            (lambda d: d["clauses"][1].update(rules=[]), "empty unit"),
        ]:
            doc = deepcopy(self.doc)
            change(doc)
            with self.assertRaisesRegex(ValueError, message):
                agreements.reconcile("D", doc, self.record)

    def test_local_exceptions_and_readings(self):
        by_number = {c["locator"]: c for c in self.doc["clauses"]}
        clause = by_number["3.11"]
        self.assertIn("注销须知", clause["needs"])
        rule, = [r for r in clause["rules"] if r["action"] == "删除或匿名化等处理"]
        self.assertEqual(set(rule["excluded"]), {"注销须知另定", "法律规范另定"})
        self.assertEqual({r["reading"] for r in by_number["3.12"]["rules"]
                          if r["action"] == "收回账号"}, {"jointIdle", "separateIdle"})
        self.assertTrue(any(r["way"] == "resistSpread" and r["force"] == "duty"
                            for r in by_number["4.3(1)"]["rules"]))
        self.assertTrue(clause["targeted_properties"])
        self.assertTrue(clause["selections"])
        self.assertTrue(by_number["12.2"]["targeted_properties"])
        self.assertFalse(by_number["12.2"]["selections"])
