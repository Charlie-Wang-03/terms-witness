"""Pin reported clauses separately from full agreement editions. No downloads."""
from datetime import date, datetime
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
import re
from urllib.parse import urlsplit


def digest(data):
    return sha256(data).hexdigest()


class Extract(HTMLParser):
    """Preserve text nodes in order, excluding scripts and styles."""
    def __init__(self):
        super().__init__()
        self.parts = []
        self.skip = False

    def handle_starttag(self, tag, attrs):
        if tag in {"script", "style"}:
            self.skip = True

    def handle_endtag(self, tag):
        if tag in {"script", "style"}:
            self.skip = False

    def handle_data(self, data):
        if not self.skip and data.strip():
            self.parts.append(data.strip())

    @staticmethod
    def text(raw):
        parser = Extract()
        parser.feed(raw.decode("utf8"))
        parser.close()
        return "\n".join(parser.parts)


def anchors(package, folder, cache=None):
    """Validate public metadata or additionally compare authorized local captures."""
    case = package.get("case")
    if case is None:
        return {}
    refs = {}

    def check(condition):
        if not condition:
            raise ValueError("Invalid judicial evidence in " + folder)

    check(not package["sources"] and all(case[k].strip() for k in
          ("claim", "facts", "holding", "terms", "impact", "assumption", "rebuttal", "unknown")))
    for alias, doc in case["records"].items():
        check(re.fullmatch(r"[a-z-]+", alias))
        url = urlsplit(doc["url"])
        check(url.scheme == "https" and url.hostname and not url.username and
              datetime.fromisoformat(doc["observed_at"]).utcoffset() is not None)
        for key in ("published_on", "effective_on", "updated_on"):
            check(doc[key] is None or date.fromisoformat(doc[key]))
        check(doc["edition"].strip() and doc["limits"].strip() and
              doc["kind"] in {"court", "comparison"} and doc["spans"])
        check(all(re.fullmatch("[a-f0-9]{64}", doc[k]) for k in ("raw_sha256", "text_sha256")))
        if cache:
            raw = (cache / (alias + ".html")).read_bytes()
            text = Extract.text(raw)
            check(digest(raw) == doc["raw_sha256"] and digest(text.encode()) == doc["text_sha256"])
        for label, (start, end, locator, fingerprint) in doc["spans"].items():
            ref = alias + "@" + label
            check(0 <= start < end and locator.strip() and re.fullmatch("[a-f0-9]{64}", fingerprint))
            if cache:
                check(end <= len(text) and digest(text[start:end].encode()) == fingerprint)
            refs[ref] = dict(alias=alias, version=doc["edition"], article=locator,
                             folder=folder, start=start, end=end, sha256=fingerprint,
                             raw_sha256=doc["raw_sha256"], text_sha256=doc["text_sha256"],
                             kind=doc["kind"], url=doc["url"])
    used = set()
    for items in package["theorems"].values():
        check(items and set(items) <= refs.keys() and any(refs[k]["kind"] == "court" for k in items))
        used.update(items)
    check(used == refs.keys())
    return refs


if __name__ == "__main__":
    import json
    root = Path(__file__).resolve().parents[2]
    for path in sorted((root / "research/articles").glob("*/evidence.json")):
        data = json.loads(path.read_text(encoding="utf8"))
        if "case" in data:
            print(path.parent.name, len(anchors(data, path.parent.name, root / ".cache/disputes")),
                  "spans matched local captures")
