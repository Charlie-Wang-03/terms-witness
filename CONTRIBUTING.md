# 参与 Lean4Terms · Contributing

## 先选渠道 · Choose a channel

| 材料 | 提交方式 | 判断边界 |
| --- | --- | --- |
| 一条解释、反例或译文修正 | [先查原帖](https://github.com/Charlie-Wang-03/terms-witness/issues)，无重复再用[表单](https://github.com/Charlie-Wang-03/terms-witness/issues/new/choose) | 仅提供公开版本、条号和自写概述。用虚构事实，不附截图、文件或真实经历细节 |
| 对形式化研究的质疑 | 从 [研究目录](README.md) 找到原稿，在[模型表单](https://github.com/Charlie-Wang-03/terms-witness/issues/new?template=model.yml)填写原稿路径或定理名 | 写清一个能成立的例子、只改一项条件的对照和预期结果。无需先写 Lean |
| 自建模型、证据索引、程序或文档 | Fork 后在自己的分支发起草稿 PR，参照[资料索引](docs/sources.md) | 只提交有权贡献的原创内容或获许可材料。说明来源、许可、工具及利益关系。不要将未审查的第三方文本带入提交历史 |
| 项目代码或网站安全问题、误泄露 | [私密报告](SECURITY.md) | 不在公开讨论或表单披露。第三方产品安全问题交由相应厂商处理 |

GitHub 上的草稿 PR 也是公开的。项目原创程序和模型采用 [Apache-2.0](LICENSE)，原创报告采用 [CC BY 4.0](reports/LICENSE.md)。无法确认可否公开时只给出公开定位，先询问维护者。请围绕条款和推导讨论，不曝光个人信息，不骚扰或冒充复核人。

Public drafts are visible to everyone. Use public links, original paraphrases and synthetic cases. Confirm permission to contribute under the applicable [project licenses](THIRD_PARTY_NOTICES.md). Keep security issues [private](SECURITY.md). A model suggestion needs one feasible witness and a contrasting input. Please disclose tool use and any involvement in the original interpretation.

## 参与研究 · Research contributions

- **GitHub 开源贡献者**可从报告章节追溯原文定位和 Lean 声明，补充模型、见证、对照或证明，改进搜索和复算工具。提出模型建议请说明前提、预期结论和检验方式。代码提交请注明基线、影响范围、复算命令和结果。
- **企业相关岗位**可依据官方公开材料核实适用产品、地区、签约主体、版本及执行流程，说明模型遗漏的条件或修订的影响。请注明身份关系和授权范围，区分个人意见与企业正式说明。
- **法律及其他行业从业者**可独立审查原文与形式化翻译的对应关系，说明替代解释和专业依据如何改变结论。请记录复核日期、本人参与情况、利益关系和可公开范围。无需编写 Lean。

Open-source contributors can refine models, proofs and tools. Company practitioners can clarify scope and implementation with public sources and state their authority. Legal and domain professionals can review the interpretation independently and explain how alternative readings affect a conclusion.

请标明协议版本、条号和相关报告章节，注明工具参与范围。不得上传协议全文、账号、订单、截图、聊天记录、内部资料、受保密义务约束的材料或密钥。维护者核实版本和证据，记录采纳、排除或保留分歧的理由。自动验证和原作者自查不能充当独立人审。

网站默认不另行署名。如愿署名，请在原帖明确同意并给出展示名。可在原帖申请修改或撤回[网站署名](https://charlie-wang-03.github.io/terms-witness/zh-CN/contributors.html)。

## 接续已有研究 · Research handoffs

先用 [研究交接指南](research/reports/README.md) 找到报告小节和已登记证明。例如，运行 `uv run --frozen python scripts/trace_reports.py --impact VP@3326` 可查到哪些论点引用了该处条文。分工时注明所依据的提交、拟修改文件和未解决的解释分歧。工具或 Agent 的复算不能充当独立人审。请勿在公开讨论中附上原文快照、内部日志或私人数据。

For parallel work, agree on a base revision, the files each contributor owns and the open interpretation questions. See the [trace and handoff guide](research/reports/README.md). Automated checks cannot attest independent human review.

## 提交代码与数据 · Code and data

使用 Python 3.12、uv 和 Lean 4.36.0。在干净副本中安装依赖并运行下述公开验收。只改权威材料，重新生成派生文件；无需提交私有原文。修改网站时运行 `uv run --frozen python scripts/publish_site.py` 并检查两种语言。提交 PR 时附上实际检查结果和未验证部分。

Lean4Terms accepts corrections to sources, structured interpretations, models, proofs, tests, and documentation. Please keep each change tied to a specific agreement version and a reproducible check.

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

## Extending the research

For reusable properties, see the [rulebook and replay guide](research/studies/analyzers.md). Bind typed inputs to existing interpretations, include alternative routes and unknowns, and run `uv run lean4terms analyze --check`. Keep company-specific rules in their own modules.

Start with a specific question and the clauses that could change the answer. Both trials lock the original package and Lean tree. Keep new studies separate and consult the [source map](docs/sources.md) before proposing a change to a frozen file. The initial cases are examples. The checks follow identifiers and evidence links as collections grow.

- **US registry.** Record the official domain in `data/companies/` and the reviewed URL and scope in `data/agreements/`. Review each capture's dates independently. Bind the model's `domain_condition_id` and `domain_witness` in `models/registry.json`. Register its Lean declarations, audit, property and evidence. Add executable search, independent replay and Lean checks for new queries. Use `uv run lean4terms generate` to refresh derived records. Recheck affected evidence before updating its fingerprint.
- **China research.** In `research/china-platforms/evidence.json`, give each question its own case ID and link its version, passage IDs, Lean module and query IDs. Cases may reuse a version or module. Check new official hosts in `src/lean4terms/china.py` and add new searches and replay rules in `research/china-platforms/check.py`. Keep the module's theorem audits alongside the proofs.
- **Bilingual pages.** Add source names and translations in `web/locale.json`. Use `web/editorial.json` for registry articles and `web/china_research.json` for China research. Use as many explanatory steps as needed. A comparison is optional. When present, give each row one cell per header and optionally select a zero-based `highlight_row`. Check the generated case and source links in both languages.

- **Company studies and thematic reports.** Only select a study for the reader after recording its evidence and analysis. Use `research/publications/index.json` for that selection. Keep the Chinese analysis under the corresponding question heading in the relevant research report. Use `web/features.json` for company journeys, clause comparisons, topic assignments and reader stories. Map each published question to one report, either as an in-depth section or a related short note. Company studies reference those same IDs. Keep translations and bilingual rule summaries in `web/study.json`. After `uv run --frozen python scripts/publish_site.py`, check both languages from the company and topic directories. Only `public/` is the final Pages artifact. Do not commit generated pages.

The common gate checks the original collections and the thematic study. `uv run lean4terms coverage` reports combined counts for the two original collections, per-collection counts under `by_collection` and registry-specific evidence under `registry_details`. Only reviewed, explicitly approved company claims qualify for the approved findings page.

## 署名与来源 · Credits and provenance

`web/review.json` records references to existing discussion threads and opt-in contributor credits. Record independent review decisions separately in `research/publications/reviews.json`.

For an accepted contribution with explicit site consent, add a record to `credits` with `name`, `zh-CN` and `en` descriptions of the work and `consent` set to true. Include `question` to link a study question. Omit it for project-wide work. Verify permission first. Never commit private correspondence. Remove the entry if consent is withdrawn. The question and contributor page share the record.

## 独立复核与维护者操作

[分流、外部 PR 隔离和仓库设置](docs/maintenance.md)适用于所有贡献。下列登记规则针对公众读本的选题。

1. 先搜问题编号、协议版本和同义说法。将重复线索链接到原帖，保留各自来源与不同解释。优先核对有具体反例的意见以及付款、账号访问问题。对照[复核指南](https://charlie-wang-03.github.io/terms-witness/zh-CN/review-guide.html)，确认人审者未参与原分析，已说明利益关系和工具使用。存在影响独立性的关系，保留线索并另请无关人员复核。
2. 逐条核实官方版本、定义、适用对象、例外、期限和模型前提。记录一个可成立的例子与一个改变判断的对照。保存原作者和异议方的不同理由。意见不完整时向原帖询问，材料不足就维持待复核。匿名转述须经同意，私下回复或不能公开核对的材料不直接计入公开独立人审。
3. 在 `research/publications/reviews.json` 按时间追加决定，保留旧记录。写明此前提交和原文行、版本、对应规则和实际复验的命题。两种语言均记录原判断、证据、影响、复验结果和决定理由。原稿由 `base` 与 `previous` 定位。已核实的新材料改变模型或解释时，请复核人再确认修改后的内容。不要把旧意见迁到新输入上。
4. 运行专题核对及公开验收。改写只关联实际检验该改写的命题，不能凭存在证明就记入。涉及登记案例时，另按原登记流程处理。公开后回到原帖，给出依据、结果、修订记录和正文链接，说明哪些条件仍未确定，邀请异议。署名另征同意。

## Recording an independent opinion

An independent reviewer compares the official version with definitions, scope, exceptions, timing and assumptions. Verify authorship, interests, assistance and permission to publish. Resolve duplicates by linking threads, keep dissent, check counterexamples, and reply with evidence, the decision and a link to the revised or retained reading. Keep private messages outside Git.

Append dated decisions in `research/publications/reviews.json`. Use `editorial` for project checks. Only use `independent` after human verification. Record bilingual `opinion` and `interests` summaries and a `review` object with the original GitHub issue comment `permalink`, the reviewed `inputs` digest, and explicit attestations `human`, `not_author`, `interests_checked`, `source_checked`, `public_consent`. A link alone cannot establish independence. Keep the public summary free of personal details. Record the specific version IDs and the earlier file with its GitHub line range. Check the exact revision the reviewer examined before computing its digest.

```sh
uv run python -c "from lean4terms.reviews import fingerprint, versions; print(versions('Q13'), fingerprint('Q13'))"
uv run python research/studies/check.py
```

Use `investigate` for ongoing work and `dispute` to preserve unresolved disagreements. Only independent `revise` or `retain` decisions matching the current evidence count as completed. Changes to the versions or reviewed inputs prompt a recheck. Never refresh a digest to make an earlier review appear current. Editorial decisions remain pending for human review. Neither a closed thread nor a study decision approves a company claim or a legal conclusion.
