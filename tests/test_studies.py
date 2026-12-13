import unittest
from copy import deepcopy
from importlib.metadata import distribution
from unittest.mock import patch

from lean4terms import publications, studies


class StudyGraphTests(unittest.TestCase):
    def test_command_name(self):
        names = {e.name for e in distribution("lean4terms").entry_points if e.group == "console_scripts"}
        self.assertEqual(names, {"lean4terms"})

    def test_version_and_norm_resolve_without_reader(self):
        ref = "ByteDance/Volcengine/CN/CancellationFAQ"
        result = studies.lookup(ref)
        self.assertEqual(studies.lookup(result["versions"][0]), result)
        self.assertIn("ByteDance/QuietBill", studies.lookup("VC01")["modules"])
        self.assertIn("finding.activity", studies.lookup("Microsoft/Account/US/ServicesAgreement")["registry"])
        with self.assertRaises(ValueError):
            studies.lookup("VC9999999")

    def test_shared_modules_survive_without_a_publication(self):
        key = "ByteDance/DelayedBillRelinking"
        with patch.dict(publications.INDEX, {}, clear=True):
            self.assertIn(key, studies.lookup("VD02")["analyses"])
            self.assertIn(key, studies.lookup("VC01")["analyses"])
            self.assertIn("ByteDance/QuietBill", studies.ANALYSES[key]["models"])
            self.assertIn(studies.MODELS[key]["module"] + ".elapsedInsufficient", studies.check_graph())

    def test_wrong_document_and_wrong_claim_fail(self):
        key = "ByteDance/QuietBill"
        bad = deepcopy(studies.INTERPRETATIONS[key])
        bad["norms"] = studies.INTERPRETATIONS["Alibaba/Inbox"]["norms"]
        with patch.dict(studies.INTERPRETATIONS, {key: bad}), self.assertRaisesRegex(ValueError, "Unmapped document"):
            studies.check_graph()
        model = deepcopy(studies.MODELS[key])
        model["theorems"].append("unproved")
        with patch.dict(studies.MODELS, {key: model}), self.assertRaisesRegex(ValueError, "Unmapped theorem"):
            studies.check_graph()
