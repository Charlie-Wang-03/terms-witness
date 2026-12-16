"""Source trust boundaries and the shared public company index."""
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from lean4terms import inventory, site, studies
from research.studies import check, origins
from scripts import company_index, journal, trace_reports


class OriginsTests(unittest.TestCase):
    def test_new_product_and_wrong_scope(self):
        scope = "Example/Drive/CN"
        path = scope + "/Terms/Observed20200101H12345678"
        policy = {scope: [{"host": "legal.example.org"}]}
        url = "https://legal.example.org/terms"
        version = dict(id="sample", country_version="CN", language="zh-CN",
                       official_url=url, retrieval_url=url, normalizer=origins.HTML)
        self.assertEqual(origins.check(path, version, policy), (scope, 0))
        for field, value in (("country_version", "US"), ("language", "en"),
                             ("normalizer", origins.DOM), ("rendered_sha256", "a"*64),
                             ("retrieval_url", url + "/other"), ("official_url", "http://legal.example.org")):
            with self.subTest(field=field), self.assertRaises(ValueError):
                origins.check(path, dict(version, **{field: value}), policy)
        for other in ("Other/Drive/CN", "Example/Cloud/CN"):
            with self.assertRaises(ValueError):
                origins.check(path.replace(scope, other), version, policy)
        for bad in ("legal.example.org.invalid", "x@legal.example.org", "legal.example.org:443"):
            other = "https://" + bad + "/terms"
            with self.assertRaises(ValueError):
                origins.check(path, dict(version, official_url=other, retrieval_url=other), policy)

    def test_existing_sources_and_redirects(self):
        _, sources = check.check_rules(studies.DATA, False)
        self.assertEqual(set(sources), set(studies.SOURCES))
        editions = inventory.editions()
        policy = studies.load(studies.HERE / "origins.json")
        for alias in ("HG", "U", "LP", "D"):
            path, v = editions[alias]
            with self.subTest(alias=alias), self.assertRaises(ValueError):
                origins.check(path, dict(v, retrieval_url=v["retrieval_url"]+"x"), policy)
        path, v = editions["X"]
        with self.assertRaises(ValueError):
            origins.check(path, dict(v, rendered_sha256="bad"), policy)

    def test_outline_creation_never_overwrites(self):
        path, v = inventory.editions()["T"]
        outline = studies.load(check.ROOT / "corpus" / path / "outline.json")
        with TemporaryDirectory(dir=check.ROOT) as tmp, patch.object(check, "ROOT", Path(tmp)), \
                patch.object(inventory, "outline", return_value=(outline, None)):
            folder = Path(tmp) / "corpus" / path
            folder.mkdir(parents=True)
            check.check_outline("T", True)
            check.check_outline("T", False)
            with self.assertRaises(FileExistsError):
                check.check_outline("T", True)
            self.assertEqual(studies.load(folder / "outline.json"), outline)


class CompanyIndexTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()
        cls.graph = trace_reports.resolve(cls.books)
        cls.companies = company_index.build(cls.graph)

    def test_baidu_matrix_evidence(self):
        # Check each edition rather than locking the number of products or proofs.
        for row in self.companies["Baidu"]:
            alias = studies.CATALOG[row["path"]]["alias"]
            with self.subTest(edition=alias):
                self.assertIsNotNone(row["model"])
                self.assertTrue((studies.ROOT / "corpus" / row["path"] / "reading.json").is_file())
                proof = company_index.agreements.REGISTRY[alias]["module"]
                self.assertTrue({"witnesses", "everyRuleHasWitness", "everyInputMatters"}
                                <= set(row["modules"][proof]))
                self.assertTrue(set(row["modules"]) & company_index.agreements.COMBINATIONS.keys())
                self.assertTrue(row["linked"])
                self.assertTrue(row["sections"])
                self.assertEqual(set(trace_reports.affected(self.graph, alias)), set(row["sections"]))

    def test_edition_and_claim_scope(self):
        rows = [row for group in self.companies.values() for row in group]
        self.assertCountEqual([row["path"] for row in rows], studies.CATALOG)
        self.assertEqual({row["source"]["id"] for row in rows if row["model"]},
                         {studies.SOURCES[k] for k in company_index.agreements.REGISTRY})
        for row in rows:
            folder = "corpus/" + row["path"]
            for proof in row["linked"]:
                self.assertTrue(any(self.graph["spans"][e["span"]]["folder"] == folder
                                    for e in self.graph["proofs"][proof]["evidence"]))
            for point in row["sections"].values():
                self.assertIn(folder, [self.graph["spans"][s]["folder"] for s in point["spans"]])
        self.assertTrue(any("notice-opportunity/access" in r["sections"] for r in self.companies["Alibaba"]))

    def test_bilingual_company_pages(self):
        for lang in site.LOCALES:
            ed = journal.Edition(self.books, lang, self.graph, self.companies)
            directory = ed.evidence_directory()
            for company, rows in self.companies.items():
                self.assertIn('href="evidence/'+company+'.html"', directory)
                doc = ed.company_evidence(company)
                self.assertEqual(doc.count("<h1>"), 1)
                for row in rows:
                    self.assertIn(row["source"]["id"], doc)
                    if row["model"]:
                        self.assertIn(row["model"], doc)
                for r in self.books.values():
                    if r["form"] == "index":
                        self.assertEqual('href="../'+r["path"]+'"' in doc, company == r["group"])
            self.assertIn("#claim-access", ed.company_evidence("Alibaba"))
            self.assertIn("Inbox.lean", ed.company_evidence("Alibaba"))
            self.assertIn("Taobao.lean", ed.company_evidence("Alibaba"))
            self.assertIn("Deadline.lean", ed.company_evidence("Apple"))
            self.assertNotIn("Inbox.lean", ed.company_evidence("Apple"))

    def test_multiple_supplements_without_new_report(self):
        settings = journal.settings()
        extra = deepcopy(settings["indexes"][0])
        extra.update(group="Alibaba", id="additional", file="research/inventory/agreements.md")
        settings["indexes"].append(extra)
        books = trace_reports.catalog(settings)
        self.assertEqual(self.graph["findings"], trace_reports.resolve(books)["findings"])
        extra["id"] = "bytedance"
        with self.assertRaises(ValueError):
            trace_reports.catalog(settings)
