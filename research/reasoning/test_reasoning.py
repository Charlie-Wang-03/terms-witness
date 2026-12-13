"""Adversarial cases independent of the four enterprises and of any private text."""
from itertools import permutations
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import search


def rule(action, force="effect", req=(), any_of=(), exc=()):
    return dict(action=action, force=force, required=list(req), any_of=list(any_of),
                excluded=list(exc), reading="common", edition=0, space=0)


def compare(rows, laws):
    q = dict(kind="coexistence", ids=[0, 1], cut=[], edges=[])
    return search.solve(dict(rows=rows, laws=laws), q)


class Reasoning(unittest.TestCase):
    def test_all_choices_and_transitive_conflict(self):
        for choices in permutations("abc"):
            answer = compare([rule("x", req=["r"]), rule("y", any_of=choices)],
                             [("apart", "d", "r"), ("implies", "e", "d"), ("implies", "a", "e")])
            self.assertEqual(answer["cases"], 8)
            self.assertEqual(set(map(frozenset, answer["hits"])), set(map(frozenset, ["b", "c", "bc"])))
            self.assertEqual(len(answer["minimal"]), 2)

    def test_combined_reasons_and_singletons(self):
        rows = [rule("x", any_of="ab"), rule("y", any_of="bc")]
        answer = compare(rows, [])
        self.assertEqual(set(map(tuple, answer["minimal"])), {("b",), ("a", "c")})
        self.assertEqual(compare(rows, [("apart", "a", "c")])["minimal"], [["b"]])

    def test_partial_information(self):
        s = (1, 2, 3, 4)
        self.assertTrue(search.match_context(s, s, 3, 3, True))
        for j in range(4):
            other = list(s)
            other[j] = None
            self.assertIsNone(search.match_context(s, other, 3, 3, True))
            other[j] = 8
            self.assertFalse(search.match_context(s, other, 3, 3, True))
        self.assertIsNone(search.match_context(s, s, 3, None, True))
        self.assertFalse(search.match_context(s, s, 3, 4, True))
        self.assertFalse(search.match_context(s, s, 3, 3, False))

    def test_scoped_event(self):
        rows = [rule("cancel", "power"), rule("notify", "duty", ["special"]),
                rule("special", "power", ["eligible", "cause"])]
        old = dict(queries=[], excluded=[])
        self.assertFalse(any(q["ids"] == [0, 1] for q in search.questions(rows, {}, old)))
        links = {(0, 1, "special"): dict(guard=2, ground=4, premise="this branch")}
        q, = [q for q in search.questions(rows, links, old) if q["ids"] == [0, 1]]
        data = dict(rows=rows, laws=[])
        scenario = search.scenarios(q)
        self.assertEqual(search.check(data, q, []), "unknown")
        for on, off, expected in [(["eligible"], [], "unknown"), (["eligible"], ["cause"], "inactive"),
                                  (["eligible", "cause"], [], "supported")]:
            self.assertEqual(search.check(data, q, [], contexts=scenario, evidence=(on, off)), expected)
        for value, expected in [(None, "unknown"), (0, "outside")]:
            args = [(*scenario[0][:2], value, True)]
            self.assertEqual(search.check(data, q, [], contexts=args), expected)

    def test_branch_hidden_by_early_implication(self):
        rows = [rule("trigger", any_of=["a", "b"]), rule("end", req=["trigger"])]
        q, = search.questions(rows, {}, dict(queries=[], excluded=[]))
        found = search.solve(dict(rows=rows, laws=[("implies", "a", "trigger")]), q)
        self.assertEqual(found["hits"], [["b"]])

    def test_no_automatic_power_in_middle(self):
        rows = [rule("a"), rule("b", "power", ["a"]), rule("c", req=["b"])]
        queries = list(search.questions(rows, {}, dict(queries=[], excluded=[])))
        self.assertEqual([q["ids"] for q in queries], [[0, 1], [1, 2]])


if __name__ == "__main__":
    unittest.main()
