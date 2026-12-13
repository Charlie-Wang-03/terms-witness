from copy import deepcopy
import unittest
from unittest.mock import patch

from lean4terms import history, reviews


class EditionTests(unittest.TestCase):
    def test_actual_transition(self):
        result = history.check()
        self.assertEqual(result["changes"]["M04"], "layout")
        self.assertEqual(result["changes"]["M24"], "edited")
        self.assertEqual(set(result["recheck"]), {"Microsoft/Rewards"})
        self.assertIn("repair", result["recheck"]["Microsoft/Rewards"]["rewrites"])
        self.assertEqual(reviews.status("Q32"), "stale")
        self.assertIn(history.PAIR["archive"]["id"], reviews.versions("Q32"))
        self.assertNotIn(history.PAIR["archive"]["id"], reviews.versions("Q13"))
        self.assertEqual(set(history.impact({"P08"})), {"Microsoft/Expiry"})
        self.assertNotIn("Microsoft/Rewards", history.impact({"P07", "M19"}))

    def test_bad_join_or_incomplete_replay(self):
        for key, value in [("language", "zh"), ("effective_on", "2027-09-30")]:
            pair = deepcopy(history.PAIR)
            pair["archive"][key] = value
            with self.assertRaises(ValueError):
                history.check(pair=pair)
        pair = deepcopy(history.PAIR)
        pair["replay"]["Microsoft/Rewards"]["checks"].remove("repair")
        with self.assertRaisesRegex(ValueError, "replay"):
            history.check(pair=pair)

    def test_pdf_locator_includes_page_and_exact_characters(self):
        text = "abc\fA\nB"
        row = dict(start=4, end=7, page=2, span_sha256=history.checksum(text[4:]),
                   folded_sha256=history.checksum("A B"))
        history.check_range(row, {"normalized_bytes": 7}, text, True)
        for key, value in [("page", 1), ("end", 6)]:
            with self.assertRaises(ValueError):
                history.check_range({**row, key: value}, {"normalized_bytes": 7}, text, True)

    def test_scan_does_not_treat_missing_or_duplicate_as_deletion(self):
        rules = {"P08": dict(start=0, end=3, span_sha256=history.checksum("one"))}
        with patch.object(history, "RULES", rules), patch.object(history, "capture", return_value="one"), \
                patch.object(history.Path, "read_bytes") as read:
            for text in (b"one one", b"two"):
                read.return_value = text
                self.assertEqual(set(history.scan("P", "fixture")["inspect"]), {"Microsoft/Expiry"})
            read.return_value = b"<p>new</p> one"
            self.assertEqual(history.scan("P", "fixture")["aligned"], {"P08": [4, 7]})
