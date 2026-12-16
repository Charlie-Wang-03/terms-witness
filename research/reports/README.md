# 从报告中的判断回到条款

从[案件调查](../disputes/README.md)进入司法材料专项。企业专项允许用独立案件标识作分组，匿名平台保留匿名。[司法节录](../articles/README.md)在追踪结果中标为 `case`，不计入主目录的企业协议。可用 `python scripts/trace_reports.py --impact ticket-refund@notice` 追溯案时须知。

每项发现都要能被质疑。公开论证放在一篇报告的具体章节。证据在上游维护，其他作者可引用同一定理或提出相反解释。报告归属与定理复用是两件事。

## 现行报告与复算入口

[字节跳动](../inventory/README.md#字节跳动企业研究)和[百度](../inventory/README.md#百度企业研究)分别列出企业综合报告与专项报告。前者从产品协议追踪授权与救济，后者区分统一账号、产品权益与订单。跨企业专题[平台通知与用户回应机会](../articles/notice-opportunity/report.md)比较通知规则和实际可用时间，具体论点见[章节与定理映射](notice-opportunity.json)。

引用时注明报告标题、章节与 Git 提交。若章节改名，沿下文的论点标识查询。修订文字后复核中英文摘要、证据定位与交叉引用。编辑验收与独立语义复核分别记录。

## 早期研究如何复用

[早期专题](../publications/index.json)按问题保留当时的推导。[现行清单](.)按章节记录报告实际采用的论点。两者可能引用相同的条款。复用时对照版本、主体、前提和例外，只把重合的推论归入章节。原始反例、被排除的解释和仍缺的事实留在对应研究中。统计报告时只读章节清单，同一项研究在多个视图出现也只计一次。

## 一个可以走通的例子

西瓜视频的同步授权能否证明某篇作品已经同步？在[字节跳动综合报告](../inventory/combined-remedies.md)第一节，选择另一篇作品就能构造反例。今日头条关于删除的局部判断还要另查。两项局部证明并没有证明两端实际如何传输或删除。

| 核对对象 | 本例的权威记录 |
| --- | --- |
| 哪一版、哪一段 | [版本目录](../studies/catalog.json)把 X 解析为西瓜视频协议的特定版本。[定位表](../../corpus/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/outline.json)记录第 3.9 条第（1）项对应的规范文本字符区间 [3538, 3566) 及摘要。核验原文需要有权访问的留存件 |
| 共用语义 | [基础定义](../../Lean4Terms/Foundations)与[协议语义](../../Lean4Terms/Domains/Terms/Agreement.lean)规定如何表达主体、行为、条件和例外。具体文件依赖由 Lean 导入关系解析 |
| 条款的形式化翻译 | [Account.lean](../../Lean4Terms/Corporations/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/Account.lean) 中的 `art3_9_1` 绑定文本位置和指纹 |
| 性质与反例 | [XiguaAgreement.lean](../../Lean4Terms/Analysis/ByteDance/XiguaAgreement.lean) 的 `partialSelection`，依赖登记在 [agreements.json](../inventory/agreements.json)。跨协议证明另见 [combinations.json](../inventory/combinations.json) |
| 研究判断 | [bytedance.json](bytedance.json) 下的 `selection` 引用完整定理名，连同另一份协议的局部结果定位到同一节。稳定标识为 `bytedance/selection`，网页锚点为 `#claim-selection` |

证据还有两种路径。专题可引用选段记录，例如 `M19` 指向微软协议、选段解释和相应模型。专项研究也可用 `VP@3326` 这样的版本别名与起点，经[证据表](../articles/account-cutoff/evidence.json)定位到条文，在[专项模块](../articles/account-cutoff/Receipt.lean)里写出局部语义和证明。后者不代表整份文档已有独立协议模型。输出中的 `clause`、`norm`、`article` 分别标识这三种情况。

## 查影响范围，交接研究

在仓库根目录运行。以下命令无需下载协议全文。

```sh
uv run --frozen python scripts/trace_reports.py --impact X.art3_9_1
uv run --frozen python scripts/trace_reports.py --impact VP@3326
uv run --frozen python scripts/trace_reports.py --impact Lean4Terms/Domains/Settlement.lean
uv run --frozen python scripts/trace_reports.py --impact bytedance/selection --json
```

省略 `--impact` 可检查当前报告全集。查询接受版本 ID、别名、选段号、条款符号、定理全名、文件路径或论点标识。路径使用仓库相对路径和正斜线。文件级结果按传递导入保守列出复核范围。条款级结果来自登记的依赖。未命中时应人工检查未登记的研究。

`--json` 输出章节、定理、证据位置、导入文件分层与相关输入摘要。用同一条命令在交接前后比较 `fingerprint`，变化时核对输入差异。摘要按 UTF-8、统一换行计算。共享文件的无关修改也可能改变摘要。记录基线提交、命令和摘要，导出结果可存于本地忽略目录。摘要不能证明解释正确、原文完整或已通过人审。相关论点 `seeAlso` 仅提示比较，不产生证明依赖。

## 并行贡献

| 分工 | 可以独立维护的材料 | 交给下一位复核的问题 |
| --- | --- | --- |
| 版本与取证 | 特定版本的来源、条款位置与指纹 | 观察日和生效日是否区分，适用主体、例外及外部文件是否齐全 |
| 语义与翻译 | 对应产品版本的 Lean 模块或局部解释 | 哪项事实仍未知，替代解释改变了哪个条件 |
| 性质与反例 | 分析模块、见证、对照及证明映射 | 前提能否共存，改写会改变哪些本来成立的判断 |
| 报告作者 | 一份原稿与一份同名标识清单 | 哪个段落用了哪项定理，什么材料能推翻结论 |
| 集成与复核 | 共享登记表、影响查询、复算与异议记录 | 先核对基线和指纹，再核对原文到模型的含义。作者与独立复核人分开 |

多人或多个 Agent 从同一基线开始，先约定互不覆盖的写入范围。共享内核、同一份清单和中央登记表由一位集成者汇总。不同解释保留各自的假设和对照。出现同文件冲突或输入变化，先复查受影响的证明和章节。Agent 只能提交候选解释、证明和草稿。禁止代签人审或发布许可。外部贡献遵循[贡献指南](../../CONTRIBUTING.md)，不提交原文快照、内部日志、私人身份材料或访问凭据。

## 增加一份报告

先用[写作与验收指南](../../docs/report-writing.md)确定论证是否成立、体裁和唯一正文。企业版本和证明索引自动派生，详见[新增企业](../../docs/new-company.md#在网站查证)。

在本目录新增一份稳定英文短名的 JSON 清单，可参照 [account-cutoff.json](account-cutoff.json)。`file` 指向唯一中文稿，标题由正文提取。每个 `findings` 键保留稳定标识，`section` 精确匹配一个二级标题，`proofs` 引用已登记定理全名。改标题时同步修改对应的定位，保留论点标识。若命题或适用版本实质改变，应保留旧论点，另给新论点标识，并注明关系。不要把尚待证明的假说挂在不相关的已有证明下。

- `overview` 归企业综合报告，讨论同一企业跨产品的制度关系。
- `focus` 归企业专项报告，研究同一企业内一个可检验的问题。
- `topic` 归专题报告。先给共同检验标准，再比较至少两家企业，并说明不可比的部分。

企业分组使用版本目录的企业名。专题分组使用研究议题。已有分组直接复用，新增分组才向[版面设置](../../web/journal.json)补中英文显示名。首页介绍研究目标与贡献入口，企业和专题目录分别收录原稿。方法页说明如何从条款形成报告，具体案例在报告中展开。协作方式见[研究协作指南](../../docs/agent-research.md)。新增普通报告无需修改页面模板或导航。

运行 `python scripts/clean_gate.py --research baidu-cloud/clock` 这样的[研究专项](../../docs/maintenance.md#verification)，可对指定论点关联的证明执行 Lean 构建、依赖核对和公理审计。若协议也变动，追加对应版本的 `--research` 目标。网站构建另查页面和导航。公开材料验收、完整来源核验、独立语义复核和发布批准应分别记录。
