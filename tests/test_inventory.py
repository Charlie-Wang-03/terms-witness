"""Public-only checks for structural reconstruction and conservative attribution."""
import copy
import unittest

from lean4terms import inventory as inv
from lean4terms.inventory_reader import card
from lean4terms.partition import Blocks, marker


class TestInventory(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.records = inv.load_all()
        cls.docs = inv.editions()
        cls.profiles = inv.load(inv.HOME / "profiles.json")
        cls.links = inv.associations()

    def test_versions_and_source_links(self):
        index = inv.index(self.records)
        versions = {data["version"] for data in index.values()}
        self.assertEqual(versions, set(inv.studies.SOURCES.values()) | {inv.history.PAIR["archive"]["id"]})
        self.assertEqual(len(versions), len(index))
        names = {s[0] for rec in self.records.values() for s in rec[2]}
        self.assertLessEqual(set(self.links), names)
        self.assertIn("prior.M24", names)
        for data in index.values():
            c = data["counts"]
            self.assertEqual(c["selected"] + c["unselected"], c["body"])

    def test_stale_or_incomplete(self):
        doc, notes, spans, _ = self.records["B"]
        v, profile = self.docs["B"][1], self.profiles["B"]
        for offset in (-1, 1):
            bad = copy.deepcopy(doc)
            bad["rows"][2][0] += offset
            with self.assertRaisesRegex(ValueError, "gap or overlap"):
                inv.validate(bad, v, profile, spans)
        with self.assertRaisesRegex(ValueError, "identity"):
            inv.validate(doc, self.docs["D"][1], profile, spans)
        with self.assertRaisesRegex(ValueError, "incomplete"):
            inv.validate({**doc, "rows": doc["rows"][:-1]}, v, profile, spans)
        shifted = list(spans)
        key, a, b, sha = shifted[0]
        shifted[0] = (key, a + 1, b, sha)
        with self.assertRaisesRegex(ValueError, "stale mapping"):
            inv.validate(doc, v, profile, shifted)
        with self.assertRaisesRegex(ValueError, "source"):
            inv.validate(doc, v, profile, spans, "x" * doc["length"])
        bad = copy.deepcopy(notes)
        bad["0"][0] = "stale"
        with self.assertRaisesRegex(ValueError, "stale reading"):
            inv.check_reading("B", doc["rows"], bad)
        broken = copy.deepcopy(doc["rows"])
        next(r for r in broken if r[3] == "2.2.1")[3] = "2.2.2"
        with self.assertRaisesRegex(ValueError, "numbered paragraphs"):
            inv.check_reading("B", broken, notes)

    def test_layout_and_intersections(self):
        rows = list(inv.entries(self.records["D"], self.links))
        heading = next(r for r in rows if r["locator"] == "4")
        self.assertTrue(heading["hits"])
        self.assertTrue(all(h["overlap"] == "layout" for h in heading["hits"]))
        self.assertNotIn("selected", heading["flags"])
        clips = [h for r in rows for h in r["hits"] if h["id"] == "D19"]
        self.assertGreater(len(clips), 1)
        self.assertEqual(sum(h["end"] - h["start"] for h in clips),
                         clips[0]["source_end"] - clips[0]["source_start"])
        self.assertIn("unselected", next(r for r in rows if r["locator"] == "12.2")["flags"])
        b = {r["locator"]: r for r in inv.entries(self.records["B"], self.links)}
        self.assertIn("5.2.2(22).iii", b)
        self.assertIn("unselected", b["2.2"]["flags"])
        self.assertIn("related_model_pending", b["2.2.3"]["flags"])
        self.assertEqual(b["12.5"]["reading"]["scope"], "mixed")

    def test_parser_and_escaping(self):
        parser = Blocks()
        parser.feed("<p>One  </p><ol><li><p>Two &amp; three</p></li></ol>")
        self.assertEqual(parser.offsets("One Two & three")[4], ("li", 1))
        self.assertEqual(marker("（１２）"), "(12)")
        self.assertEqual(marker("2026年"), "")
        row = next(inv.entries(self.records["B"], self.links))
        row["end"] = 100
        html = card(row, "<script>alert(1)</script>", 0)
        self.assertIn("&lt;script&gt;", html)
        self.assertNotIn("<script>", html)
