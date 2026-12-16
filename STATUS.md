# Lean4Terms 研究状态

2026-12-17 · [研究报告与证据](research/reports/README.md) · [资料索引](docs/sources.md) · [提交核验](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml) · [网站部署](https://github.com/lean-cn-law/lean4terms/actions/workflows/pages.yml)

[中文项目首页](README.md) · [English](README_EN.md) · [完整复现指南](docs/README.md) · [公开研究方向](docs/ROADMAP.md) · [参与共建](CONTRIBUTING.md) · [项目技能](.agents/skills/README.md)

## 现实争议研究稿

[演唱会退票](research/articles/ticket-refund/report.md)考察原购与再购的分界，[上海中原居间协议](research/articles/broker-source/report.md)考察违约金所需的利用证据，[熊猫直播独家合作](research/articles/stream-exit/report.md)考察欠付、解除与竞品直播的时序。均以司法材料所载约定为限，合成对照和修订属于模型研究。未取得完整合同与卷宗，待语义及法律复核。可从[退票示例](README.md#退过哪张票为什么还不够)复算两条交易记录，或在[报告检索](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)输入“司法案例”。

[案例调查](research/disputes/README.md)列出相反结果和证据缺口。[既有研究复评](research/disputes/reassessment.md)保留既有结论和历史试验，区分有现实个案的后果与仍待核实的产品机制。

## 本期报告

[报告目录](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)收录字节跳动与百度的企业综合报告、企业专项报告，以及平台通知与回应机会的跨企业专题。已发布版本为研究稿，仍待独立语义复核。仓库中的后续修订与已发布版本分别核对。[研究概览](README.md#研究概览与代表作)从登记资料和报告依赖生成版本、独立模型、规则、引用定理、报告和论点的统计。早期读本、协议索引和冻结试验单独保留。

复核现行报告请注明章节与版本。查找[早期公开复核问题](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20label%3A%22help%20wanted%22)时请沿用原问题编号，并核实后续研究是否改变了原来的前提。开放的 Issue 仅表示仍可讨论。

## 研究范围

目前研究中国大陆中文及美国英文协议中与成年个人用户有关的规则。每项结论受产品、版本、主体、地域和模型解释限制。企业综合报告讨论多款产品的协议关系，企业专项报告检验具体产品或制度问题，跨企业专题报告在相同条件下比较不同企业。

- [版本目录](research/studies/catalog.json)登记研究对象。[全文盘点](research/inventory/README.md)另计用于对照的历史版本。结构定位、独立协议模型和专项定理各有分母。
- [协议模型](research/inventory/agreements.json)记录条款语义及证明。[组合研究](research/inventory/combinations.json)追踪多条规则共同作用时的结论。进入模型的条文仍可能缺少专项证明。
- [首轮](research/holdout/reproduce.md)和[第二轮](research/transfer/reproduce.md)跨企业留出检验保留冻结输入和首次输出。后续推导与[修订试验](research/repair/README.md)单独登记。
- [原始案例登记](reports/implementation.md)和[早期专题](research/publications/index.json)保留当时的样本与解释。当前报告的章节归属以报告清单为准。

[跨协议规则复算](research/inventory/README.md#跨协议规则的独立复算)对照参与方式、许可范围与责任限制。输入文件摘要、检查规模和修订前后的变化随每次研究验证生成。

### 字节跳动与跨企业通知研究

[字节跳动综合报告](research/inventory/combined-remedies.md)区分作品同步、服务交付、行为许可与处置权。五篇[企业专项报告](research/inventory/README.md#字节跳动企业研究)分别检验内容治理、维权委托、付费素材、后付费结算与责任限制。[跨企业通知研究](research/articles/notice-opportunity/report.md)比较送达、收悉及实际回应机会。

### 百度账号与产品协议

[企业综合报告](research/articles/baidu/report.md)对照十七份文本，区分统一登录、跨产品处分、权益归属和救济条件。百度搭子 DuMate 部分另核对文件访问与上传授权、个人订阅退款和网盘有资料时的注销条件。[网盘专项报告](research/articles/baidu-netdisk/report.md)检验退款规则的适用顺位、退订后指令的效力及受限账号的解除途径。[协议与复算入口](research/inventory/README.md#百度企业研究)区分独立协议、专题选段及冻结样本。[版本清单](research/inventory/baidu-coverage.md)另列官网目录缺口。[百度搭子专项报告](research/articles/baidu-dumate/report.md)比较训练开关与优化许可的两种解释，检验使用时核对选择和保留技术条件的效果。

[通知专项报告](research/articles/baidu-notice/report.md)对照十七份文本中的告知、接受和订阅选择。[智能云专项报告](research/articles/baidu-cloud/report.md)检验改正期限、直接停服和维护免责。可按[候选清单](research/articles/baidu-notice/search.md)和[逐项复核](research/articles/baidu-notice/review.md)复查每份文本的反例与误报。以上均为研究稿，未认定实际训练、扣款、数据损失或违法行为。

## 研究范围与证据查询

[按企业盘点](docs/agent-research.md#按企业核对研究范围)分列主目录版本、独立模型与封存样本。企业研究页的协议与证明索引按企业汇集版本、模型及报告依据。新增企业依次参阅[研究范围](docs/new-company.md)、[来源与独立建模](docs/formalization.md)、[报告写作与验收](docs/report-writing.md)。索引收录不表示整份协议已完成建模或独立复核。

可按[研究方法](docs/research-method.md)核对命题和反例，按[协作指南](docs/agent-research.md)复现论点与证据的依赖关系。[项目治理](GOVERNANCE.md)说明谁负责解释、技术验收和发布决定。

## 如何判断一项结论

Lean 内核检查模型内的推导。有限搜索只描述指定的输入范围。自动核验无法确认条文解释、企业实际行为或法律后果。研究报告目前按草稿提供，独立语义复核仍待完成。[审查记录](research/publications/reviews.json)按实际审查的版本、对象和日期解释。拟议修订不表示企业已采纳。

[公开验收](docs/README.md#reproduce-the-public-check)检查公开证据之间的对应关系、模型与网站。完整来源核对需要有权使用的留存件。公开发布另需人工批准。历史核验结果仅适用于当时的提交，旧版记录可从 Git 历史查阅。
