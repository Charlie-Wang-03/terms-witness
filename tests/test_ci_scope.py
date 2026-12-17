"""Regression cases for verification tiers and manual Pages authorization."""
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from scripts import ci_scope as ci


class ScopeTests(unittest.TestCase):
    def test_previous_homepage_change(self):
        self.assertEqual(ci.classify({"README.md", "README_EN.md"}), "docs")
        self.assertEqual(ci.classify({"README.md", "README_EN.md", "README.zh-CN.md",
                                      "scripts/journal.py", "web/journal.css",
                                      "tests/test_journal.py"}), "site")
        self.assertEqual(ci.classify({"STATUS.md", "docs/sources.md"}), "docs")
        self.assertEqual(ci.classify({"STATUS.md", "web/journal.js", "scripts/journal.py"}), "site")
        for other in (".github/actions/lean-build/action.yml", "tests/test_research_pages.py",
                      "unknown.md", "research/reports/r.md", "Lean4Terms.lean",
                      "scripts/clean_gate.py", "scripts/ci_scope.py", "uv.lock",
                      "web/journal.json", ".github/workflows/ci.yml", "scripts/publish_site.py"):
            with self.subTest(other=other):
                self.assertEqual(ci.classify({"README.md", other}), "full")

    def test_real_git_diff_includes_index_and_new_files(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)

            def git(*args):
                return subprocess.check_output(["git", *args], cwd=root).decode().strip()

            git("init", "-q")
            for name in ("README.md", "lean-toolchain", "web/style.css"):
                path = root / name
                path.parent.mkdir(exist_ok=True)
                path.write_bytes(b"original\n")
            git("add", ".")
            git("-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid",
                "-c", "commit.gpgsign=false", "commit", "-qm", "fixture")
            base = git("rev-parse", "HEAD")
            self.assertEqual(ci.scope(root, base), "full")
            (root / "README.md").write_bytes(b"edited\n")
            self.assertEqual(ci.scope(root, base), "docs")
            self.assertEqual(ci.scope(root, "0"*40), "full")
            self.assertEqual(ci.scope(root, "--all"), "full")
            git("add", "README.md")
            (root / "web/style.css").write_bytes(b"style\n")
            self.assertEqual(ci.scope(root, base), "site")
            (root / "lean-toolchain").write_bytes(b"changed\n")
            git("add", "lean-toolchain")
            (root / "lean-toolchain").write_bytes(b"original\n")
            self.assertEqual(ci.scope(root, base), "full")
            git("add", "lean-toolchain")
            self.assertEqual(ci.scope(root, base), "site")
            (root / "notes").write_bytes(b"new\n")
            self.assertEqual(ci.scope(root, base), "full")
            git("add", "notes")
            self.assertEqual(ci.scope(root, base), "full")


class EvidenceTests(unittest.TestCase):
    def setUp(self):
        self.sha = "a"*40
        self.repo = "org/repo"
        self.run = dict(id=42, run_attempt=2, path=".github/workflows/ci.yml", event="push",
                        head_branch="main", head_sha=self.sha, status="completed", conclusion="success",
                        repository={"full_name": self.repo}, head_repository={"full_name": self.repo})
        self.job = dict(name="verify", conclusion="success",
                        steps=[dict(name="Run verification", conclusion="success")])

    def test_only_successful_push_and_latest_attempt(self):
        with patch.object(ci, "api", side_effect=[{"workflow_runs": [self.run]}, {"jobs": [self.job]}]) as api:
            self.assertTrue(ci.verified_push(self.repo, self.sha))
            self.assertEqual(api.call_args.args[1], "actions/runs/42/attempts/2/jobs")
        for change in (dict(event="pull_request"), dict(head_branch="other"), dict(status="queued"),
                       dict(head_sha="b"*40), dict(conclusion="failure"), dict(path="other.yml"),
                       dict(head_repository={"full_name": "other/repo"})):
            with patch.object(ci, "api", return_value={"workflow_runs": [dict(self.run, **change)]}):
                self.assertFalse(ci.verified_push(self.repo, self.sha))
        for jobs in ([], [dict(self.job, steps=[])], [dict(self.job, conclusion="skipped")],
                     [dict(self.job, steps=[dict(name="Run verification", conclusion="skipped")])]):
            with patch.object(ci, "api", side_effect=[{"workflow_runs": [self.run]}, {"jobs": jobs}]):
                self.assertFalse(ci.verified_push(self.repo, self.sha))

    def test_full_replay_needs_matching_key_in_same_successful_job(self):
        marker = "Report replay digests " + "c" * 64
        full = dict(self.job, steps=[*self.job["steps"], dict(name=marker, conclusion="success")])
        for extra, expected in ((full, True), (self.job, False),
                                (dict(full, steps=[dict(name=marker, conclusion="success")]), False),
                                (dict(full, steps=[*self.job["steps"], dict(name=marker, conclusion="skipped")]), False)):
            with patch.object(ci, "api", side_effect=[{"workflow_runs": [self.run]},
                                                     {"jobs": [self.job, extra]}]):
                self.assertEqual(ci.verified_push(self.repo, self.sha, marker), expected)
        with patch.object(ci, "api", side_effect=[{"workflow_runs": [self.run]}, {"jobs": [full]}]):
            self.assertFalse(ci.verified_push(self.repo, self.sha, marker + "0"))

    def test_replay_requires_verified_base_and_unbroken_history(self):
        previous = "b" * 40
        with patch.object(ci, "same_studies", return_value=True), \
                patch.object(ci.subprocess, "check_output", return_value=self.sha + "\n" + previous), \
                patch.object(ci, "verified_push") as pushed, patch.object(ci, "study_inputs") as inputs:
            def lookup():
                return ci.study_source(self.repo, self.sha, "tree", "key")
            pushed.side_effect = [True, False, True]
            inputs.return_value = "tree"
            self.assertEqual(lookup(), previous)
            self.assertEqual(pushed.call_args.args, (self.repo, previous, "Report replay digests key"))
            pushed.side_effect = [True, False]
            inputs.side_effect = ["tree", "other"]
            self.assertFalse(lookup())
            for failure in [False, OSError("offline"), KeyError("jobs")]:
                pushed.side_effect = [failure]
                self.assertFalse(lookup())

    def test_study_fingerprint_includes_unknown_and_shared_inputs(self):
        def fingerprint(path, mode="100644"):
            tree = (mode + " blob " + "b"*40 + "\t" + path + "\0").encode()
            with patch.object(ci.subprocess, "check_output", return_value=tree):
                return ci.study_inputs(".", "HEAD")
        empty = fingerprint("README.md")
        for name in ("docs/maintenance.md", "research/reports/example.json",
                     "research/articles/example/Name.lean", "research/articles/example/evidence.json"):
            self.assertEqual(fingerprint(name), empty, name)
        for name in ("research/studies/check.py", "research/articles/check.py", "scripts/clean_gate.py",
                     ".github/workflows/ci.yml", ".github/actions/lean-build/action.yml", "uv.lock",
                     "lean-toolchain", "lakefile.toml", "lake-manifest.json", "src/lean4terms/benchmark.py",
                     "Lean4Terms/Analysis/Model.lean", "corpus/test/norms.json", "new-input"):
            self.assertNotEqual(fingerprint(name), empty, name)
        self.assertNotEqual(fingerprint("README.md", "120000"), empty)

    def test_unavailable_baseline_forces_full(self):
        with patch.object(ci, "os", environ={"GITHUB_REPOSITORY": self.repo}), \
                patch.object(ci, "scope", return_value="docs"), \
                patch.object(ci, "api", side_effect=OSError), patch("sys.argv", ["plan", "--base", self.sha]), \
                redirect_stdout(StringIO()) as output:
            ci.main()
        self.assertEqual(output.getvalue().strip(), "full")

    def test_pages_rejects_wrong_event_ref_head_or_result(self):
        env = dict(GITHUB_REPOSITORY=self.repo, GITHUB_SHA=self.sha,
                   GITHUB_EVENT_NAME="workflow_dispatch", GITHUB_REF="refs/heads/main")
        for change, head, passed in [({"GITHUB_EVENT_NAME": "push"}, self.sha, True),
                                     ({"GITHUB_REF": "refs/tags/main"}, self.sha, True),
                                     ({}, "b"*40, True), ({}, self.sha, False)]:
            with patch.object(ci, "os", environ={**env, **change}), patch("sys.argv", ["check", "--pages"]), \
                    patch.object(ci, "api", return_value={"sha": head}), \
                    patch.object(ci, "verified_push", return_value=passed), self.assertRaises(SystemExit):
                ci.main()
