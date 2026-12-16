# Lean4Terms · Formal verification of enterprise agreements

[**Research site**](https://lean-cn-law.com/lean4terms/) · [Reports](https://lean-cn-law.com/lean4terms/discoveries.html) · [Research status](STATUS.md) · [Contribute](#contribute) · [**简体中文**](README.md)

**LEAN-CHINA-LAW** · Formal modeling and legislative verification of Chinese law · [GitHub repository](https://github.com/lean-cn-law/lean-cn-law) · [Project website](https://lean-cn-law.com/en/)

[![CI](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/website?url=https%3A%2F%2Flean-cn-law.com%2Flean4terms%2F&label=Pages&up_color=153c37)](https://lean-cn-law.com/lean4terms/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-153c37)](lean-toolchain)
[![Python 3.12](https://img.shields.io/badge/Python-3.12-153c37)](pyproject.toml)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)
[![Apache-2.0](https://img.shields.io/badge/Code-Apache--2.0-4d605c)](LICENSE)
[![CC BY 4.0](https://img.shields.io/badge/Reports-CC_BY_4.0-4d605c)](reports/LICENSE.md)
[![GitHub Stars](https://img.shields.io/github/stars/lean-cn-law/lean4terms?label=Stars&color=b38c45)](https://github.com/lean-cn-law/lean4terms)

Lean4Terms studies how enterprise agreements and platform rules affect money and access to remedies. We start with a dispute, recover the terms in force and use Lean 4 to test which facts change the result and how a revision affects both parties.

## Start with a dispute

| Study | Court outcome | What the model adds |
| --- | --- | --- |
| [Two concert tickets bought together](https://lean-cn-law.com/lean4terms/studies/ticket-refund.html) | The court ordered the remaining 20% of the second ticket refunded. | Even a complete list of refunded ticket IDs can leave the order of events unknown. |
| [Closing through another broker](https://lean-cn-law.com/lean4terms/studies/broker-source.html) | The appeal court upheld the clause but rejected the broker’s CNY 16,500 claim. | Six facts including the viewing and sale price can leave the source of the deal unresolved. When is more evidence necessary? |
| [Leaving an exclusive streaming deal](https://lean-cn-law.com/lean4terms/studies/stream-exit.html) | The platform owed fees. The agency owed CNY 2.6 million in damages, with the streamer jointly and severally liable. | An extra notice channel can help prove delivery. A receipt alone cannot supply missing grounds for termination. |

These drafts use terms quoted in public court records from mainland China. Amounts awarded do not establish payment. The complete contracts, case files and platform implementations remain unverified. Independent interpretation review is pending.

[Case survey](research/disputes/README.md) · [Airport lounge fact check](research/disputes/lounge.md) · [Reassessment of earlier work](research/disputes/reassessment.md) · [Research method](docs/research-method.md) (Chinese)

## Why keep more than a list of refunded tickets?

In [Case 4 published by the Supreme People’s Court](https://www.court.gov.cn/zixun/xiangqing/467931.html), the buyer bought two tickets together. The court read the restriction as applying to repeat purchases after a refund. **Applying that reading requires distinguishing these histories.**

Assume the same buyer, account, show and sale phase. Individual returns are allowed, both requests fall within 48 hours and all other conditions hold. Tickets are numbered from zero in purchase order. The buyer now wants to return ticket 1.

| History | Issued | Refunded ID | Restrict repurchases only |
| --- | ---: | --- | --- |
| Buy 0 and 1 together, return 0 (reconstruction) | 2 | 0 | Accept |
| Buy 0, return 0, buy 1 (synthetic control) | 2 | 0 | Decline |

Both inputs are `2, [0], 1`. Lean proves that every yes-or-no function of these three fields alone gets at least one answer wrong.

**One proposed revision records the issue count at the first successful refund.** With serialized events and no ID reuse, it preserves eligibility for earlier tickets, including purchases made while the refund was pending. A different concert requiring whole-order returns could block the first partial return altogether. The case record does not reveal the platform’s algorithm.

<!-- research:begin -->
<details><summary>Lean proof · <code>Ticket.missingOrder</code></summary>

```lean
theorem missingOrder (f : Nat → List Nat → Nat → Bool) :
    ¬ (f together.issued together.paid 1 = cohort together 1 true ∧
       f later.issued later.paid 1 = cohort later 1 true) := by
  change ¬ (f 2 [0] 1 = true ∧ f 2 [0] 1 = false)
  simp
```

[Model and proof](research/articles/ticket-refund/Ticket.lean) · [Clause references](research/articles/ticket-refund/evidence.json)

</details>

[Read the ticket study summary](https://lean-cn-law.com/lean4terms/studies/ticket-refund.html) →

## Selected research

| Research record | Count |
| --- | ---: |
| [Catalog editions](research/studies/catalog.json) | **95** |
| [Standalone models](research/inventory/agreements.json) | **31** |
| [Rules in cross-agreement studies](research/studies/README.md) | **529** |
| [Theorems cited by reports](research/reports/README.md) | **360** |
| [Current reports](https://lean-cn-law.com/lean4terms/discoveries.html) | **15** |
| [Report claims](research/reports/) | **69** |

A model may cover only part of an agreement. We count each cited theorem once and exclude indexes from the report count.

- **Company review** · [ByteDance Product Agreements: Authority, Responsibility and Redress across Nine Services](https://lean-cn-law.com/lean4terms/studies/bytedance.html)
- **Focused company study** · [Baidu Netdisk Membership and Automatic Renewal: Refund Priority and the Effect of Cancellation](https://lean-cn-law.com/lean4terms/studies/baidu-netdisk.html) (Baidu Netdisk · Refunds and cancellation)
- **Comparative study** · [Platform Notices and the Opportunity to Respond: Microsoft, Taobao and Douyin](https://lean-cn-law.com/lean4terms/studies/notice-opportunity.html) (Microsoft · Taobao · Douyin)

<a name="commercial-use"></a>
<a name="can-i-use-my-jianying-membership-for-a-100000-ad-if-the-sticker-says-commercial-use"></a>

[Jianying · Does a commercial sticker licence cover paid use of the membership?](https://lean-cn-law.com/lean4terms/studies/commercial-assets.html) · [Lean proof](research/articles/commercial-assets/Priority.lean)

<a name="can-two-zeroes-prove-that-every-charge-has-been-billed"></a>

Further reading · [Volcengine · Can two zeroes prove that every charge has been billed?](https://lean-cn-law.com/lean4terms/studies/account-cutoff.html)

[Browse all reports](https://lean-cn-law.com/lean4terms/discoveries.html) · English summaries and Chinese manuscripts
<!-- research:end -->

## Contribute

Start with a [good first issue](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22good%20first%20issue%22). If you find a condition that changes the outcome, reply with the public source, edition, clause and your reasoning. No coding experience is needed to review an interpretation.

| Your background | A first contribution |
| --- | --- |
| Law or industry practice | [Identify an exception](https://github.com/lean-cn-law/lean4terms/issues/new?template=review.yml) and show which step in the argument changes. |
| Product or operations | [Check the applicable edition](https://github.com/lean-cn-law/lean4terms/issues/new?template=update.yml) against public records for the product, region and effective date. |
| Lean or software engineering | [Test a claim](https://github.com/lean-cn-law/lean4terms/issues/new?template=model.yml) with a feasible example and a comparison that changes one condition. |
| Research or writing | [Review a report](docs/report-writing.md) for a qualification lost between the Chinese manuscript and the English summary. |

### A prompt for your AI assistant

```text
Read AGENTS.md and .agents/skills/lean4terms-start/SKILL.md on the latest main of
https://github.com/lean-cn-law/lean4terms.
Check reports, discussions, issues and PRs for existing work.
Identify a loss or remedy at stake. Look for contrary cases and explain
which facts could change the result and what a proof could add.
Give the edition, clause, possible exception, checks run and remaining unknowns.
Use only material cleared for public sharing. Keep full agreements,
personal data and internal notes local. Show me the result and get my
approval before posting or pushing anything.
```

In a checkout, try [`$lean4terms-start`](.agents/skills/lean4terms-start/SKILL.md) or pick a [project skill](.agents/skills/README.md#using-the-skills) for sources, interpretation, formalization, counterexamples and repairs, writing or PR review.

[Choose a task](docs/agent-research.md#choose-a-task) · [Contribution guide](CONTRIBUTING.md) · [Agent instructions](AGENTS.md)

## How it works

Identify the loss at stake and look for contrary cases and exceptions. Then check the relevant terms.

![Trace a clause to a formal rule, search for a counterexample, replay it and check the proof in Lean.](assets/readme/workflow.svg)

We model competing readings separately. An independent evaluator replays each candidate counterexample from Z3 before Lean checks the argument. We test a revision against the original example and check which other permissions or restrictions changed. Ruling out a false positive is a useful result.

[Research method](docs/research-method.md) · [Evidence map](docs/sources.md) · [Review and corrections](GOVERNANCE.md)

## Trace a claim

With Python 3.12, run this from the repository root to trace the two histories in the ticket study. It reads public records and needs no Lean installation, private archive or model API.

```sh
python -B -X utf8 scripts/trace_reports.py --impact ticket-refund/order
```

Look for the claim ID, manuscript path and input fingerprint. Add `--json` to inspect the cited theorems and clause locations. To check the proofs, use a clean checkout with full Git history and no private captures. Install [uv](https://docs.astral.sh/uv/) and the [pinned Lean toolchain](lean-toolchain), then run these commands.

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

[Installation and full checks](docs/README.md#reproduce-the-public-check) · [Reproduce one result](docs/README.md#reproduce-a-result)

## Research directions and collaboration

Browse [companies and agreements](research/inventory/README.md). Compare [editions](research/versions/README.md), study [how agreements interact](research/studies/README.md) or [test a revision](research/repair/README.md). Before adding a company, [check the existing evidence](docs/new-company.md).

[Choose a research task](docs/ROADMAP.md#choose-a-task) · [Claim it in the thread](CONTRIBUTING.md#claim) · [Discuss a new topic](https://github.com/lean-cn-law/lean4terms/discussions) · [Review open PRs](https://github.com/lean-cn-law/lean4terms/pulls)

## Community and contributors

[LEAN-CHINA-LAW](https://github.com/lean-cn-law/lean-cn-law) formalizes statutory law and checks legislation. [CN-LAW-FILES](https://github.com/lean-cn-law/cn-law-files) collects and verifies legal texts. Lean4Terms studies rules written by companies. A proof alone cannot establish how a platform behaves or whether it has violated the law.

Founder & Lead Maintainer · [Yichuan Wang](https://github.com/Charlie-Wang-03) · [Git contributors](https://github.com/lean-cn-law/lean4terms/graphs/contributors) · [Governance and attribution](GOVERNANCE.md)

## Citation, licensing and scope

Cite the [software authors and Git revision](CITATION.cff). For research, give the report title, section and commit. Keep full agreements, personal data and confidential material out of public threads. [Report security issues privately](SECURITY.md).

[Code and models · Apache-2.0](LICENSE) · [Original reports · CC BY 4.0](reports/LICENSE.md) · [Third-party rights](THIRD_PARTY_NOTICES.md)
