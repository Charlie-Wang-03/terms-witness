# TermsWitness · 条款见证

TermsWitness turns selected consumer agreement passages into small, inspectable models. It connects source excerpts to Z3 searches, independent witness replay, Lean proofs, and a static review site.

![From selected agreement passages through a structured model, Z3 witness search, Python replay and Lean checking to a review draft.](assets/readme/workflow.svg)

**Explore the [English review site](https://charlie-wang-03.github.io/terms-witness/)** or its [中文镜像](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · **Run the public check below**

Start with the [beginner guide](https://charlie-wang-03.github.io/terms-witness/guide.html) or pick a question about subscriptions, accounts, device licenses or content sharing. In a local build, the bilingual source browser searches both US and mainland China documents. Each excerpt links to related cases. Official excerpts stay in their original language. The explanations are the project's own interpretations.

## What is in this repository

**[六份协议交叉研究 · 中文研究稿](research/phase2/README.md)** examines notice after loss of access, competing inactivity rules, software backups, shared purchases and other questions across the same six versions. This separate study tests proposed wording in Lean. Its candidate rules and proofs are outside the site and registry totals below.

The [generated report](reports/implementation.md) and `uv run tw coverage` give combined totals and separate counts for the formal registry and [China platform research](research/china-platforms/README.md). A case can share sources and models with other cases. Shared versions and declarations count once within their collection. Coverage describes selected passages only. China drafts remain outside the approved findings list.

The US cases examine a free-trial deadline, an inactivity exception for an active subscription and competing readings of a voluntary-closure deadline. The China cases examine Taobao account recovery, WeChat device licensing and the scope of Douyin's grant for nonpublic posts. These **research drafts** await independent review of the interpretation. They establish no company violation.

## Reproduce the public check

Install Python 3.12, [uv](https://docs.astral.sh/uv/), and [Lean 4.36.0](https://lean-lang.org/). From a clean checkout:

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

This is the same public acceptance entry point used by CI. After the initial dependency install, it runs offline, checks source metadata and structured records, regenerates and compares baselines, runs Z3 and Lean checks, builds the report and site, runs tests, and writes step logs under ignored `artifacts/runs/`.

For a local checkout containing the ignored full-response cache, run `python scripts/clean_gate.py` and `uv run tw corpus verify --mode full`. The latter checks both collections against local captures. The public check works without that cache. The local release summary records cache availability separately.

## How to read the result

- **Sources.** Version manifests and China research evidence hold separate hashes for raw responses and extracted text. Complete responses stay in `.cache/sources/` outside Git.
- **Models.** `models/registry.json` links formal models to versions, interpretations and domain witnesses. China research maps cases to passages, modules and queries in `research/china-platforms/evidence.json`.
- **Check:** `smt/results.json` records bounded solver outcomes. Python replays SAT witnesses; Lean checks registered declarations and concrete witnesses. An UNSAT result applies only to its encoded domain and bound.
- **Review:** `reports/implementation.md` and the generated `site/` show scope and pending review status. There are no approved company-defect findings or legal conclusions.

See [STATUS.md](STATUS.md) for the latest local and hosted gate status, [CONTRIBUTING.md](CONTRIBUTING.md) for the review workflow, and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source and license boundaries.
