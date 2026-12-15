<p><a href="https://github.com/lean-cn-law/lean-cn-law"><img src="https://raw.githubusercontent.com/lean-cn-law/lean-cn-law/main/site/assets/logo.svg" height="36" alt="LEAN-CHINA-LAW"></a></p>

# Lean4Terms · Formal verification of enterprise agreements

[**Research site**](https://lean-cn-law.com/lean4terms/) · [Reports](https://lean-cn-law.com/lean4terms/discoveries.html) · [Research status](STATUS.md) · [Contribute](#contribute) · [Community project](https://github.com/lean-cn-law/lean-cn-law) · [**简体中文**](README.md)

[![CI](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/website?url=https%3A%2F%2Flean-cn-law.com%2Flean4terms%2F&label=Pages&up_color=153c37)](https://lean-cn-law.com/lean4terms/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-153c37)](lean-toolchain)
[![Python 3.12](https://img.shields.io/badge/Python-3.12-153c37)](pyproject.toml)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)
[![Apache-2.0](https://img.shields.io/badge/Code-Apache--2.0-4d605c)](LICENSE)
[![CC BY 4.0](https://img.shields.io/badge/Reports-CC_BY_4.0-4d605c)](reports/LICENSE.md)
[![GitHub Stars](https://img.shields.io/github/stars/lean-cn-law/lean4terms?label=Stars&color=b38c45)](https://github.com/lean-cn-law/lean4terms)

**When several agreements apply, does a right promised in one still hold?** Lean4Terms is a LEAN-CHINA-LAW community project that studies enterprise agreements and platform rules. We use Lean 4 and Z3 to model selected terms of service, software licenses, privacy policies and related rules in mainland China and the US. We look for counterexamples and test whether proposed revisions preserve existing rights.

![Two receipts with identical balances and amounts overdue conceal different amounts of unbilled usage.](assets/readme/hero.svg)

## Can two zeroes prove that every charge has been billed?

In our model of Volcengine’s postpaid billing, a customer stops using the service and pays the first invoice. Could some usage still be waiting to appear on the next bill?

| After payment | A | B |
| --- | ---: | ---: |
| Cash balance | ¥0 | ¥0 |
| Amount overdue | ¥0 | ¥0 |
| **Unbilled metered units** | **0** | **1** |

Suppose the receipt shows only the first two rows. The two receipts look identical, yet only one account has been fully billed.

**No yes-or-no rule using just those figures can be correct in every case.** Lean proves this for all usage amounts in the model. An extra field resolves the ambiguity exactly when it distinguishes zero unbilled usage from every positive amount.

Both histories are hypothetical and assume that billing can be delayed. The reports are research drafts awaiting independent review of the interpretations.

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

[Read the study summary](https://lean-cn-law.com/lean4terms/studies/account-cutoff.html) →

## Selected research

| Research record | Count |
| --- | ---: |
| [Catalog editions](research/studies/catalog.json) | **92** |
| [Standalone models](research/inventory/agreements.json) | **18** |
| [Rules in cross-agreement studies](research/studies/README.md) | **522** |
| [Theorems cited by reports](research/reports/README.md) | **186** |
| [Current reports](https://lean-cn-law.com/lean4terms/discoveries.html) | **9** |
| [Report claims](research/reports/) | **44** |

A model may cover only part of an agreement. We count each cited theorem once and exclude indexes from the report count.

- **Company review** · [ByteDance Product Agreements: Authority, Responsibility and Redress across Nine Services](https://lean-cn-law.com/lean4terms/studies/bytedance.html)
- **Focused company study** · [Baidu Netdisk Membership and Automatic Renewal: Refund Priority and the Effect of Cancellation](https://lean-cn-law.com/lean4terms/studies/baidu-netdisk.html) (Baidu Netdisk · Refunds and cancellation)
- **Comparative study** · [Platform Notices and the Opportunity to Respond: Microsoft, Taobao and Douyin](https://lean-cn-law.com/lean4terms/studies/notice-opportunity.html) (Microsoft · Taobao · Douyin)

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
Pick one open question and make a contribution someone else can verify.
Give the edition, clause, possible exception, checks run and remaining unknowns.
Use only material cleared for public sharing. Keep full agreements,
personal data and internal notes local. Show me the result and get my
approval before posting or pushing anything.
```

In a checkout, try [`$lean4terms-start`](.agents/skills/lean4terms-start/SKILL.md) or pick a [project skill](.agents/skills/README.md#using-the-skills) for sources, interpretation, formalization, counterexamples and repairs, writing or PR review.

[Choose a task](docs/agent-research.md#choose-a-task) · [Contribution guide](CONTRIBUTING.md) · [Agent instructions](AGENTS.md)

## How it works

![Trace a clause to a formal rule, search for a counterexample, replay it and check the proof in Lean.](assets/readme/workflow.svg)

We model competing readings separately. An independent evaluator replays each candidate counterexample from Z3 before Lean checks the argument. We test a revision against the original example and check which other permissions or restrictions changed. Ruling out a false positive is a useful result.

[Research method](docs/research-method.md) · [Evidence map](docs/sources.md) · [Review and corrections](GOVERNANCE.md)

## Trace a claim

With Python 3.12, run this from the repository root to trace the receipt example. It reads public records and needs no Lean installation, private archive or model API.

```sh
python scripts/trace_reports.py --impact account-cutoff/balance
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
