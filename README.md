[简体中文](README.zh-CN.md) · [Research](https://charlie-wang-03.github.io/lean4terms/) · [Methods](https://charlie-wang-03.github.io/lean4terms/method.html) · [Contribute](#contribute)

# ![Lean4Terms — Formal verification of enterprise agreements. Two identical receipts can hide different amounts of unbilled usage.](assets/readme/hero.svg)

[![Verification on main](https://github.com/Charlie-Wang-03/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Charlie-Wang-03/lean4terms/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean-4-153c37)](lean-toolchain)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)

**What do a platform’s terms actually guarantee when several agreements apply at once?** Lean4Terms models selected US and mainland Chinese agreements in Lean 4. We search for counterexamples and test whether proposed revisions preserve existing rights.

## Can two zeroes prove that every charge has been billed?

In our model of Volcengine’s postpaid billing, a customer stops using the service and pays the first invoice. Could some usage still be waiting to appear on the next bill?

| After payment | A | B |
| --- | ---: | ---: |
| Cash balance | ¥0 | ¥0 |
| Amount overdue | ¥0 | ¥0 |
| **Unbilled metered units** | **0** | **1** |

Suppose the receipt shows only the first two rows. The two receipts look identical, yet only one account has been fully billed.

**No yes-or-no rule using just those figures can be correct in every case.** Lean proves this for all usage amounts in the model. An extra field resolves the ambiguity exactly when it distinguishes zero unbilled usage from every positive amount.

Both histories are hypothetical and assume that billing can be delayed.

<!-- research:begin -->
<details><summary>Lean proof · <code>CutoffReceipt.noDecision</code></summary>

```lean
theorem noDecision (f : Nat → Nat → Bool) :
    ¬ ∀ n, (run postEntry {cash := 1} (path n)).map
      (fun b ↦ f b.cash b.invoiced) = some (decide (n = 0)) := by
  intro all
  have a := all 0
  have b := all 1
  rw [reachable] at a b
  cases f 0 0 <;> simp_all [paid]
```

[Model and proof](research/articles/account-cutoff/Receipt.lean) · [Clause references](research/articles/account-cutoff/evidence.json)

</details>

[Read the study summary](https://charlie-wang-03.github.io/lean4terms/studies/account-cutoff.html) →

## Selected research

| Texts | Models | Proofs | Reports |
| :---: | :---: | :---: | :---: |
| **92** | **18** | **186** | **9** |

The first two columns count document versions and standalone agreement models. Each theorem cited by reports counts once. Models may cover only part of an agreement.

- **Company review** · [ByteDance Product Agreements: Authority, Responsibility and Redress across Nine Services](https://charlie-wang-03.github.io/lean4terms/studies/bytedance.html)
- **Focused company study** · [Baidu Netdisk Membership and Automatic Renewal: Refund Priority and the Effect of Cancellation](https://charlie-wang-03.github.io/lean4terms/studies/baidu-netdisk.html) (Baidu Netdisk · Refunds and cancellation)
- **Comparative study** · [Platform Notices and the Opportunity to Respond: Microsoft, Taobao and Douyin](https://charlie-wang-03.github.io/lean4terms/studies/notice-opportunity.html) (Microsoft · Taobao · Douyin)

[Browse all reports](https://charlie-wang-03.github.io/lean4terms/discoveries.html) · English summaries and Chinese manuscripts
<!-- research:end -->

## How it works

![Trace a clause to a formal rule, search for a counterexample, replay it and check the proof in Lean.](assets/readme/workflow.svg)

We keep competing readings separate. A Z3 witness is a candidate until an independent evaluator replays it. Lean checks the formal argument. To evaluate a revision, we rerun the original counterexample and check which other permissions or restrictions changed.

## Trace a claim

With [Python 3.12](pyproject.toml), run this from the repository root. The query uses public records and needs no model API or private agreement archive.

```sh
python scripts/trace_reports.py --impact account-cutoff/balance
```

Look for `account-cutoff/balance`, the manuscript path and an input fingerprint. Add `--json` to inspect the cited theorems and clause locations. This query checks dependencies. [Run the proof checks](docs/README.md#reproduce-the-public-check) to verify the derivations.

## Agent-assisted research

One agent can formalize a clause while another searches for an exception that changes the result. Both start from the same commit and a specific claim. A maintainer can compare the input fingerprints, replay the proposed counterexample and check the proof without access to either conversation.

[Verify a collaborative study](docs/agent-research.md) · [Research status](STATUS.md)

The reports are drafts awaiting independent review of the interpretations. A proof alone cannot establish how a platform actually behaves or whether it has violated the law.

## Contribute

| Your perspective | A useful contribution |
| --- | --- |
| Developers and researchers | [Propose a model or proof](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=model.yml) with a witness and a contrasting case. |
| Company practitioners | [Clarify an edition or procedure](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=update.yml) using a public source and clause number. |
| Legal and domain professionals | [Challenge an interpretation](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=review.yml) and explain which conclusion changes. No Lean required. |

Read the [contribution guide](CONTRIBUTING.md) before posting. Use synthetic examples, disclose agent assistance and keep sensitive information out of public threads. [Report security issues privately](SECURITY.md).

---

Founder & Lead Maintainer · [Yichuan Wang](https://github.com/Charlie-Wang-03) · [Governance](GOVERNANCE.md) · [Cite this work](CITATION.cff)

[Code and models · Apache-2.0](LICENSE) · [Original reports · CC BY 4.0](reports/LICENSE.md) · [Third-party rights](THIRD_PARTY_NOTICES.md)
