import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from termswitness import reporting, site
from termswitness.evidence import state
from termswitness.validation import records


class PublicationTests(unittest.TestCase):
    def test_stale_dependency_detected(self):
        finding = records("findings")[0].copy()
        finding["dependency_sha256"] = "0" * 64
        self.assertEqual(state(finding), "stale")

    def test_html_escapes_and_rejects_script_url(self):
        rendered = site.page("<script>alert(1)</script>", "")
        self.assertIn("&lt;script&gt;", rendered)
        with self.assertRaises(ValueError):
            site.safe_url("javascript:alert(1)")

    def test_site_and_report_checks_need_baseline(self):
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(site, "ROOT", Path(directory)), patch.object(site, "outputs", return_value={"index.html": "safe"}):
            with self.assertRaises(ValueError):
                site.build(check=True)
        with tempfile.TemporaryDirectory(dir=Path.cwd()) as directory, patch.object(reporting, "ROOT", Path(directory)), patch.object(reporting, "outputs", return_value={"reports/implementation.md": "draft"}):
            with self.assertRaises(ValueError):
                reporting.build(check=True)


if __name__ == "__main__":
    unittest.main()
