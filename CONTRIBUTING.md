# 参与 Lean4Terms · Contributing

欢迎用中文或英文提交研究。请先[查找原讨论](https://github.com/Charlie-Wang-03/lean4terms/issues)。已有讨论请在原帖补充。新研究可从下表进入，尚无明确命题的建议可在 [Discussions](https://github.com/Charlie-Wang-03/lean4terms/discussions) 交流。

| 参与者 | 可以提供什么 | 入口 |
| --- | --- | --- |
| GitHub 开源贡献者 | 模型、反例、证明或工具改进。说明前提、可行见证、对照和预期变化。也可直接提交草稿 PR | [模型与证明 · Models](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=model.yml) |
| 企业相关岗位 | 公开协议、版本差异及执行条件。区分个人意见与授权说明，指出适用产品、主体、地区和日期 | [协议与版本 · Sources](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=update.yml) |
| 法律及其他行业从业者 | 指出遗漏的例外、不同解释或误报，说明会改变哪个结论。无需编写 Lean | [解释与复核 · Review](https://github.com/Charlie-Wang-03/lean4terms/issues/new?template=review.yml) |

Use the original thread or the form that fits your evidence. Developers can propose models and proofs. Company practitioners can clarify an edition or public procedure. Domain reviewers can challenge an interpretation in plain language. Give the public source, version, clause and affected conclusion. Disclose your role, interests and tool use.

自行开展研究可从[新增企业](docs/new-company.md)、[独立建模](docs/formalization.md)或[报告写作与验收](docs/report-writing.md)进入。已有证据的贡献先核对[影响范围](docs/agent-research.md)。

## 公开边界 · Before sharing

Issue 和草稿 PR 均公开。请只提交有权贡献的原创材料、官方链接和必要定位，用虚构事实检验命题。禁止上传协议全文、截图、个人记录、企业内部资料、密钥或保密材料。项目安全问题请[私密报告](SECURITY.md)。请勿骚扰他人、披露个人信息或冒充复核人。网站额外署名须在原帖明确同意并给出展示名，可申请更正或撤回。

Issues and draft PRs are public. Share original work, public links and synthetic examples only. Exclude full agreements, screenshots, personal data, credentials and confidential material. Report security issues [privately](SECURITY.md). Website credit is opt-in and can be withdrawn. Confirm you can contribute under [Apache-2.0](LICENSE) for code and models or [CC BY 4.0](reports/LICENSE.md) for original reports. See [third-party rights](THIRD_PARTY_NOTICES.md).

## 提交与复验 · Changes and verification

先读[研究方法](docs/research-method.md)，再按[资料索引](docs/sources.md)修改权威记录。请从 Fork 的工作分支提交草稿 PR。写明基线提交、实际修改、影响范围与未验证部分。多人或 Agent 协作可按[协作指南](docs/agent-research.md)复算输入摘要，注明负责文件、工具建议及人工复查结果。维护者按[治理说明](GOVERNANCE.md)记录采纳、排除或保留分歧的理由。

1. Read [README.md](README.md), [STATUS.md](STATUS.md), and [AGENTS.md](AGENTS.md). Confirm your working tree before editing.
2. Start from a version in [the research catalog](research/studies/README.md). Edit the corresponding evidence and handwritten Lean modules. Regenerate derived records and artifacts with the project scripts; do not hand-edit generated Lean declarations, SMT results, or report indexes.
   The historical `build_registry.py`, `seed_ir.py`, and `seed_observations.py` scripts can replace reviewed records and require `--replace-reviewed-data`; they are not routine regeneration commands.
3. Record the source URL, observation time, applicable product and jurisdiction, exact excerpt locator, assumptions, exceptions, and any unknown facts. Keep raw responses in the ignored `.cache/sources/` directory.
4. For a model change, include a satisfiable domain example and relevant boundary or negative case. Treat Z3 SAT as a candidate until Python replay and Lean checking pass. Check actual Lean axiom dependencies.
5. Run `uv sync --frozen`, then `python scripts/clean_gate.py --require-no-private-cache` in a clean checkout. The normal local entry point is `python scripts/clean_gate.py` when a private source cache is present. Share the relative run log path and any failing step.

Proof validity, source interpretation, legal assessment, and permission to publish a company finding are separate review decisions. Draft observations must retain their scope and limitations. Contributors should not submit full third-party agreement responses or unpublished handoff material to Git.

### 在推送前检查 · Before pushing

在自己的工作分支运行以下命令，人工审查改动、待上传的每个提交及忽略文件。未提交的文件不会被暂存区检查覆盖。不要在装有私密原文、个人密钥或发布凭据的工作区执行外部 PR 的代码。

```sh
git status --short
git diff --cached --check
python scripts/check_contribution.py
```

本地默认只检查暂存区。CI 以合并预览的基线版本运行筛查，检查与目标提交的净差异。二者都不能撤回已经上传的材料或替代历史审计。遇到疑似密钥、附件、私有目录、链接、非 UTF-8 或超过 1 MiB 的单文件，请先移出提交或拆分原创文本，再核实来源。不允许通过编码或改后缀逃避检查。依据不足可先发脱敏讨论。误报请说明文件类型和用途，勿粘贴敏感内容。

The staged-file screen is a convenience. Review every outgoing commit yourself. A PR check runs after publication and cannot rule out secrets, privacy or copyright issues. Maintainers should review untrusted changes in an isolated checkout without sensitive data or credentials. See [review and repository controls](docs/maintenance.md).

## Recording an independent opinion

复核人须未参与原分析。说明复核日期、公开版本、定位、相反解释、利益关系、工具使用及允许公开转述的范围。项目自查、Agent 输出和自动验收均不能代替独立人审。维护者按[登记说明](docs/maintenance.md)核实身份关系和同意范围。新报告请注明实际章节和提交。以下字段只用于早期读本的复核记录。

Append dated decisions in `research/publications/reviews.json`. Use `editorial` for project checks. Only use `independent` after human verification. Record bilingual `opinion` and `interests` summaries and a `review` object with the original GitHub issue comment `permalink`, the reviewed `inputs` digest, and explicit attestations `human`, `not_author`, `interests_checked`, `source_checked`, `public_consent`. A link alone cannot establish independence. Keep the public summary free of personal details. Record the specific version IDs and the earlier file with its GitHub line range. Check the exact revision the reviewer examined before computing its digest.

```sh
uv run python -c "from lean4terms.reviews import fingerprint, versions; print(versions('Q13'), fingerprint('Q13'))"
uv run python research/studies/check.py
```

Use `investigate` for ongoing work and `dispute` to preserve unresolved disagreements. Only independent `revise` or `retain` decisions matching the current evidence count as completed. Changes to the versions or reviewed inputs prompt a recheck. Never refresh a digest to make an earlier review appear current. Editorial decisions remain pending for human review. Neither a closed thread nor a study decision approves a company claim or a legal conclusion.
