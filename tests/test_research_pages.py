"""Publication boundaries outside the frozen research packages."""
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from scripts import check_contribution as intake, publish_site as pub, research_pages as pages


class PublicationTests(unittest.TestCase):
    def test_directory_and_readme_agree(self):
        rows = pub.catalog()
        books = pub.journal.load()
        graph = pub.trace_reports.resolve(books)
        counts = pub.metrics()
        self.assertEqual(set(pub.READMES), set(pub.site.LOCALES))
        self.assertEqual(pub.READMES["zh-CN"], "README.md")
        self.assertEqual(pub.READMES["en"], "README_EN.md")
        legacy = (pub.ROOT / "README.zh-CN.md").read_text(encoding="utf-8")
        self.assertIn("](README.md)", legacy)
        self.assertNotIn(pub.START, legacy)
        self.assertEqual(set(pub.FEATURED), {b["form"] for b in books.values() if b["form"] != "index"})
        for locale, filename in pub.READMES.items():
            summary = pub.overview(books, graph, counts, locale)
            path = pub.ROOT / filename
            other = "en" if locale == "zh-CN" else "zh-CN"
            self.assertIn("](" + pub.READMES[other] + ")", path.read_text(encoding="utf-8"))
            metrics = {
                "research/studies/catalog.json": len(pub.studies.CATALOG),
                "research/inventory/agreements.json": counts["objects"],
                "research/studies/README.md": len(pub.studies.DATA["rules"]),
                "research/reports/README.md": len(graph["proofs"]),
                pub.site.SITE_URL + pub.site.route(locale, "discoveries.html"):
                    sum(b["form"] != "index" for b in books.values()),
                "research/reports/": len(graph["findings"]),
            }
            for target, value in metrics.items():
                self.assertIn(f"]({target}) | **{value}** |", summary)
            pub.update_readme(path, summary, False)
            with self.assertRaisesRegex(ValueError, "README drift"):
                pub.update_readme(path, summary + " drift", False)
            for key, book in books.items():
                link = pub.site.SITE_URL + pub.site.route(locale, book["path"])
                featured = key in pub.FEATURED.values() or key in {"ticket-refund", "commercial-assets", "account-cutoff"}
                self.assertEqual(summary.count("](" + link + ")"), int(featured))
            excerpt = summary.split("```lean\n")[1].split("\n```")[0]
            proof = graph["proofs"]["Ticket.missingOrder"]
            model = pub.ROOT / proof["module"]
            self.assertTrue(excerpt.startswith("theorem missingOrder "))
            self.assertIn(excerpt, model.read_text(encoding="utf-8"))
            self.assertIn("](" + proof["registry"] + ")", summary)
            text = path.read_text(encoding="utf-8")
            self.assertTrue(text.startswith("# Lean4Terms"))
            self.assertIn("--impact ticket-refund/order", text)
            for key in ("ticket-refund", "broker-source", "stream-exit"):
                self.assertIn(pub.site.SITE_URL + pub.site.route(locale, books[key]["path"]), text.split(pub.START)[0])
            reader = pages.Reader(locale, rows, counts, {}, {})
            index = reader.directory()
            for row in rows:
                self.assertEqual(index.count('href="' + pages.destination(row) + '"'), 1)

    def test_generated_sources_are_not_new_authorities(self):
        row = pub.catalog()[0]
        with patch.object(pub.studies, "load", return_value=[row, row]):
            with self.assertRaises(ValueError):
                pub.catalog()
        with patch.object(pub.studies, "load", return_value=[dict(row, file="../private.md")]):
            with self.assertRaises(ValueError):
                pub.catalog()

    def test_reject_stale_or_unexpected_output(self):
        with TemporaryDirectory(dir=Path.cwd()) as tmp:
            target = Path(tmp)
            pub.publish({"a.html": "<p>ok</p>"}, target, False)
            with self.assertRaises(ValueError):
                pub.publish({"a.html": "changed"}, target, True)
            (target / ".hidden").write_text("private", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Unexpected"):
                pub.publish({"a.html": "<p>ok</p>"}, target, False)

    def test_control_selection_must_be_unambiguous(self):
        sample = {"priority": {}, "input": "marker"}
        for samples in ([], [sample, sample]):
            with self.assertRaises(ValueError):
                pages.example({"samples": samples}, "marker", "case", "reason")

    def test_markup_escaped_and_language_switch(self):
        row = next(r for r in pub.catalog() if r["id"] == "holdout")
        fake = dict(row, en=dict(row["en"], title="<script>unsafe</script>", review="A & B"))
        html = pages.Reader("en", [fake], {}, {}, {}).paper(fake)
        self.assertIn("&lt;script&gt;unsafe&lt;/script&gt;", html)
        self.assertIn("A &amp; B", html)
        self.assertIn('hreflang="zh-CN"', html)
        self.assertIn('href="../contribute.html"', html)


class ContributionTests(unittest.TestCase):
    def test_private_paths_links_and_size(self):
        for path in (".private/plan.md", "d/.cache/raw", "foo.PDF", "a/.env.local", "site/a", "public/b"):
            self.assertIsNotNone(intake.classify(path, "100644", 1))
        for mode in ("120000", "160000"):
            self.assertIsNotNone(intake.classify("sample.md", mode, 1))
        self.assertIsNotNone(intake.classify("tiny.md", "100644", intake.LIMIT + 1))
        self.assertIsNone(intake.classify("research/proof.lean", "100644", 80))

    def test_no_content_in_diagnostics(self):
        secret = b"gh" + b"p_" + b"z" * 34
        raw = b":000000 100644 zero id A\x00sensitive-filename\x00"
        out = StringIO()
        with patch.object(intake, "git", side_effect=[raw, b"40", secret]), \
                patch("sys.argv", ["screen"]), redirect_stdout(out):
            self.assertEqual(intake.main(), 1)
        self.assertNotIn(secret.decode(), out.getvalue())
        self.assertNotIn("sensitive-filename", out.getvalue())
        self.assertIsNotNone(intake.inspect(b"\0binary"))
        self.assertIsNone(intake.inspect("第 3 条，反例".encode()))
