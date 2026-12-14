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
                    self.assertIn('href="' + record["path"] + '"', index)
                    body = edition.report(record)
                    parser = site.Links()
                    parser.feed(body)
                    self.assertEqual(body.count("<h1>"), 1)
                    self.assertNotIn("**", body)
                    self.assertNotIn("`", body)
                    if edition.zh:
                        self.assertIn("challenge", parser.ids)
                        for url in parser.urls:
                            if url.startswith("#"):
                                self.assertIn(url[1:], parser.ids)
                    else:
                        self.assertIn("zh-CN/" + record["path"], body)

    def test_links_and_html(self):
        article = journal.Article(self.books, next(iter(self.books.values())))
        self.assertIn("&lt;script&gt;", article.inline("<script>"))
        for url in ("javascript:evil", "//example.org", "../../.private/notes.md"):
            with self.subTest(url=url), self.assertRaises(ValueError):
                article.url(url)
