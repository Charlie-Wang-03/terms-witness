# TermsWitness · 条款见证

TermsWitness turns selected consumer agreement passages into small, inspectable models. It connects source excerpts to Z3 searches, independent witness replay, Lean proofs, and a static review site.

![From selected agreement passages through a structured model, Z3 witness search, Python replay and Lean checking to a review draft.](assets/readme/workflow.svg)

**Explore the [English review site](https://charlie-wang-03.github.io/terms-witness/)** or its [中文镜像](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · **Run the public check below**

The site offers two reading paths: a [beginner guide](https://charlie-wang-03.github.io/terms-witness/guide.html) and question-led pages for each of the three draft cases, plus a technical path through selected excerpts, candidate interpretations, models, witnesses, and review status. Each case now has a worked explanation, a boundary comparison, and a visible source-to-witness trail. English and Chinese pages are generated from the same records. `web/locale.json` holds interface text and Chinese translations; `web/editorial.json` holds bilingual reader explanations. These are project-authored, non-official interpretations; official English excerpts are not translated or altered. Responsive navigation, a page outline, reading progress, a remembered theme, and a filter for the 15 public fragments use small native CSS and JavaScript files in `web/`.

## What is in this repository

The current package covers three US English Microsoft and Apple documents. It records 15 selected source fragments, three bounded models, seven Z3 queries, four replayed SAT results, three concrete Lean witnesses, and 26 registered Lean declarations. These counts describe the selected scope; they are not a claim about entire agreements.

The three cases examine a free-trial timing equality boundary, an inactivity exception for an active subscription, and two interpretations of a voluntary-closure deadline. They are **draft model observations**, not findings that either company violated an agreement or a law. Source-to-model interpretation has not been independently reviewed.

## Reproduce the public check

Install Python 3.12, [uv](https://docs.astral.sh/uv/), and [Lean 4.36.0](https://lean-lang.org/). From a clean checkout:

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

This is the same public acceptance entry point used by CI. After the initial dependency install, it runs offline, checks source metadata and structured records, regenerates and compares baselines, runs Z3 and Lean checks, builds the report and site, runs tests, and writes step logs under ignored `artifacts/runs/`.

For a local checkout containing the ignored full-response cache, run `python scripts/clean_gate.py` and `uv run tw corpus verify --mode full`. The public check never needs or publishes that cache.

## How to read the result

- **Source:** Three version manifests hold separate hashes for raw responses and extracted text. The public tree contains short excerpts and locators; complete responses stay in `.cache/sources/` outside Git.
- **Model:** `data/` holds structured records and explicit interpretation states. `TermsWitness/Models/` holds hand-written Lean semantics. `models/registry.json` maps selected source versions to the three models.
- **Check:** `smt/results.json` records bounded solver outcomes. Python replays SAT witnesses; Lean checks registered declarations and concrete witnesses. An UNSAT result applies only to its encoded domain and bound.
- **Review:** `reports/implementation.md` and the generated `site/` show scope and pending review status. There are no approved company-defect findings or legal conclusions.

See [STATUS.md](STATUS.md) for the latest local and hosted gate status, [CONTRIBUTING.md](CONTRIBUTING.md) for the review workflow, and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source and license boundaries.
