import tempfile
from copy import deepcopy
import unittest
from html import escape
from pathlib import Path
from unittest.mock import patch
from lean4terms import reporting, site
from lean4terms import community, reading, reviews
from lean4terms.coverage import calculate
from lean4terms.evidence import state
from lean4terms.validation import records


class PublicationTests(unittest.TestCase):
    def test_review_requires_a_matching_human_decision(self):
        event = deepcopy(reviews.EVENTS[0])
        qid = event["question"]
        with patch.object(reviews, "EVENTS", [event]), patch.object(reviews, "REPO_URL", "https://example.invalid"):
            event.update(origin="editorial", decision="retain")
            event.pop("review", None)
            self.assertEqual(reviews.status(qid), "waiting")
            event["origin"] = "independent"
            with self.assertRaisesRegex(ValueError, "independent"):
                reviews.validate([event])
            for lang in site.LOCALES:
                event[lang].update(opinion="test opinion", interests="fixture only")
            event["review"] = dict(permalink="https://example.invalid/issues/1#issuecomment-1",
                                   inputs=reviews.fingerprint(qid), human=True, not_author=True,
                                   interests_checked=True, source_checked=True, public_consent=True)
            reviews.validate([event])
            self.assertEqual(reviews.status(qid), "done")
            with self.assertRaisesRegex(ValueError, "duplicate"):
                reviews.validate([event, event])
            with patch.dict(event["review"], not_author=False):
                with self.assertRaisesRegex(ValueError, "independent"):
                    reviews.validate([event])
            with patch.dict(reading.QUESTIONS[qid], analysis="changed"):
                self.assertEqual(reviews.status(qid), "stale")
            event["decision"] = "dispute"
            self.assertEqual(reviews.status(qid), "disputed")
            event["versions"] = ["obsolete"]
            self.assertEqual(reviews.status(qid), "stale")

    def test_contribution_paths_and_credit_consent(self):
        rendered = site.outputs()
        for locale in site.LOCALES:
            self.assertNotIn(site.route(locale, "review.html"), rendered)
            landing = rendered[site.route(locale, "contribute.html")]
            for role in ("developers", "industry", "professionals"):
                self.assertIn(f'id="{role}"', landing)
                self.assertIn(f'href="#{role}"', landing)
            for template in ("model.yml", "update.yml", "review.yml"):
                self.assertIn("template="+template, landing)
            credits = rendered[site.route(locale, "contributors.html")]
            self.assertIn("/blob/main/GOVERNANCE.md", credits)
            self.assertIn("@Charlie-Wang-03", credits)
            self.assertNotIn("review.js", landing)
            self.assertNotIn("data-review", landing)
            index = rendered[site.route(locale, "cases.html")]
            self.assertNotIn("data-answer=", index)
            self.assertNotIn("data-words", index)
            for qid, topic in reading.TOPICS.items():
                self.assertIn(f'id="{qid}" href="reports/{topic["slug"]}.html#{qid}"', index)
        self.assertTrue(community.THREADS.keys() <= reading.QUESTIONS.keys())
        self.assertEqual(len(set(community.THREADS.values())), len(community.THREADS))
        credit = {"question": next(iter(community.THREADS)), "name": "<test>", "en": "note", "zh-CN": "示例"}
        with patch.dict(community.DATA, credits=[credit]):
            with self.assertRaisesRegex(ValueError, "opted-in"):
                site.outputs()
            credit["consent"] = True
            self.assertIn("&lt;test&gt;", site.outputs()["contributors.html"])

    def test_company_and_topic_routes_share_one_answer(self):
        rendered = site.outputs()
        for locale in site.LOCALES:
            pages = {path: html for path, html in rendered.items() if path.endswith(".html")
                     and path.startswith("zh-CN/") == (locale == "zh-CN")}
            for qid, question in reading.QUESTIONS.items():
                marker = f'data-answer="{qid}"'
                chapter = reading.TOPICS[qid]
                target = "reports/" + chapter["slug"] + ".html"
                self.assertEqual(sum(html.count(marker) for html in pages.values()), 1, qid)
                self.assertIn(marker, pages[site.route(locale, target)])
                for company in reading.COMPANIES:
                    if any(r.rstrip("0123456789") in company["keys"] for r in question["rules"]):
                        html = pages[site.route(locale, "companies/" + company["slug"] + ".html")]
                        self.assertEqual(html.count(f'href="../{target}#{qid}"'), 1, qid)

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
        pages = {p for p in rendered if p.endswith(".html") and not p.startswith("zh-CN/")}
        self.assertTrue({"index.html", "cases.html", "sources.html", "guide.html", "method.html",
                         "findings.html", "contribute.html", "reproduce.html", "china-platforms.html"} <= pages)
        self.assertEqual({"zh-CN/" + p for p in pages}, {p for p in rendered if p.startswith("zh-CN/")})
        counts = calculate()
        self.assertIn("glossary-grid", rendered["guide.html"])
        self.assertIn("glossary-grid", rendered["zh-CN/guide.html"])
        self.assertIn('aria-label="页脚导航"', rendered["zh-CN/index.html"])
        sources = {item["id"]: item for item in records("sources")}
        clauses = {item["id"]: item for item in records("clauses")}
        interpretations = {item["id"]: item for item in records("interpretations")}
        witnesses = {item["id"]: item for item in records("counterexamples")}
        for source in records("sources"):
            excerpt = escape(source["excerpt"], quote=True)
            self.assertIn(excerpt, rendered["sources.html"])
            self.assertIn(excerpt, rendered["zh-CN/sources.html"])
        for prefix in ("", "zh-CN/"):
            source_page = rendered[prefix + "sources.html"]
            self.assertEqual(source_page.count(" data-fragment "), counts["fragments"]["declared"])
            self.assertEqual(source_page.count(" data-source-group>"), counts["agreement_versions"])
            for passage in site.CHINA_EVIDENCE["passages"]:
                self.assertIn(escape(passage["excerpt"]), source_page)
            home = rendered[prefix + "index.html"]
            library = rendered[prefix + "cases.html"]
            self.assertIn('href="companies.html"', home)
            self.assertIn('href="reports.html"', home)
            self.assertNotIn('href="china-platforms.html"', home)
            self.assertEqual(library.count('data-level="original"'), counts["cases"])
            for service in site.CHINA_CASES:
                self.assertEqual(library.count(f'href="china/{service}.html"'), 1)
                self.assertNotIn(f'china/{service}.html', home)
        for service in site.CHINA_CASES:
            version = site.china_versions()[service]
            for prefix, language in (("", "en"), ("zh-CN/", "zh-CN")):
                detail = rendered[f"{prefix}china/{service}.html"]
                self.assertIn(f'<html lang="{language}">', detail)
                self.assertIn(site.CHINA[language]["ui"]["draft_title"], detail)
                self.assertIn(f'href="../cases.html">{site.CHINA[language]["ui"]["back_link"]}', detail)
                self.assertIn('aria-current="page"', detail)
                self.assertIn(version["official_url"].replace("&", "&amp;"), detail)
                for passage in site.CHINA_EVIDENCE["passages"]:
                    if passage["id"] in site.CHINA_CASES[service]["passage_ids"]:
                        self.assertIn(escape(passage["excerpt"], quote=True), detail)
        for finding in records("findings"):
            slug = site.case_slug(finding)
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
            self.assertIn(escape(site.COPY["zh-CN"]["cases"][finding["id"]]["scenario"]),
                          rendered[f"zh-CN/cases/{slug}.html"])


if __name__ == "__main__":
    unittest.main()
