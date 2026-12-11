import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from termswitness import generate


class GenerationTests(unittest.TestCase):
    def test_check_requires_baseline_and_detects_edits_without_rewriting(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(generate, "ROOT", Path(directory)), patch.object(generate, "render", return_value="expected"):
            with self.assertRaises(ValueError):
                generate.generate(check=True)
            generate.generate()
            target = Path(directory) / "TermsWitness/Generated/SourceMap.lean"
            target.write_text("tampered", encoding="utf-8")
            with self.assertRaises(ValueError):
                generate.generate(check=True)
            self.assertEqual(target.read_text(encoding="utf-8"), "tampered")
            target.write_text("expected", encoding="utf-8")
            canonical = Path(directory) / "data/records.json"
            canonical.write_text("tampered", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "canonical record baseline"):
                generate.generate(check=True)
            self.assertEqual(canonical.read_text(encoding="utf-8"), "tampered")


if __name__ == "__main__":
    unittest.main()
