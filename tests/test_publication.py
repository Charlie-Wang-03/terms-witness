import tempfile
import unittest
from html import escape
from pathlib import Path
from unittest.mock import patch
from termswitness import reporting, site
from termswitness.evidence import state
from termswitness.validation import records


class PublicationTests(unittest.TestCase):
    def test_stale_dependency_detected(self):
        finding = records("findings")[0].copy()
        finding["dependency_sha256"] = "0" * 64
        self.assertEqual(state(finding), "stale")

    def test_html_escapes_and_rejects_script_url(self):
        rendered = site.page("<script>alert(1)</script>", "")
        self.assertIn("&lt;script&gt;", rendered)
        with self.assertRaises(ValueError):
            site.safe_url("javascript:alert(1)")

    def test_site_and_report_checks_need_baseline(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(site, "ROOT", Path(directory)), patch.object(site, "outputs", return_value={"index.html": "safe"}):
            with self.assertRaises(ValueError):
                site.build(check=True)
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(reporting, "ROOT", Path(directory)), patch.object(reporting, "outputs", return_value={"reports/implementation.md": "draft"}):
            with self.assertRaises(ValueError):
                reporting.build(check=True)

    def test_site_check_rejects_stale_generated_page(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(site, "ROOT", Path(directory)), patch.object(site, "outputs", return_value={"index.html": "safe"}):
            site.build()
            stale = Path(directory) / "site/old.html"
            stale.write_text("obsolete", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "unexpected generated site file"):
                site.build(check=True)

    def test_bilingual_site_keeps_source_text_and_case_status(self):
        rendered = site.outputs()  # Also checks every generated local link and anchor.
        self.assertEqual(len([name for name in rendered if name.endswith(".html")]), 30)
        self.assertIn("glossary-grid", rendered["guide.html"])
        self.assertIn("glossary-grid", rendered["zh-CN/guide.html"])
        self.assertIn('aria-label="页脚导航"', rendered["zh-CN/index.html"])
        self.assertIn('01 / 公众阅读', rendered["zh-CN/index.html"])
        sources = {item["id"]: item for item in records("sources")}
        clauses = {item["id"]: item for item in records("clauses")}
        interpretations = {item["id"]: item for item in records("interpretations")}
        witnesses = {item["id"]: item for item in records("counterexamples")}
        for source in records("sources"):
            excerpt = escape(source["excerpt"], quote=True)
            self.assertIn(excerpt, rendered["sources.html"])
            self.assertIn(excerpt, rendered["zh-CN/sources.html"])
        for prefix in ("", "zh-CN/"):
            for name in ("index.html", "cases.html"):
                page = rendered[prefix + name]
                self.assertEqual(page.count('<article class="case-row">'), 6)
                for service in site.CHINA_ORDER:
                    self.assertIn(f'china/{service}.html', page)
                self.assertNotIn('href="china-platforms.html"', page)
        for service in site.CHINA_ORDER:
            version = site.china_versions()[service]
            for prefix, language in (("", "en"), ("zh-CN/", "zh-CN")):
                detail = rendered[f"{prefix}china/{service}.html"]
                self.assertIn(f'<html lang="{language}">', detail)
                self.assertIn("status-draft", rendered[f"{prefix}cases.html"])
                self.assertIn(f'href="../cases.html">{site.CHINA[language]["ui"]["back_link"]}', detail)
                self.assertIn('aria-current="page"', detail)
                self.assertIn(version["official_url"].replace("&", "&amp;"), detail)
                for passage in site.CHINA_EVIDENCE["passages"]:
                    if passage["source_version_id"] == version["id"]:
                        self.assertIn(escape(passage["excerpt"], quote=True), detail)
        for finding in records("findings"):
            slug = finding["id"].rsplit(".", 1)[-1]
            for prefix, language in (("", "en"), ("zh-CN/", "zh-CN")):
                detail = rendered[f"{prefix}cases/{slug}.html"]
                presentation = site.EDITORIAL[language]["cases"][finding["id"]]
                lead = clauses[presentation["lead_clause_id"]]
                excerpt = sources[lead["source_reference_id"]]["excerpt"]
                self.assertIn(f'<html lang="{language}">', detail)
                self.assertIn(escape(presentation["reader_title"], quote=True), detail)
                self.assertIn(escape(excerpt, quote=True), detail)
                self.assertIn("evidence-chain", detail)
                self.assertIn("technical-details", detail)
                self.assertIn(finding["dependency_sha256"], detail)
                self.assertIn(site.label(language, finding["status_axes"]["publication"]), detail)
                for ident in finding["interpretation_ids"]:
                    self.assertIn(escape(site.localized(language, "interpretations", interpretations[ident], "summary"), quote=True), detail)
                for name, value in witnesses[finding["counterexample_id"]]["assignments"].items():
                    self.assertIn(f"<code>{name}</code>", detail)
                    self.assertIn(f"<code>{str(value).lower()}</code>", detail)
            self.assertIn(site.COPY["zh-CN"]["cases"][finding["id"]]["scenario"],
                          rendered[f"zh-CN/cases/{slug}.html"])


if __name__ == "__main__":
    unittest.main()
