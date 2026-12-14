# 转让限制都已解除，取消权益的依据还在吗？

**剪映与火山引擎的六份独立协议 · 研究草稿**

最值得复核的线索来自剪映会员协议。一个已付款的用户转让同一项会员权益，假定公司书面同意，也承认这次转让属于合同例外。两处转让限制都退场了，另一处将转移权益列为不当使用的规则却仍可能适用。**书面同意能否一路传递到处置条款？** 这个问题来自两条从未进入旧选段的规则。结论限于下述解释，仍待独立复核。

## 一份书面同意能走多远

搜索程序按主体、对象角色、动作与实施方式匹配，把[第 5.4 条](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/Membership/Effective20260909Hf0025edc/Payment.lean)与[第 6.2 条](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/Membership/Effective20260909Hf0025edc/Use.lean)放进同一张表。查询 1090 在 32 种布尔赋值中指出五个可能单独改变结果的事实。固定已付款、无法定例外、没有重大瑕疵等公司违约后，剩下两个关键条件。

| 公司书面同意 | 第 5.4 条合同例外成立 | 仍触发的转让限制 |
|---|---|---|
| 否 | 否 | 两条 |
| 否 | 是 | 第 6.2 条 |
| 是 | 否 | 第 5.4 条 |
| 是 | 是 | 两条均未触发 |

继续核对第 6.5 条第 2 项。若同一次转让也算转移已购权益，按营利例外仅修饰营利行为的读法，第四行仍可触发取消权益的权力。模型没有推定平台实际执行，也没有从限制消失推出明示许可。若同意书本身修改了处置条款，或本次对象只有服务、没有转让权益，则须另行判断。

[后续证明](../../Lean4Terms/Analysis/ByteDance/JianyingMembership.lean)中的 `transferBoundary`、`residualPower` 和 `preserveOtherGrounds` 分别验证上表、剩余处置依据和一个假设性修改。只在这两项限制至少一项仍适用时保留此项转让处置依据，四种组合中只消去最后一行。另有独立违规事由时，处置依据仍在。这个修改来自研究者，未写入原协议。

## 机器还提出了哪些问题

下列编号都指六份新协议的独立运行。每项分开说明搜索返回的内容以及后来加入的假设。

### 退款例外是否能排除三条不同路径

查询 1123 将第 6.5 条、第 8.3.2 条和续费附录第 7 项后的未编号段落（`@17790`）归入同一结果。旧选段触及后两处，漏掉了第一处。已知付费服务终止且没有违规，若有第 8.3.2 条的特别约定，只要实际扣款仍依据退订前的指令，附录中的不退费依据仍成立。仅有“已退订”这项记录无法决定结果。

后续的 `exceptionBoundary` 穷举了特别约定与旧指令两项事实。`noAutomaticRefund` 证明，即使第 5.4 条不再限制要求退款，缺少指令依据仍会留下未知。适用强制法、实际退款条件和渠道账单均未核实。另见[原有扣款顺序研究](../semantics/README.md)。

### 素材商用、作品发布与下游许可

查询 585 在剪映主协议第 11.3 条找到仅上传未发布的分界。按包含上传的读法，多层再许可已触发，第 11.2 条以发布为前提的权源承诺尚未触发。按只看发布的读法，两者均未触发。查询 3064 至 3066 又给出上游权源未知、有独立授权、授权此前撤销三种不同结果。这类解释差异在旧样本也出现过。

[剪映主协议证明](../../Lean4Terms/Analysis/ByteDance/JianyingAgreement.lean)把 AI 输入、普通发布与作品内含素材分开。人工再接入[素材许可](../../Lean4Terms/Analysis/ByteDance/JianyingAssetLicense.lean)第 3.5 条和第 5 条第 1 项。即使一个组件带有商用标记，混入个人用途素材后仍受作品层限制。发布者向平台授予的权利，不能单靠该声明补足上游权源。若只使用完整作品、没有向下游转移素材权利，则不能据此成立同一对象上的冲突。

### 账号静默时还有有效的服务吗

查询 2069 跨合同命中火山引擎产品和服务协议第 5.1 条与账号注销协议第二章（`@2322`）。“约定范围内”和“静默期”都为真时，许可与禁止同时可见。前一位置没有旧选段。搜索没有证明用户真的能到达这一步。

再读注销前提（`@1571`）。若使用资格要求服务项目仍有效，进入静默期前按通常程序结束了全部项目，且没有新订单，交集不可达。若双方另行协商允许保留项目，且使用范围仍有效，才留下待查分支。协商的实际内容、静默期起点、签约主体以及注销协议第 4.3 条对应的先前文件都需证据。两份文件的页面日期不能决定优先关系。

### 清偿欠款与清空余额能否同时完成

查询 2780 找到了两项同时触发的义务。原引擎能排列动作顺序，无法计算一笔账会剩下多少钱。后续在[跨协议证明](../../Lean4Terms/Analysis/ByteDance/ServiceBoundaries.lean)接入产品和服务协议第 3.4(2)、3.8 条。限定同一账户、单笔已出账用量、无信控、无其他资金进出，若只靠这笔扣款同时消除不足和结余，则扣前余额必须恰好等于账单。账单为 5 个单位时，4、5、6 依次留下欠款、恰好结清、剩余余额。即使恰好结清，还要核对欠票、未出账用量、代金券与其他注销条件。这里没有对提现或退款通道作可用性假设。

### 数据保留需要分清副本与时间

- 查询 995 对比会员到期和普通账号云盘包降级。固定降级后超过容量、没有空余空间。第 4.2.2(4) 项可以同时支持禁止自动清理超额文件与无法继续上传。再加上付费服务中止或终止，第 8.3.3 条未承诺一定保留数据。三者可以并存。
- 查询 2930 把注销前迁移备份和删除密钥配对。按[注销协议证明](../../Lean4Terms/Analysis/ByteDance/VolcengineAccountCancellation.lean)选用的读法，放弃数据权利且无另行协商，仍需删除密钥和处理余额。放弃的范围需要人审。
- [此前的火山引擎专题](../studies/volcengine/README.md)已研究保留与静默期。这里另算两种行为认定。以服务终止为第 0 日，默认同一完整副本至少保留到第 15 日，静默期为左闭右开区间 [s, e)。只要求窗口内有一个不早于第 15 日的删除日时，条件为 `max(s, 15) < e`。若还要求同一次删除就是期满首日清除，则须 `s ≤ 15 < e`。例如 [20, 21) 只通过前者。前者仅检查时段可容纳性，未验证单独的期满清除义务。专门期限、法定留存、不同副本及实际时钟都可能改变结论。日期算术由研究者加入。

## 三组重叠如何处理

查询 2062 和 2064 同时假定遵守规则与明确不同意素材协议。开头的创作许可被读作须遵守素材规则，第 2.2 条另依平台规则。若遵守其中任一规则必然排除对素材协议的异议，`linkedAssent` 证明两组重叠都消失。该一致性条件需要证据，原始结果仍可重放。

查询 2067 将会员协议第 1.3 条与第 6.3 条配对。购买后处于有效期和不同意协议可在独立事实模型里同时为真。要继续判断，需区分开通时接受、后续反对变更和当前版本。自动提出的缩小禁止范围方案未解决这个时间问题。三组均未认定为已确认漏洞。

## 版本与覆盖

日期为该份材料记录的更新日或生效日。编号可供命令行定位。每一行都能单独导入，完整正文与响应保留在本地。

| 编号与来源 | 版本 | Lean 入口 | 正文单元 | 有规则 | 展开记录 | 专项触达 |
|---|---|---|---:|---:|---:|---:|
| [U · 剪映用户协议](https://lv.ulikecam.com/clause/agreement/pro) | 更新 2025-08-29 | [模型](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/UserAgreement/Updated20250829H5fe246ae/Agreement.lean) | 154 | 144 | 701 | 53 |
| [H · 剪映素材许可](https://sf1-cdn-tos.douyinstatic.com/obj/ies-hotsoon-draft/vco/f72e9cd9-cc19-4db7-ba74-0794833ce854.html) | 更新 2025-08-21 | [模型](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/AssetLicense/Updated20250821Hf33f7ffa/Agreement.lean) | 107 | 89 | 229 | 6 |
| [F · 剪映会员及云盘包](https://lf9-cdn-tos.draftstatic.com/obj/ies-hotsoon-draft/vco/f445affd-403f-4ddd-8f86-b7e29f5c6523.html) | 生效 2026-09-09 | [模型](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/Membership/Effective20260909Hf0025edc/Agreement.lean) | 176 | 146 | 386 | 12 |
| [VT · 火山引擎服务条款](https://docs.volcengine.com/docs/legal-agreements/volcano-engine-termsof-service?lang=zh) | 生效 2026-12-03 | [模型](../../Lean4Terms/Corporations/ByteDance/Volcengine/CN/Terms/Effective20261203Ha1335441/Agreement.lean) | 136 | 124 | 340 | 77 |
| [VP · 火山引擎产品和服务](https://docs.volcengine.com/docs/legal-agreements/products-and-services-agreement?lang=zh) | 生效 2026-12-03 | [模型](../../Lean4Terms/Corporations/ByteDance/Volcengine/CN/ProductsAndServices/Effective20261203He3912308/Agreement.lean) | 117 | 111 | 323 | 32 |
| [VE · 火山引擎账号注销](https://docs.volcengine.com/docs/legal-agreements/volcano-engine-account-cancellation-agreement?lang=zh) | 更新 2022-11-15 | [模型](../../Lean4Terms/Corporations/ByteDance/Volcengine/CN/AccountCancellation/Updated20221115Hf6167630/Agreement.lean) | 41 | 37 | 79 | 9 |
| 合计 | | | 731 | 651 | 2,058 | 189 |

80 个单元按题名、定义、引导、表格分类或历史索引等保留说明。展开记录包括可能性、建议、规范效果、行为方式和多种解释。每条均有可检查的抽象触发见证，[专项触达](mainland-agreements.md#组合证明怎样计数)只计[独立性质](agreements.json)及[组合性质](combinations.json)实际引用的正文。没有逐项证实原文的所有法律含义，定义中的限定、开放列举和当前未绑定的页面规则仍需核读。

## 怎样检验发现能力

1. 锁定[原有八个引擎文件及旧结果](discovery-baseline.json)，原样重放豆包与抖音。人工编码六份协议的动作、角色、条件、例外与解释。旧选段、问题文字和后续定理均不作为查询目标输入。共用词汇、事件及授权标签来自既有引擎，结果会受到人工命名和粒度影响。
2. 只搜索[六份新版本](discovery-transfer.json)。1,983 条记录进入个人用户投影，另有 75 条按主体或适用范围保留。3,067 个查询含 460 个单槽压力对照。2,322 张条件表中 2,317 张完成枚举，另 5 组超过十个事实的上限，涉及素材不当使用、付费违规、官网注销与冻结、产品暂停。1,118 项 Lean 证书含批量条件验证与有限实例。
3. 证明后再按旧选段筛选。取至少两个正文位置、有敏感条件的同类比较，或存在交集的正反规则及跨合同对照，共 81 项。其中 45 项的所有位置都未被旧选段覆盖，20 项部分覆盖，16 项全部覆盖。相同条款可能贡献多个动作。新位置不能证明研究者从未考虑过该问题，数量也不能当作独立漏洞数。
4. 原版对六份单跑曾报 `Unverified gate`。条件表 1199 超界，原批次在下一批才输出，1180–1198 的证明实际位于 `GuardBatch60`。新增[独立核对程序](../../src/lean4terms/benchmark.py)按生成的验证项逐一核对，缺失和重复均失败，另记 19 个归属变化。前后搜索输入、Lean 源文件逐字节一致。原版保留，未扩大事实上限。无参数运行还会联合八份协议，编号另算。

```sh
uv run --offline --frozen lean4terms agreement Jianying/Membership --clause 6.5
uv run --offline --frozen lean4terms agreement F --clause 附录6
uv run --offline --frozen lean4terms agreement Volcengine/ProductsAndServices --clause 12.7
uv run --offline --frozen lean4terms discover --cohort baseline
uv run --offline --frozen lean4terms discover --cohort transfer
uv run --offline --frozen lean4terms discover
```

单独运行的目录见命令输出。查 `leads.json` 定位跨段候选，按 `query` 从 `results.json` 的 `tasks` 取零基查询，再沿 `table`、`ids` 追到 `source.refs`。用同一命令追加 `--replay 路径/results.json` 复算。证书核验规则之间的推导，未核实真实订单、渠道状态、协议采纳过程或法律效力。
