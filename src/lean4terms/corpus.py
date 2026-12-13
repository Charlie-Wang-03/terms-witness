"""Local, immutable official response import and two-mode verification."""
from __future__ import annotations

from datetime import datetime
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
import json
import re
import unicodedata
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[2]


def catalog():
    """Review URLs independently of the snapshots, including for new versions."""
    companies = [json.loads(p.read_text(encoding="utf-8")) for p in (ROOT / "data/companies").glob("*.json")]
    domains = {c["id"]: c["official_domain"] for c in companies}
    result = {}
    for path in sorted((ROOT / "data/agreements").glob("*.json")):
        entry = json.loads(path.read_text(encoding="utf-8"))
        ident = entry["id"]
        url = urlparse(entry["reviewed_url"])
        domain = domains[entry["company_id"]]
        if (not re.fullmatch(r"[a-z0-9_-]+", ident) or ident in result
                or url.scheme != "https" or not url.hostname
                or not (url.hostname == domain or url.hostname.endswith("." + domain))
                or entry["country_version"] != "US" or entry["language"] != "en"):
            raise ValueError("invalid agreement or official URL: " + ident)
        result[ident] = entry
    return result


def digest(data: bytes) -> str:
    return sha256(data).hexdigest()


class Extractor(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.depth = 0
        self.parts = []

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style", "noscript"):
            self.depth += 1
        if tag in ("p", "li", "h1", "h2", "h3", "br", "div"):
            self.parts.append(" ")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "noscript"):
            self.depth -= 1
        if tag in ("p", "li", "h1", "h2", "h3", "div"):
            self.parts.append(" ")

    def handle_data(self, data):
        if self.depth == 0:
            self.parts.append(data)


def extract(raw: bytes) -> str:
    parser = Extractor()
    parser.feed(raw.decode("utf-8-sig"))
    return re.sub(r"\s+", " ", unicodedata.normalize("NFC", "".join(parser.parts))).strip()


def load_versions():
    return [json.loads(p.read_text(encoding="utf-8")) for p in sorted((ROOT / "data/versions").glob("*.json"))]


def import_file(agreement: str, file: str, retrieval_url: str, observed_at: str):
    entry = catalog().get(agreement)
    if not entry:
        raise ValueError("unknown agreement ID")
    if retrieval_url != entry["reviewed_url"]:
        raise ValueError("retrieval URL must match the reviewed official URL")
    stamp = datetime.fromisoformat(observed_at.replace("Z", "+00:00"))
    if stamp.tzinfo is None:
        raise ValueError("observed-at must have a timezone")
    raw = Path(file).read_bytes()
    normalized = extract(raw).encode("utf-8")
    raw_hash = digest(raw)
    existing = [x for x in load_versions() if x["agreement_id"] == agreement and x["raw_sha256"] == raw_hash]
    if existing:
        return existing[0]
    version_id = agreement + "-" + raw_hash[:16]
    raw_path = ROOT / ".cache/sources" / (version_id + ".html")
    text_path = ROOT / ".cache/sources" / (version_id + ".txt")
    raw_path.parent.mkdir(parents=True, exist_ok=True)
    raw_path.write_bytes(raw)
    text_path.write_bytes(normalized)
    record = {
        "id": version_id, "agreement_id": agreement,
        "official_url": entry["reviewed_url"], "retrieval_url": retrieval_url,
        "observed_at": stamp.isoformat(), "language": "en", "country_version": "US",
        "published_on": None, "effective_on": None, "last_updated_on": None,
        "date_evidence": "Date labels for this capture await review.",
        "raw_sha256": raw_hash, "normalized_sha256": digest(normalized),
        "raw_bytes": len(raw), "normalized_bytes": len(normalized),
        "normalizer": "htmlparser_text_nfc_v1", "redistribution": "private_raw_cache",
        "source_role": entry["source_role"],
    }
    target = ROOT / "data/versions" / (version_id + ".json")
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
    return record


def verify(mode: str):
    if mode not in ("public", "full"):
        raise ValueError("mode must be public or full")
    versions = load_versions()
    agreements = catalog()
    if not versions or {x["agreement_id"] for x in versions} != set(agreements):
        raise ValueError("source versions must cover the reviewed agreement catalog")
    if len({x["id"] for x in versions}) != len(versions):
        raise ValueError("duplicate version ID")
    version_owners = {x["id"]: x["agreement_id"] for x in versions}
    if any(version_owners.get(entry["current_version_id"]) != key for key, entry in agreements.items()):
        raise ValueError("agreement current version missing or mismapped")
    for x in versions:
        if (x["official_url"] != agreements[x["agreement_id"]]["reviewed_url"] or x["retrieval_url"] != x["official_url"]
                or x["id"] != x["agreement_id"] + "-" + x["raw_sha256"][:16]
                or x["country_version"] != "US" or x["language"] != "en"):
            raise ValueError("source scope mismatch")
        if not re.fullmatch(r"[0-9a-f]{64}", x["raw_sha256"]) or not re.fullmatch(r"[0-9a-f]{64}", x["normalized_sha256"]):
            raise ValueError("invalid source digest")
        if mode == "full":
            base = ROOT / ".cache/sources" / x["id"]
            raw = base.with_suffix(".html").read_bytes()
            text = base.with_suffix(".txt").read_bytes()
            if digest(raw) != x["raw_sha256"] or digest(text) != x["normalized_sha256"] or extract(raw).encode("utf-8") != text:
                raise ValueError("full cache hash or extraction mismatch: " + x["id"])
    clauses = [json.loads(p.read_text(encoding="utf-8")) for p in sorted((ROOT / "data/clauses").glob("*.json"))]
    sources = [json.loads(p.read_text(encoding="utf-8")) for p in sorted((ROOT / "data/sources").glob("*.json"))]
    if not clauses or {c["agreement_version_id"] for c in clauses} != {v["id"] for v in versions}:
        raise ValueError("missing clauses for source version")
    if {c["source_reference_id"] for c in clauses} != {s["id"] for s in sources}:
        raise ValueError("incomplete source reference coverage")
    if len({c["id"] for c in clauses}) != len(clauses):
        raise ValueError("duplicate clause ID")
    if len({s["id"] for s in sources}) != len(sources):
        raise ValueError("duplicate source reference ID")
    source_by_id = {s["id"]: s for s in sources}
    by_id = {x["id"]: x for x in versions}
    for c in clauses:
        v = by_id.get(c["agreement_version_id"])
        if v is None or c["language"] != "en" or c["country_version"] != "US":
            raise ValueError("clause source or scope mismatch: " + c["id"])
        s = source_by_id.get(c["source_reference_id"])
        if s is None or s["agreement_version_id"] != v["id"]:
            raise ValueError("missing or incompatible source reference: " + c["id"])
        if digest(s["excerpt"].encode("utf-8")) != s["excerpt_sha256"] or s["locator"]["span_sha256"] != s["excerpt_sha256"]:
            raise ValueError("excerpt hash mismatch: " + c["id"])
        loc = s["locator"]
        if not s["excerpt"] or loc["start"] < 0 or loc["end"] - loc["start"] != len(s["excerpt"]):
            raise ValueError("invalid excerpt location: " + c["id"])
        if mode == "full":
            text = (ROOT / ".cache/sources" / (v["id"] + ".txt")).read_text(encoding="utf-8")
            if text[loc["start"]:loc["end"]] != s["excerpt"]:
                raise ValueError("source locator mismatch: " + c["id"])
    return {"mode": mode, "status": "passed", "versions": len(versions), "clauses": len(clauses)}


def rule_source(rule_id):
    """The alphabetic document key preceding a study rule number."""
    return rule_id.rstrip("0123456789")
