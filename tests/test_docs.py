"""Offline checks for inline links in the contributor documentation."""
import re
import subprocess
import unicodedata
import unittest
from pathlib import Path
from urllib.parse import unquote, urlsplit

from scripts.ci_scope import DOCS

ROOT = Path(__file__).resolve().parents[1]


def anchors(text):
    names = set(re.findall(r'<a\s+(?:name|id)="([^"]+)"', text))
    for title in re.findall(r"^#+ +(.+)$", text, re.M):
        names.add("".join(c for c in title.lower() if c in "-_ " or
                          unicodedata.category(c)[0] in "LN").replace(" ", "-"))
    return names


class DocumentTests(unittest.TestCase):
    def test_inline_links(self):
        tracked = subprocess.check_output(["git", "ls-files", "-z"], cwd=ROOT)
        paths = set(tracked.decode().split("\0")[:-1])
        for name in sorted(DOCS):
            source = ROOT / name
            text = source.read_text(encoding="utf8")
            text = re.sub(r"(?:```|~~~).*?(?:```|~~~)", "", text, flags=re.S)
            for ref in re.findall(r'\]\(([^)\s]+)\)|(?:href|src)="([^"]+)"', text):
                url = urlsplit(ref[0] or ref[1])
                if url.scheme:
                    self.assertIn(url.scheme, {"https", "mailto"}, name)
                    if url.scheme == "https":
                        self.assertTrue(url.hostname, name)
                    continue
                self.assertFalse(url.netloc or url.path.startswith("/"), name)
                dest = (source.parent / unquote(url.path)).resolve() if url.path else source
                key = dest.relative_to(ROOT).as_posix()
                if dest.is_dir():
                    self.assertTrue(any(p.startswith(key + "/") for p in paths), name)
                    dest = dest / "README.md"
                else:
                    self.assertIn(key, paths, name)
                if url.fragment and dest.suffix == ".md":
                    self.assertIn(unquote(url.fragment), anchors(dest.read_text(encoding="utf8")), name)
