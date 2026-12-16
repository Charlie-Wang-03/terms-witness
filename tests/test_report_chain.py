"""Report ownership, pinpoint evidence and reverse lookup."""
from copy import deepcopy
import unittest

from scripts import journal, trace_reports as trace


class ChainTests(unittest.TestCase):
    def test_court_record_and_unrelated_event_remain_distinct(self):
        from research.articles.case_evidence import anchors

        self.assertEqual(set(trace.affected(self.graph, "wanzhou")), {"ticket-refund/channel"})
        key = "ticket-refund"
        record = trace.load(trace.ROOT / "research/articles" / key / "evidence.json")
        self.assertEqual(anchors(record, key)["wanzhou@unit"]["kind"], "comparison")
        record["theorems"]["Ticket.controls"] = ["wanzhou@unit"]
        with self.assertRaises(ValueError):
            anchors(record, key)

    @classmethod
    def setUpClass(cls):
        cls.books = journal.load()
        cls.graph = trace.resolve(cls.books)

    def test_round_trip_and_handoff(self):
        key = "account-cutoff/balance"
        package = trace.handoff(self.graph, [key])
        self.assertEqual(package["fingerprint"], trace.handoff(self.graph, [key])["fingerprint"])
        self.assertIn("CutoffReceipt.noDecision", package["proofs"])
        self.assertIn(key, trace.affected(self.graph, "VP@3326"))
        self.assertIn(key, trace.affected(self.graph, "Lean4Terms/Domains/Settlement.lean"))
        for span in package["spans"].values():
            self.assertIn(key, trace.affected(self.graph, span["version"]))
        self.assertTrue(all(not p.startswith(".") for p in package["inputs"]))
        revised = deepcopy(self.graph)
        revised["proofs"]["CutoffReceipt.noDecision"]["evidence"].pop()
        self.assertNotEqual(package["fingerprint"], trace.handoff(revised, [key])["fingerprint"])

    def test_proof_routes(self):
        self.assertIn("bytedance/selection", trace.affected(self.graph, "X.art3_9_1"))
        self.assertIn("notice-opportunity/mail", trace.affected(self.graph, "Microsoft/Quota"))
        self.assertFalse(list(trace.affected(self.graph, "no-such-clause")))
        for record in self.graph["proofs"].values():
            for e in record["evidence"]:
                self.assertTrue((trace.ROOT / e["translation"]).is_file())
                self.assertIn(e["span"], self.graph["spans"])

    def test_broken_links_and_false_comparison_rejected(self):
        for field, value in (("section", "Missing"), ("proofs", ["CutoffReceipt.notRegistered"]),
                             ("seeAlso", ["missing/point"])):
            with self.subTest(field=field), self.assertRaises(ValueError):
                books = deepcopy(self.books)
                books["account-cutoff"]["findings"]["balance"][field] = value
                trace.resolve(books)
        books = deepcopy(self.books)
        books["account-cutoff"]["form"] = "topic"
        with self.assertRaisesRegex(ValueError, "company scope"):
            trace.resolve(books)

    def test_duplicate_report_type_is_not_accepted(self):
        settings = journal.settings()
        settings["indexes"][0]["form"] = "focus"
        with self.assertRaises(ValueError):
            trace.catalog(settings)
