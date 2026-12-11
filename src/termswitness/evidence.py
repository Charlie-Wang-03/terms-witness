"""Canonical dependency fingerprints for observations and audit artifacts."""
import json
from .corpus import ROOT, digest


def dependencies(paths):
    result = {}
    for path in sorted(set(paths)):
        full = ROOT / path
        result[path] = digest(full.read_bytes()) if full.exists() else None
    return result


def fingerprint(paths):
    return digest(json.dumps(dependencies(paths), sort_keys=True, separators=(",", ":")).encode("utf-8"))


def state(record):
    return "current" if fingerprint(record["dependency_paths"]) == record["dependency_sha256"] else "stale"
