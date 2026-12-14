# Lean4Terms · Lean for Terms of World Enterprises

从企业协议的具体版本出发，把适用条件、例外、权限与时间关系写进 Lean 4。研究者可以组合多个产品的规则，检验某个结论是否总能推出，或构造一个让结论失效的输入。研究版按推导和反例组织，公众读本按企业和专题索引。

[资料索引](docs/sources.md) · [贡献指南](CONTRIBUTING.md) · [私密安全报告](SECURITY.md) · [版本目录](research/studies/catalog.json) · [证据与模型指南](research/studies/README.md) · [企业规则](Lean4Terms/Corporations) · [分析与证明](Lean4Terms/Analysis)

<!-- research:begin -->
## 研究目录 · Research

版本目录收录 78 份文档版本，独立 Lean 协议登记 14 份。公众读本的 7 个专题选用 34 份文档中的 283 条规则解读，含 62 项分析，其中 45 项已有模型。

两轮盲测的样本独立登记。文档、规则、已建模问题和定理分别计数，不能相加计算覆盖率。

- [冲突归零，谁的权利变了？](research/repair/README.md) · Zero conflicts. Whose rights changed?
- [推翻第一个反例之后](research/reasoning/README.md) · After the first counterexample fails
- [一条例外能免掉另一项义务吗？](research/transfer/README.md) · Can an exception travel to another duty?
- [注册完成，包括哪些步骤？](research/holdout/README.md) · When is registration complete?
- [一份协议，哪些条款真的进入了证明？](research/inventory/README.md) · What reaches a proof?
- [两张相同的回执，两个删除结果](research/semantics/README.md) · One receipt, two deletion outcomes
- [有异议和已申诉，哪一步触发举证？](research/studies/discovery.md) · What triggers an evidence duty?

目录与统计由 [发布脚本](scripts/publish_site.py) 生成。维护入口见[资料索引](docs/sources.md)。
<!-- research:end -->

### [中文研究网站](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · [English edition](https://charlie-wang-03.github.io/terms-witness/)

从[重要发现](https://charlie-wang-03.github.io/terms-witness/zh-CN/discoveries.html)查找反例，或按企业与专题阅读同一份原稿。新增长文提供英文摘要，完整证据与推导见中文正文。形式证明依赖对具体版本的解释，尚待独立语义复核。

[火山引擎后付费与账号注销](research/articles/account-cutoff/report.md) · [剪映付费素材](research/articles/commercial-assets/report.md) · [微软、淘宝与抖音的通知条款](research/articles/notice-opportunity/report.md)

### 字节跳动企业研究

[企业综合报告 · 九款产品的协议体系](research/inventory/combined-remedies.md)　｜　[三篇企业专项报告与证据索引](research/inventory/README.md#字节跳动企业研究)

### 从版本进入证明

| 研究材料 | 复现入口 |
| --- | --- |
| [九款产品的主协议研究与逐段索引](research/inventory/mainland-agreements.md) | `uv run lean4terms agreement Xigua --clause 4.3` |
| [豆包与抖音](research/inventory/agreements.md) | `uv run lean4terms agreement Douyin --clause 3.12` |
| [剪映与火山引擎](research/inventory/editing-cloud.md) | `uv run lean4terms discover --cohort transfer` |
| [例外、账目、期限与授权链](research/studies/derivation.md) | `uv run lean4terms discover --derive` |
| [反通知与举证](research/studies/discovery.md) | `uv run lean4terms discover --cohort baseline` |
| [修订验证与冲突迁移](research/repair/README.md) | `uv run python research/repair/verify.py` |

[通用分析器与重放指南](research/studies/analyzers.md) · `uv run lean4terms analyze --check` 检查规范冲突、目标可达性、共同履行及授权传递。

[字节跳动产品组合研究](research/studies/matrix/README.md) 沿账号、交易、内容与数据四条路径，检查身份迁移、扣款顺序、分发许可和删除范围。美国版单列。

[火山引擎联合研究 · 注销前看不到的最后一笔账](research/studies/volcengine/README.md) 对照了资金预留、晚出账、身份申诉和数据保留。

以火山引擎为例，`uv run lean4terms lookup ByteDance/Volcengine` 反查相关分析。`uv run lean4terms lookup VC01` 从延迟出账的规则追到具体定理。检查边界条件时，可以直接运行 `lake build Lean4Terms.Analysis.ByteDance.DelayedBillRelinking`。

**[参与共建](https://charlie-wang-03.github.io/terms-witness/zh-CN/contribute.html)** · [试三题](https://charlie-wang-03.github.io/terms-witness/zh-CN/review.html#round) · [Review a question](https://charlie-wang-03.github.io/terms-witness/review.html) · [Open tasks](https://github.com/Charlie-Wang-03/terms-witness/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22) · [Discuss](https://github.com/Charlie-Wang-03/terms-witness/discussions)

发现一句可能改变结论的条款？请在对应任务留下公开链接、条号和理由。无需编程。A missing exception or a counterexample is a contribution. No code required.

[研究进展](https://charlie-wang-03.github.io/terms-witness/zh-CN/progress.html) · [修订记录](https://charlie-wang-03.github.io/terms-witness/zh-CN/changes.html) · [独立复核指南](https://charlie-wang-03.github.io/terms-witness/zh-CN/review-guide.html) · [Progress](https://charlie-wang-03.github.io/terms-witness/progress.html) · [Decision log](https://charlie-wang-03.github.io/terms-witness/changes.html) · [Review guide](https://charlie-wang-03.github.io/terms-witness/review-guide.html)

Lean4Terms formalizes versioned enterprise agreements and checks what follows when their rules interact. It connects source excerpts to Z3 searches, independent witness replay, Lean proofs, and a static review site.

![From selected agreement passages through a structured model, Z3 witness search, Python replay and Lean checking to a review draft.](assets/readme/workflow.svg)

The [contribution guide](CONTRIBUTING.md) explains what can be shared. Report project security issues [privately](SECURITY.md).

**Explore the [English review site](https://charlie-wang-03.github.io/terms-witness/)** or its [中文镜像](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · **Run the public check below**

After the public gate, open `public/zh-CN/index.html` or `public/index.html`. Rebuild with `uv run --frozen python scripts/publish_site.py`. Choose a company to follow a user journey across its agreements, or a topic to compare notice, time limits and access across services. Interactive examples let you change receipt, expiry and payment assumptions. The local edition can differ from the hosted site.

The question library searches the study and the six original cases together. In-depth answers live in the reports, short answers open in the library and the original cases retain their own pages. The company studies and topic indexes point to these same destinations. Use the rule index for individual interpretations and the source browser for selected original excerpts. The bilingual notes are the project's own interpretations.

## What is in this repository

**[微软协议换版试算](https://charlie-wang-03.github.io/terms-witness/zh-CN/versions.html)** · [Compare the 2025 and 2026 editions](https://charlie-wang-03.github.io/terms-witness/versions.html). Try the same redemptions against two annual limits. The [comparison notes](research/versions/README.md) explain how to trace an affected question or screen a later local snapshot.

**[没玩满两小时，为什么还退不了？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/refunds.html)** · [Digital refunds](https://charlie-wang-03.github.io/terms-witness/reports/refunds.html). Compare Steam, Epic Games and PlayStation on beta time, preloading, bundles, gifts, subscriptions, wallet deposits and expiring refund credit. The [study notes](research/publications/stores.md) link seven captured documents and distinguish two additional online sources for the gift example.

**[视频是你剪的，配乐也能替别人授权吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/bytedance.html)** · [ByteDance products](https://charlie-wang-03.github.io/terms-witness/reports/bytedance.html). The [study](research/publications/bytedance.md) follows an edit from Jianying to Douyin and tests component licensing, preloading, reuse, deletion, storage, renewal and order settings across six mainland Chinese documents.

**[关掉火山引擎，豆包还在吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/accounts.html)** · [Accounts and data](https://charlie-wang-03.github.io/terms-witness/reports/accounts.html) · **[同一条视频，换个入口就能商用吗？](https://charlie-wang-03.github.io/terms-witness/zh-CN/reports/syndication.html)** · [Creation and distribution](https://charlie-wang-03.github.io/terms-witness/reports/syndication.html). The [product matrix](research/publications/matrix.md) traces personal accounts, AI settings and rights across Volcengine, Doubao, Toutiao, Xigua, Douyin and Jianying. It distinguishes account-level evidence from product-specific terms.

The reader reports and formal research are separate from the original registry. See the [source map](docs/sources.md) for their evidence, review and reproducibility boundaries.

## Original case registry

The US cases examine a free-trial deadline, an inactivity exception for an active subscription and competing readings of a voluntary-closure deadline. The China cases examine Taobao account recovery, WeChat device licensing and the scope of Douyin's grant for nonpublic posts. These **research drafts** await independent review of the interpretation. They establish no company violation.

## Reproduce the public check

Use a Git checkout with history through `90caaf1`. The [repair replay](research/repair/README.md) verifies the original engine against that commit offline, then rebuilds its proofs with the current modules.

Install Python 3.12, [uv](https://docs.astral.sh/uv/), and [Lean 4.36.0](https://lean-lang.org/). From a clean checkout:

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

This is the same public acceptance entry point used by CI. After the initial dependency install, it runs offline, checks source metadata and structured records, regenerates and compares baselines, runs Z3 and Lean checks, builds the report and site, runs tests, and writes step logs under ignored `artifacts/runs/`.

For a local checkout containing the ignored full-response cache, run `python scripts/clean_gate.py` and `uv run lean4terms corpus verify --mode full`. The latter checks both collections against local captures. The public check works without that cache. The local release summary records cache availability separately.

For the thematic reports, run `uv run --frozen --offline python research/studies/check.py` to audit mapped proofs and evidence links. Adding `--full-source` checks the registered primary captures plus the archived Microsoft PDF using the [local extraction procedure](research/versions/README.md). Supplementary links without captures are outside that check.

## How to read the result

- **Sources.** Version manifests and China research evidence hold separate hashes for raw responses and extracted text. Complete responses stay in `.cache/sources/` outside Git.
- **Models.** `models/registry.json` links formal models to versions, interpretations and domain witnesses. China research maps cases to passages, modules and queries in `research/china-platforms/evidence.json`.
- **Check:** `smt/results.json` records bounded solver outcomes. Python replays SAT witnesses; Lean checks registered declarations and concrete witnesses. An UNSAT result applies only to its encoded domain and bound.
- **Review:** `reports/implementation.md` and the generated `public/` show scope and pending review status. There are no approved company-defect findings or legal conclusions.

See [STATUS.md](STATUS.md) for the latest local and hosted gate status, [CONTRIBUTING.md](CONTRIBUTING.md) for the review workflow, and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for source and license boundaries.
