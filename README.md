# Lean4Terms · 企业协议与平台规则形式化研究

[**在线研究站**](https://lean-cn-law.com/lean4terms/zh-CN/) · [研究报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) · [研究进展](STATUS.md) · [参与共建](#参与共建) · [**English**](README_EN.md)

**社区主项目 LEAN-CHINA-LAW** · 中国法律体系形式化建模与立法验证　[GitHub 仓库](https://github.com/lean-cn-law/lean-cn-law) · [项目官网](https://lean-cn-law.com/)

[![CI](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/website?url=https%3A%2F%2Flean-cn-law.com%2Flean4terms%2F&label=Pages&up_color=153c37)](https://lean-cn-law.com/lean4terms/zh-CN/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-153c37)](lean-toolchain)
[![Python 3.12](https://img.shields.io/badge/Python-3.12-153c37)](pyproject.toml)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)
[![Apache-2.0](https://img.shields.io/badge/Code-Apache--2.0-4d605c)](LICENSE)
[![CC BY 4.0](https://img.shields.io/badge/Reports-CC_BY_4.0-4d605c)](reports/LICENSE.md)
[![GitHub Stars](https://img.shields.io/github/stars/lean-cn-law/lean4terms?label=Stars&color=b38c45)](https://github.com/lean-cn-law/lean4terms)

Lean4Terms 研究企业协议和平台规则如何影响个人与企业的财产和救济。我们从真实争议入手，核对当时的约定，用 Lean 4 检验哪些事实足以改变结果，再测试改写会不会误伤另一方。

## 从现实争议开始

| 研究稿 | 法院如何处理 | 模型多回答了什么 |
| --- | --- | --- |
| [同买两张演唱会门票](https://lean-cn-law.com/lean4terms/zh-CN/studies/ticket-refund.html) | 第二张只退了八成，法院判补余下两成 | 要区分原购和退后再购，即使保留所有已退票号也可能缺信息。 |
| [带看三天后经另一家中介成交](https://lean-cn-law.com/lean4terms/zh-CN/studies/broker-source.html) | 二审认可防跳单条款，未支持中介 1.65 万元索赔 | 带看、成交价等六项记录仍可能对应相反结果。哪些情况确实需要补查信息来源？ |
| [平台欠费，主播转投竞品](https://lean-cn-law.com/lean4terms/zh-CN/studies/stream-exit.html) | 平台应付合作费，经纪公司应付 260 万元违约金，主播对后者承担连带清偿责任 | 增设通知渠道能改善送达。缺少解除依据时，回执也无法让独家义务自动终止。 |

三篇研究稿依据中国大陆法院公开材料中的约定。判决金额与实际支付须分开核对。完整合同、卷宗及产品实现尚未核实，条款解释待独立复核。

[案例调查与选题依据](research/disputes/README.md) · [机场贵宾厅事件核查](research/disputes/lounge.md) · [既有研究复评](research/disputes/reassessment.md) · [研究方法](docs/research-method.md)

## 退过哪张票，为什么还不够？

[最高法发布的案例四](https://www.court.gov.cn/zixun/xiangqing/467931.html)中，方某同时买了两张票。法院把“一次”的限制落在退票后再购同场的情形。**如果要按这种解释办理退款，系统至少要能区分下面两段历史。**

假设同一人、同一账户、同一场次和销售阶段，允许逐张退，申请均在 48 小时内且符合其他条件。票号按成交顺序从 0 起编。现在都要退 1 号票。

| 交易顺序 | 已出票数 | 已退票号 | 只限制退后再购 |
| --- | ---: | --- | --- |
| 同买 0 和 1，退 0（重建同购关系） | 2 | 0 | 通过 |
| 买 0，退 0，再买 1（合成对照） | 2 | 0 | 拒绝 |

两行输入都是 `2、[0]、1`。Lean 证明，任何只读这三项、必须给出是或否的函数，至少会答错一次。

**一种修订是在首次退款成功时记下当时的出票总数。** 在顺序处理、票号不复用的模型里，这能保留此前已购票的资格，也会把处理期间新购的票算进去。若另场演出要求同一订单整单退，第一行可能连第一步单退都走不通。公开材料没有说明涉案平台实际采用了什么算法。

<!-- research:begin -->
<details><summary>展开证明 · <code>Ticket.missingOrder</code></summary>

```lean
theorem missingOrder (f : Nat → List Nat → Nat → Bool) :
    ¬ (f together.issued together.paid 1 = cohort together 1 true ∧
       f later.issued later.paid 1 = cohort later 1 true) := by
  change ¬ (f 2 [0] 1 = true ∧ f 2 [0] 1 = false)
  simp
```

[模型与证明](research/articles/ticket-refund/Ticket.lean) · [条款依据](research/articles/ticket-refund/evidence.json)

</details>

[阅读退票案完整研究与修订验证](https://lean-cn-law.com/lean4terms/zh-CN/studies/ticket-refund.html) →

<a name="selected-research"></a>

## 研究概览与代表作

| 研究记录 | 数量 |
| --- | ---: |
| [主目录协议版本](research/studies/catalog.json) | **95** |
| [独立协议模型](research/inventory/agreements.json) | **31** |
| [组合研究登记规则](research/studies/README.md) | **529** |
| [报告引用定理](research/reports/README.md) | **360** |
| [现行研究报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) | **15** |
| [报告论点](research/reports/) | **69** |

收录版本不代表已建模全文。多篇报告引用同一定理只计一次，证据索引不计入报告数。

- **企业综合报告** · [字节跳动产品协议体系研究——九款产品的授权范围、责任分配与救济条件](https://lean-cn-law.com/lean4terms/zh-CN/studies/bytedance.html)
- **企业专项报告** · [百度网盘会员服务与自动续费协议研究——退款规则的适用顺位与退订效力](https://lean-cn-law.com/lean4terms/zh-CN/studies/baidu-netdisk.html)
- **跨企业专题报告** · [平台通知与用户回应机会——微软、淘宝和抖音协议的比较研究](https://lean-cn-law.com/lean4terms/zh-CN/studies/notice-opportunity.html)

<a name="commercial-use"></a>
<a name="素材标着可商用我能用剪映会员接这笔-10-万元的广告单吗"></a>

[剪映 · 素材可商用，能否用个人会员接广告单？](https://lean-cn-law.com/lean4terms/zh-CN/studies/commercial-assets.html) · [Lean 证明](research/articles/commercial-assets/Priority.lean)

<a name="can-two-zeroes-prove-that-every-charge-has-been-billed"></a>
<a name="余额和欠费都是零能证明账单已经出齐吗"></a>

延伸阅读 · [火山引擎 · 余额和欠费都是零，能证明账单已经出齐吗？](https://lean-cn-law.com/lean4terms/zh-CN/studies/account-cutoff.html)

[查看全部报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) · 按企业与专题检索
<!-- research:end -->

<a name="contribute"></a>

## 参与共建

可以从[适合初次参与的问题](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22good%20first%20issue%22)开始。找到一个会改变结论的条件，就可以在原帖留言。给出公开来源、版本、条款位置和理由即可，无需编程。

| 你熟悉的领域 | 可以提交的第一份成果 |
| --- | --- |
| 法律与行业实务 | [指出一个例外](https://github.com/lean-cn-law/lean4terms/issues/new?template=review.yml)，解释它会改变报告中的哪一步判断。 |
| 企业产品与运营 | [核对适用版本](https://github.com/lean-cn-law/lean4terms/issues/new?template=update.yml)，用公开材料说明产品、地区和生效时间。 |
| Lean 与软件工程 | [检验一个命题](https://github.com/lean-cn-law/lean4terms/issues/new?template=model.yml)，给出前提成立的例子和只改变一个条件的对照。 |
| 研究与写作 | [校对报告](docs/report-writing.md)，检查中文论证与英文摘要是否保留了同一项限制。 |

<a name="agent-assisted-research"></a>

### 复制给你的 AI 助手

```text
请读 https://github.com/lean-cn-law/lean4terms 最新 main 的
AGENTS.md 和 .agents/skills/lean4terms-start/SKILL.md。
先查已有报告、讨论、Issue 和 PR，找一个涉及实际损失或救济的问题。
查找支持和反对案例，说明什么事实会改变判断，形式化能多回答什么。
完成一项可独立核对的贡献，列出版本、条款位置、例外、实际检查和未知项。
只用获准公开的材料，不上传协议全文、个人资料或内部记录。
先给我看结果，公开提交前征得我的同意。
```

在仓库中也可以直接调用 [`$lean4terms-start`](.agents/skills/lean4terms-start/SKILL.md)。已有具体问题时，从[项目技能目录](.agents/skills/README.md)选择版本核对、条款复核、形式化、反例与修订、写作或 PR 审查。

[按专长补充任务](docs/agent-research.md#选择一个起点) · [贡献指南](CONTRIBUTING.md) · [Agent 工作规范](AGENTS.md)

<a name="how-it-works"></a>

## 研究方法与证据

先查明谁会损失什么，哪些相反案例或例外可能推翻判断。再按下图核验相关规则。

![从版本与条款出发，分别形式化合理解释，搜索并重放反例，再由 Lean 检查证明。](assets/readme/workflow.zh-CN.svg)

同一条款有多种合理解释时，我们分别建模。Z3 找到的候选反例先由独立求值程序重放，再交给 Lean 检查。验证改写时，我们还要检查它是否意外改变了其他许可或限制。排除误报同样值得记录。

[研究方法](docs/research-method.md) · [资料索引](docs/sources.md) · [独立复核与更正](GOVERNANCE.md)

<a name="trace-a-claim"></a>

## 快速开始与复现

用 Python 3.12 在仓库根目录追踪退票案中两条交易记录的证据和证明。查询只读公开记录，无需安装 Lean、取得协议全文或调用大模型。

```sh
python -B -X utf8 scripts/trace_reports.py --impact ticket-refund/order
```

结果会列出论点标识、报告路径和输入指纹。加上 `--json` 可查看引用的定理和条款位置。要验证证明，请准备包含完整历史的 Git 仓库、[uv](https://docs.astral.sh/uv/) 和 [Lean 工具链](lean-toolchain)，在没有私有语料的干净副本中运行以下命令。

```sh
uv sync --frozen
python scripts/clean_gate.py --require-no-private-cache
```

[安装与完整复现](docs/README.md#reproduce-the-public-check) · [只核对一项结果](docs/README.md#reproduce-a-result)

## 研究方向与协作入口

从[已有企业与协议](research/inventory/README.md)出发，可以对照[新旧版本](research/versions/README.md)、研究[多份协议如何共同适用](research/studies/README.md)，也可以[检验条款改写](research/repair/README.md)。新增企业请先[盘点已有证据](docs/new-company.md)。

[按研究方向选任务](docs/ROADMAP.md) · [在原帖认领](CONTRIBUTING.md#claim) · [讨论新选题](https://github.com/lean-cn-law/lean4terms/discussions) · [审阅专题 PR](https://github.com/lean-cn-law/lean4terms/pulls)

## 社区与贡献者

[LEAN-CHINA-LAW](https://github.com/lean-cn-law/lean-cn-law) 研究成文法的形式化与立法验证，[CN-LAW-FILES](https://github.com/lean-cn-law/cn-law-files) 整理和核对法律文献。Lean4Terms 研究企业制定的协议与平台规则。模型内的证明无法单独认定企业的实际行为或法律责任。

发起人兼主要维护者 · [Yichuan Wang](https://github.com/Charlie-Wang-03) · [Git 贡献者](https://github.com/lean-cn-law/lean4terms/graphs/contributors) · [项目治理与署名](GOVERNANCE.md)

## 引用、许可与研究边界

引用软件请注明 [Git 版本与作者](CITATION.cff)，引用研究请注明报告标题、章节和对应提交。请勿公开协议全文、个人资料或保密信息。项目安全问题请走[私密报告渠道](SECURITY.md)。

[代码与模型 · Apache-2.0](LICENSE) · [原创报告 · CC BY 4.0](reports/LICENSE.md) · [第三方权利](THIRD_PARTY_NOTICES.md)
