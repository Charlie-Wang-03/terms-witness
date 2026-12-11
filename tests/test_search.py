import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from termswitness import search


class SearchTests(unittest.TestCase):
    def test_independent_replay_rejects_wrong_witness(self):
        self.assertFalse(search.replay({"id": "A_boundary", "status": "sat", "values": {"cancel": 1, "ending": 86400}}))
        self.assertFalse(search.replay({"id": "B_omitted_exception", "status": "sat", "values": {"pastTwoYears": True, "activeSubscription": False, "otherException": False}}))
        self.assertFalse(search.replay({"id": "C_endpoint", "status": "sat", "values": {"window": 31, "elapsed": 31}}))

    def test_unknown_fixture_cannot_pass(self):
        class UnknownSolver:
            def set(self, **kwargs): pass
            def add(self, *args): pass
            def to_smt2(self): return "(check-sat)"
            def check(self): return search.z3.unknown
            def reason_unknown(self): return "fixture timeout"
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(search, "ROOT", Path(directory)), patch.object(search.z3, "Solver", UnknownSolver):
            with self.assertRaisesRegex(RuntimeError, "UNKNOWN"):
                search.run(check=True)

    def test_impossible_premises_are_unsat_not_property_proof(self):
        import z3
        s = z3.Solver()
        x = z3.Int("x")
        s.add(x < 0, x >= 0)
        self.assertEqual(s.check(), z3.unsat)


if __name__ == "__main__":
    unittest.main()
