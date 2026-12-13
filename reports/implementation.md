# Lean4Terms local implementation report

This local draft covers selected US and mainland China consumer terms. Each case retains its own scope and review status.

## Counts

```json
{
  "scope": "Selected US and mainland China excerpts and cases. No whole-agreement percentage.",
  "by_collection": {
    "registry": {
      "agreement_versions": 3,
      "fragments": 15,
      "cases": 3,
      "formal_declarations": 26
    },
    "china_research": {
      "agreement_versions": 3,
      "fragments": 12,
      "cases": 3,
      "formal_declarations": 9
    }
  },
  "agreement_versions": 6,
  "fragments": {
    "declared": 27,
    "source_located": 27
  },
  "cases": 6,
  "formal_declarations": 35,
  "registry_details": {
    "canonical_records": 92,
    "structured": 15,
    "candidate_interpretation": 15,
    "modeled": 9,
    "independently_reviewed": 0,
    "lean_sat_witnesses": 3,
    "independent_semantic_reviews": 0
  },
  "approved_public_findings": 0
}
```

## Source versions

- apple-media-us-991f0f7cd3050171: https://www.apple.com/legal/internet-services/itunes/us/terms.html; observed 2026-12-11T14:48:05+08:00; raw SHA-256 `991f0f7cd3050171b63fe73b5317f6bce5382b85ba39a1d51fc0a469d06730a6`; extracted text SHA-256 `e5a888b2cb302b2af126c0dbcf5d99120769637ffa1942605fc491fa96269b44`; published None; effective None; updated 2026-09-14.
- microsoft-activity-policy-c9f0d74c96f3faf3: https://support.microsoft.com/en-us/accounts-billing/manage/microsoft-account-activity-policy; observed 2026-12-11T14:48:05+08:00; raw SHA-256 `c9f0d74c96f3faf39446000f117248f5cc5fcfabe7f4045a7d37f169e123e2ad`; extracted text SHA-256 `e1cefb8570b8bf8c6ccc6a624ab848126b2e841b418b81e150a269e621d637aa`; published 2019-07-01; effective 2019-08-30; updated 2020-11-06.
- microsoft-msa-us-87c0e478edb2583b: https://www.microsoft.com/en-us/servicesagreement; observed 2026-12-11T14:48:03+08:00; raw SHA-256 `87c0e478edb2583b3b35bbff184648493c5a3b2a3127a0b00fdea93dc291bda8`; extracted text SHA-256 `b3e105e60cf387c3a0d7d1a5c74f02b6245f2bfc3f2e107f4ca661d8df669690`; published 2026-07-30; effective 2026-09-30; updated None.
- taobao-cn-a381792eb5d0cab2: https://terms.alicdn.com/legal-agreement/terms/TD/TD201609301342_19559.html; observed 2026-12-11T14:35:45.717568+00:00; raw SHA-256 `a381792eb5d0cab2b1ef9529d9163ba915dc2943cae2b31b47bd97dccb74fbab`; extracted text SHA-256 `5d09d4d122e259e64512e13d431deaf4c562c6e9b9528f80f8561bab34756e13`; published None; effective 2025-09-02; updated None.
- wechat-cn-1c2f271f23ae9484: https://weixin.qq.com/agreement?lang=zh_CN; observed 2026-12-11T14:35:45.841728+00:00; raw SHA-256 `1c2f271f23ae94842a182fe46ede24e6353b068eb5765934da9c52e51187fce3`; extracted text SHA-256 `82fb04a2631afba32034cf03eced7d4c75ba816f8ad80df8e932bbfae09af7c5`; published None; effective None; updated None.
- douyin-cn-12e8d0a130a2dae1: https://www.douyin.com/draft/douyin_agreement/douyin_agreement_user.html?id=6773906068725565448; observed 2026-12-11T14:37:08.170982+00:00; raw SHA-256 `12e8d0a130a2dae1d6f52c9bc18c4ea572ae1366c21b083936310b780b9cf2c7`; extracted text SHA-256 `c74c25b5e99e476e8a0030678f00ec5c5516927acb409aca87829564b8a24c29`; published None; effective 2026-02-20; updated 2026-02-13.

## Registry observations

### Microsoft subscription exception in inactivity model

With an active associated Microsoft subscription, a naive elapsed-window-only trigger misclassifies the selected inactivity closure ground.

Assumptions:

- US English adult personal Microsoft account
- unlocked account and only the selected inactivity trigger
- pastTwoYears is a reviewed applicable calendar-window predicate, not 730 elapsed days
- otherException=false means reviewed absence; missing facts remain unknown

Limit: Other closure grounds and separate Outlook or OneDrive rules are outside this model.
Proof/semantic/legal/publication: {'proof': 'kernel_checked', 'semantic': 'unreviewed', 'legal': 'not_assessed', 'publication': 'draft'}
Evidence fingerprint: `9fcfacc29c122995de927c2021b10a892c04e269c54a0c1549d21568867ec4f8`

Reproduce: `uv run lean4terms search --all --check` and `uv run lean4terms verify --all`.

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
Evidence fingerprint: `02bee1b96f40b4bb230a9093d36a0140cd57a659220736e2ee5f260c824a5850`

Reproduce: `uv run lean4terms search --all --check` and `uv run lean4terms verify --all`.

### Apple free trial equality boundary

A cancellation effective exactly 24 hours before the trial ends satisfies the inclusive timing criterion. A deliberately strict implementation mutation rejects equality.

Assumptions:

- US English adult personal consumer
- Apple Media Services subscription free trial before first paid charge
- cancel is an effective event, measured in integer seconds from trial start

Limit: No refund, actual charge, or late cancellation entitlement is inferred.
Proof/semantic/legal/publication: {'proof': 'kernel_checked', 'semantic': 'unreviewed', 'legal': 'not_assessed', 'publication': 'draft'}
Evidence fingerprint: `d079a47b886a95338d29724f57c1a1bcb41e5165375e248741c0a443917f9336`

Reproduce: `uv run lean4terms search --all --check` and `uv run lean4terms verify --all`.

## Mainland China research drafts

### How far does an account recovery reach?

The Lean witness places 1688 inside the agreement's Ali-platform set and outside its Taobao-platform set. Once recovery is exercised, the modeled account is denied login there. A separate witness keeps an eligible account unrecovered, preserving the difference between a power and a duty.

Check whether this account is shared with 1688 in practice and how that service's own terms coordinate with the recovery clause. Cross-platform reach may be intentional; the model does not decide whether it is improper.

Source `taobao-cn-a381792eb5d0cab2` · [Lean model](../Lean4Terms/Corporations/Alibaba/Taobao/CN/ServiceAgreement/Effective20250902Ha381792e/Taobao.lean)

### What does “one device” limit?

One phone copy plus one desktop copy satisfies a per-version one-device reading and the modeled QR-login setup. It fails a global one-device reading. The model checks the divergence and the impossibility of a QR setup under that global reading.

Confirm whether the license attaches to a user, a software copy, a client version, or simultaneous use. The model assumes QR desktop login uses a phone client and a desktop client; it does not prove that the agreement is contradictory.

Source `wechat-cn-1c2f271f23ae9484` · [Lean model](../Lean4Terms/Corporations/Tencent/WeChat/CN/License/Observed20261211H1c2f271f/WeChat.lean)

### Do nonpublic posts enter the content grant?

A published, nonpublic item falls inside a broad reading of the grant and outside a public-only reading. The Lean model separately checks that a grant does not mean synchronization or promotion actually occurred.

Check whether “published” has the same scope across the clauses and how visibility settings and separate rules constrain synchronization or promotion. No actual disclosure of nonpublic content is evidenced here.

Source `douyin-cn-12e8d0a130a2dae1` · [Lean model](../Lean4Terms/Corporations/ByteDance/Douyin/CN/UserAgreement/Effective20260220H12e8d0a1/Douyin.lean)

## Verification scope

The public check covers both collections. Complete source verification requires the local captures for each collection. Independent semantic review, legal assessment and approval of company findings remain separate.
