# Lean4Terms · Lean for Terms of World Enterprises

从企业协议的具体版本出发，把适用条件、例外、权限与时间关系写进 Lean 4。研究者可以组合多个产品的规则，检验某个结论是否总能推出，或构造一个让结论失效的输入。公众读本展示其中一部分结果。

[版本目录](research/studies/catalog.json) · [证据与模型指南](research/studies/README.md) · [企业规则](Lean4Terms/Corporations) · [分析与证明](Lean4Terms/Analysis)

[协议全文盘点](research/inventory/README.md) · `uv run lean4terms inventory D --unselected` 列出抖音主协议中旧选段尚未触及的正文。可按条号、字符位置或证据编号反查。

[豆包与抖音的独立 Lean 协议](research/inventory/agreements.md) · `uv run lean4terms agreement Douyin --clause 3.12` 直接从协议对象查看收回权、提示义务和两种闲置判定。

[剪映与火山引擎的六份独立协议](research/inventory/editing-cloud.md) · `uv run lean4terms discover --cohort transfer` 单独检验新样本，追踪转让例外、退款依据、关停结算与删除窗口。

[同一张回执，为什么会有两种删除结果？](research/semantics/README.md) · `uv run lean4terms semantics erasure` 重放删除证据，也可对照续费时刻、授权链和待出账用量。

[跨企业盲测：四份新协议里，机器找到了什么？](research/holdout/README.md) · 拆解百度与 Dropbox 的三个候选，说明哔哩哔哩与 Google 零命中的原因和限制。

[改掉一处冲突，会不会制造另一处？](research/repair/README.md) · 在剪映和 Epic 的协议中自动筛选例外，用 Lean 检查新冲突、误删的限制和被改变的优先结果。

[排除一个例子后，结论还站得住吗？](research/reasoning/README.md) · 穷举删除许可的替代理由，检验错价通知、授权排他性与条款优先级。

[第二轮盲测 · 一条例外能免掉另一处义务吗？](research/transfer/README.md) · 对照美团、拼多多、Facebook 与 Amazon 的协议，查看跨段推导、失效见证和解盲后的追加证明。

[从协议自动推导例外、账目、期限与授权边界](research/studies/derivation.md) · `uv run lean4terms discover --derive` 从八份协议中搜索条款组合，生成 Lean 证明，检查哪些结论会随前提改变。

[机器选出的反通知与举证问题](research/studies/discovery.md) · `uv run lean4terms discover --cohort baseline` 从豆包和抖音主协议生成待证问题，重放候选并核验证书。

[通用分析器与重放指南](research/studies/analyzers.md) · `uv run lean4terms analyze --check` 检查规范冲突、目标可达性、共同履行及授权传递。

[字节跳动产品组合研究](research/studies/matrix/README.md) 沿账号、交易、内容与数据四条路径，检查身份迁移、扣款顺序、分发许可和删除范围。美国版单列。

[火山引擎联合研究 · 注销前看不到的最后一笔账](research/studies/volcengine/README.md) 对照了资金预留、晚出账、身份申诉和数据保留。

以火山引擎为例，`uv run lean4terms lookup ByteDance/Volcengine` 反查相关分析。`uv run lean4terms lookup VC01` 从延迟出账的规则追到具体定理。检查边界条件时，可以直接运行 `lake build Lean4Terms.Analysis.ByteDance.DelayedBillRelinking`。

**[参与共建](https://charlie-wang-03.github.io/terms-witness/zh-CN/contribute.html)** · [试三题](https://charlie-wang-03.github.io/terms-witness/zh-CN/review.html#round) · [Review a question](https://charlie-wang-03.github.io/terms-witness/review.html) · [Open tasks](https://github.com/Charlie-Wang-03/terms-witness/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22) · [Discuss](https://github.com/Charlie-Wang-03/terms-witness/discussions)

发现一句可能改变结论的条款？请在对应任务留下公开链接、条号和理由。无需编程。A missing exception or a counterexample is a contribution. No code required.

[研究进展](https://charlie-wang-03.github.io/terms-witness/zh-CN/progress.html) · [修订记录](https://charlie-wang-03.github.io/terms-witness/zh-CN/changes.html) · [独立复核指南](https://charlie-wang-03.github.io/terms-witness/zh-CN/review-guide.html) · [Progress](https://charlie-wang-03.github.io/terms-witness/progress.html) · [Decision log](https://charlie-wang-03.github.io/terms-witness/changes.html) · [Review guide](https://charlie-wang-03.github.io/terms-witness/review-guide.html)

Lean4Terms formalizes versioned enterprise agreements and checks what follows when their rules interact. It connects source excerpts to Z3 searches, independent witness replay, Lean proofs, and a static review site.

![From selected agreement passages through a structured model, Z3 witness search, Python replay and Lean checking to a review draft.](assets/readme/workflow.svg)

**Explore the [English review site](https://charlie-wang-03.github.io/terms-witness/)** or its [中文镜像](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · **Run the public check below**

After building locally, open `site/zh-CN/index.html` or `site/index.html`. Choose a company to follow a user journey across its agreements, or a topic to compare notice, time limits and access across services. Interactive examples let you change receipt, expiry and payment assumptions. The local edition can differ from the hosted site.

The question library searches the study and the six original cases together. In-depth answers live in the reports, short answers open in the library and the original cases retain their own pages. The company studies and topic indexes point to these same destinations. Use the rule index for individual interpretations and the source browser for selected original excerpts. The bilingual notes are the project's own interpretations.

## What is in this repository

**[微软协议换版试算](https://charlie-wang-03.github.io/terms-witness/zh-CN/versions.html)** · [Compare the 2025 and 2026 editions](https://charlie-wang-03.github.io/terms-witness/versions.html). Try the same redemptions against two annual limits. The [comparison notes](research/versions/README.md) explain how to trace an affected question or screen a later local snapshot.

**[没玩满两小时，为什么还退不了？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/refunds.html)** · [Digital refunds](https://charlie-wang-03.github.io/terms-witness/reports/refunds.html). Compare Steam, Epic Games and PlayStation on beta time, preloading, bundles, gifts, subscriptions, wallet deposits and expiring refund credit. The [study notes](research/publications/stores.md) link seven captured documents and distinguish two additional online sources for the gift example.

**[视频是你剪的，配乐也能替别人授权吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/bytedance.html)** · [ByteDance products](https://charlie-wang-03.github.io/terms-witness/reports/bytedance.html). The [study](research/publications/bytedance.md) follows an edit from Jianying to Douyin and tests component licensing, preloading, reuse, deletion, storage, renewal and order settings across six mainland Chinese documents.

**[关掉火山引擎，豆包还在吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/accounts.html)** · [Accounts and data](https://charlie-wang-03.github.io/terms-witness/reports/accounts.html) · **[同一条视频，换个入口就能商用吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/syndication.html)** · [Creation and distribution](https://charlie-wang-03.github.io/terms-witness/reports/syndication.html). The [product matrix](research/publications/matrix.md) traces personal accounts, AI settings and rights across Volcengine, Doubao, Toutiao, Xigua, Douyin and Jianying. It distinguishes account-level evidence from product-specific terms.

The [first six documents](research/publications/README.md) and subsequent studies feed seven thematic reports. The site presents 62 questions, including 45 modeled scenarios, and 283 rule notes separately from the six original cases. These studies have their own evidence checks and remain outside the registry and coverage totals below.

The [generated report](reports/implementation.md) and `uv run lean4terms coverage` give combined totals and separate counts for the formal registry and [China platform research](research/china-platforms/README.md). A case can share sources and models with other cases. Shared versions and declarations count once within their collection. Coverage describes selected passages only. China drafts remain outside the approved findings list.

The US cases examine a free-trial deadline, an inactivity exception for an active subscription and competing readings of a voluntary-closure deadline. The China cases examine Taobao account recovery, WeChat device licensing and the scope of Douyin's grant for nonpublic posts. These **research drafts** await independent review of the interpretation. They establish no company violation.

## Reproduce the public check

Install Python 3.12, [uv](https://docs.astral.sh/uv/), and [Lean 4.36.0](https://lean-lang.org/). From a clean checkout:

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

This is the same public acceptance entry point used by CI. After the initial dependency install, it runs offline, checks source metadata and structured records, regenerates and compares baselines, runs Z3 and Lean checks, builds the report and site, runs tests, and writes step logs under ignored `artifacts/runs/`.

For a local checkout containing the ignored full-response cache, run `python scripts/clean_gate.py` and `uv run lean4terms corpus verify --mode full`. The latter checks both collections against local captures. The public check works without that cache. The local release summary records cache availability separately.

For the thematic reports, run `uv run --frozen --offline python research/studies/check.py` to audit mapped proofs and evidence links. Adding `--full-source` checks the thirteen primary captures plus the archived Microsoft PDF using the [local extraction procedure](research/versions/README.md). Supplementary links without captures are outside that check.

## How to read the result

- **Sources.** Version manifests and China research evidence hold separate hashes for raw responses and extracted text. Complete responses stay in `.cache/sources/` outside Git.
- **Models.** `models/registry.json` links formal models to versions, interpretations and domain witnesses. China research maps cases to passages, modules and queries in `research/china-platforms/evidence.json`.
- **Check:** `smt/results.json` records bounded solver outcomes. Python replays SAT witnesses; Lean checks registered declarations and concrete witnesses. An UNSAT result applies only to its encoded domain and bound.
- **Review:** `reports/implementation.md` and the generated `site/` show scope and pending review status. There are no approved company-defect findings or legal conclusions.

See [STATUS.md](STATUS.md) for the latest local and hosted gate status, [CONTRIBUTING.md](CONTRIBUTING.md) for the review workflow, and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source and license boundaries.
