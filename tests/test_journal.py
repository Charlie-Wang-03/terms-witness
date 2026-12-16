"""HTML and navigation contracts for the public reading edition."""
import unittest

from lean4terms import site
from scripts import journal


class JournalTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()

    def test_manuscripts(self):
        for lang in site.LOCALES:
            edition = journal.Edition(self.books, lang)
            index = edition.directory("discoveries")
            for record in self.books.values():
                with self.subTest(lang=lang, article=record["id"]):
                    target = 'href="' + record["path"] + '"'
                    listed = record["form"] != "index"
                    self.assertEqual(index.count(target), int(listed))
                    self.assertEqual(edition.directory("companies").count(target),
                                     int(record["form"] in ("overview", "focus")))
                    self.assertEqual(edition.directory("reports").count(target), int(record["form"] == "topic"))
                    body = edition.report(record)
                    parser = site.Links()
                    parser.feed(body)
                    self.assertEqual(body.count("<h1>"), 1)
                    self.assertNotIn("**", body)
                    self.assertNotIn("`", body)
                    if edition.zh:
                        self.assertIn("challenge", parser.ids)
                        for slug in record.get("findings", {}):
                            self.assertIn("claim-"+slug, parser.ids)
                        for url in parser.urls:
                            if url.startswith("#"):
                                self.assertIn(url[1:], parser.ids)
                    else:
                        self.assertIn("zh-CN/" + record["path"], body)

    def test_home_actions_and_method_bookmarks(self):
        from scripts import research_pages, publish_site
        for lang in site.LOCALES:
            ed = journal.Edition(self.books, lang)
            home = site.Links()
            home.feed(ed.home())
            search = ed.directory("discoveries")
            for key in ("ticket-refund", "broker-source", "stream-exit"):
                self.assertIn(self.books[key]["path"], home.urls)
                item = ed.item(key, "discoveries.html", True)
                self.assertIn("司法案例", item)
                self.assertIn("court case", item)
                self.assertLess(search.index(item), search.index('href="studies/bytedance.html"'))
            for name in ("README", "lounge", "reassessment"):
                self.assertIn(f"{site.REPO_URL}/blob/main/research/disputes/{name}.md", home.urls)
            self.assertIn("https://github.com/lean-cn-law/lean-cn-law", home.urls)
            self.assertIn("https://lean-cn-law.com/" if ed.zh else "https://lean-cn-law.com/en/", home.urls)
            for path in ("companies", "reports", "method", "discoveries", "contribute"):
                self.assertIn(path+".html", home.urls)
            method = site.Links()
            html = research_pages.Reader(lang, publish_site.catalog(), {}, {}, {}).directory()
            method.feed(ed.project("method.html", html))
            for old, target in (("guide.html", "method.html"),
                                ("research.html", "method.html#experiments")):
                redirect = site.Links()
                redirect.feed(journal.moved(lang, old, target))
                self.assertIn(target, redirect.urls)
                self.assertTrue(redirect.ids <= method.ids)
                self.assertNotIn(old, method.urls)
            self.assertTrue({"capture", "interpret", "search", "prove", "review",
                             "experiments", "worked", "glossary", "limits"} <= method.ids)
            self.assertIn("structure Norm", html)
            self.assertNotIn("selection-test", html)
            self.assertNotIn("review.html", home.urls)
            self.assertNotIn("review.html", method.urls)

    def test_links_and_html(self):
        article = journal.Article(self.books, next(iter(self.books.values())))
        self.assertIn("&lt;script&gt;", article.inline("<script>"))
        for url in ("javascript:evil", "//example.org", "../../.private/notes.md"):
            with self.subTest(url=url), self.assertRaises(ValueError):
                article.url(url)
