"""Advisory screening for public Git changes. Never echo matched content."""
import argparse
from pathlib import PurePosixPath
import re
import subprocess
import sys
import unicodedata

PRIVATE = {".cache", ".private", ".env", ".ssh", ".venv", ".lake", "public", "site", "node_modules",
           "__pycache__", "snapshots", "captures"}
BINARY = {".pdf", ".docx", ".doc", ".zip", ".7z", ".rar", ".tar", ".gz", ".har", ".sqlite", ".db",
          ".pem", ".pfx", ".key", ".p12", ".pyc", ".html", ".htm", ".eml", ".mhtml", ".log"}
SECRET = re.compile(rb"-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----|github_pat_[A-Za-z0-9_]{50,}"
                    rb"|gh[pousr]_[A-Za-z0-9]{30,}|AKIA[A-Z0-9]{16}|https?://[^/\s@:]+:[^/\s@]+@"
                    rb"|(?i:authorization:\s*bearer\s+[A-Za-z0-9._~-]{16,})")
LIMIT = 1024 * 1024


def classify(name, mode, size):
    path = PurePosixPath(unicodedata.normalize("NFKC", name).casefold().replace("\\", "/"))
    if mode not in ("100644", "100755"):
        return "non-regular file"
    if any(p.rstrip(". ") in PRIVATE or p.startswith(".env.") for p in path.parts):
        return "private or generated path"
    if path.parts[0] == "artifacts" or path.as_posix() == "reports/release-candidate.json":
        return "local output"
    if path.suffix in BINARY or size > LIMIT:
        return "attachment or oversized file"
    return None


def inspect(data):
    if b"\0" in data:
        return "binary attachment"
    if SECRET.search(data):
        return "possible credential"
    try:
        data.decode("utf-8")
    except UnicodeDecodeError:
        return "non UTF-8 attachment"
    return None


def git(*args):
    return subprocess.check_output(["git", *args])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", help="Full base SHA for a PR. Default checks staged changes.")
    args = parser.parse_args()
    if args.base and not re.fullmatch("[0-9a-f]{40}", args.base):
        parser.error("Expected a full commit SHA")
    refs = [args.base, "HEAD"] if args.base else ["--cached", "HEAD"]
    raw = git("diff", "--raw", "-z", "--no-abbrev", "--no-renames", "--no-ext-diff", *refs)
    fields = raw.split(b"\0")[:-1]
    failures = 0
    for index in range(0, len(fields), 2):
        _, mode, _, oid, status = fields[index].decode("ascii").split()
        if status == "D":
            continue
        name = fields[index + 1].decode("utf-8", "replace")
        reason = classify(name, mode, 0)
        if not reason:
            reason = classify(name, mode, int(git("cat-file", "-s", oid)))
        if not reason:
            reason = inspect(git("cat-file", "blob", oid))
        if reason:
            failures += 1
            print("Change", index // 2 + 1, reason)
    print(len(fields) // 2, "changes checked,", failures, "flagged. Manual rights and privacy review required.")
    return int(failures > 0)


if __name__ == "__main__":
    sys.exit(main())
