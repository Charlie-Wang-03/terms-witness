# TermsWitness · 条款见证

TermsWitness turns selected consumer agreement passages into small, inspectable models. It connects source excerpts to Z3 searches, independent witness replay, Lean proofs, and a static review site.

![From selected agreement passages through a structured model, Z3 witness search, Python replay and Lean checking to a review draft.](assets/readme/workflow.svg)

**Explore the [English review site](https://charlie-wang-03.github.io/terms-witness/)** or its [中文镜像](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · **Run the public check below**

The site offers two reading paths: a [beginner guide](https://charlie-wang-03.github.io/terms-witness/guide.html) and question-led pages for each of the three original draft cases, plus a technical path through selected excerpts, candidate interpretations, models, witnesses, and review status. A separate bilingual [China platform research section](https://charlie-wang-03.github.io/terms-witness/china-platforms.html) presents three additional draft questions with their own source excerpts, models, and limitations. English and Chinese pages are generated from the same records. `web/locale.json`, `web/editorial.json`, and `web/china_research.json` hold authored presentation text. These are project-authored, non-official interpretations; official excerpts are not translated or altered. Responsive navigation, a page outline, reading progress, a remembered theme, and a filter for the 15 original public fragments use small native CSS and JavaScript files in `web/`.

## What is in this repository

The original production record set covers three US English Microsoft and Apple documents. It records 15 selected source fragments, three bounded models, seven Z3 queries, four replayed SAT results, three concrete Lean witnesses, and 26 registered Lean declarations. A separate [China platform research package](research/china-platforms/README.md) adds three official Chinese agreement responses, 12 short excerpts, three draft models, five Z3 queries, and nine Lean declarations. These counts describe selected clauses, not entire agreements. The China research is checked by the common gate but has not entered the production finding registry.

The original three cases examine a free-trial timing equality boundary, an inactivity exception for an active subscription, and two interpretations of a voluntary-closure deadline. The new research examines Taobao account-recovery reach, WeChat device-license scope, and Douyin nonpublic-content grant scope. All six are **draft model observations**, not findings that a company violated an agreement or a law. Source-to-model interpretation has not been independently reviewed.

## Reproduce the public check

Install Python 3.12, [uv](https://docs.astral.sh/uv/), and [Lean 4.36.0](https://lean-lang.org/). From a clean checkout:

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

This is the same public acceptance entry point used by CI. After the initial dependency install, it runs offline, checks source metadata and structured records, regenerates and compares baselines, runs Z3 and Lean checks, builds the report and site, runs tests, and writes step logs under ignored `artifacts/runs/`.

For a local checkout containing the ignored full-response cache, run `python scripts/clean_gate.py` and `uv run tw corpus verify --mode full`. The public check never needs or publishes that cache.

## How to read the result

- **Source:** The original three version manifests and China research evidence hold separate hashes for raw responses and extracted text. The public tree contains short excerpts and locators; complete responses stay in `.cache/sources/` outside Git.
- **Model:** `data/` holds structured records and explicit interpretation states. `TermsWitness/Models/` holds hand-written Lean semantics. `models/registry.json` maps selected source versions to the three models.
- **Check:** `smt/results.json` records bounded solver outcomes. Python replays SAT witnesses; Lean checks registered declarations and concrete witnesses. An UNSAT result applies only to its encoded domain and bound.
- **Review:** `reports/implementation.md` and the generated `site/` show scope and pending review status. There are no approved company-defect findings or legal conclusions.

See [STATUS.md](STATUS.md) for the latest local and hosted gate status, [CONTRIBUTING.md](CONTRIBUTING.md) for the review workflow, and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source and license boundaries.
