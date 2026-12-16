"""Choose a conservative verification scope and bind Pages to successful main CI."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys

DOCS = {
    "README.md", "README_EN.md", "README.zh-CN.md", "CONTRIBUTING.md",
    "STATUS.md", "docs/sources.md", "docs/README.md", "docs/agent-research.md", "docs/new-company.md",
    "docs/formalization.md", "docs/report-writing.md", "docs/research-method.md",
}
SITE = {
    "web/style.css", "web/journal.css", "web/journal.js", "web/longform.css", "web/progress.css",
    "web/reading.css", "web/research.css", "web/review.css",
    "scripts/journal.py", "scripts/longform.py", "scripts/methods.py",
    "scripts/research_pages.py", "tests/test_journal.py",
}
SHA = re.compile("[a-f0-9]{40}")
LOOKUP_ERRORS = (OSError, subprocess.SubprocessError, ValueError, KeyError, TypeError, IndexError)


def classify(paths):
    if paths and paths <= DOCS:
        return "docs"
    if paths and paths <= DOCS | SITE:
        return "site"
    return "full"


def research_paths(root, paths):
    """Only existing registered files. The isolated CI planner never imports project code."""
    root = Path(root)

    def read(path):
        return json.loads((root / path).read_text(encoding="utf8"))

    editions = read("research/inventory/agreements.json")
    modules = {v["module"] for v in editions.values()} | read("research/inventory/combinations.json").keys()
    allowed = {m.replace(".", "/") + ".lean" for m in modules}
    for directory, row in read("research/studies/catalog.json").items():
        if row["alias"] in editions:
            allowed.add("corpus/" + directory + "/reading.json")
            folder = root / "Lean4Terms/Corporations" / directory
            allowed.update(p.relative_to(root).as_posix() for p in folder.rglob("*.lean"))
    for manifest in (root / "research/articles").glob("*/evidence.json"):
        allowed.add(manifest.relative_to(root).as_posix())
        allowed.update(p.relative_to(root).as_posix() for p in manifest.parent.glob("*.lean"))
    for manifest in (root / "research/reports").glob("*.json"):
        allowed.add(manifest.relative_to(root).as_posix())
        manuscript = read(manifest)["file"]
        if re.fullmatch(r"research/(inventory/[\w-]+|articles/[\w-]+/report)\.md", manuscript):
            allowed.add(manuscript)
    return paths <= allowed - read("research/holdout/lock.json")["files"].keys()


def selection(root, base):
    """Compare the entire working tree, including staged and untracked changes."""
    if not base or not SHA.fullmatch(base):
        return "full", []

    def git(*args):
        return subprocess.check_output(["git", *args], cwd=root, stderr=subprocess.DEVNULL)

    try:
        git("merge-base", "--is-ancestor", base, "HEAD")
        if git("ls-files", "--others", "--exclude-standard", "-z"):
            return "full", []
        # Include the staged snapshot even when an unstaged edit masks a staged change.
        flags = ("--raw", "--no-ext-diff", "--no-renames", "-z", base, "--")
        raw = git("diff", *flags) + git("diff", "--cached", *flags)
        fields = raw.decode().split("\0")[:-1]
        paths = set()
        for i in range(0, len(fields), 2):
            old, new, _, _, status = fields[i].split()
            if (old, new, status) != (":100644", "100644", "M"):
                return "full", []
            paths.add(fields[i+1])
        tier = classify(paths)
        if paths and tier == "full" and research_paths(root, paths):
            return "research", sorted(paths)
        return tier, []
    except LOOKUP_ERRORS:
        return "full", []


def scope(root, base):
    return selection(root, base)[0]


def api(repo, path):
    return json.loads(subprocess.check_output(
        ["gh", "api", f"repos/{repo}/{path}"], timeout=30))


def verified_push(repo, sha):
    """Only the latest push CI for this exact SHA can serve as evidence."""
    if not SHA.fullmatch(sha):
        return False
    runs = api(repo, "actions/workflows/ci.yml/runs?event=push&branch=main"
               f"&head_sha={sha}&per_page=1")["workflow_runs"]
    if not runs:
        return False
    run = runs[0]
    expected = dict(path=".github/workflows/ci.yml", event="push", head_branch="main",
                    head_sha=sha, status="completed", conclusion="success")
    if (not all(run[k] == v for k, v in expected.items())
            or run["head_repository"]["full_name"] != repo or run["repository"]["full_name"] != repo):
        return False
    jobs = api(repo, f"actions/runs/{int(run['id'])}/attempts/{int(run['run_attempt'])}/jobs")["jobs"]
    return any(job["name"] == "verify" and job["conclusion"] == "success"
               and any(step["name"] == "Run verification" and step["conclusion"] == "success"
                       for step in job["steps"]) for job in jobs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--base", help="Candidate main SHA. Print the CI tier.")
    group.add_argument("--pages", action="store_true", help="Require current main with green push CI.")
    args = parser.parse_args()
    repo = os.environ["GITHUB_REPOSITORY"]
    if args.pages:
        sha = os.environ["GITHUB_SHA"]
        if (os.environ["GITHUB_EVENT_NAME"] != "workflow_dispatch"
                or os.environ["GITHUB_REF"] != "refs/heads/main"
                or api(repo, "commits/main")["sha"] != sha or not verified_push(repo, sha)):
            sys.exit("Pages requires current main and successful push CI for this exact commit.")
        print("Verified push CI for", sha)
        return

    tier = scope(".", args.base)
    if tier != "full":
        try:
            if not verified_push(repo, args.base):
                tier = "full"
        except LOOKUP_ERRORS:
            tier = "full"
    print(tier)


if __name__ == "__main__":
    main()
