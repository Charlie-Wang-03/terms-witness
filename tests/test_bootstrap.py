import unittest

from scripts import build_registry, seed_ir, seed_observations


class BootstrapTests(unittest.TestCase):
    def test_historical_writers_require_explicit_replace_flag(self):
        for module in (build_registry, seed_ir, seed_observations):
            with self.subTest(module=module.__name__), self.assertRaisesRegex(SystemExit, "historical bootstrap"):
                module.main()


if __name__ == "__main__":
    unittest.main()
