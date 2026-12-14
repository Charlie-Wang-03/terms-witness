"""Editorial projections must keep working as the corpus expands."""
import unittest

from lean4terms import reading
from scripts import longform as lf


class EssayTests(unittest.TestCase):
    def test_public_reader_keeps_proofs_and_sources(self):
        reader = reading.Reader("zh-CN", lf.records("findings"))
        manuscripts = {p.relative_to(lf.BOOK).with_suffix(".html").as_posix()
                       for group in ("companies", "reports") for p in (lf.BOOK / group).glob("*.md")}
        self.assertEqual(set(lf.PAGES), manuscripts)
        for name, row in lf.PAGES.items():
            with self.subTest(name=name):
                company = name.startswith("companies/")
                original = reader.company(row) if company else reader.report(row)
                page = lf.render(name, original)
                self.assertLess(page.index('class="essay"'), page.index('id="proofs"'))
                self.assertIn('class="endnotes"', page)
                self.assertNotIn("<p># ", page)
                self.assertNotIn("research/studies/check.py", page)
                if company:
                    for i, step in enumerate(row["steps"], 1):
                        self.assertIn(f'id="step-{i}"', page)
                        self.assertIn(reader.question_link(step["qid"]), page)
                else:
                    for key in row["questions"]:
                        self.assertEqual(page.count(f'id="{key}"'), 1)
                        self.assertIn(reading.h(reading.LEAN[key].strip()), page)

    def test_comparison_escapes_cells_and_rejects_a_shifted_column(self):
        block = "### 对照\n|条件|结果|\n|<em>|通过|"
        html = lf.comparison(block, "demo")
        self.assertIn('<th scope="row">&lt;em&gt;</th>', html)
        with self.assertRaises(ValueError):
            lf.comparison(block + "多一列|", "demo")

    def test_text_is_escaped_and_references_checked(self):
        reader = reading.Reader("zh-CN", [])
        reader.path = "zh-CN/companies/jianying.html"
        intro = "导语\n\n## 标题\n\n<script>text</script>"
        _, _, html, notes = lf.manuscript("demo", intro + "[H01][Q40]", reader)
        self.assertIn("&lt;script&gt;", html)
        self.assertIn('href="#note-H01"', html)
        self.assertIn('href="../rules.html#H01"', lf.endnotes(reader, notes))
        for suffix in ("[Q999]", "[H999]", "[Q14]", "[H01", "[H01]text"):
            with self.assertRaises(ValueError):
                lf.manuscript("demo", intro + suffix, reader)
