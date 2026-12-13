import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from termswitness import corpus


class CorpusTests(unittest.TestCase):
    def test_public_does_not_need_private_cache_full_does(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory:
            root = Path(directory)
            for sub in ("agreements", "companies", "versions", "clauses", "sources"):
                target = root / "data" / sub
                target.mkdir(parents=True)
                for source in (corpus.ROOT / "data" / sub).glob("*.json"):
                    (target / source.name).write_bytes(source.read_bytes())
            with patch.object(corpus, "ROOT", root):
                files = list((root / "data/clauses").glob("*.json"))
                self.assertEqual(corpus.verify("public")["clauses"], len(files))
                extra = json.loads(files[0].read_text(encoding="utf-8"))
                extra["id"] += ".extension"
                (root / "data/clauses/extra.json").write_text(json.dumps(extra), encoding="utf-8")
                self.assertEqual(corpus.verify("public")["clauses"], len(files) + 1)
                with self.assertRaises(FileNotFoundError):
                    corpus.verify("full")

    def test_hash_and_reference_tampering_rejected(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory:
            root = Path(directory)
            for sub in ("agreements", "companies", "versions", "clauses", "sources"):
                target = root / "data" / sub
                target.mkdir(parents=True)
                for source in (corpus.ROOT / "data" / sub).glob("*.json"):
                    (target / source.name).write_bytes(source.read_bytes())
            source = next((root / "data/sources").glob("*.json"))
            obj = json.loads(source.read_text(encoding="utf-8"))
            obj["excerpt"] += " changed"
            source.write_text(json.dumps(obj), encoding="utf-8")
            with patch.object(corpus, "ROOT", root), self.assertRaisesRegex(ValueError, "excerpt hash"):
                corpus.verify("public")

    def test_import_rejects_unofficial_url_and_naive_time(self):
        with self.assertRaises(ValueError):
            corpus.import_file("apple-media-us", "missing", "https://example.org", "2026-12-11T12:00:00Z")
        with self.assertRaises(ValueError):
            corpus.import_file("apple-media-us", "missing", corpus.catalog()["apple-media-us"]["reviewed_url"], "2026-12-11T12:00:00")


if __name__ == "__main__":
    unittest.main()
