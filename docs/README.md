# 仓库导航 · Repository guide

[研究方法](research-method.md)讲从原文到报告的推理过程。[资料索引](sources.md)定位每项事实的维护位置。[协作指南](agent-research.md)说明如何由另一位研究者或 Agent 接续工作。

## Follow the evidence

| Purpose | Start here | What to look for |
| --- | --- | --- |
| Identify an edition | [Catalog](../research/studies/catalog.json) and [inventory](../research/inventory/README.md) | Dates, locators, scope and degree of coverage |
| Inspect a translation | [Foundations](../Lean4Terms/Foundations/), [domains](../Lean4Terms/Domains/) and [company modules](../Lean4Terms/Corporations/) | Typed actors, facts, exceptions and interpretation choices |
| Challenge a derivation | [Analysis](../Lean4Terms/Analysis/) and [analyzers](../research/studies/analyzers.md) | Feasible assumptions, competing readings and checked witnesses |
| Inspect a report | [Report manifests](../research/reports/README.md) and [article proofs](../research/articles/README.md) | Single chapter of record, theorem dependencies and supporting spans |
| Check generalization | [First trial](../research/holdout/reproduce.md) and [second trial](../research/transfer/reproduce.md) | Frozen engines, first results and later adjudication |
| Extend the work | [Contribution guide](../CONTRIBUTING.md), [governance](../GOVERNANCE.md) and [maintenance](maintenance.md) | Human review, safe submissions and handoffs |

## Reproduce a result

Start from the [root setup instructions](../README.md#reproduce-the-public-check). Choose the smallest check that answers the question. A focused check covers just that part of the project.

| Command after installation | Inspect |
| --- | --- |
| `uv run --frozen python scripts/trace_reports.py --json` | Current report dependencies and input hashes |
| `uv run --frozen lean4terms analyze --check` | Replay of registered analyzer results |
| `uv run --frozen python research/studies/check.py` | Research models, agreement exports, finite comparisons and audited declarations |
| `uv run --frozen python research/articles/check.py` | Proofs specific to reports |
| `uv run --frozen python research/repair/verify.py` | [Revision experiments](../research/repair/README.md) and their original baseline |
| `uv run --frozen python scripts/publish_site.py --sync-docs` | Refresh the generated README section after a reviewed change |
| `uv run --frozen python scripts/publish_site.py` | Generate the website in `public/`. Repeat with `--check` for a fresh comparison |

For authorized local captures, `uv run --frozen lean4terms corpus verify --mode full` covers the two original collections. Append `--full-source` to the studies or repair check for the captures in its scope. See [historical versions](../research/versions/README.md) for PDF extraction. Supplementary links without captures are outside these checks. Keep response bodies and extracted text out of Git.

## Earlier studies

The [original registry](../reports/implementation.md), [China platform cases](../research/china-platforms/evidence.json) and [earlier reader selections](../research/publications/index.json) retain their original units and review decisions. The [product matrix](../research/studies/matrix/README.md), [cloud study](../research/studies/volcengine/README.md) and [derivation notes](../research/studies/derivation.md) provide background for later research. Current reports cite only the results they use. Never add these collections together to estimate coverage.
