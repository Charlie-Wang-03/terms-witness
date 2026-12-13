"""Re-extract the four local official responses. Never fetch during replay."""
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "research/holdout"))
from extract import paragraphs, spans


def sha(b):
    return hashlib.sha256(b).hexdigest()


def extract_body(key, raw):
    if key == "Pdd":
        # V4.2. Retain the PDF extractor's line order (including displaced 11.2 numbers).
        page = subprocess.check_output(
            ["pdftotext", "-layout", "-nopgbrk", "-enc", "UTF-8", "-", "-"], input=raw)
        units = []
        for i, line in enumerate(page.decode().splitlines()):
            t = line.strip()
            if not t or re.fullmatch("[1-7]", t):
                continue
            if i in (0, 1, 4, 5, 8, 9, 10, 14, 18, 80, 224, 243, 287, 289) or re.match(
                    r"\d+[.）)]", t):
                units.append(t)
            else:
                units[-1] += " " + t
        return units
    lines = paragraphs(raw.decode())
    return {"Mta": lines[1:], "Ama": lines[2:-1], "Fbm": lines[9:-1]}[key]


def verify():
    docs = json.loads((HERE / "sources.json").read_bytes())
    if {doc["cache"] for doc in docs.values()} != {"Mta", "Ama", "Fbm", "Pdd"} or len(docs) != 4:
        raise ValueError("Incomplete sample")
    for name, doc in docs.items():
        key = doc["cache"]
        folder = ROOT / ".cache/field" / key
        meta = json.loads((folder / "response.json").read_bytes())
        raw = (folder / "body").read_bytes()
        units = extract_body(key, raw)
        text = "\n".join(units).encode()
        if not (meta["exit"] == 0 and meta["info"].startswith("200 " + doc["body_url"] + " ")
                and meta["request"] == doc["body_url"] and meta["observed_at"] == doc["observed_at"]
                and sha(raw) == meta["raw"] == doc["raw_sha256"]
                and text == (folder / "body.txt").read_bytes() and sha(text) == doc["text_sha256"]
                and list(map(list, spans(units))) == doc["spans"]
                and sha((HERE / (name + ".rules")).read_bytes()) == doc["rules_sha256"]):
            raise ValueError("Source mismatch " + name)
        print(key, len(units), sha(text))


if __name__ == "__main__":
    verify()
