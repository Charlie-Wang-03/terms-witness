## 从哪里开始审阅 / Start here

请用一句话写出要核对的问题，链接到原讨论、Issue 或已有任务卡，并指明最值得先看的条款、定理、段落或测试。有关联 PR 时说明审阅顺序。

State the review question, link the original discussion, issue or existing task card, and point to the first clause, theorem, paragraph or test to inspect. Note dependencies between PRs.

## 改了什么 / What changed?

注明基线提交、报告章节或受影响的模块，说明结论如何变化。

Give the base commit, affected section or module and the change in outcome.

如使用 Agent，请说明它提出了什么、你如何复验、仍有哪些不同解释。研究交接可附`scripts/trace_reports.py` 查询及输入摘要。勿附对话、完整原文或内部日志。

For agent-assisted work, identify the proposed change, human checks and open interpretations. Include the trace query and fingerprint where relevant. Leave out transcripts and private inputs.

## 依据与范围 / Evidence and limits

如涉及研究，注明官方来源、版本、条款位置、适用对象、例外和仍未知的事实。模型变更应包含前提可满足的例子、对照情形及证明范围。

For research changes, give a source, version, locator, scope, exceptions and unknowns. For models, include a feasible example, contrasting case and proof limits.

## 核对 / Checks

- [ ] 未加入协议全文、个人信息、私有材料或未经同意的署名。 No full captures, private data or unapproved credits.
- [ ] 区分草稿、证明、独立复核、法律评估与发布批准。 Keep draft, proof, review, legal and publication states separate.
- [ ] 确认有权贡献这些材料，已说明来源、许可、工具使用与相关利益。 I can contribute these materials and disclosed provenance, permissions, assistance and relevant interests.
- [ ] 已检查待提交文件和提交历史，说明涉及冻结实验、工作流或发布权限的改动。 I reviewed files and history and identified changes to frozen experiments, workflows or publishing permissions.

列出实际执行的检查、结果及未检查的部分。可注明需要哪类协助。 List checks performed, gaps and help needed.
