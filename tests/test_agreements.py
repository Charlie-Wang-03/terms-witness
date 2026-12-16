"""Check agreement anchors against compiled Lean, without any private cache."""
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from lean4terms import agreements, benchmark, inventory, studies


class CertificateTests(unittest.TestCase):
    header = "set_option maxRecDepth 8192\n"
    first = ("def slice0 : Nat := 0\ndef slice2 : Nat := 2\n"
             "theorem GuardBatch1 : slice0 + slice2 = 2 := by decide\n#print axioms GuardBatch1\n")
    second = ("def slice4 : Nat := 4\n"
              "theorem GuardBatch3 : slice4 = 4 := by decide\n#print axioms GuardBatch3\n")
    source = header + first + second
    names = {"GuardBatch1", "GuardBatch3"}

    def test_partition_preserves_delayed_checks_and_header(self):
        self.assertEqual(benchmark.certificate_parts(self.source, 2),
                         [self.header + self.first, self.header + self.second])
        self.assertEqual(benchmark.certificate_parts(self.source, 1), [self.source])
        extended = self.source + "#check slice4\n"
        self.assertEqual(benchmark.certificate_parts(extended, 2), [extended])

    def test_lean_rejects_a_false_second_part(self):
        with TemporaryDirectory(dir=agreements.ROOT / "artifacts") as tmp:
            folder = Path(tmp)
            serial = benchmark.check_certificate(self.source, self.names, folder, {}, 1)
            calls = {}
            parallel = benchmark.check_certificate(self.source, self.names, folder, calls, 2)
            self.assertEqual(serial, parallel)
            self.assertEqual(list(calls), ["discovery-0", "discovery-1"])
            with self.assertRaisesRegex(ValueError, "discovery-1 failed"):
                benchmark.check_certificate(self.source.replace("slice4 = 4", "slice4 = 5"),
                                            self.names, folder, {}, 2)

    def test_incomplete_or_unexpected_audit_fails(self):
        def invoke(cmd, src, folder, key, log):
            return "'GuardBatch1' does not depend on any axioms\n"

        with patch.object(agreements, "invoke", invoke), self.assertRaisesRegex(ValueError, "Incomplete"):
            benchmark.check_certificate(self.source, self.names, None, {}, 2)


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

    def test_deferred_guard_batch(self):
        out = {"tables": [{"active": [[0]], "proof": "GuardBatch0"}, {"status": "budget"},
                          {"active": [[1]], "proof": "GuardBatch1"}]}
        src = "theorem GuardBatch1 : [verify slice0 [] hits0, verify slice2 [] hits2].all id = true"
        with self.assertRaisesRegex(ValueError, "Incomplete verification"):
            benchmark.bind_batches(out, src.replace("verify slice0", "absent"), {"GuardBatch1"})
        with self.assertRaisesRegex(ValueError, "Duplicate verification"):
            benchmark.bind_batches(out, src.replace("slice2", "slice0"), {"GuardBatch1"})
        changes = benchmark.bind_batches(out, src, {"GuardBatch1"})
        self.assertEqual(changes, {0: ["GuardBatch0", "GuardBatch1"]})
        self.assertNotIn("proof", out["tables"][1])

    def test_fixed_cohorts_and_locators(self):
        base, _, _ = benchmark.select("baseline")
        added, sample, baseline = benchmark.select("transfer")
        self.assertTrue(set(base).isdisjoint(added))
        records = inventory.load_all()
        for key in added:
            locators = [r["locator"] for r in inventory.entries(records[key], {})
                        if r["kind"] not in inventory.LAYOUT]
            self.assertEqual(len(locators), len(set(locators)))
        with self.assertRaisesRegex(ValueError, "Benchmark engine drift"):
            benchmark.verify({"engine": {}}, sample, baseline)
        with self.assertRaisesRegex(ValueError, "Jianying/Membership"):
            agreements.inspect("Jianying")
