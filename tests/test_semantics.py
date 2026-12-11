import unittest
from termswitness.evaluate import trial_timely, inactivity_trigger, request_close, closure_tick
from termswitness.ir import Truth, conjunction, disjunction, negate, infer, evaluate


class SemanticsTests(unittest.TestCase):
    def test_truth_tables_and_unknown_exception(self):
        self.assertEqual(conjunction([Truth.YES, Truth.UNKNOWN]), Truth.UNKNOWN)
        self.assertEqual(conjunction([Truth.NO, Truth.UNKNOWN]), Truth.NO)
        self.assertEqual(disjunction([Truth.NO, Truth.UNKNOWN]), Truth.UNKNOWN)
        self.assertEqual(disjunction([Truth.YES, Truth.UNKNOWN]), Truth.YES)
        self.assertEqual(negate(Truth.UNKNOWN), Truth.UNKNOWN)
        self.assertEqual(inactivity_trigger(True, False, None), Truth.UNKNOWN)
        self.assertEqual(inactivity_trigger(True, True, None), Truth.NO)

    def test_trial_boundary_and_mutant(self):
        self.assertTrue(trial_timely(0, 86400))
        self.assertFalse(0 + 86400 < 86400)
        self.assertFalse(trial_timely(1, 86400))
        with self.assertRaises(ValueError):
            trial_timely(-1, 86400)

    def test_closure_domain_endpoint_and_old_timer(self):
        state = request_close(7, 30, "active")
        self.assertEqual(closure_tick("exclusive", 7, 30, True, state), "closed")
        self.assertEqual(closure_tick("inclusive", 7, 30, True, state), "active")
        self.assertEqual(closure_tick("exclusive", 7, 30, False, closure_tick("exclusive", 7, 29, True, state)), "active")
        self.assertEqual(closure_tick("exclusive", 7, 30, False, request_close(8, 30, "active")), ("pending", 8, 30))
        with self.assertRaises(ValueError):
            request_close(7, 31, "active")
        with self.assertRaises(ValueError):
            closure_tick("exclusive", 7, -1, True, state)

    def test_ast_type_units_and_unknown(self):
        sig = {"cancel": ("int", "seconds"), "end": ("int", "seconds")}
        expr = {"op": "le", "left": {"op": "add", "left": {"op": "field", "name": "cancel", "sort": "int", "unit": "seconds"}, "right": {"op": "int", "value": 86400, "unit": "seconds"}}, "right": {"op": "field", "name": "end", "sort": "int", "unit": "seconds"}}
        self.assertEqual(infer(expr, sig), ("bool", None))
        self.assertIsNone(evaluate(expr, {"end": 86400}, sig))
        self.assertTrue(evaluate(expr, {"cancel": 0, "end": 86400}, sig))
        expr["left"]["right"]["unit"] = "dollars"
        with self.assertRaises(ValueError):
            infer(expr, sig)


if __name__ == "__main__":
    unittest.main()
