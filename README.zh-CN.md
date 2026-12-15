[English](README.md) · [研究站](https://charlie-wang-03.github.io/lean4terms/zh-CN/) · [研究方法](https://charlie-wang-03.github.io/lean4terms/zh-CN/method.html) · [参与贡献](#参与贡献)

# ![Lean4Terms · 企业协议与平台规则形式化研究。两张数字相同的回执，背后可能有不同的待出账用量。](assets/readme/hero.svg)

[![主分支核验](https://github.com/Charlie-Wang-03/lean4terms/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Charlie-Wang-03/lean4terms/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean-4-153c37)](lean-toolchain)
[![Z3](https://img.shields.io/badge/SMT-Z3-4d605c)](pyproject.toml)

**多份协议同时适用，一份协议承诺的权利还成立吗？** Lean4Terms 选取中国大陆和美国的企业协议与平台规则，将适用条件、权利和例外写进 Lean 4，寻找能推翻原判断的反例，再检验修订能否保留原有保障。

## 余额和欠费都是零，能证明账单已经出齐吗？

在火山引擎的后付费模型中，用户停用服务，付清了第一张账单。停用前的用量，会不会还有一部分要等到下期才出账？

| 扣款完成后 | A | B |
| --- | ---: | ---: |
| 现金余额 | 0 元 | 0 元 |
| 欠费金额 | 0 元 | 0 元 |
| **已计量但未出账** | **0 次** | **1 次** |

假设回执只显示前两行。两张回执看起来完全一样，只有 A 的用量已经全部入账。

**只凭这两个数字判断账单是否出齐，无论怎样设计算法，总会有判错的情形。** Lean 对模型中的所有用量证明了这一点。进一步的证明表明，新增字段无须显示确切用量。它能否解决问题，只取决于它能否把零与每一种非零待出账用量区分开来。

这里假设服务允许延迟出账，两种情形均为模型构造。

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

[阅读火山引擎专项报告](https://charlie-wang-03.github.io/lean4terms/zh-CN/studies/account-cutoff.html) →

## 研究概览与代表作

| 版本 | 模型 | 定理 | 报告 |
| :---: | :---: | :---: | :---: |
| **92** | **18** | **186** | **9** |

版本和独立协议模型按全库统计，定理按报告引用去重。即使已有独立模型，也可能只有部分条款进入证明。

- **企业综合报告** · [字节跳动产品协议体系研究——九款产品的授权范围、责任分配与救济条件](https://charlie-wang-03.github.io/lean4terms/zh-CN/studies/bytedance.html)
- **企业专项报告** · [百度网盘会员服务与自动续费协议研究——退款规则的适用顺位与退订效力](https://charlie-wang-03.github.io/lean4terms/zh-CN/studies/baidu-netdisk.html)
- **跨企业专题报告** · [平台通知与用户回应机会——微软、淘宝和抖音协议的比较研究](https://charlie-wang-03.github.io/lean4terms/zh-CN/studies/notice-opportunity.html)

[查看全部报告](https://charlie-wang-03.github.io/lean4terms/zh-CN/discoveries.html) · 按企业与专题检索
<!-- research:end -->

## 如何从条款得到证明

![从版本与条款出发，分别形式化合理解释，搜索并重放反例，再由 Lean 检查证明。](assets/readme/workflow.zh-CN.svg)

对同一条文的不同合理解释，我们分别建模。Z3 搜出的候选反例先由独立求值程序重放，再由 Lean 检查形式化论证。验证改稿时，我们用原来的输入重新检验，既看反例是否消失，也看其他许可和限制是否改变。

## 追溯一项判断

在仓库根目录用 [Python 3.12](pyproject.toml) 运行下列命令。查询只读取公开记录，无需协议全文或大模型服务。

```sh
python scripts/trace_reports.py --impact account-cutoff/balance
```

结果会列出论点标识 `account-cutoff/balance`、报告路径和输入指纹。加上 `--json` 可查看引用的定理和条款位置。要进一步验证证明，请按[复现指南](docs/README.md#reproduce-the-public-check)运行核验。

## Agent 辅助研究

两个 Agent 可以在同一份代码和条款上分工。一个提出形式化规则，另一个寻找能改变结论的例外。接手的维护者无需原始对话，就能核对输入指纹、重放候选反例并检查证明。

[复算协作研究结果](docs/agent-research.md) · [查看研究状态](STATUS.md)

报告仍为研究草稿，条款解释有待独立人审。仅凭模型中的证明，无法认定企业的实际行为或法律责任。

## 参与贡献

| 参与者 | 可以从哪里开始 |
| --- | --- |
| 开发者与研究者 | [提出模型或证明](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=model.yml)，附一个前提成立的输入和一组对照。 |
| 企业相关岗位 | [核实协议版本或执行条件](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=update.yml)，注明公开来源与条款位置。 |
| 法律及行业从业者 | [提出另一种解释](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=review.yml)，说明它会改变哪项结论。无需编写 Lean。 |

提交前请阅读[贡献指南](CONTRIBUTING.md)，使用虚构情形，说明 Agent 参与范围。请勿公开敏感信息。项目安全问题请走[私密报告渠道](SECURITY.md)。

---

发起人兼主要维护者 · [Yichuan Wang](https://github.com/Charlie-Wang-03) · [项目治理](GOVERNANCE.md) · [引用本项目](CITATION.cff)

[代码与模型 · Apache-2.0](LICENSE) · [原创报告 · CC BY 4.0](reports/LICENSE.md) · [第三方权利](THIRD_PARTY_NOTICES.md)
