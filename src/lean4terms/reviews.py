"""Question-level evidence for public decisions, separate from finding approvals."""
import hashlib
import json
import re
from datetime import date

from .corpus import rule_source
from .reading import BOOK, CHAPTERS, DATA, FEATURES, LEAN, QUESTIONS, RULES, STUDY, read
from .site import REPO_URL
from .history import PAIR
from .publications import INDEX

EVENTS = json.loads(read(STUDY / "reviews.json"))
STATUS = {
    "waiting": ("待复核", "Pending"), "active": ("复核中", "In review"),
    "disputed": ("有分歧", "Disputed"), "done": ("已独立复核", "Independently reviewed"),
    "stale": ("需重新复核", "Recheck needed"),
}
DECISIONS = {
    "revise": ("修订", "Revised"), "retain": ("维持判断", "Retained"),
    "dispute": ("保留分歧", "Disputed"), "investigate": ("继续查证", "Investigating"),
}
FIELDS = {
    "before": ("原判断", "Previous reading"), "evidence": ("核对依据", "Evidence"),
    "impact": ("影响", "Impact"), "recheck": ("怎样复验", "Recheck"),
    "reason": ("决定与限制", "Decision and limits"),
}


def versions(qid):
    prior = [PAIR["archive"]["id"]] if INDEX[qid]["analysis"] in PAIR["replay"] else []
    return prior + list(dict.fromkeys(DATA["version_ids"][rule_source(r)] for r in QUESTIONS[qid]["rules"]))


def fingerprint(qid):
    """Bind human review to the reviewed inputs, independent of presentation layout."""
    q = QUESTIONS[qid]
    parts = [versions(qid), q, [RULES[r] for r in q["rules"]], LEAN.get(qid),
             CHAPTERS.get(qid), FEATURES["stories"].get(qid), BOOK["en"]["questions"][qid],
             [[book["rules"][rid] for rid in q["rules"]] for book in BOOK.values()]]
    if INDEX[qid]["analysis"] in PAIR["replay"]:
        parts.extend([PAIR["archive"], PAIR["replay"][INDEX[qid]["analysis"]],
                      [PAIR["prior_ranges"][r] for r in q["rules"] if rule_source(r) == "M"]])
    return hashlib.sha256(json.dumps(parts, sort_keys=True, ensure_ascii=False).encode()).hexdigest()


def validate(events):
    """Check provenance and referential integrity. People must verify the evidence itself."""
    seen = set()
    last = {}
    for e in events:
        qid = e["question"]
        q = QUESTIONS[qid]
        day = date.fromisoformat(e["date"])
        if day < last.get(qid, day):
            raise ValueError("Out of order history for " + qid)
        last[qid] = day
        if (e["decision"] not in DECISIONS or e["origin"] not in ("editorial", "independent")
                or not re.fullmatch("[0-9a-f]{40}", e["base"])
                or not re.fullmatch(r"(?:web|research/phase2|research/publications|research/studies|Lean4Terms|corpus)/(?:[\w-]+/)*[\w-]+\.(?:json|md|lean)#L\d+(?:-L\d+)?", e["previous"])
                or not e["versions"] or not all(isinstance(v, str) and v.strip() for v in e["versions"])
                or not e["rules"] or not set(e["rules"]) <= set(q["rules"])
                or not set(e["checks"]) <= set(q.get("theorems", []))
                or any(not e[lang][key].strip() for lang in ("zh-CN", "en") for key in FIELDS)):
            raise ValueError("Incomplete decision or mismatched evidence for " + qid)
        if e["origin"] == "independent":
            proof = e.get("review", {})
            ref = proof.get("permalink", "")
            if (not re.fullmatch(re.escape(REPO_URL) + r"/issues/[1-9]\d*#issuecomment-[1-9]\d*", ref)
                    or (qid, ref) in seen or not re.fullmatch("[0-9a-f]{64}", proof.get("inputs", ""))
                    or any(proof.get(k) is not True for k in (
                        "human", "not_author", "interests_checked", "source_checked", "public_consent"))
                    or any(not e[lang].get(k, "").strip() for lang in ("zh-CN", "en")
                           for k in ("opinion", "interests"))):
                raise ValueError("Missing or duplicate independent opinion for " + qid)
            seen.add((qid, ref))
        elif "review" in e:
            raise ValueError("Editorial check cannot include a human attestation")


def history(qid):
    return [event for event in EVENTS if event["question"] == qid]


def status(qid):
    rows = history(qid)
    if not rows:
        return "stale" if INDEX[qid]["analysis"] in PAIR["replay"] else "waiting"
    latest = rows[-1]
    if set(latest["versions"]) != set(versions(qid)):
        return "stale"
    if latest["origin"] == "independent" and latest["review"]["inputs"] != fingerprint(qid):
        return "stale"
    if latest["decision"] == "dispute":
        return "disputed"
    if latest["decision"] == "investigate":
        return "active"
    if latest["origin"] == "independent":
        return "done"
    return "waiting"
