# TermsWitness local implementation report

Scope: US English versions, adult personal consumers, three selected model cases. This is a local review draft, not a legal opinion or an approved public finding.

## Counts

```json
{
  "scope": "15 selected semantic fragments from three US English documents; no whole-agreement percentage",
  "agreement_versions": 3,
  "canonical_records": 92,
  "fragments": {
    "declared": 15,
    "source_located": 15,
    "structured": 15,
    "candidate_interpretation": 15,
    "modeled": 9,
    "independently_reviewed": 0
  },
  "cases": 3,
  "formal_declarations": 26,
  "lean_sat_witnesses": 3,
  "independent_semantic_reviews": 0,
  "approved_public_findings": 0
}
```

## Source versions

- apple-media-us-991f0f7cd3050171: https://www.apple.com/legal/internet-services/itunes/us/terms.html; observed 2026-12-11T14:48:05+08:00; raw SHA-256 `991f0f7cd3050171b63fe73b5317f6bce5382b85ba39a1d51fc0a469d06730a6`; extracted text SHA-256 `e5a888b2cb302b2af126c0dbcf5d99120769637ffa1942605fc491fa96269b44`; published None; effective None; updated 2026-09-14.
- microsoft-activity-policy-c9f0d74c96f3faf3: https://support.microsoft.com/en-us/accounts-billing/manage/microsoft-account-activity-policy; observed 2026-12-11T14:48:05+08:00; raw SHA-256 `c9f0d74c96f3faf39446000f117248f5cc5fcfabe7f4045a7d37f169e123e2ad`; extracted text SHA-256 `e1cefb8570b8bf8c6ccc6a624ab848126b2e841b418b81e150a269e621d637aa`; published 2019-07-01; effective 2019-08-30; updated 2020-11-06.
- microsoft-msa-us-87c0e478edb2583b: https://www.microsoft.com/en-us/servicesagreement; observed 2026-12-11T14:48:03+08:00; raw SHA-256 `87c0e478edb2583b3b35bbff184648493c5a3b2a3127a0b00fdea93dc291bda8`; extracted text SHA-256 `b3e105e60cf387c3a0d7d1a5c74f02b6245f2bfc3f2e107f4ca661d8df669690`; published 2026-07-30; effective 2026-09-30; updated None.

## Model observations (local drafts)

### Microsoft subscription exception in inactivity model

With an active associated Microsoft subscription, a naive elapsed-window-only trigger misclassifies the selected inactivity closure ground.

Assumptions:

- US English adult personal Microsoft account
- unlocked account and only the selected inactivity trigger
- pastTwoYears is a reviewed applicable calendar-window predicate, not 730 elapsed days
- otherException=false means reviewed absence; missing facts remain unknown

Limit: Other closure grounds and separate Outlook or OneDrive rules are outside this model.
Proof/semantic/legal/publication: {'proof': 'kernel_checked', 'semantic': 'unreviewed', 'legal': 'not_assessed', 'publication': 'draft'}
Evidence fingerprint: `9c05e2119c618666c24dcba80d7b270dbd6400bbab908e00b57cc6bf3a648627`

Reproduce: `uv run tw search --all --check` and `uv run tw verify --all`.

### Microsoft voluntary closure endpoint sensitivity

At the exact selected deadline, exclusive and inclusive suspension-window interpretations yield different local transition results.

Assumptions:

- US English adult personal account
- user-initiated closure with selected 30 or 60 day window
- elapsed is an exact abstract day coordinate
- login means completed authentication and restoration requirements
- local request IDs invalidate old timers

Limit: The text does not settle timestamp endpoint convention; this is no claim of actual closure behavior or universal account finality.
Proof/semantic/legal/publication: {'proof': 'kernel_checked', 'semantic': 'unreviewed', 'legal': 'not_assessed', 'publication': 'draft'}
Evidence fingerprint: `e4e8361f7125175549c95832847b15612e47e47e856eaee54f6929552d2463cf`

Reproduce: `uv run tw search --all --check` and `uv run tw verify --all`.

### Apple free trial equality boundary

A cancellation effective exactly 24 hours before the trial ends satisfies the inclusive timing criterion. A deliberately strict implementation mutation rejects equality.

Assumptions:

- US English adult personal consumer
- Apple Media Services subscription free trial before first paid charge
- cancel is an effective event, measured in integer seconds from trial start

Limit: No refund, actual charge, or late cancellation entitlement is inferred.
Proof/semantic/legal/publication: {'proof': 'kernel_checked', 'semantic': 'unreviewed', 'legal': 'not_assessed', 'publication': 'draft'}
Evidence fingerprint: `e0bdcbd33c13a919abc1457f791828957d043799fc941d904c01027811649571`

Reproduce: `uv run tw search --all --check` and `uv run tw verify --all`.

## Gate separation

Public source metadata, three models, searches and Lean checks can be verified locally. Full source verification additionally reads ignored response caches. Independent semantic review, legal assessment and public release approval remain pending.
