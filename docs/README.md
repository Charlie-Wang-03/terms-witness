# 仓库导航 · Repository guide

[中文首页](../README.md) · [English](../README_EN.md) · [社区主项目](https://github.com/lean-cn-law/lean-cn-law) · [研究进展](../STATUS.md)

| 我想做什么 | 从哪里开始 |
| --- | --- |
| 从案件查到证明 | [双向案例调查](../research/disputes/README.md) → [退票案原稿](../research/articles/ticket-refund/report.md) → [证据及解释](../research/articles/ticket-refund/evidence.json) → [Lean 证明](../research/articles/ticket-refund/Ticket.lean) |
| 找到能参与的专题 | [方向与任务](ROADMAP.md) → [认领和交接](../CONTRIBUTING.md#claim) → [专题 PR](../CONTRIBUTING.md#topic-pr) |
| 读懂报告中的一个判断 | [报告目录](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) → [研究方法](research-method.md) → [章节与证据](../research/reports/README.md) |
| 提供版本或解释上的纠错 | [首次贡献](../CONTRIBUTING.md) → [查找原帖](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue) |
| 用 Agent 协助核对 | [启动指令](../README.md#复制给你的-ai-助手) → [项目技能](../.agents/skills/README.md) → [任务示例与影响查询](agent-research.md) |
| 定位源数据并修改证明 | [资料索引](sources.md) → [建模指南](formalization.md) → [专项验证](#reproduce-a-result) |
| 审阅一次贡献 | [治理与署名](../GOVERNANCE.md) → [维护者指南](maintenance.md) |

## 开始研究 · Start a study

从[争议与损失](research-method.md)确定一个可被反驳的问题。先找相反结果，再核实案时协议。只有法院节录时，按[专题证据](../research/articles/README.md)保留原文范围和缺口。研究需要扩展到企业其他产品时，沿下列路径核查。

[核对研究范围](agent-research.md#按企业核对研究范围) → [新增企业](new-company.md) → [独立协议与证明](formalization.md) → [报告写作与验收](report-writing.md)

Start with a loss and a claim that evidence could overturn. Compare [disputes](../research/disputes/README.md) and distinguish quoted terms from complete contracts. Use `python scripts/company_index.py` to distinguish catalog editions, independent models and frozen trials. Follow the [company](new-company.md), [formalization](formalization.md) and [report](report-writing.md) guides in that order.

## Follow the evidence

| Purpose | Start here | What to look for |
| --- | --- | --- |
| Identify an edition | [Catalog](../research/studies/catalog.json) and [inventory](../research/inventory/README.md) | Dates, locators, scope and degree of coverage |
| Inspect a translation | [Foundations](../Lean4Terms/Foundations/), [domains](../Lean4Terms/Domains/) and [company modules](../Lean4Terms/Corporations/) | Typed actors, facts, exceptions and interpretation choices |
| Challenge a derivation | [Analysis](../Lean4Terms/Analysis/) and [analyzers](../research/studies/analyzers.md) | Feasible assumptions, competing readings and checked witnesses |
| Inspect a report | [Report manifests](../research/reports/README.md) and [article proofs](../research/articles/README.md) | Single chapter of record, theorem dependencies and supporting spans |
| Check generalization | [First trial](../research/holdout/reproduce.md) and [second trial](../research/transfer/reproduce.md) | Frozen engines, first results and later adjudication |
| Extend the work | [Contribution guide](../CONTRIBUTING.md), [governance](../GOVERNANCE.md) and [maintenance](maintenance.md) | Human review, safe submissions and handoffs |

## Reproduce the public check

从仓库根目录运行。需要 Python 3.12、[uv](https://docs.astral.sh/uv/) 和 [Lean 4](https://lean-lang.org/)，具体版本见 [lean-toolchain](../lean-toolchain)。请保留包含 `90caaf1` 的 Git 历史，以便[修订试验](../research/repair/README.md)核对冻结的引擎。

Use a full Git checkout, Python 3.12, uv and the pinned Lean toolchain. Keep commit `90caaf1` in the checkout history for the [repair replay](../research/repair/README.md). The trace query in the [English](../README_EN.md) and [Chinese](../README.md) introductions works with Python alone. To rebuild the proofs and both site editions in a clean checkout, run the following commands.

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

The offline check replays witnesses, builds Lean proofs, audits dependencies and runs the tests. Read `public/index.html` or `public/zh-CN/index.html` after it passes. Logs stay in `artifacts/runs/`. In a trusted checkout containing authorized source captures, use `python scripts/clean_gate.py` instead.

本地已有获授权的留存原文时使用 `python scripts/clean_gate.py`。公开材料核验与原文核对范围见下文。源码中的定理只保证模型内的结果，条款解释需单独复核。

## Reproduce a result

Use [scoped verification](maintenance.md#verification) during research and for final delivery. Record all affected targets and reuse passing results for unchanged inputs. A full run is optional for a bounded research change.

研究开发和交付均按[受影响范围](maintenance.md#verification)验收。重复指定 `--research` 合并目标，先加 `--plan` 预览。上面的全量命令用于复现整个项目。

| Command after installation | Inspect |
| --- | --- |
| `python scripts/trace_reports.py --impact ticket-refund/order --json` | Follow the two histories in the README to the case extract and the cited declarations. This query reads the mapping only |
| `python scripts/clean_gate.py --research ticket-refund --research broker-source --research stream-exit` | Check all three case studies, including Lean proofs, dependencies and links to the manuscripts |
| `python scripts/clean_gate.py --research BDP` | Agreement exports, affected combinations, article proofs, replays and report references for a changed agreement |
| `python scripts/clean_gate.py --research baidu-cloud/clock` | Registered proofs supporting one finding, including proofs shared with another report |
| `python scripts/company_index.py Baidu` | Compare catalog editions, independent models, report sections and the earlier frozen trial |
| `lake build` then `uv run --frozen python research/articles/baidu/replay.py` | Compare the [Baidu study](../research/inventory/README.md#百度企业研究) with independent finite enumerations of account sanctions, refunds and renewal timing |
| `uv run --frozen python research/studies/check.py --sources-only` | Product-specific origin policy, version identities and selected ranges |
| `uv run --frozen python scripts/trace_reports.py --json` | Current report dependencies and input hashes |
| `uv run --frozen lean4terms analyze --check` | Replay of registered analyzer results |
| `uv run --frozen python research/studies/check.py` | Research models, agreement exports, finite comparisons and audited declarations |
| `uv run --frozen python research/articles/check.py` | Proofs specific to reports |
| `uv run --frozen python research/repair/verify.py` | [Revision experiments](../research/repair/README.md) and their original baseline |
| `uv run --frozen python scripts/publish_site.py --sync-docs` | Refresh the proof excerpt, counts and selected reports in both READMEs |
| `uv run --frozen python scripts/publish_site.py` | Generate the website in `public/`. Repeat with `--check` for a fresh comparison |

For authorized local captures, `uv run --frozen lean4terms corpus verify --mode full` covers the two original collections. Append `--full-source` to the studies or repair check for the captures in its scope. See [historical versions](../research/versions/README.md) for PDF extraction. Supplementary links without captures are outside these checks. Keep response bodies and extracted text out of Git.

## Earlier studies

The [original registry](../reports/implementation.md), [China platform cases](../research/china-platforms/evidence.json) and [earlier reader selections](../research/publications/index.json) retain their original units and review decisions. The [product matrix](../research/studies/matrix/README.md), [cloud study](../research/studies/volcengine/README.md) and [derivation notes](../research/studies/derivation.md) provide background for later research. Current reports cite only the results they use. Never add these collections together to estimate coverage.
