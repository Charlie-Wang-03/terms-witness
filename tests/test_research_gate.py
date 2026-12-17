"""Scope selection uses actual registries. Unit tests never run a Lean build."""
import json
import subprocess
import sys
import unittest
from unittest.mock import patch

from scripts import ci_scope as ci
from scripts import research_gate as gate

MODULE = "Lean4Terms.Analysis.Baidu.DuMateSubscription"
PROOF = MODULE + ".optimization"
FILE = gate.lean(MODULE)


class ResearchTests(unittest.TestCase):
    def test_proof_cli_plan_is_module_local(self):
        result = subprocess.run([sys.executable, "-B", "scripts/clean_gate.py", "--plan",
                                 "--research", PROOF, "--research", FILE], cwd=gate.ROOT,
                                capture_output=True, check=True)
        plan = json.loads(result.stdout)
        self.assertEqual(plan["tier"], "research")
        self.assertEqual(plan["editions"], ["BDP"])
        self.assertFalse(plan["combinations"] or plan["articles"])
        self.assertEqual(set(plan["proofs"]), {MODULE + "." + p for p in
                                               gate.agreements.REGISTRY["BDP"]["proofs"]})
        self.assertNotIn("input_sha256", plan)
        self.assertRegex(plan["fingerprint"], r"^[0-9a-f]{64}$")

    def test_edition_expands_dependents_but_not_siblings_of_prerequisites(self):
        plan = gate.plan(["BDP", "BDP"])
        self.assertEqual(plan["targets"], ["BDP"])
        self.assertIn("Lean4Terms.Analysis.Baidu.DuMateScope", plan["combinations"])
        self.assertNotIn("Lean4Terms.Analysis.Baidu.LinkedAccounts", plan["combinations"])
        self.assertTrue({"BA", "BDI", "BDP"} <= set(plan["editions"]))
        self.assertTrue({"baidu-dumate", "baidu-notice"} <= set(plan["articles"]))
        self.assertIn(["baidu-notice/replay.py", "--check"], plan["replays"])
        self.assertIn(FILE, plan["input_sha256"])
        self.assertNotIn("Lean4Terms/Analysis.lean", plan["input_sha256"])
        self.assertTrue(set(plan["editions"]) <= set(plan["imported_editions"]))
        self.assertIn("BM", plan["imported_editions"])
        self.assertNotIn("BM", plan["editions"])

    def test_article_proof_does_not_require_all_independent_audits(self):
        plan = gate.plan(["BaiduNotice.cloudBridge"])
        self.assertEqual(plan["articles"], ["baidu-notice"])
        self.assertFalse(plan["editions"] or plan["combinations"])
        self.assertIn("baidu-cloud/clock", plan["findings"])
        self.assertIn("BO", plan["imported_editions"])

    def test_fingerprint_tracks_inputs_and_is_repeatable(self):
        old = gate.plan([PROOF])
        self.assertEqual(old["fingerprint"], gate.plan([PROOF])["fingerprint"])
        with patch.object(gate, "hashes", return_value={**old["input_sha256"], FILE: "0"*64}):
            self.assertNotEqual(old["fingerprint"], gate.plan([PROOF])["fingerprint"])

    def test_shared_proof_and_distinct_targets(self):
        plan = gate.plan(["baidu-cloud/clock", PROOF])
        self.assertIn("baidu-notice", plan["articles"])
        self.assertIn("BaiduNotice.cloudBridge", plan["proofs"])
        self.assertIn(PROOF, plan["proofs"])
        self.assertIn("baidu-cloud/clock", plan["findings"])
        self.assertNotIn("baidu-dumate", plan["articles"])

    def test_unknown_even_with_valid_target(self):
        with self.assertRaisesRegex(ValueError, "Unknown or unsupported"):
            gate.plan([PROOF, "BDP.missing"])

    def test_reject_missing_combination_prerequisites(self):
        with patch.object(gate.agreements, "invoke") as invoke:
            with self.assertRaisesRegex(ValueError, "Missing combination input"):
                gate.agreements.audit(None, selection=(["BDP"], ["Lean4Terms.Analysis.Baidu.DuMateScope"]))
            invoke.assert_not_called()

    def test_default_build_keeps_umbrella_but_proof_build_omits_it(self):
        for selection in (None, (["BDP"], [])):
            with patch.object(gate.agreements, "invoke", side_effect=RuntimeError("stop")) as invoke:
                with self.assertRaisesRegex(RuntimeError, "stop"):
                    gate.agreements.audit(None, selection=selection)
                argv = invoke.call_args.args[0]
                if selection is None:
                    self.assertIn("Lean4Terms.Analysis", argv)
                    self.assertTrue(gate.agreements.COMBINATIONS.keys() <= set(argv))
                else:
                    self.assertEqual(argv, ["lake", "build", MODULE])

    def test_changed_input_during_run_fails(self):
        scope = dict(input_sha256={"a.json": "old"}, editions=["BDP"], combinations=[],
                     articles=[], proofs=[PROOF], replays=[])
        with patch.object(gate.agreements, "invoke"), patch.object(gate.agreements, "audit",
                return_value={"axioms": {PROOF: []}}), patch.object(gate, "hashes", return_value={"a.json": "new"}):
            with self.assertRaisesRegex(ValueError, "inputs changed"):
                gate.verify(scope, None, {})

    def test_missing_audit_fails(self):
        scope = dict(input_sha256={}, editions=["BDP"], combinations=[], articles=[], proofs=[PROOF])
        with patch.object(gate.agreements, "invoke"), patch.object(gate.agreements, "audit",
                return_value={"axioms": {MODULE + ".witnesses": []}}):
            with self.assertRaisesRegex(ValueError, "Missing audits"):
                gate.verify(scope, None, {})

    def test_invalid_article_target_fails_without_a_build(self):
        with patch.object(gate.agreements, "invoke") as invoke:
            with self.assertRaisesRegex(ValueError, "Unknown or empty"):
                gate.articles.check(["baidu-dumate", "missing"])
            invoke.assert_not_called()

    def test_automatic_scope_is_all_or_nothing(self):
        def select(*paths):
            diff = "".join(":100644 100644 abc def M\0" + p + "\0" for p in paths)
            with patch.object(ci.subprocess, "check_output", side_effect=[b"", b"", diff.encode(), b""]):
                return ci.selection(gate.ROOT, "a"*40)
        paths = [FILE, "research/articles/baidu-notice/Notice.lean", "research/reports/baidu-cloud.json"]
        self.assertEqual(select(*paths), ("research", sorted(paths)))
        self.assertEqual(select(*paths, "README.md", "web/journal.js"), ("combined", sorted(paths)))
        for extra in ("scripts/research_gate.py", "Lean4Terms/Analysis/Unknown.lean",
                      "Lean4Terms/Domains/Terms/Agreement.lean", "research/repair/replay.json",
                      "Lean4Terms/Analysis/ByteDance/DoubaoAgreement.lean", "research/reports/missing.json"):
            with self.subTest(extra=extra):
                self.assertEqual(select(*paths, extra), ("full", []))

    def test_no_base_override_or_empty_target(self):
        for args in (["--research", PROOF, "--base", "a"*40], ["--research"]):
            result = subprocess.run([sys.executable, "-B", "scripts/clean_gate.py", "--plan", *args],
                                    cwd=gate.ROOT, capture_output=True)
            self.assertEqual(result.returncode, 2)
