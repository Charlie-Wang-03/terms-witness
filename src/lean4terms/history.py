"""Offline comparison of reviewed ranges. Only full checks read source documents."""
import json
import re
import subprocess
from datetime import date, datetime
from pathlib import Path

from .corpus import ROOT, digest, extract, load_versions, rule_source
from .studies import DATA, ANALYSES, MODELS, NORMS, RULES, model_text, references

MANIFEST = ROOT / "research/versions/msa-2025-2026.json"
PAIR = json.loads(MANIFEST.read_text(encoding="utf-8"))
CONTEXT = {"scope": "added", "digital": "removed"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def checksum(s):
    return digest(s.encode("utf-8"))


def kind(before, after):
    if before["span_sha256"] == after["span_sha256"]:
        return "same"
    # Current HTML has already been whitespace-normalized by corpus.extract.
    return "layout" if before["folded_sha256"] == after["span_sha256"] else "edited"


def impact(changed):
    """Only follow explicit rule edges, including those to a linked policy."""
    result = {}
    for key, a in ANALYSES.items():
        hits = sorted({NORMS[n]["id"] for n in references(a)}.intersection(changed))
        if hits:
            result[key] = dict(rules=hits, models=a["models"])
            if len(a["models"]) == 1:
                name = a["models"][0]
                model = MODELS[name]
                result[key].update(model=name, claims=model["theorems"],
                                   rewrites=model.get("rewrite_checks", []))
    return result


def documents(pair):
    current = {v["id"]: v for v in load_versions()}
    return pair["archive"], current[pair["current"]], current[pair["linked_policy"]]


def check_dates(version, text):
    for field, label in (("effective_on", "Effective"), ("published_on", "Published")):
        d = date.fromisoformat(version[field])
        month = "January February March April May June July August September October November December".split()[d.month - 1]
        require(f"{label}: {month} {d.day}, {d.year}" in text[:3000], field + " label mismatch")


def capture(v, pdf=False):
    if pdf:
        base = ROOT / ".cache/versions" / v["raw_sha256"]
        raw = base.with_suffix(".pdf").read_bytes()
    else:
        base = ROOT / ".cache/sources" / v["id"]
        raw = base.with_suffix(".html").read_bytes()
    require(digest(raw) == v["raw_sha256"] and len(raw) == v["raw_bytes"], v["id"] + " raw")
    if pdf:
        text = subprocess.run(["pdftotext", "-enc", "UTF-8", "-eol", "unix", "-", "-"],
                              input=raw, capture_output=True, check=True).stdout
    else:
        text = extract(raw).encode()
    require(digest(text) == v["normalized_sha256"] and len(text) == v["normalized_bytes"]
            and text == base.with_suffix(".txt").read_bytes(), v["id"] + " extraction")
    return text.decode("utf-8")


def check_range(row, version, text, pdf=False):
    a, b = row["start"], row["end"]
    require(0 <= a < b <= version["normalized_bytes"] and
            re.fullmatch("[a-f0-9]{64}", row["span_sha256"]), "invalid span")
    if pdf:
        require(row["page"] > 0 and re.fullmatch("[a-f0-9]{64}", row["folded_sha256"]), "PDF locator")
    if text is None:
        return
    value = text[a:b]
    require(b <= len(text) and checksum(value) == row["span_sha256"], "source range mismatch")
    folded = " ".join(value.split())
    if pdf:
        require(row["page"] == 1 + text.count("\f", 0, a) and
                checksum(folded) == row["folded_sha256"], "PDF page or whitespace mismatch")
    return folded


def check(full=False, pair=PAIR):
    old, new, policy = documents(pair)
    require(new["id"] == DATA["version_ids"]["M"] and policy["id"] == DATA["version_ids"]["P"]
            and old["agreement_id"] == new["agreement_id"] and policy["source_role"] == "referenced_policy"
            and old["id"] == old["agreement_id"] + "-" + old["raw_sha256"][:16]
            and old["official_url"].startswith("https://www.microsoft.com/")
            and pair["updates"].startswith("https://www.microsoft.com/")
            and date.fromisoformat(old["effective_on"]) < date.fromisoformat(new["effective_on"]),
            "wrong comparison or policy")
    for v in (old, new, policy):
        require(v["country_version"] == "US" and v["language"] == "en"
                and datetime.fromisoformat(v["observed_at"]).tzinfo
                and date.fromisoformat(v["published_on"]) <= date.fromisoformat(v["effective_on"])
                and all(re.fullmatch("[a-f0-9]{64}", v[k]) for k in ("raw_sha256", "normalized_sha256")),
                "version metadata")
    left, right, linked = (capture(old, True), capture(new), capture(policy)) if full else (None,) * 3
    if full:
        check_dates(old, left)
        check_dates(new, right)
    ranges = pair["prior_ranges"]
    require(ranges.keys() == {k for k in RULES if rule_source(k) == "M"}, "incomplete prior ranges")
    delta = {}
    for rid, row in ranges.items():
        check_range(row, old, left, True)
        check_range(RULES[rid], new, right)
        delta[rid] = kind(row, RULES[rid])
    for rid, rule in RULES.items():
        if rule_source(rid) == "P":
            check_range(rule, policy, linked)
    require(pair["context"].keys() == CONTEXT.keys(), "missing context")
    for key, (a, b) in pair["context"].items():
        before = check_range(a, old, left, True)
        after = check_range(b, new, right)
        if full:
            # Compare only the identified sentence window, never global absence.
            smaller, larger = (before, after) if CONTEXT[key] == "added" else (after, before)
            pos = next((i for i, (x, y) in enumerate(zip(smaller, larger)) if x != y), len(smaller))
            require(len(larger) > len(smaller) and larger.endswith(smaller[pos:]), key + " context mismatch")
    affected = impact({k for k, change in delta.items() if change == "edited"})
    require(affected.keys() == pair["replay"].keys(), "replay coverage")
    for analysis_id, replay in pair["replay"].items():
        info = affected[analysis_id]
        model = model_text(info["model"])
        require(replay["rule"] in info["rules"] and set(replay["checks"]) == set(info["claims"])
                and all(re.search(r"^def " + re.escape(replay[k]) + r"\b", model, re.M)
                        for k in ("old_test", "new_test")), "replay mismatch")
    return dict(manifest_sha256=digest(MANIFEST.read_bytes()), full_source=full, changes=delta,
                context=CONTEXT, recheck=affected)


def scan(key, file):
    """Conservative triage of a new local HTML response. Never import or replace it."""
    require(key in ("M", "P"), "select M or P")
    v = next(v for v in load_versions() if v["id"] == DATA["version_ids"][key])
    base = capture(v)
    raw = Path(file).read_bytes()
    text = extract(raw)
    require(text, "empty candidate")
    aligned, unresolved = {}, []
    for rid, r in RULES.items():
        if rule_source(rid) != key:
            continue
        section = base[r["start"]:r["end"]]
        require(checksum(section) == r["span_sha256"], rid + " baseline mismatch")
        start = text.find(section)
        if start < 0 or text.find(section, start + 1) >= 0:
            unresolved.append(rid)
        else:
            aligned[rid] = [start, start + len(section)]
    return dict(base=v["id"], candidate_raw=digest(raw), candidate_normalized=checksum(text),
                document_changed=text != base, aligned=aligned, unresolved=unresolved,
                inspect=impact(unresolved), check_context_manually=True)
