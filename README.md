<p><a href="https://github.com/lean-cn-law/lean-cn-law"><img src="https://raw.githubusercontent.com/lean-cn-law/lean-cn-law/main/site/assets/logo.svg" height="36" alt="LEAN-CHINA-LAW"></a></p>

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

**同买两张票，退了一张，另一张为什么只退八成？** Lean4Terms 从真实争议和可能造成重大损失的情形出发，研究企业协议与平台规则。我们用 Lean 4 和 Z3 检验哪些条件改变了结果，哪些看似可行的路径会被例外阻断，以及修订怎样保护交易双方。

## 从现实争议开始

- [演唱会退票](research/articles/ticket-refund/report.md) · 法院判补第二张票款的两成。即使知道发出多少张、退过哪一张，也可能分不清原购和再购。
- [房产中介索赔](research/articles/broker-source/report.md) · 带看后三天经别家成交，二审未支持违约金请求。什么证据足以分辨独立成交与利用中介服务？
- [直播平台欠付与独家义务](research/articles/stream-exit/report.md) · 平台应付合作费，主播仍承担连带清偿责任。多设一个送达渠道能解决什么？

三篇研究稿依据中国大陆公开司法材料中的约定，分别检验案例与合成对照。完整合同和产品实现仍需核实。[案例调查](research/disputes/README.md) · [既有研究复评](research/disputes/reassessment.md) · [选题方法](docs/research-method.md)

以下是从协议主动发现问题的另一条路径。

<a name="commercial-use"></a>

## 素材标着「可商用」，我能用剪映会员接这笔 10 万元的广告单吗？

假设你是一名独立创作者，客户愿意支付 **10 万元**，请你制作一条信息流广告，验收后付款。你用自己的剪映 VIP 在客户端里剪辑原创画面，只添加了一张标有「可商用」的付费贴纸。

验收前，你向客户出示了贴纸的商用许可。客户还有一个疑问。

> 贴纸可以用在广告里。那你能用个人会员权益，收钱替我们做广告吗？

**仅凭贴纸的用途标记，无法断定会员服务也允许用于营利。** 双方对授权范围理解不一，验收和付款就可能卡在这里。

```mermaid
flowchart TB
    ad(["同一笔广告制作订单"]) --> asset["素材协议 §3.2.2<br/>贴纸能用于广告吗？"]
    ad --> content["用户服务协议 §5.3（7）<br/>公司已书面许可吗？"]
    ad --> service["会员协议 §6.5（2）<br/>能用会员服务营利吗？"]
    classDef job fill:#103731,color:#faf9f3,stroke:#103731
    classDef grant fill:#dcece1,color:#103731,stroke:#49816d
    classDef check fill:#fcf1d9,color:#513810,stroke:#b38c45
    class ad job
    class asset grant
    class content,service check
```

[素材协议第 3.2.2 条](https://sf1-cdn-tos.douyinstatic.com/obj/ies-hotsoon-draft/vco/f72e9cd9-cc19-4db7-ba74-0794833ce854.html)将信息流广告列入有限许可。假定你是中国大陆成年个人会员，贴纸由公司持权，用途、渠道、期限等条件都满足。如果这项许可与会员协议第 10.1 条的商用限制同时适用，怎么办？

我们在模型里试了一种[改写方案](research/articles/commercial-assets/report.md#repair)，让第 10.1 条明确豁免已获许可的这次使用。**即使消除了这处冲突，仍有两个条件需要核对。** 假定[用户服务协议第 5.3（7）项](https://lv.ulikecam.com/clause/agreement/pro)覆盖这次内容使用，且制作广告构成利用付费权益营利，就要同时看公司的书面许可和[会员协议第 6.5（2）项](https://lf9-cdn-tos.draftstatic.com/obj/ies-hotsoon-draft/vco/f445affd-403f-4ddd-8f86-b7e29f5c6523.html)的商用例外。Lean 验证了以下四种组合。

| 公司书面许可使用该内容 | 单项服务允许此次商用 | 内容商用限制 | 因营利而取消相关权益的依据 |
| --- | --- | --- | --- |
| 有 | 允许 | 不适用 | 排除 |
| 有 | 不允许 | 不适用 | 仍在 |
| 无 | 允许 | 仍在 | 排除 |
| 无 | 不允许 | 仍在 | 仍在 |

**一份授权可以同时回答两个问题。** 例如，公司在使用前就写明，会员本人可以使用这张贴纸，并可利用该项会员权益为客户有偿制作这类广告。如果找不到当时的权益说明，缺少证据的那一项应记为「未知」。

*订单与金额均为虚构。研究只检验本次制作，不涵盖素材转授、客户另行使用或站外分发。表中仍有处置依据不代表平台已采取措施。条款解释待独立复核。*

<!-- research:begin -->
<details><summary>展开证明 · <code>Repair.Jianying.Audit.twoKeys</code></summary>

```lean
theorem twoKeys (u : Use) (c : Context) (hit : (book u).target = true)
    (scope : c.covered = .yes) (gain : c.profit = .yes) :
    settledUse u c ↔ c.permission = .yes ∧ c.serviceAllows = .yes := by
  have yes := hit
  simp [Book.target, collides] at yes
  have hr := yes.1.2
  simp [book, allKnown] at hr
  have gate := (qualifiesIff _).mpr ((binding u).1.mp yes.1.1)
  unfold settledUse amended
  rw [(safe u).keepGrant, yes.1.1, mainRule, profitRule, scope, gain, hr.1]
  simp only [applyEdit, gate, yes.1.2, beq_self_eq_true, Bool.and_self, ite_true]
  cases c.permission <;> cases c.serviceAllows <;> decide
```

[模型与证明](research/articles/commercial-assets/Priority.lean) · [条款依据](research/articles/commercial-assets/evidence.json)

</details>

[阅读剪映付费素材专项报告](https://lean-cn-law.com/lean4terms/zh-CN/studies/commercial-assets.html) →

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

![从版本与条款出发，分别形式化合理解释，搜索并重放反例，再由 Lean 检查证明。](assets/readme/workflow.zh-CN.svg)

同一条款有多种合理解释时，我们分别建模。Z3 找到的候选反例先由独立求值程序重放，再交给 Lean 检查。验证改写时，我们还要检查它是否意外改变了其他许可或限制。排除误报同样值得记录。

[研究方法](docs/research-method.md) · [资料索引](docs/sources.md) · [独立复核与更正](GOVERNANCE.md)

<a name="trace-a-claim"></a>

## 快速开始与复现

用 Python 3.12 在仓库根目录追踪剪映案例中的两项授权条件。查询只读公开记录，无需安装 Lean、取得协议全文或调用大模型。

```sh
python -B -X utf8 scripts/trace_reports.py --impact commercial-assets/consent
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
