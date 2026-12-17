"""Choose a conservative verification scope and bind Pages to successful main CI."""
import argparse
from hashlib import sha256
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
        targets = paths - DOCS - SITE
        if targets and tier == "full" and research_paths(root, targets):
            return ("research" if paths == targets else "combined"), sorted(targets)
        return tier, []
    except LOOKUP_ERRORS:
        return "full", []


def scope(root, base):
    return selection(root, base)[0]


def api(repo, path):
    return json.loads(subprocess.check_output(
        ["gh", "api", f"repos/{repo}/{path}"], timeout=30))


def verified_push(repo, sha, marker=None):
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
    required = {"Run verification"}
    if marker:
        required.add(marker)
    return any(job["name"] == "verify" and job["conclusion"] == "success"
               and required <= {s["name"] for s in job["steps"] if s["conclusion"] == "success"}
               for job in jobs)


# Exclude only material outside the cross-agreement checker. All other blobs,
# including new paths, workflows, validators, lockfiles and shared Lean, count.
INDEPENDENT = re.compile(
    r"docs/[\w/-]+\.md|research/disputes/[\w-]+\.md|research/reports/[\w-]+\.(?:md|json)"
    r"|research/articles/[\w-]+/(?:report\.md|evidence\.json|[\w-]+\.lean)"
    r"|\.agents/skills/[\w-]+/SKILL\.md|\.github/(?:PULL_REQUEST_TEMPLATE\.md|ISSUE_TEMPLATE/[\w-]+\.yml)"
)
EXTRA = {"AGENTS.md", "THIRD_PARTY_NOTICES.md", "research/articles/README.md", "web/journal.json"}


def study_inputs(root, revision):
    """Hash tracked modes, paths and blob IDs. Do not trust a PR-supplied manifest."""
    if revision != "HEAD" and not SHA.fullmatch(revision):
        raise ValueError("Invalid revision")
    tree = subprocess.check_output(["git", "ls-tree", "-rz", revision], cwd=root)
    digest = sha256()
    for entry in tree.split(b"\0")[:-1]:
        meta, path = entry.split(b"\t", 1)
        name = path.decode()
        if meta.startswith(b"100644 blob ") and (
                name in DOCS or name in SITE or name in EXTRA or INDEPENDENT.fullmatch(name)):
            continue
        digest.update(entry + b"\0")
    return digest.hexdigest()


def clean_inputs(root):
    for args in (["diff", "--quiet", "--no-ext-diff", "HEAD", "--"],
                 ["diff", "--cached", "--quiet", "--no-ext-diff", "HEAD", "--"]):
        subprocess.check_call(["git", *args], cwd=root)
    if subprocess.check_output(["git", "ls-files", "--others", "--exclude-standard", "-z"], cwd=root):
        raise ValueError("Untracked inputs")
    return study_inputs(root, "HEAD")


def same_studies(root, source, expected):
    if not SHA.fullmatch(source):
        return False
    return (subprocess.run(["git", "merge-base", "--is-ancestor", source, "HEAD"], cwd=root).returncode == 0
            and study_inputs(root, source) == expected)


def study_source(repo, base, inputs, key):
    """Find an actual full run. A successful incremental job cannot attest another one."""
    try:
        if not SHA.fullmatch(base) or not same_studies(".", base, inputs) or not verified_push(repo, base):
            return ""
        # Bounded history. Older results must be ancestors of the verified baseline.
        candidates = subprocess.check_output(
            ["git", "rev-list", "--first-parent", "--max-count=8", base], text=True).splitlines()
        for sha in candidates:
            if study_inputs(".", sha) != inputs:
                break
            if verified_push(repo, sha, "Report replay digests " + key):
                return sha
    except LOOKUP_ERRORS:
        pass
    return ""


def study_plan(repo, base):
    inputs = clean_inputs(".")
    runtime = os.environ["STUDY_RUNTIME"]
    if not re.fullmatch("[a-f0-9]{64}", runtime):
        raise ValueError("Invalid study runtime fingerprint")
    key = sha256(f"studies-v1:{inputs}:{runtime}".encode()).hexdigest()
    source = study_source(repo, base, inputs, key)
    with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf8") as stream:
        print("key=" + key, "source=" + source, sep="\n", file=stream)
    print("Study inputs", inputs, "runtime", runtime, "source", source or "fresh replay")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--base", help="Candidate main SHA. Print the CI tier.")
    group.add_argument("--studies", help="Check main evidence for an unchanged cross-agreement replay")
    group.add_argument("--pages", action="store_true", help="Require current main with green push CI.")
    args = parser.parse_args()
    repo = os.environ["GITHUB_REPOSITORY"]
    if args.studies is not None:
        study_plan(repo, args.studies)
        return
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
