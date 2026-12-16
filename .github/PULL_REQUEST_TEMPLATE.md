## 从哪里开始审阅 / Start here

<!-- 一份草稿 PR 聚焦一个可复核的问题。用中文或英文填写，删除不适用的部分。 One topic per draft PR. Use either language and remove irrelevant prompts. -->

- 专题与原帖 / Topic and discussion or Issue (Refs #…)
- 从哪一条款、定理、段落或测试开始 / First clause, theorem, passage or test to inspect
- 依赖的 PR、审阅顺序与本次未覆盖的工作 / Dependencies, review order and remaining work

## 改了什么 / What changed?

- 基线提交、报告章节或模块 / Base commit and affected section or module
- 修改前后的判断或行为 / Outcome or behavior before and after

如使用 Agent，请说明它提出了什么、你如何复验、仍有哪些不同解释。研究交接可附`scripts/trace_reports.py` 查询及输入摘要。勿附对话、完整原文或内部日志。

For agent-assisted work, identify the proposed change, human checks and open interpretations. Include the trace query and fingerprint where relevant. Leave out transcripts and private inputs.

## 依据与范围 / Evidence and limits

研究要解决谁的什么损失？区分已发生与可能后果，给出最强反证、形式化增量和修订代价。案件说明案时版本、裁判范围及执行证据。
Whose loss is at stake? Distinguish observed and possible outcomes, counterevidence, what the proof adds and the cost of a fix. Identify the historical terms and limits of any court record.

如涉及研究，注明官方来源、版本、条款位置、适用对象、例外和仍未知的事实。模型变更应包含前提可满足的例子、对照情形及证明范围。

For research changes, give a source, version, locator, scope, exceptions and unknowns. For models, include a feasible example, contrasting case and proof limits.

## 核对 / Checks

- [ ] 未加入协议全文、个人信息、私有材料或未经同意的署名。 No full captures, private data or unapproved credits.
- [ ] 区分草稿、证明、独立复核、法律评估与发布批准。 Keep draft, proof, review, legal and publication states separate.
- [ ] 确认有权贡献这些材料，已说明来源、许可、工具使用与相关利益。 I can contribute these materials and disclosed provenance, permissions, assistance and relevant interests.
- [ ] 已检查待提交文件和提交历史，说明涉及冻结实验、工作流或发布权限的改动。 I reviewed files and history and identified changes to frozen experiments, workflows or publishing permissions.

- 实际执行的命令或人工检查、结果 / Commands or manual checks and results
- 未验证部分与希望谁来核对什么 / Gaps and requested expertise
- 合入后仍需在原帖跟进的问题 / Questions to keep open after merge
