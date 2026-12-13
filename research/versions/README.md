# 协议换版后，旧结论还能用吗？

[中英文对照试算页](https://charlie-wang-03.github.io/terms-witness/zh-CN/versions.html) · [English](https://charlie-wang-03.github.io/terms-witness/versions.html) · [本次定位表](msa-2025-2026.json)

比较[微软 2025 年美国英文版 PDF](https://www.microsoft.com/content/dam/microsoft/mlsd/documents/servicesagreement/MSA_2025_en-us.pdf#page=24)与[服务协议网页](https://www.microsoft.com/en-us/servicesagreement)的 2026 年留存版。用[官方更新说明](https://www.microsoft.com/en-us/servicesagreement/updates)查找线索，在两版正文确认。按标示生效日把旧版比较区间定为 2025-09-30 至 2026-09-30 前。新版从后一个日期开始，结束日未知。未推断年中结转、具体用户的接受日期或法律效力。

- 第 14.m.ix 条的年度兑换限制对应 [M24](../../corpus)。关联 [Q32](../studies/interpretations.json) 和 [Rewards](../../Lean4Terms/Analysis) 的两种检验。旧版总额超限的例子在新版分档读法下有的保留，有的失效。正文与改写见[研究稿](../publications/README.md)。这里按旧文本重建场景，并无 2025 年的人审记录。
- 第 4.a.ii 条引用[账号活动政策](https://support.microsoft.com/en-us/accounts-billing/manage/microsoft-account-activity-policy)。Q13 同时依赖 M04、M05、P03、P07、P08。主协议的相应文字只差空白，政策只有一份留存件，无法证明旧政策相同。保留[已有的编辑判断](../publications/reviews.json)，独立人审仍待补充。
- 两处背景选段用于判断引言新增与第 14.j 条局部删除。所有位置均为提取文本的 Unicode 码点区间，含起点不含终点。PDF 页从 1 开始，保留换页符。仅空白不同的比较按连续空白折成一个空格再比对，不能据此确定出版版式或排除选段外的例外。

## 复验与继续跟踪

从仓库根目录运行。公开检查只验证元数据、引用与重审范围，带完整来源的命令另需本地材料。证明检查会记录 Lean 版本、输入、输出及公理依赖。

```sh
uv run --frozen --offline lean4terms versions check
uv run --frozen --offline python research/studies/check.py
uv run --frozen --offline lean4terms versions check --full-source
uv run --frozen --offline python research/studies/check.py --full-source
```

PDF 在本地 `.cache/versions/<raw_sha256>.pdf`，以 Poppler 25.02.0 的 `pdftotext -enc UTF-8 -eol unix` 提取为同名 .txt。主协议和政策网页留在 `.cache/sources/<版本标签>.html` 与同名 .txt。分别核对原件与提取件的字节数、SHA-256、选段位置和摘要。PDF 提取器升级可能造成不一致，须先检查差异。原文、私有路径和完整差异均不提交。

有下一份官方网页时，先独立核对产品、地区、语言、日期、来源和引用关系，私下留存新响应。用下面的命令分别检查主协议和活动政策。不会联网、写入登记表或覆盖旧版。

```sh
uv run --frozen --offline lean4terms versions scan M .cache/versions/candidate-msa.html
uv run --frozen --offline lean4terms versions scan P .cache/versions/candidate-policy.html
```

1. 在当前留存版上核实规则摘要，按规范化选段查找新版唯一位置。缺失或多处匹配都列入 `unresolved`。沿规则反查的 `inspect` 给出需要检查的问题、模型、命题与改写。找不到原句不直接判为删除。即使全部定位成功，也要通读变更说明和新增定义、优先条款与例外。
2. 人工核实变更后，保留旧清单和原有决定，另存新版本对照及其范围。新旧两个版本标签和区间均应可查。新增或移除的内容用前后文限定，不能从局部删除推断全文不再提及。当前公开页面展示这一对版本，加入其他版本要登记相应来源和页面，扫描不会自动发布。
3. 仅对受影响的判断回放旧例，记录保留、失效或证据不足的条件。新增解释单独建模。独立意见按[复核指南](https://charlie-wang-03.github.io/terms-witness/zh-CN/review-guide.html)登记，不能从旧版继承结论。先验来源，再跑证明、公开检查和双语页面，最后单独审查发布范围。
