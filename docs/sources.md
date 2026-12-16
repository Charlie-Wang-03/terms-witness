# 一项事实应当改在哪里？

请先找到下表中的原始记录。首页、企业页、专题页和 README 可以提供不同入口，同一项研究只保留一份详细论证。译文、目录、摘要、示例和历史运行日志各有用途，不能替代原始记录。

| 要核实的内容 | 维护位置 | 由此产生的内容与检查 |
| --- | --- | --- |
| 现实争议与司法材料 | [案例调查](../research/disputes/README.md)记录线索、反证与取舍。入选后按[专题证据](../research/articles/README.md)在相邻 evidence.json 中分列案件记载、判断、假设和独立对照 | 法院节录单独定位，不计入主目录协议版本。用 `python scripts/trace_reports.py --impact ticket-refund/order --json` 查章节、定理和片段。获授权的本地页面另用 [case_evidence.py](../research/articles/case_evidence.py) 比对 |
| 来源范围 | [来源登记](../research/studies/origins.json)区分企业、产品和地区，约束入口、跳转与解析方式 | [来源核验](../research/studies/origins.py)覆盖主目录。原始试验与历史版本保留独立封存，登记步骤见[建模指南](formalization.md) |
| 协议及版本 | [版本目录](../research/studies/catalog.json)记录路径和版本引用。首批版本在 [data/versions](../data/versions) 和[中国平台证据](../research/china-platforms/evidence.json)，其他版本在对应 corpus 目录的 source.json | 以版本 ID 关联条款。分开记录发布、更新、生效与观察时间。不得以观察日代替生效日 |
| 段落、选段和正式协议 | [盘点方法](../research/inventory/README.md)、各版本的 outline.json、norms.json、reading.json 与 [Lean 协议登记](../research/inventory/agreements.json) | 按字符范围和哈希定位。段落索引、规则提取、进入证明的依赖分别检查 |
| 规则与证明 | [企业规则](../Lean4Terms/Corporations)、[分析](../Lean4Terms/Analysis)、[登记模型](../models/registry.json)、[登记证明](../proofs/registry.json)、[组合研究](../research/studies/README.md) | 用对应模型的证明和依赖审计复现。主登记、专题与独立研究各有口径 |
| 企业研究 | [字节跳动](../research/inventory/README.md#字节跳动企业研究)按产品和协议区分版本。[百度](../research/inventory/README.md#百度企业研究)分列[各产品独立模型及官网目录缺口](../research/inventory/baidu-coverage.md) | 综合报告维护跨产品判断，专项报告维护具体争议。目录注明覆盖口径与复算入口。百度账号的早期留出样本独立封存，不并入主目录统计 |
| 两轮盲测 | [首轮封存](../research/holdout/first.json)、[第二轮封存](../research/transfer/first.json)及各自目录的 sources.json 和 .rules | 版本样本单列，保留原始命中与误报。按[首轮](../research/holdout/reproduce.md)和[第二轮](../research/transfer/reproduce.md)分别重放 |
| 方法与实验 | [web/research.json](../web/research.json) 只维护排序、产品关联、双语摘要、核验任务和原报告路径 | 每篇以 id 确定唯一双语路径。研究方法页的实验目录从此处派生。首页介绍研究范围、方法与贡献路径，具体案例由报告展开，报告与证据计数从报告清单和证明映射去重派生。完整结论以链接的研究原稿为准 |
| 跨协议修订 | [证据映射](../research/repair/sources.json)、[修订模型](../research/repair/Engine.lean)与 [Lean 输出](../research/repair/Results.lean) | 网站直接调用 [verify.py](../research/repair/verify.py)，从本次核验返回的候选、规则状态、冲突对和公理审计生成对照。没有手填总数，不读取旧日志 |
| 报告与证据 | [每篇报告一份清单](../research/reports/README.md)，定位中文原稿、所属栏目、论点与已登记定理。专项证据见[核对说明](../research/articles/README.md) | [依赖查询](../scripts/trace_reports.py)从证明登记表反查原文位置与模型。[版面设置](../web/journal.json)维护分组、显示名、补充索引稿和旧文对应关系。[企业索引](../scripts/company_index.py)从版本、模型与报告引用生成。两份 README 的报告标题、网址和统计由清单与证明依赖生成。标题与正文由[生成器](../scripts/journal.py)直接从原稿读取 |
| 早期公众读本 | [研究选题](../research/publications/index.json)、对应研究稿及[双语表达](../web/study.json) | [企业与专题索引](../web/features.json)按选题编号组织。每个问题归属一个专题，其他入口只链接 |
| 早期中文长文 | [企业深读](../web/essays/companies/)、[行业专题](../web/essays/reports/)和[研究解读](../web/essays/research/)按既有页面名维护正文 | 标题仍由各自目录提供。企业稿和专题稿首段为导语，二级标题与段落之间空一行。对照表由三级标题题注和紧随其后的竖线分列数据组成，首行为表头。段末用 `[H03]` 一类标识引用已有规则，用 `[Q40]` 一类标识链接对应的推演和证明，用 `[repair]` 一类研究目录标识链接延伸研究。版本、条号、概述和原文链接由[发布层](../scripts/longform.py)派生。研究解读与原研究稿共同复核，不新增证明或审查状态 |
| 复核与署名 | [复核记录](../research/publications/reviews.json)按事件追加。[参与资料](../web/review.json)仅维护已有讨论出处与获同意的社区署名。项目维护职责见[治理说明](../GOVERNANCE.md) | 编辑意见、独立意见和失效意见分别展示。GitHub 留言不自动进入页面 |
| 当次检查与上线 | [STATUS.md](../STATUS.md)概述研究范围与验证边界。核对同一提交的[验证级别与结果](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)和 [Pages 部署](https://github.com/lean-cn-law/lean4terms/actions/workflows/pages.yml) | 历史报告保留当时口径。执行日志、完整原文、访谈和私密规划不提交 |

## 如何更新

中文首页为 [README.md](../README.md)，英文首页为 [README_EN.md](../README_EN.md)。两份首页共用生成器，旧中文文件只保留书签导航。首页的版本数来自主目录，模型数来自独立协议登记，规则数按组合研究的规则标识统计。引用定理与论点按报告依赖去重，现行报告数排除证据索引。

1. 在已审查的研究稿中写明原文定位、解释、推导、反例和限制。补充必要的手写语义、可满足见证及证明审计。两轮盲测封存的 src/lean4terms、Lean4Terms 及工具链以历史提交和原锁文件为准。新协议按[独立协议指南](formalization.md)在主目录登记。若扩展已有引擎文件，须按[修订研究的核验说明](../research/repair/README.md)单列变化，复核原有结果，保留原锁文件。
2. 新报告在 research/reports 登记章节、证据与定理，按 web/journal.json 归类。只有方法实验在 web/research.json 登记唯一 id、产品、原稿、核验材料和双语摘要。研究稿中引入新语义时同步复查摘要及译文。运行 `uv run --frozen python scripts/publish_site.py --sync-docs` 同时更新两份 README 的标记区，检查证明摘录、统计和链接。首页的司法案例与检索优先顺序见 [CASE_STUDIES](../scripts/journal.py)，同步复核两种语言的提问及 README 开篇链接。分类代表作调整只改 [FEATURED](../scripts/publish_site.py)，每种报告选一篇。示例定理直接取自登记模块，修改原证明时需同步审阅两种语言的解释。无需把统计量复制进其他文档。
3. 用 `uv run --frozen python scripts/publish_site.py` 在本地构建，追加 `--check` 会重新核验并逐文件比对。阅读 `public/zh-CN/index.html` 和 `public/index.html`。出现意外文件时先检查来源，避免把旧材料一并发布。
4. 提交前运行 [公开验收](README.md#reproduce-the-public-check)。验收会检查两份 README 是否与研究记录同步。公开验收重新检查修订研究和实验封存指纹，不自动重跑两轮盲测或重新采集第三方原文。语料核验、人工语义复核、法律评估和发布许可分别记录。

原有 `lean4terms site build` 仍生成冻结读本的兼容基线 `site/`。新版发布脚本直接复用其内存页面，不读取或修补已生成文件。Pages 只上传 `public/`。两个目录都不入 Git。维护源文件只需一处，不能在任一生成目录中直接修稿。

## Contribution and release

Use the registry for the underlying fact, the linked report for its interpretation and the bilingual research catalog for presentation. Both README summaries share one generator. Rebuild the final edition with `uv run --frozen python scripts/publish_site.py`. The frozen reader is checked separately. Follow [the contribution policy](../CONTRIBUTING.md) for evidence, peer review and publication boundaries.
