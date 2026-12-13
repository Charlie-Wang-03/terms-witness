import json
import subprocess
import unittest
from tempfile import TemporaryDirectory
from pathlib import Path

from lean4terms import analyzers, finite, studies
from lean4terms.corpus import ROOT


def invoke(label, cmd, source=None):
    return subprocess.run(cmd, input=source, cwd=ROOT, capture_output=True,
                          encoding="utf-8", check=True).stdout


class RulebookTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.inputs = analyzers.projections(invoke)

    def sample(self, key, name):
        return next(s for s in self.inputs[key + "/Rulebook"] if s["name"] == name)

    def rows(self, key, name):
        return finite.solve(self.sample(key, name))["results"]

    def test_missing_exception_unknown_and_unreachable(self):
        self.assertEqual(self.rows("Tencent", "otherWriting")[0]["status"], "inactive")
        self.assertTrue(self.sample("Tencent", "omittedWritingControl")["controlOnly"])
        self.assertEqual([r["status"] for r in self.rows("Tencent", "omittedWritingControl")],
                         ["overlap", "different_object"])
        self.assertEqual(self.rows("Tencent", "unresolvedWriting")[0]["status"], "unknown")
        self.assertEqual(self.rows("ByteDance", "noLoginControl"),
                         [{"family": "trigger", "status": "unreachable"}])
        self.assertEqual(self.rows("ByteDance", "deviceIncluded")[0]["status"], "overlap")
        self.assertEqual(self.rows("ByteDance", "virtualOnly")[0]["status"], "inactive")

    def test_product_boundaries(self):
        def outcomes(*names):
            return [self.rows("ByteDance/Matrix", n)[0]["status"] for n in names]

        self.assertEqual(outcomes("pairedtruefalsefalse", "pairedtruefalsetrue",
                                  "pairedtruetruetrue", "pairedfalsefalsetrue"),
                         ["unknown", "blocked", "cooperative", "unilateral"])
        self.assertEqual(outcomes("repository20261213false", "repository20261216false",
                                  "repository20261216true"), ["inactive", "overlap", "inactive"])
        self.assertEqual(outcomes("distributionfalsefalse", "distributiontruefalse",
                                  "distributiontruetrue"), ["infeasible", "infeasible", "feasible"])
        self.assertEqual(outcomes("connectorfalse", "connectortrue"), ["cooperative", "blocked"])
        self.assertEqual(outcomes("componentfalsefalse", "componenttruefalse", "componenttruetrue"),
                         ["unknown", "gap", "covered"])
        self.assertEqual(outcomes("priorCloudfalsefalse", "priorCloudfalsetrue",
                                  "priorCloudtruefalse", "priorCloudtruetrue"),
                         ["blocked", "blocked", "cooperative", "cooperative"])

    def test_shared_path_classification(self):
        for owner, names in [("Tencent", ["withExport", "withReturn", "onlySoftware"]),
                             ("ByteDance/Volcengine", ["exit", "providerUnlock", "residual"])]:
            self.assertEqual([self.rows(owner, n)[0]["status"] for n in names],
                             ["unilateral", "cooperative", "blocked"])
        row = self.rows("Tencent", "unknownReturn")[0]
        self.assertEqual(row["status"], "unknown")
        self.assertIsNone(row["graphs"]["cooperative"]["path"])
        self.assertIsNotNone(row["graphs"]["unknown"]["path"])

    def test_joint_domains_and_interruption_boundary(self):
        self.assertEqual(self.rows("Apple", "splitPayment")[0]["plans"], [3])
        self.assertEqual(self.rows("Apple", "creditOnly")[0]["status"], "inactive")
        self.assertEqual(self.rows("Apple", "singleRecipientStress")[0]["core"], [0, 1])
        for d in range(45):
            accelerated = self.rows("ByteDance/Volcengine", "Interrupted" + str(d))[0]
            original = self.rows("ByteDance/Volcengine", "OriginalWindow" + str(d))[0]
            self.assertEqual(accelerated["plans"], list(range(15, d + 1)))
            self.assertEqual(original["plans"], list(range(15, 45)))
            if d < 15:
                self.assertEqual(accelerated["without"], {"0": 0, "1": 15})

    def test_delegation_needs_every_link(self):
        for owner, names in [("Tencent", ["baseLicense", "ownClearance", "noEvidence"]),
                             ("ByteDance", ["embeddedOnly", "extraGrant", "uncertainGrant"])]:
            self.assertEqual([self.rows(owner, n)[-1]["status"] for n in names],
                             ["gap", "covered", "unknown"])
        sample = self.sample("ByteDance", "extraGrant")
        self.assertEqual(self.rows("ByteDance", "extraGrant")[-1]["graphs"]["covered"]["path"], [1, 3])
        grants = [*sample["grants"]]
        grants[-1] = dict(grants[-1], delegate=False)
        rows = finite.solve(dict(sample, grants=grants))["results"]
        self.assertEqual([r["status"] for r in rows], ["covered", "gap"])

    def test_dependencies_and_corruption(self):
        self.assertIn("Lean4Terms.Analysis.Tencent.Rulebook", studies.lookup("W21")["rulebooks"])
        wrong = dict(self.sample("Apple", "splitPayment"), introSteps=[{"norm": "W21"}])
        with self.assertRaisesRegex(ValueError, "Missing norm"):
            analyzers.validate("Apple/Rulebook", wrong)
        with TemporaryDirectory(dir=ROOT / "artifacts") as folder:
            saved = Path(folder) / "replay.json"
            saved.write_text(json.dumps({"tree": [False]}), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Replay differs"):
                analyzers.check_replay(saved, {"tree": [0]})


class GenericTests(unittest.TestCase):
    def test_joint_three_way_failure_and_unknown(self):
        ds = [dict(applies=True, accepts=x) for x in [[0, 1], [1, 2], [0, 2], [0, 1, 2]]]
        domain = [0, 1, 2]
        row = finite.joint(domain, ds)
        self.assertEqual(row["core"], [0, 1, 2])
        self.assertEqual(row["without"], {"0": 2, "1": 0, "2": 1})
        ds[1]["applies"] = None
        self.assertEqual(finite.joint(domain, ds)["status"], "unknown")

    def test_cycles_and_shadowed_actions(self):
        edges = [dict(src=a, dst=b, enabled=True, control="user")
                 for a, b in [("a", "b"), ("b", "a"), ("z", "c")]]
        result = finite.explore(edges, "a", "c")
        self.assertEqual(result["closure"], ["a", "b"])
        self.assertEqual(result["excluded"], {"2": "source_unreachable"})
        a = dict(kind="require", actor="same", action="file", object="x", window="now", applies=True)
        b = dict(a, kind="forbid")
        for k in ("actor", "action", "object", "window"):
            self.assertEqual(next(finite.conflict([a, dict(b, **{k: "other"})]))["status"],
                             "different_" + k)
