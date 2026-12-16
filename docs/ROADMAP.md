# Lean4Terms 公开研究方向 · Research directions

## 优先调查的损失与救济

先读[案例调查与取舍](../research/disputes/README.md)及[现有研究复评](../research/disputes/reassessment.md)。下列顺序兼顾已发生后果、可取得证据和证明能改变的决定。相似案件用于提出问题，每家产品另查版本。

1. **百度网盘与剪映自动续费。** [最高法视频平台案例一](https://www.court.gov.cn/zixun/xiangqing/494701.html)中，提前提示仍有显著性争议。把既有退订、价格通知与支付指令模型接在同一笔合成续费上，算出能看到最终价格又来得及阻止扣款的最晚时刻。先补各自渠道的提示页、受理回执与扣款指令形成规则。未知时不指认涉案平台。
2. **火山引擎后付费注销。** [健康管理预付案四](https://www.court.gov.cn/zixun/xiangqing/459331.html)提示账目不全会妨碍确认可退金额。云服务的结算方向相反，先取得计量回执和申诉时限，沿用已有延迟证明，检验有新账单时恢复身份、付款和异议能否同时可达。不能把预付赔付口径搬到云账单。
3. **爱奇艺黄金会员历史排期。** [入库案例](https://www.thepaper.cn/newsDetail_forward_29596211)记载旧会员权益争议。区分原定时间与相对领先，比较保留旧层、分批过渡及另行同意。先补购前承诺和逐集日历，确认哪些用户承担等待成本。
4. **航空附属权益。** 从[三家航司规则和司法对照](../research/disputes/lounge.md)分别核对非自愿变更、已用标志及退费对象。检验不会因改签恢复已消费权益，同时不误扣航司原因产生的补偿。缺券账本、异常航班处理和新旧票关联证据时限于规则分析。

[English](#choose-a-task) · [现有报告](../research/reports/README.md) · [已核实的研究状态](../STATUS.md) · [如何认领](../CONTRIBUTING.md#claim)

## 现在可以参与什么

[待认领](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22status%3A%20available%22) · [研究中](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22status%3A%20in%20progress%22) · [待审阅](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22status%3A%20in%20review%22) · [专题 PR](https://github.com/lean-cn-law/lean4terms/pulls)

第一次参与可以挑一个[新手问题](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22good%20first%20issue%22)。先看原帖和最新回复，再决定核对哪一步。下面的例子均可从公开材料出发，沿用原帖即可。

| 如果你熟悉 | 试着回答 | 一份有用的回复 |
| --- | --- | --- |
| 条款解释 | [Apple 家庭共享 #3](https://github.com/lean-cn-law/lean4terms/issues/3)中，谁付款和谁有访问资格能否分开判断？ | 指出条款位置，用一个虚构情形只改变访问资格，说明结论是否变化。 |
| 产品流程 | [微信旧版无法扫码 #5](https://github.com/lean-cn-law/lean4terms/issues/5)时，官方说明覆盖了哪些替代路径？ | 附官方页面、适用版本和观察日期，标出尚缺依据的步骤。 |
| 形式化建模 | [微软账号 #7](https://github.com/lean-cn-law/lean4terms/issues/7)保持开放时，能否推得它仍然活跃？ | 写出两个谓词，给出满足前提的例子，再尝试找出结论不成立的输入。 |

## 从一个问题扩展到专题

| 研究方向 | 可以检验的问题 | 可交付的成果 |
| --- | --- | --- |
| [企业与产品](new-company.md) | 哪一版协议适用于这个地区和用户？ | 一份官方来源定位，注明主体、版本日期、适用边界和未知项。 |
| [多份协议共同适用](../research/studies/README.md) | 同一行为是否同时满足两份协议的前提？优先关系依据何在？ | 一个共同适用的例子和一个例外，分别标明规则来源。 |
| [版本与权利变化](../research/versions/README.md) | 旧结论在新版本下还成立吗？ | 新旧条号、变化条件和受影响的论点，区分观察日与生效日。 |
| [解释分歧与误报](research-method.md) | 改用另一种合理读法，反例是否消失？ | 并列两种读法的依据和推导，说明被排除的解释及剩余疑点。 |
| [重放与修订](../research/repair/README.md) | 修改条款后，原反例和原有保护分别怎样变化？ | 可重放的输入、对照结果和证明覆盖范围。 |
| [独立复核与写作](report-writing.md) | 公开结论、英文摘要和模型是否保留了同一项例外？ | 一条定位到版本和段落的意见。独立复核另按[登记要求](../CONTRIBUTING.md#recording-an-independent-opinion)处理。 |

新选题和建模方法可在 [Discussions](https://github.com/lean-cn-law/lean4terms/discussions) 讨论。涉及成文法衔接时，先说明辖区、法条版本和需要专业判断的问题。模型推导只覆盖写明的前提，不能据此判定企业违法。已有可复现问题请先[查重](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue)，再选[对应表单](https://github.com/lean-cn-law/lean4terms/issues/new/choose)。

## Choose a task

Start from a documented loss or a protection whose failure would be hard to reverse. Trace the applicable terms, consider contrary outcomes and state what formal verification would add. See the [case survey](../research/disputes/README.md).

Browse [open requests](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22help%20wanted%22). For example, check the difference between payment and access in [#3](https://github.com/lean-cn-law/lean4terms/issues/3), look for a documented fallback in [#5](https://github.com/lean-cn-law/lean4terms/issues/5), or test whether an open account implies activity in [#7](https://github.com/lean-cn-law/lean4terms/issues/7).

Read the latest replies and [coordinate in the thread](../CONTRIBUTING.md#claim). Cite a public edition and clause, vary one condition and explain the effect. A reply is enough for a correction. For changes to the repository, [submit one draft PR per topic](../CONTRIBUTING.md#topic-pr). Keep private material out of public threads. Task progress is separate from independent review, legal assessment and publication approval.
