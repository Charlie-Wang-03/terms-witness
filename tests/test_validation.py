import copy
import json
import unittest
from jsonschema import Draft202012Validator, FormatChecker
from termswitness.canonical import DIRECTORIES, build
from termswitness.corpus import ROOT
from termswitness.validation import check_priority, check_canonical_business, records, validate
from termswitness.ir import infer


class ValidationTests(unittest.TestCase):
    def test_current_production_graph(self):
        self.assertEqual(validate()["observations"], len(records("findings")))

    def test_canonical_schema_and_reference_failures(self):
        dataset = build()
        schema = json.loads((ROOT / "schemas/records.schema.json").read_text(encoding="utf-8"))
        self.assertEqual(len(dataset["records"]), sum(len(records(d)) for d in DIRECTORIES))
        Draft202012Validator(schema, format_checker=FormatChecker()).validate(dataset)
        models = json.loads((ROOT / "models/registry.json").read_text(encoding="utf-8"))["models"]
        broken = copy.deepcopy(dataset)
        finding = next(r for r in broken["records"] if r["kind"] == "finding")
        finding["clause_ids"].append("clause.missing")
        with self.assertRaisesRegex(ValueError, "missing or mistyped clause_ids"):
            check_canonical_business(broken, models)
        finding["clause_ids"][-1] = "company.apple"
        with self.assertRaisesRegex(ValueError, "mistyped clause_ids"):
            check_canonical_business(broken, models)
        finding["clause_ids"].pop()
        finding["agreement_version_ids"] = ["company.apple"]
        with self.assertRaisesRegex(ValueError, "mistyped agreement_version_ids"):
            check_canonical_business(broken, models)
        finding["agreement_version_ids"] = next(
            r["agreement_version_ids"] for r in dataset["records"] if r["id"] == finding["id"]
        )
        finding["status_axes"]["publication"] = "approved"
        with self.assertRaisesRegex(ValueError, "publication approval absent"):
            check_canonical_business(broken, models)

    def test_priority_cycle_and_missing_basis(self):
        norms = copy.deepcopy(records("norms")[:2])
        a, b = norms
        a["overrides_norm_ids"] = [b["id"]]
        a["priority_basis"] = "source_stated"
        b["overrides_norm_ids"] = [a["id"]]
        b["priority_basis"] = "source_stated"
        with self.assertRaisesRegex(ValueError, "priority cycle"):
            check_priority(norms)
        b["overrides_norm_ids"] = []
        a["priority_basis"] = "none"
        with self.assertRaisesRegex(ValueError, "lacks basis"):
            check_priority(norms)

    def test_unknown_field_and_unit_mismatch(self):
        expr = {"op": "field", "name": "missing", "sort": "bool", "unit": None}
        with self.assertRaises(ValueError):
            infer(expr, {})
        expr = {"op": "lt", "left": {"op": "int", "value": 1, "unit": "seconds"}, "right": {"op": "int", "value": 2, "unit": "dollars"}}
        with self.assertRaises(ValueError):
            infer(expr, {})


if __name__ == "__main__":
    unittest.main()
