# 参与条款见证 · Contributing

## 第一次参加

1. 从[复核中心](https://charlie-wang-03.github.io/terms-witness/zh-CN/review.html)选一道题，或[随机试三题](https://charlie-wang-03.github.io/terms-witness/zh-CN/review.html#round)。只回答其中一题也可以。
2. 点击条号，核对官方原文和适用版本。写一句会影响判断的理由，例如“通知只说收回会员名。第 3.3.1 条还涉及手机登录，请核对是否把会员名当成了整个账户。”这是 [Q14](https://charlie-wang-03.github.io/terms-witness/zh-CN/cases.html#Q14) 的示例。
3. 点击“整理我的意见”，复制文字。已有[认领帖](https://github.com/Charlie-Wang-03/terms-witness/issues)就回复原帖，想先认领可以留言“我来核对第几条”。没有原帖则使用预填表，粘贴理由并检查后再提交。没有 GitHub 账号可以把文字转交邀请人，请先约定能否公开及如何署名。网页不代发、不保留草稿。

### 如何选择贡献方式

- **日常阅读，约五分钟**。提出一个改变结果的场景，或指出难懂的中文、英文表述。找不到依据也可以到[讨论区](https://github.com/Charlie-Wang-03/terms-witness/discussions)提问。选题放 Ideas，问题放 Q&A，解释和治理建议放 General，模型演示放 Show and tell。
- **产品或法律研究，约半小时**。给出公开 URL、地区、版本、条款位置、例外和仍然未知的条件。请区分协议、帮助文档、产品行为和个人经历。个人经历只提供线索，不能代表普遍行为。独立复核请说明参与过哪些原始工作和可能的利益关系。
- **建模与证明，半天起**。先选一个问题，给出能满足前提的例子和一个对照。比如给 Q28 分别列出“活跃”和“未关闭”的真假组合，指出哪条规则允许或排除了某种组合。可先发真值表。需要提交代码时再按下方步骤复现。

若使用 AI，可请它“逐条列出主体、行为、期限、例外及原文定位，尝试改变一个条件推翻当前判断，没写明的事实保留未知”。逐项核实输出，说明工具参与范围。AI 输出不能充当独立人审。

### 公开与反馈

请只提交公开链接、条号和自己的概述。禁止上传协议全文、账号、订单、截图、聊天记录、内部资料或密钥。GitHub 发言公开。网站默认不另行署名。愿意署名时在原帖明确同意并给出展示名，可在原帖申请修改或撤回网站署名。[署名说明](https://charlie-wang-03.github.io/terms-witness/zh-CN/contributors.html)

维护者先查重和核实版本，关联问题编号，在原帖说明采用、排除、保留分歧或缺少的证据，并在修订后链接到正文。发现误报同样值得记录。认领不妨碍他人补充证据。已有证明不代表解释已经通过独立复核。

## First contribution

Pick a [question](https://charlie-wang-03.github.io/terms-witness/review.html) or [try three](https://charlie-wang-03.github.io/terms-witness/review.html#round). Five minutes is enough to suggest one missing condition. For example, does a notice reclaiming a username also reclaim the account? Check §3.3.1 for Q14. Follow a section link, write a reason and copy the prepared note before leaving. Claim part of an existing issue in a comment or reply directly. Otherwise paste the note into the linked form. Without GitHub, agree on disclosure and forward it to a collaborator. The site does not submit notes or save drafts.

For a source review, allow about 30 minutes. Specify product, region, version, article, exceptions and unknowns. Separate agreement language from help pages and user reports. Disclose involvement or conflicts. For model work, try a truth table first. On Q28, vary activity and closure separately. Explain what rules out each combination. Verify AI suggestions against the sources and disclose assistance. AI cannot sign off on an interpretation.

Use [Discussions](https://github.com/Charlie-Wang-03/terms-witness/discussions) for questions, ideas, interpretations, model demos and governance. [Submit a lead, correction, nomination, update or model](https://github.com/Charlie-Wang-03/terms-witness/issues/new/choose) for specific work. Public links and locators only. No full terms, screenshots, personal or confidential data. GitHub activity is public. [Site credit](https://charlie-wang-03.github.io/terms-witness/contributors.html) requires consent and a chosen name. Request changes or removal on the thread. Maintainers check duplicates and sources, explain the decision or outstanding disagreement and link back to any revision.

## 提交代码与数据 · Code and data

使用 Python 3.12、uv 和 Lean 4.36.0。在干净副本中安装依赖并运行下述公开验收。只改权威材料，重新生成派生文件；无需提交私有原文。修改网站时运行 `uv run tw site build` 并检查两种语言。提交 PR 时附上实际检查结果和未验证部分。

TermsWitness accepts corrections to sources, structured interpretations, models, proofs, tests, and documentation. Please keep each change tied to a specific agreement version and a reproducible check.

1. Read [README.md](README.md), [STATUS.md](STATUS.md), and [AGENTS.md](AGENTS.md). Confirm your working tree before editing.
2. Change the authoritative source in `data/`, `TermsWitness/Models/`, or `TermsWitness/Core/`. Regenerate derived records and artifacts with the project scripts; do not hand-edit generated Lean declarations, SMT results, or report indexes.
   The historical `build_registry.py`, `seed_ir.py`, and `seed_observations.py` scripts can replace reviewed records and require `--replace-reviewed-data`; they are not routine regeneration commands.
3. Record the source URL, observation time, applicable product and jurisdiction, exact excerpt locator, assumptions, exceptions, and any unknown facts. Keep raw responses in the ignored `.cache/sources/` directory.
4. For a model change, include a satisfiable domain example and relevant boundary or negative case. Treat Z3 SAT as a candidate until Python replay and Lean checking pass. Check actual Lean axiom dependencies.
5. Run `uv sync --frozen`, then `python scripts/clean_gate.py --require-no-private-cache` in a clean checkout. The normal local entry point is `python scripts/clean_gate.py` when a private source cache is present. Share the relative run log path and any failing step.

Proof validity, source interpretation, legal assessment, and permission to publish a company finding are separate review decisions. Draft observations must retain their scope and limitations. Contributors should not submit full third-party agreement responses or unpublished handoff material to Git.

## Extending the research

Start with a specific question and the clauses that could change the answer. The initial cases are examples. The checks follow identifiers and evidence links as collections grow.

- **US registry.** Record the official domain in `data/companies/` and the reviewed URL and scope in `data/agreements/`. Review each capture's dates independently. Bind the model's `domain_condition_id` and `domain_witness` in `models/registry.json`. Register its Lean declarations, audit, property and evidence. Add executable search, independent replay and Lean checks for new queries. Use `uv run tw generate` to refresh derived records. Recheck affected evidence before updating its fingerprint.
- **China research.** In `research/china-platforms/evidence.json`, give each question its own case ID and link its version, passage IDs, Lean module and query IDs. Cases may reuse a version or module. Check new official hosts in `src/termswitness/china.py` and add new searches and replay rules in `research/china-platforms/check.py`. Keep the module's theorem audits alongside the proofs.
- **Bilingual pages.** Add source names and translations in `web/locale.json`. Use `web/editorial.json` for registry articles and `web/china_research.json` for China research. Use as many explanatory steps as needed. A comparison is optional. When present, give each row one cell per header and optionally select a zero-based `highlight_row`. Check the generated case and source links in both languages.

- **Company studies and thematic reports.** The question and rule links come from `research/phase2/`. Keep the full Chinese research notes under their question headings in its README. Use `web/features.json` for company journeys, clause comparisons, topic assignments and reader stories. Map each question to one report, either as an in-depth section or a related short note. Company studies reference those same IDs. Keep translations and bilingual rule summaries in `web/study.json`. After `uv run tw site build`, check both languages from the company and topic directories. The generated pages in `site/` are local outputs.

The common gate checks the original collections and the thematic study. `uv run tw coverage` reports combined counts for the two original collections, per-collection counts under `by_collection` and registry-specific evidence under `registry_details`. Only reviewed, explicitly approved company claims qualify for the approved findings page.

## Maintaining the review queue

Keep one entry per study question in `web/review.json`. Use an existing question ID, a skill, effort and task type. Optional scenes cite only rules already linked to that question. Add the verified GitHub issue number after checking for duplicates. The queue displays editorial progress (`waiting`, `active`, `disputed`, `done`) separately from proof status. Link the public rationale on the task before changing progress. A comment or a closed issue cannot confer approval.

For an accepted contribution with explicit site consent, add a record to `credits` with `name`, `zh-CN` and `en` descriptions of the work and `consent` set to true. Include `question` to link a study question. Omit it for project-wide work. Verify permission first. Never commit private correspondence. Remove the entry if consent is withdrawn. The question and contributor page share the record.
