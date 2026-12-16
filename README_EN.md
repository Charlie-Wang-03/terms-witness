<p><a href="https://github.com/lean-cn-law/lean-cn-law"><img src="https://raw.githubusercontent.com/lean-cn-law/lean-cn-law/main/site/assets/logo.svg" height="36" alt="LEAN-CHINA-LAW"></a></p>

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

**Two tickets bought together. Why did the second get only an 80% refund?** Lean4Terms studies enterprise agreements and platform rules through real disputes and risks of serious loss. We use Lean 4 and Z3 to identify decisive conditions, rule out false alarms and test whether revisions protect both parties.

## Start with a dispute

- [Concert tickets](research/reports/ticket-refund.json) · The court ordered the balance refunded. Even a list of refunded tickets can leave the timing of a second purchase unknown.
- [A brokerage claim](research/reports/broker-source.json) · The buyer closed through another broker three days after a viewing. What evidence distinguishes independent sourcing from reliance on the claimant?
- [Exclusive streaming](research/reports/stream-exit.json) · The platform owed fees and the streamer remained jointly liable. When does another notice channel change the result?

These drafts use clauses reported by courts in mainland China. The links include English summaries and paths to the Chinese manuscripts. Full agreements and operating procedures remain unverified. See the [survey](research/disputes/README.md) and [reassessment](research/disputes/reassessment.md). The example below starts from an agreement and tests a hypothetical risk.

<a name="commercial-use"></a>

## Can I use my Jianying membership for a ¥100,000 ad if the sticker says “commercial use”?

Imagine you are a freelance creator. A client will pay you **¥100,000 to make an in-feed ad** once they accept the work. You edit your own footage in the Jianying app using your personal VIP membership. The only asset you add is a paid sticker marked for commercial use.

You show the client the sticker licence. They ask one more question.

> Does that also show you can use your personal membership benefits to make ads for paying clients?

**The sticker label alone cannot establish that the membership service permits work for profit.** A disagreement about that scope could delay acceptance and payment.

```mermaid
flowchart TB
    ad(["One paid ad commission"]) --> asset["Asset licence §3.2.2<br/>Sticker licensed for ads?"]
    ad --> content["User terms §5.3(7)<br/>Written consent given?"]
    ad --> service["Membership §6.5(2)<br/>For-profit use allowed?"]
    classDef job fill:#103731,color:#faf9f3,stroke:#103731
    classDef grant fill:#dcece1,color:#103731,stroke:#49816d
    classDef check fill:#fcf1d9,color:#513810,stroke:#b38c45
    class ad job
    class asset grant
    class content,service check
```

[Asset licence §3.2.2](https://sf1-cdn-tos.douyinstatic.com/obj/ies-hotsoon-draft/vco/f72e9cd9-cc19-4db7-ba74-0794833ce854.html) lists in-feed ads among permitted uses. Assume an adult member in mainland China, a company-owned sticker and a valid licence covering this use, channel and period. What if the commercial restriction in membership §10.1 also applies?

We tested a [proposed amendment](research/articles/commercial-assets/report.md#repair) that exempts this licensed use from §10.1. **Even after resolving that conflict, two conditions remain.** Assume [user terms §5.3(7)](https://lv.ulikecam.com/clause/agreement/pro) cover this use and the creator uses paid benefits for profit. We then need to check written consent and the commercial-use exception in [membership §6.5(2)](https://lf9-cdn-tos.draftstatic.com/obj/ies-hotsoon-draft/vco/f445affd-403f-4ddd-8f86-b7e29f5c6523.html). Lean verifies the four combinations below.

| Written consent for the content | Service permits this use | Content restriction | Grounds to cancel benefits for profit-making use |
| --- | --- | --- | --- |
| Yes | Yes | Inactive | Excluded |
| Yes | No | Inactive | Remain |
| No | Yes | Applies | Excluded |
| No | No | Applies | Remain |

**One grant can cover both conditions.** For example, the company could expressly allow the member to use this sticker and the relevant VIP benefit to produce this kind of ad for paying clients. If the offer shown at purchase is missing, record any unsupported condition as unknown.

*The order and price are fictional. The model covers production only. It excludes sublicensing, separate use by the client and off-platform distribution. Grounds for action do not establish actual enforcement. The interpretations await independent review.*

<!-- research:begin -->
<details><summary>Lean proof · <code>Repair.Jianying.Audit.twoKeys</code></summary>

```lean
theorem twoKeys (u : Use) (c : Context) (hit : (book u).target = true)
    (scope : c.covered = .yes) (gain : c.profit = .yes) :
    settledUse u c ↔ c.permission = .yes ∧ c.serviceAllows = .yes := by
  have yes := hit
  simp [Book.target, collides] at yes
  have hr := yes.1.2
  simp [book, allKnown] at hr
  have gate := (qualifiesIff _).mpr ((binding u).1.mp yes.1.1)
  unfold settledUse amended
  rw [(safe u).keepGrant, yes.1.1, mainRule, profitRule, scope, gain, hr.1]
  simp only [applyEdit, gate, yes.1.2, beq_self_eq_true, Bool.and_self, ite_true]
  cases c.permission <;> cases c.serviceAllows <;> decide
```

[Model and proof](research/articles/commercial-assets/Priority.lean) · [Clause references](research/articles/commercial-assets/evidence.json)

</details>

[Read the Jianying study summary](https://lean-cn-law.com/lean4terms/studies/commercial-assets.html) →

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

With Python 3.12, run this from the repository root to trace the two conditions in the Jianying example. It reads public records and needs no Lean installation, private archive or model API.

```sh
python -B -X utf8 scripts/trace_reports.py --impact commercial-assets/consent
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
