import sys
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from infer import evaluate
from binding import replay


def row(action, force="effect", req=(), off=(), **types):
    return dict(actor="provider", counterpart="user", way="direct", space=0, edition=0,
                reading="common", action=action, force=force, required=list(req),
                excluded=list(off), any_of=[], types=types)


def check(rows, laws=(), aliases=None):
    packet = dict(rows=rows, laws=laws, terms=dict(concept=aliases or {}, events={}))
    result = evaluate(**packet)
    replay(packet, result)
    return result["queries"]


class Inference(unittest.TestCase):
    def test_transitive_clash(self):
        rows = [row("r", req=["a"], off=["e"]), row("r", req=["c"])]
        laws = [("implies", "b", "d"), ("implies", "a", "b"), ("apart", "d", "e")]
        self.assertEqual(check(rows)[0]["status"], "supported")
        bad, = check(rows, laws)
        self.assertTrue(bad["frames"][0]["valid"])
        self.assertFalse(bad["frames"][1]["valid"])
        self.assertEqual(check(rows, laws[::-1])[0]["status"], "inconsistent")

    def test_conditioned_path(self):
        rows = [row("request", "permission"), row("filed", req=["petition"]),
                row("response", "duty", ["filed"])]
        pairs = dict(request=0, petition=0)
        self.assertEqual(len(check(rows)), 1)
        chain, = [q for q in check(rows, aliases=pairs) if len(q["ids"]) == 3]
        self.assertTrue(chain["assumed_event"])
        self.assertEqual(chain["seed"]["on"], [])
        rows[1]["force"] = "power"
        self.assertFalse(any(len(q["ids"]) == 3 for q in check(rows, aliases=pairs)))

    def test_clock_and_basis(self):
        rows = [row("x", window=[1, 2, 4, 7]), row("y", window=[1, 2, 7, 9]),
                row("z", window=[1, 3, 5, 10]), row("a", cap=[0, 1, 200, 4, 5]),
                row("b", cap=[0, 1, 500, 4, 6])]
        result = check(rows)
        hit, = [q for q in result if q["kind"] == "intersection"]
        self.assertIsNone(hit["first"])
        self.assertFalse(next(q for q in result if q["kind"] == "cap_order")["same_base"])

    def test_title_and_purpose(self):
        rows = [row("x", "permission", grant=[0, 1, 0, [2, 3], 1]),
                row("y", "permission", grant=[1, 2, 0, [3], None]),
                row("z", "permission", grant=[2, 3, 0, [2], 0])]
        chain, = [q for q in check(rows) if len(q["ids"]) == 3]
        self.assertEqual((chain["gaps"], chain["unknown"], chain["purposes"]), ([0], [1], []))
        rows[1]["types"]["grant"][2] = 8
        self.assertFalse(check(rows))

    def test_replay_rejects_fabricated_facts(self):
        rs = [row("a"), row("b", req=["a"])]
        out = check(rs)
        out[0]["frames"][0]["on"].append("a")
        with self.assertRaises(ValueError):
            replay(dict(rows=rs, laws=[], terms=dict(concept={})), dict(queries=out))
