"""One-time source-span binding for the three imported 2026-12-11 responses.

Every locator is checked against actual extracted text. This script never
supplies missing official text and refuses ambiguous or absent anchors.
"""
from __future__ import annotations

import json
from pathlib import Path
from termswitness.corpus import ROOT, digest, load_versions

# id, agreement, short source anchor, authored interpretation, case, modeled
ENTRIES = [
    ("msa.activity.base", "microsoft-msa-us", "two-year period", "The general Microsoft account sign-in window is two years, subject to stated alternatives.", "activity", True),
    ("msa.activity.longer", "microsoft-msa-us", "longer period is provided", "The referenced policy or a paid service offer can extend the general window.", "activity", True),
    ("msa.activity.separate", "microsoft-msa-us", "OneDrive (separately)", "Outlook inbox and OneDrive have separate object-specific activity rules; this case excludes them.", "activity", False),
    ("msa.closure.request", "microsoft-msa-us", "close your Microsoft account at any time", "A user may request voluntary account closure; the local state machine models the request.", "closure", True),
    ("msa.closure.choice", "microsoft-msa-us", "either 30 or 60 days", "The user can choose a 30 or 60 day suspended window.", "closure", True),
    ("msa.closure.recovery", "microsoft-msa-us", "Logging back in during the suspension period", "A completed qualifying login during the window reactivates the account; endpoint remains an interpretation choice.", "closure", True),
    ("msa.closure.expiry", "microsoft-msa-us", "After that 30- or 60-day period", "The account closes after the selected period in the voluntary-closure branch.", "closure", True),
    ("msa.closure.retention", "microsoft-msa-us", "required by law to keep it, return it", "Legal retention, return or transfer qualifies the data-consequence passage; it is outside the local closure transition.", "closure", False),
    ("activity.exception.subscription", "microsoft-activity-policy", "active Microsoft subscription", "An associated active subscription maintains activity against this selected inactivity trigger.", "activity", True),
    ("activity.exception.purchase", "microsoft-activity-policy", "Purchases", "Qualifying purchases form a distinct exception; the model aggregates it with other reviewed exceptions.", "activity", False),
    ("activity.locked.branch", "microsoft-activity-policy", "locked for more than two years", "Locked accounts have a separate branch excluded from the selected unlocked-account model.", "activity", False),
    ("activity.exception.legal", "microsoft-activity-policy", "Legal Requirements", "Legal requirements and other communicated provisions can preserve activity; no legal conclusion is made.", "activity", False),
    ("apple.free_trial.cutoff", "apple-media-us", "at least twenty-four (24) hours before the free trial ends", "An effective free-trial cancellation at least 24 hours before trial end meets the inclusive timing criterion.", "trial", True),
    ("apple.free_trial.type", "apple-media-us", "Certain Subscriptions may offer a free trial", "The timing case is limited to a qualifying subscription free trial before the first paid charge.", "trial", True),
    ("apple.home_country", "apple-media-us", "country or territory of residence", "Service availability depends on the account's Home Country; US page locale is not a conclusion about state law.", "trial", False),
]


def main():
    versions = {x["agreement_id"]: x for x in load_versions()}
    if set(versions) != {x[1] for x in ENTRIES}:
        raise ValueError("missing source version")
    for key, agreement, anchor, paraphrase, case, modeled in ENTRIES:
        v = versions[agreement]
        text = (ROOT / ".cache/sources" / (v["id"] + ".txt")).read_text(encoding="utf-8")
        occurrence = text.count(anchor)
        if key == "msa.closure.retention" and occurrence == 2:
            start = text.find(anchor, text.find("iv. Closing Your Account."))
        elif occurrence == 1:
            start = text.index(anchor)
        else:
            raise ValueError(f"ambiguous or absent source anchor {key}: {text.count(anchor)}")
        source = {
            "kind": "source_reference", "id": "source." + key, "agreement_version_id": v["id"],
            "locator": {"method": "normalized_codepoints", "start": start, "end": start + len(anchor),
                        "span_sha256": digest(anchor.encode("utf-8"))},
            "excerpt": anchor, "excerpt_sha256": digest(anchor.encode("utf-8")),
            "redistribution": "short_quote_for_analysis", "source_role": v["source_role"],
        }
        record = {
            "kind": "clause", "id": "clause." + key, "agreement_version_id": v["id"],
            "source_reference_id": source["id"],
            "paraphrase": paraphrase, "case": case, "modeled": modeled,
            "interpretation_status": "unreviewed", "independent_review": "pending",
            "country_version": "US", "language": "en", "adult_personal_consumer": True,
        }
        for directory, content in (("sources", source), ("clauses", record)):
            path = ROOT / "data" / directory / (key + ".json")
            path.parent.mkdir(parents=True, exist_ok=True)
            if path.exists():
                if json.loads(path.read_text(encoding="utf-8")) != content:
                    raise FileExistsError("existing record differs: " + str(path))
            else:
                path.write_text(json.dumps(content, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
        print(key, start)


if __name__ == "__main__":
    main()
