<p><a href="https://github.com/lean-cn-law/lean-cn-law"><img src="https://raw.githubusercontent.com/lean-cn-law/lean-cn-law/main/site/assets/logo.svg" height="36" alt="LEAN-CHINA-LAW"></a></p>

# Lean4Terms · 企业协议与平台规则形式化研究

[**在线研究站**](https://lean-cn-law.com/lean4terms/zh-CN/) · [研究报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) · [研究进展](STATUS.md) · [参与共建](#参与共建) · [社区主项目](https://github.com/lean-cn-law/lean-cn-law) · [**English**](README_EN.md)

[![CI](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)
[![Pages](https://img.shields.io/website?url=https%3A%2F%2Flean-cn-law.com%2Flean4terms%2F&label=Pages&up_color=153c37)](https://lean-cn-law.com/lean4terms/zh-CN/)
[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-153c37)](lean-toolchain)
[![Python 3.12](https://img.shields.io/badge/Python-3.12-153c37)](pyproject.toml)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)
[![Apache-2.0](https://img.shields.io/badge/Code-Apache--2.0-4d605c)](LICENSE)
[![CC BY 4.0](https://img.shields.io/badge/Reports-CC_BY_4.0-4d605c)](reports/LICENSE.md)
[![GitHub Stars](https://img.shields.io/github/stars/lean-cn-law/lean4terms?label=Stars&color=b38c45)](https://github.com/lean-cn-law/lean4terms)

**多份协议同时适用，一份协议承诺的权利还成立吗？** Lean4Terms 是 LEAN-CHINA-LAW 开源社区研究企业协议与平台规则的项目。我们选取中国大陆和美国的用户协议、软件许可、隐私政策及关联规则，用 Lean 4 和 Z3 检验适用条件与例外，寻找反例，再验证改写能否保留原有保障。

![两张回执的余额和欠费都相同，虚线下方的待出账用量却不同。](assets/readme/hero.svg)

<a name="can-two-zeroes-prove-that-every-charge-has-been-billed"></a>

## 余额和欠费都是零，能证明账单已经出齐吗？

在火山引擎的后付费模型中，用户停用服务，付清了第一张账单。停用前的用量，会不会还有一部分要等到下期才出账？

| 扣款完成后 | A | B |
| --- | ---: | ---: |
| 现金余额 | 0 元 | 0 元 |
| 欠费金额 | 0 元 | 0 元 |
| **已计量但未出账** | **0 次** | **1 次** |

假设回执只显示前两行。两张回执看起来完全一样，只有 A 的用量已经全部入账。

**只凭这两个数字判断账单是否出齐，无论怎样设计算法，总会有判错的情形。** Lean 对模型中的所有用量证明了这一点。新增字段无须显示确切用量，只要能把零与每一种非零待出账用量区分开来，就能解决这个问题。

这里假设服务允许延迟出账，两种情形均为模型构造。报告仍为研究稿，条款解释有待独立人审。

<!-- research:begin -->
<details><summary>展开证明 · <code>CutoffReceipt.noDecision</code></summary>

```lean
theorem noDecision (f : Nat → Nat → Bool) :
    ¬ ∀ n, (run postEntry {cash := 1} (path n)).map
      (fun b ↦ f b.cash b.invoiced) = some (decide (n = 0)) := by
  intro all
  have a := all 0
  have b := all 1
  rw [reachable] at a b
  cases f 0 0 <;> simp_all [paid]
```

[模型与证明](research/articles/account-cutoff/Receipt.lean) · [条款依据](research/articles/account-cutoff/evidence.json)

</details>

[阅读火山引擎专项报告](https://lean-cn-law.com/lean4terms/zh-CN/studies/account-cutoff.html) →

<a name="selected-research"></a>

## 研究概览与代表作

| 研究记录 | 数量 |
| --- | ---: |
| [主目录协议版本](research/studies/catalog.json) | **92** |
| [独立协议模型](research/inventory/agreements.json) | **18** |
| [组合研究登记规则](research/studies/README.md) | **522** |
| [报告引用定理](research/reports/README.md) | **186** |
| [现行研究报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html) | **9** |
| [报告论点](research/reports/) | **44** |

收录版本不代表已建模全文。多篇报告引用同一定理只计一次，证据索引不计入报告数。

- **企业综合报告** · [字节跳动产品协议体系研究——九款产品的授权范围、责任分配与救济条件](https://lean-cn-law.com/lean4terms/zh-CN/studies/bytedance.html)
- **企业专项报告** · [百度网盘会员服务与自动续费协议研究——退款规则的适用顺位与退订效力](https://lean-cn-law.com/lean4terms/zh-CN/studies/baidu-netdisk.html)
- **跨企业专题报告** · [平台通知与用户回应机会——微软、淘宝和抖音协议的比较研究](https://lean-cn-law.com/lean4terms/zh-CN/studies/notice-opportunity.html)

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
先查已有报告、讨论、Issue 和 PR，选一个未解决的具体问题。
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

用 Python 3.12 在仓库根目录追踪上面的回执问题。查询只读公开记录，无需安装 Lean、取得协议全文或调用大模型。

```sh
python scripts/trace_reports.py --impact account-cutoff/balance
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
