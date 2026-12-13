# 一项事实应当改在哪里？

请先找到下表中的原始记录。首页、企业页、专题页和 README 可以提供不同入口，同一项研究只保留一份详细论证。译文、目录、摘要、示例和历史运行日志各有用途，不能替代原始记录。

| 要核实的内容 | 维护位置 | 由此产生的内容与检查 |
| --- | --- | --- |
| 协议及版本 | [版本目录](../research/studies/catalog.json)记录路径和版本引用。首批版本在 [data/versions](../data/versions) 和[中国平台证据](../research/china-platforms/evidence.json)，其他版本在对应 corpus 目录的 source.json | 以版本 ID 关联条款。分开记录发布、更新、生效与观察时间。不得以观察日代替生效日 |
| 段落、选段和正式协议 | [盘点方法](../research/inventory/README.md)、各版本的 outline.json、norms.json、reading.json 与 [Lean 协议登记](../research/inventory/agreements.json) | 按字符范围和哈希定位。段落索引、规则提取、进入证明的依赖分别检查 |
| 规则与证明 | [企业规则](../Lean4Terms/Corporations)、[分析](../Lean4Terms/Analysis)、[登记模型](../models/registry.json)、[登记证明](../proofs/registry.json)、[组合研究](../research/studies/README.md) | 用对应模型的证明和依赖审计复现。主登记、专题与独立研究各有口径 |
| 两轮盲测 | [首轮封存](../research/holdout/first.json)、[第二轮封存](../research/transfer/first.json)及各自目录的 sources.json 和 .rules | 版本样本单列，保留原始命中与误报。按[首轮](../research/holdout/reproduce.md)和[第二轮](../research/transfer/reproduce.md)分别重放 |
| 新研究入口 | [web/research.json](../web/research.json) 只维护排序、产品关联、双语摘要、核验任务和原报告路径 | 每篇以 id 确定唯一双语路径。README 的标记区、首页、企业和专题入口从同一目录派生。完整结论以链接的研究原稿为准 |
| 跨协议修订 | [证据映射](../research/repair/sources.json)、[修订模型](../research/repair/Engine.lean)与 [Lean 输出](../research/repair/Results.lean) | 网站直接调用 [verify.py](../research/repair/verify.py)，从本次核验返回的候选、规则状态、冲突对和公理审计生成对照。没有手填总数，不读取旧日志 |
| 公众读本 | [研究选题](../research/publications/index.json)、对应研究稿及[双语表达](../web/study.json) | [企业与专题索引](../web/features.json)按选题编号组织。每个问题归属一个专题，其他入口只链接 |
| 复核与署名 | [复核记录](../research/publications/reviews.json)按事件追加。[参与资料](../web/review.json)维护任务与获同意的署名 | 编辑意见、独立意见和失效意见分别展示。GitHub 留言不自动进入页面 |
| 当次检查与上线 | [STATUS.md](../STATUS.md)按日期记录本地核验，线上以[对应 SHA 的工作流](https://github.com/Charlie-Wang-03/terms-witness/actions/workflows/ci.yml)和 Pages 环境为准 | 历史报告保留当时口径。执行日志、完整原文、访谈和私密规划不提交 |

## 如何更新

1. 在已审查的研究稿中写明原文定位、解释、推导、反例和限制。补充必要的手写语义、可满足见证及证明审计。新增研究不要改写已经封存的实验或更新其锁文件。冻结范围包括 src/lean4terms、Lean4Terms 及锁定工具链。新研究先按 [repair](../research/repair/) 的方式单列，涉及引擎演进须先设计可复现的版本迁移。
2. 需要公众入口时，给 web/research.json 添加唯一 id、产品、原稿、核验材料和两种语言的摘要。研究稿中引入新语义时同步复查摘要及译文。运行 `uv run --frozen python scripts/publish_site.py --sync-docs` 更新 README 标记区，检查差异。无需把统计量复制进其他文档。
3. 用 `uv run --frozen python scripts/publish_site.py` 在本地构建，追加 `--check` 会重新核验并逐文件比对。阅读 `public/zh-CN/index.html` 和 `public/index.html`。出现意外文件时先检查来源，避免把旧材料一并发布。
4. 提交前运行 [README 的验收入口](../README.md#reproduce-the-public-check)。该入口也核对 README 是否失步。公开验收重新检查修订研究和实验封存指纹，不自动重跑两轮盲测或重新采集第三方原文。语料核验、人工语义复核、法律评估和发布许可分别记录。

原有 `lean4terms site build` 仍生成冻结读本的兼容基线 `site/`。新版发布脚本直接复用其内存页面，不读取或修补已生成文件。Pages 只上传 `public/`。两个目录都不入 Git。维护源文件只需一处，不能在任一生成目录中直接修稿。

## Contribution and release

Use the registry for the underlying fact, the linked report for its interpretation and the bilingual research catalog for presentation. The README summary is generated. Rebuild the final edition with `uv run --frozen python scripts/publish_site.py`. The frozen reader is checked separately. Follow [the contribution policy](../CONTRIBUTING.md) for evidence, peer review and publication boundaries.
