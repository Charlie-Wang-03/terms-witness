"""Expansion and integrity checks for research records."""

from copy import deepcopy
import json
import unittest
from unittest.mock import patch

from termswitness import china, coverage, reporting, site, validation


class ExpansionTests(unittest.TestCase):
    def test_shared_source_and_model_are_counted_once(self):
        evidence = china.load()
        baseline = coverage.calculate(evidence)
        case = dict(evidence["cases"][0], id="second-reading")
        evidence["cases"].append(case)
        notes = deepcopy(site.CHINA)
        for locale in site.LOCALES:
            rows = notes[locale]["cases"]
            rows[case["id"]] = dict(rows[evidence["cases"][0]["id"]], title="A & B")
        cases = {c["id"]: c for c in evidence["cases"]}
        with (patch.object(site, "CHINA_EVIDENCE", evidence), patch.object(site, "CHINA_CASES", cases),
              patch.object(site, "CHINA", notes)):
            pages = site.outputs()
        counts = coverage.calculate(evidence)
        self.assertEqual(counts["cases"], baseline["cases"] + 1)
        for field in ("agreement_versions", "fragments", "formal_declarations", "approved_public_findings"):
            self.assertEqual(counts[field], baseline[field])
        for locale in site.LOCALES:
            for name in ("companies/taobao.html", "cases.html", "sources.html", "china/second-reading.html"):
                self.assertIn("A &amp; B", pages[site.route(locale, name)])
            self.assertNotIn("A &amp; B", pages[site.route(locale, "index.html")])
            self.assertEqual(pages[site.route(locale, "cases.html")].count('data-level="original"'),
                             counts["cases"])

    def test_more_passages_and_broken_bindings(self):
        evidence = china.load()
        original = evidence["passages"][0]
        extra = dict(original, id="fixture.short", excerpt=original["excerpt"][:-1], end=original["end"] - 1)
        extra["excerpt_sha256"] = china.digest(extra["excerpt"].encode())
        evidence["passages"].append(extra)
        case = next(c for c in evidence["cases"] if original["id"] in c["passage_ids"])
        case["passage_ids"].append(extra["id"])
        self.assertEqual(china.check_sources(evidence)["passages"], len(evidence["passages"]))
        extra["excerpt_sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "digest"):
            china.check_sources(evidence)
        evidence["passages"].pop()
        with self.assertRaisesRegex(ValueError, "mismapped"):
            china.check_sources(evidence)

    def test_optional_and_variable_comparisons(self):
        copy = deepcopy(site.EDITORIAL)
        for locale in site.LOCALES:
            entries = copy[locale]["cases"]
            entries["finding.trial"].pop("comparison", None)
            entries["finding.trial"]["walkthrough"] = [{"title": "One", "body": "Step"}]
            guide = copy[locale]["guide"]
            guide["glossary"] = [{"term": "Term", "meaning": "Definition"}]
            guide["worked_steps"] = [{"title": "One", "body": "Step"}]
            guide["start_paragraphs"] = ["Introduction"]
            for key, layout in (("finding.activity", "branch"), ("finding.closure", "table")):
                data = {"display": layout, "visual_intro": "Compare", "caption": "Caption",
                        "reading": "Reading", "headers": ["Test", "A", "B", "C"],
                        "rows": [["First", "a", "b", "extra <value>"], ["Second", "d", "e", "f"]]}
                entries[key]["comparison"] = data
        with patch.object(site, "EDITORIAL", copy):
            pages = site.outputs()
        for locale in site.LOCALES:
            self.assertNotIn("#comparison", pages[site.route(locale, "cases/trial.html")])
            for key in ("activity", "closure"):
                self.assertIn("extra &lt;value&gt;", pages[site.route(locale, f"cases/{key}.html")])
        data["rows"][0].pop()
        with self.assertRaisesRegex(ValueError, "incomplete"):
            site.validate_comparison(data, "fixture")

    def test_new_domain_and_missing_evidence(self):
        model = {"id": "extension", "domain_condition_id": "condition.extension",
                 "input_signature": {"active": {"sort": "bool", "unit": None}},
                 "domain_witness": {"active": True}}
        conditions = {"condition.extension": {"model_id": model["id"],
                      "value": {"op": "field", "name": "active", "sort": "bool", "unit": None}}}
        validation.check_domain(model, conditions)
        for facts in (None, {}, {"active": False}):
            with self.assertRaisesRegex(ValueError, "satisfying fixture"):
                validation.check_domain(dict(model, domain_witness=facts), conditions)
        for rows in ([], [model, model]):
            with self.assertRaisesRegex(ValueError, "missing or duplicate"):
                validation.indexed(rows, "model")

    def test_report_and_site_share_totals_and_keep_drafts_separate(self):
        index = json.loads(reporting.outputs()["reports/index.json"])
        counts = index["coverage"]
        self.assertEqual(len(index["versions"]), counts["agreement_versions"])
        self.assertEqual(len(index["observations"]) + len(index["china_research"]), counts["cases"])
        self.assertTrue(all(d["publication"] == "draft" for d in index["china_research"]))
        self.assertEqual(counts["approved_public_findings"], sum(
            f["actual_company_defect_claim"] and f["status_axes"]["publication"] in ("approved", "published")
            for f in validation.records("findings")))
