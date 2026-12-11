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
CATALOG = {
    "microsoft-msa-us": ("https://www.microsoft.com/en-us/servicesagreement", "2026-07-30", "2026-09-30", None),
    "microsoft-activity-policy": ("https://support.microsoft.com/en-us/accounts-billing/manage/microsoft-account-activity-policy", "2019-07-01", "2019-08-30", "2020-11-06"),
    "apple-media-us": ("https://www.apple.com/legal/internet-services/itunes/us/terms.html", None, None, "2026-09-14"),
}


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
    if agreement not in CATALOG:
        raise ValueError("unknown agreement ID")
    if retrieval_url != CATALOG[agreement][0]:
        raise ValueError("retrieval URL must match the reviewed official URL")
    parsed = urlparse(retrieval_url)
    if parsed.scheme != "https" or not parsed.netloc:
        raise ValueError("official HTTPS URL required")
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
    official, published, effective, updated = CATALOG[agreement]
    record = {
        "id": version_id, "agreement_id": agreement,
        "official_url": official, "retrieval_url": retrieval_url,
        "observed_at": stamp.isoformat(), "language": "en", "country_version": "US",
        "published_on": published, "effective_on": effective, "last_updated_on": updated,
        "date_evidence": "Official page labels; see quoted page and local full cache. Unknown fields remain null.",
        "raw_sha256": raw_hash, "normalized_sha256": digest(normalized),
        "raw_bytes": len(raw), "normalized_bytes": len(normalized),
        "normalizer": "htmlparser_text_nfc_v1", "redistribution": "private_raw_cache",
        "source_role": "referenced_policy" if agreement == "microsoft-activity-policy" else "primary_agreement",
    }
    target = ROOT / "data/versions" / (version_id + ".json")
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
    return record


def verify(mode: str):
    if mode not in ("public", "full"):
        raise ValueError("mode must be public or full")
    versions = load_versions()
    if set(x["agreement_id"] for x in versions) != set(CATALOG):
        raise ValueError("three agreement versions required")
    for x in versions:
        if x["official_url"] != CATALOG[x["agreement_id"]][0] or x["country_version"] != "US" or x["language"] != "en":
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
    if len(clauses) < 12:
        raise ValueError("at least twelve clauses required")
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
        if mode == "full":
            text = (ROOT / ".cache/sources" / (v["id"] + ".txt")).read_text(encoding="utf-8")
            loc = s["locator"]
            if text[loc["start"]:loc["end"]] != s["excerpt"]:
                raise ValueError("source locator mismatch: " + c["id"])
    return {"mode": mode, "status": "passed", "versions": len(versions), "clauses": len(clauses)}
