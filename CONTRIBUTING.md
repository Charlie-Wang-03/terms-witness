# 参与 Lean4Terms · Contributing

欢迎用中文或英文参与 [LEAN-CHINA-LAW 社区](https://github.com/lean-cn-law)的企业协议研究。一段有出处的纠错也能成为贡献。先看[现行报告](https://lean-cn-law.com/lean4terms/zh-CN/discoveries.html)，按产品、版本或论点[查找原帖](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue)，找到后直接回复。

## 从一项后果出发 · Start from a consequence

新研究先说明谁可能损失什么、哪项证据会推翻推论，以及证明能改善哪项决定。沿[真实争议](research/disputes/README.md)反查案时约定，或从现有规则找出应当始终成立的保障。基础复核可以只交付一个能改变结论的例外。

Identify the affected party, the consequence and a fact that would change the decision. Look for contrary cases and the terms in force at the time. Distinguish a claim, a judgment and an observed payment. Explain what the proof adds.

## 第一次参与 · First contribution

可以从[初次参与问题](https://github.com/lean-cn-law/lean4terms/issues?q=is%3Aissue%20is%3Aopen%20label%3A%22good%20first%20issue%22)挑一个。打开原帖所指的版本，判断改变哪一个条件会改变结论。回复可以很短。

> 我核对了〔公开链接、版本、条款位置〕。原判断假定〔条件〕。在〔虚构的例外情形〕下，这一步应改为〔结论〕。还缺〔证据〕。

For a [first contribution](https://lean-cn-law.com/lean4terms/contribute.html), reply to an existing thread with a public source, edition and clause. Identify one assumption, change it in a hypothetical example and explain the effect. Note any uncertainty. No local setup is needed to review an interpretation.

| 参与者 | 可以提供什么 | 入口 |
| --- | --- | --- |
| GitHub 开源贡献者 | 模型、反例、证明或工具改进。说明前提、可行见证、对照和预期变化。也可直接提交草稿 PR | [模型与证明 · Models](https://github.com/lean-cn-law/lean4terms/issues/new?template=model.yml) |
| 企业相关岗位 | 公开协议、版本差异及执行条件。区分个人意见与授权说明，指出适用产品、主体、地区和日期 | [协议与版本 · Sources](https://github.com/lean-cn-law/lean4terms/issues/new?template=update.yml) |
| 法律及其他行业从业者 | 指出遗漏的例外、不同解释或误报，说明会改变哪个结论。无需编写 Lean | [解释与复核 · Review](https://github.com/lean-cn-law/lean4terms/issues/new?template=review.yml) |
| 研究者与编辑 | 对照原稿、英文摘要、证据和证明范围，指出遗漏的条件或误导性的表述 | [报告写作 · Writing](docs/report-writing.md) |
| 工具与网站贡献者 | 用公开文件或虚构输入复现一次失败，说明环境、最短步骤和预期结果 | [工具与复现 · Tooling](https://github.com/lean-cn-law/lean4terms/issues/new?template=tooling.yml) |

Use the original thread or the form that fits your evidence. Developers can propose models and proofs. Company practitioners can clarify an edition or public procedure. Domain reviewers can challenge an interpretation in plain language. Give the public source, version, clause and affected conclusion. Disclose your role, interests and tool use.

<a name="claim"></a>

## 认领与交接 · Claim a task

只想补充一句有依据的纠错，可以直接回复。准备投入一段时间时，先看[研究方向和任务](docs/ROADMAP.md)、[已有 PR](https://github.com/lean-cn-law/lean4terms/pulls)和[研究进展](STATUS.md)。选题、方法和开放的解释分歧放在 [Discussions](https://github.com/lean-cn-law/lean4terms/discussions)。有了具体反例、来源变动或可复现问题，再用上表的表单并链接原讨论。已有专题请沿用原帖。

在原帖复制并补全下面这段话。没有仓库写权限也可以参与。

> 我准备核对〔产品、地区、版本和问题〕。我会交付〔带定位的回复或草稿 PR〕，涉及〔章节或文件〕。预计〔日期〕回来更新。欢迎其他人独立检查〔另一项条件〕。

先读最新回复。范围重叠时，约定各自核对的条件和公共登记表的整合人。认领后仍欢迎独立意见。若要暂停，在原帖留下已核对的公开依据、未解问题和可接手的部分。由维护者[更新状态](docs/maintenance.md#triage)，无需另开认领帖。

For a quick correction, just reply. To [pick up a task](docs/ROADMAP.md#choose-a-task), check recent replies and open PRs, then comment on the original thread. “I’ll check [edition and question], share [a reply or draft PR] covering [files or section] and report back by [date].” Agree on overlaps. If you stop, leave public evidence and the next open question for someone else.

<a name="topic-pr"></a>

## 按专题提交 · One topic per PR

外部贡献者从 Fork 的工作分支发起草稿 PR。标题写清研究对象和要验证的变化。例如 `fix(microsoft): 区分订阅到期日与最后登录日`、`research(notices): 对照两种通知送达条件` 或 `docs(contributing): 补充认领示例`。这些标题仅作示例。

1. 用 `Refs #编号` 或讨论链接标明来处。列出基线、先读哪一段，以及什么结果会推翻判断。部分解决时保留原帖，避免使用自动关闭关键词。
2. 同一判断依赖的条款、证据、模型和检查一起提交。共享工具改造、另一专题或大篇幅公众写作分开审阅，互链 PR 并说明顺序。结论变化时指出受影响的章节和待更新处。
3. 在原帖链接交付物，说明支持和反对依据、实际检查和未知项。无需改文件的复核以回复交付。维护者按[治理说明](GOVERNANCE.md)反馈采纳、更正、排除误报或保留分歧的理由。公开转述和额外署名分别征得同意。

Use Discussions for proposals and Issues for concrete evidence or corrections. Open a draft PR from a fork for one question. Link the original thread with `Refs #number`, keep evidence, model and checks together, and give the review order for dependent PRs. Report the result and uncertainties back on the thread. A sourced reply alone can complete a review task.

从[新增企业](docs/new-company.md)、[独立建模](docs/formalization.md)或[报告写作](docs/report-writing.md)进入。使用助手时可以复制[启动指令](README.md#复制给你的-ai-助手)，或从[项目技能](.agents/skills/README.md)选择任务。附原帖和实际版本，说明只要回复草稿、需要修改文件还是只读审查。提交前亲自核对依据并说明使用了哪些工具。

[English prompt](README_EN.md#a-prompt-for-your-ai-assistant) · [Project skills](.agents/skills/README.md#using-the-skills) · [Task examples](docs/agent-research.md#choose-a-task)

## 公开边界 · Before sharing

Issue 和草稿 PR 均公开。请只提交有权贡献的原创材料、官方链接和必要定位，用虚构事实检验命题。禁止上传协议全文、截图、个人记录、企业内部资料、密钥或保密材料。项目安全问题请[私密报告](SECURITY.md)。请勿骚扰他人、披露个人信息或冒充复核人。网站额外署名须在原帖明确同意并给出展示名，可申请更正或撤回。

Issues and draft PRs are public. Share original work, public links and synthetic examples only. Exclude full agreements, screenshots, personal data, credentials and confidential material. Report security issues [privately](SECURITY.md). Website credit is opt-in and can be withdrawn. Confirm you can contribute under [Apache-2.0](LICENSE) for code and models or [CC BY 4.0](reports/LICENSE.md) for original reports. See [third-party rights](THIRD_PARTY_NOTICES.md).

## 提交与复验 · Changes and verification

先读[研究方法](docs/research-method.md)，再按[资料索引](docs/sources.md)修改权威记录。请从 Fork 的工作分支提交草稿 PR。写明基线提交、实际修改、影响范围与未验证部分。多人或 Agent 协作可按[协作指南](docs/agent-research.md)复算输入摘要，注明负责文件、工具建议及人工复查结果。维护者按[治理说明](GOVERNANCE.md)记录采纳、排除或保留分歧的理由。

1. Read the [English](README_EN.md) or [Chinese](README.md) introduction, [STATUS.md](STATUS.md) and [AGENTS.md](AGENTS.md). Confirm your working tree before editing.
2. Select a relevant edition in [the research catalog](research/studies/README.md) or a [court extract](research/articles/README.md) for the question. Edit the corresponding evidence and handwritten Lean modules. Regenerate derived records and artifacts with the project scripts; do not hand-edit generated Lean declarations, SMT results, or report indexes.
   The historical `build_registry.py`, `seed_ir.py`, and `seed_observations.py` scripts can replace reviewed records and require `--replace-reviewed-data`; they are not routine regeneration commands.
3. Record the source URL, observation time, applicable product and jurisdiction, exact excerpt locator, assumptions, exceptions, and any unknown facts. Keep raw responses in the ignored `.cache/sources/` directory.
4. For a model change, include a satisfiable domain example and relevant boundary or negative case. Treat Z3 SAT as a candidate until Python replay and Lean checking pass. Check actual Lean axiom dependencies.
5. Run `uv sync --frozen`. For research, preview `python scripts/clean_gate.py --research TARGET --plan` and remove `--plan` to run it. Repeat `--research` for each affected agreement, theorem or report. Use the same [scoped checks](docs/maintenance.md#verification) at handoff, reusing verified results for unchanged inputs. Add `--require-no-private-cache` in clean checkouts. Report the scope, commands, results, omissions and failures. Keep local logs private.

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
