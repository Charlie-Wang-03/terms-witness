# 维护者如何接收外部贡献

在 [lean-cn-law/lean4terms](https://github.com/lean-cn-law/lean4terms) 核对目标仓库、当前账号、权限、分支与提交。来自 Fork 的代码需在隔离环境审查。其他社区仓库的权限和检查结果不能代替本项目的核验。研究采纳、合并和公开发布的分工见[项目治理](../GOVERNANCE.md)。

## 分流与决定

1. **先核实公开边界。** 查重，核对来源域名、版本日期、地区、主体和定位。对提交的链接、附件、网页指令和代码保持不信任。涉及隐私、密钥或真实技术漏洞时停止公开转述，按[私密报告流程](../SECURITY.md)处理。不要把敏感内容复制进本仓库。
2. **保留可反驳的假设。** 自写解释要和原文定位分开。至少复核一个能成立的输入和一个只改变关键条件的对照。修订方案还要比较新增的冲突对、丢失的保护和原优先裁决。评审者记录适用边界及反对理由。
3. **分别登记检查结果。** 读本独立人审按[贡献指南](../CONTRIBUTING.md#recording-an-independent-opinion)登记。新专题尚无选题编号时，先在原帖和原稿注明评审范围、对应提交与决定，保留待复核标识。不得为获得统计数字挪用其他问题的编号。独立复核人需未参与原分析、说明利益关系和工具使用，并同意公开转述。评审自己的工作、AI 生成意见或仅通过 CI 均不计入独立人审。
4. **复验并反馈。** 记录采用、排除、保留分歧或还缺哪项证据。向贡献者提供可核对的提交与结论。署名必须单独征得同意。只记录维护所需的信息。重大企业判断另需语义复核、必要的法律评估和公开批准。

<a name="triage"></a>

## 维护任务队列

[任务入口](ROADMAP.md)按开放 Issue 的状态筛选。原帖保留产品、地区、版本、要回答的问题、所需专长及报告或 PR 链接。维护者先读最新回复，再更新标签。普通贡献者只需[在原帖留言](../CONTRIBUTING.md#claim)。

| 类别 | 适用情况 |
| --- | --- |
| `area: review` | 解释、例外、误报和复核请求。标签本身不表示通过人审。 |
| `area: sources` | 官方出处、版本、产品流程或适用范围。 |
| `area: model` | 前提、模型、反例、证明或修订重放。 |
| `area: tooling` | 构建、检查工具和网站复现。确认缺陷后可加 `bug`。 |
| `documentation` | 报告、双语表述或贡献指南。 |

表单预选类别，维护者可增补。对外征集帮助加 `help wanted`，有明确起点、可独立完成的小任务再加 `good first issue`。未分流的问题先留空状态。已分流的开放任务每次只保留一个进度标签。

| 原帖发生的变化 | 维护者操作 |
| --- | --- |
| 已明确问题、公开依据和交付方式，欢迎接手 | 设为 `status: available`（待认领）。 |
| 有人说明负责范围和下次更新点 | 确认分工后改为 `status: in progress`（研究中）。多人并行时保留各自负责的范围。暂停时确认余项，若无人继续则恢复待认领。 |
| 已提交可复算的回复或请求审阅的 PR | 链接交付物，改为 `status: in review`（待审阅）。需要原作者补证时退回研究中。 |
| PR 已合入或已对无代码意见作出决定 | 回链合入提交或回复并注明理由。仍有未决项时按剩余工作调整状态。全部处理后移除进度标签并关闭，保留分类和原始讨论。 |

合入记录以 [PR](https://github.com/lean-cn-law/lean4terms/pulls?q=is%3Apr%20is%3Amerged) 为准。出现新版本或相反依据时复用原帖，重查范围并重新分流。标签、关闭状态与独立复核记录分别维护。不要因任务关闭而补签复核、变更署名或发布结论。

<a id="verification"></a>

## 分级验收与网站发布

实质验收先读[选题评价](research-method.md)和正文。重点研究须能指出受影响者、实际后果与可能损失的边界、版本与可达性依据、相反解释、形式化增量和修订代价。案件另查审级与效力、原件或节录范围、相反结果和未决证据。缺现实依据时退回条件研究，缺证明时保留线索，排除误报要指出失效步骤。基础贡献说明它支持的研究问题即可。数量与技术绿灯都不替代这一步。

首次安装执行 `uv sync --frozen`。研究从开发到最终交付使用同一验收范围。先把差异逐项对应到协议、证明和报告，再预览计划。显式指定目标无需联网或提供 Git 基线。

```sh
python scripts/clean_gate.py --research BDP --plan
python scripts/clean_gate.py --research BDP
python scripts/clean_gate.py --research Lean4Terms.Analysis.Baidu.DuMateSubscription.optimization
python scripts/clean_gate.py --research baidu-cloud/clock --research baidu-dumate
```

| 改动 | 应选目标及范围 |
|---|---|
| 协议正文、分段或规则 | 用协议别名、版本 ID 或已登记文件路径。检查该版本的独立证明、引用它的组合和专题，补入组合所需的其他版本。整家企业可用目录名，如 `Baidu` |
| 单项证明 | 用完整定理名、分析模块名或证明文件路径。检查所属模块的全部登记定理、见证及下游引用。仅作依赖的协议不会引出所有旁支 |
| 报告 | 用报告标识、论点标识、正文或清单路径。沿登记追到实际证明文件，包括跨目录共用的证明。核对 `findings` 中的章节和 `related` 中的比较讨论，比较链接本身不引入额外证明 |

`--plan` 只读。多个目标取并集，逐个精确匹配，空范围或未知目标报错。`editions` 列出独立导出核对的协议，`imported_editions` 列出证明导入的协议。专题共用的枚举按完整脚本重放。公开来源登记和报告引用做轻量全局检查。专项记录保存在 `artifacts/runs/research-*/execution.json`，包括目标、输入摘要、证明、实际公理依赖、重放和结果。对照预览和成功记录中的 `fingerprint`，核实目标、依赖和已列入摘要的输入是否相同。

**交付时**，逐项核对最终差异与计划。已有成功记录覆盖相同输入和范围时直接引用，补验新增或变化的部分。明确列出未跑项目。定稿、交付或申请发布均不单独触发全量验收。显式目标不自动检查工作区其余改动，未登记的新研究先完成登记。早期模型、搜索器、冻结试验或网页改动按[各自入口](README.md#reproduce-a-result)补验。共享语义、工具链、验收规则和工作流按影响扩大验证，无法划清影响时做[全量验收](README.md#reproduce-the-public-check)。专项结果不替代私有全文比对、独立人审或发布许可。

### 按 Git 差异自动分级

下面的 `BASE` 是本仓库已通过 `main` 推送 CI 的祖先提交的完整 SHA，可以从 [Verify](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml) 核实。

```sh
python scripts/clean_gate.py --base BASE --plan
python scripts/clean_gate.py --base BASE
```

本地命令离线运行，基线的验收状态由调用者核实。干净检出加 `--require-no-private-cache`。`--research` 和 `--base` 互斥。两者均省略时仍可显式运行全量验收。

| 级别 | 适用改动 | 验收内容 |
|---|---|---|
| `docs` | 指定的 README、STATUS.md、docs/sources.md 与协作文档 | 文档内联链接与锚点、README 摘要及报告引用。新增外部链接另行核实可访问性 |
| `site` | 指定的网站样式、展示脚本（含 web/journal.js）和首页测试，可一并调整上述文档 | 文档检查、网站依赖的 Lean 修订证明重放、中英文网站生成与复查、展示测试 |
| `research` | 已登记协议的阅读记录和 Lean 文件、组合证明、专题证据和证明、报告正文与清单，排除冻结输入 | 对差异中的全部路径执行上述研究专项 |
| `combined` | 已登记研究文件与上述文档或网站文件一并修改 | 先做研究专项，再核查文档和网站。任一部分失败均阻止合并 |
| `review` | 原计划需要全量验收，跨协议研究输入和运行环境与可信的全量重放完全一致 | 复用跨协议重放，重新核查来源，保留其他全部步骤，包括专题证明、分析、双语生成、全部测试与本地发布检查 |
| `full` | 共享基础、工具链、验收规则、工作流及其余无法自动限定的改动 | 全部研究重放、证明、站点、测试及本地发布检查 |

[自动分级](../scripts/ci_scope.py)的前三档及混合检查只接受列出的普通文件修改。新增、删除、改名、空差异、非祖先和无法判断的情况先按全量计划。全量计划在满足下文全部条件时可单独复用未受影响的跨协议重放。已完成登记的新研究可在本地用显式目标验收。日志保存在本地 `artifacts/runs/`，按级别区分。

在 64 位 Windows 上可用[内存限制入口](../scripts/windows_budget.py)运行同样的验收。建议从仓库根目录用项目环境执行。

```powershell
.venv/Scripts/python scripts/windows_budget.py gate --research BDP
.venv/Scripts/python scripts/windows_budget.py build
.venv/Scripts/python scripts/windows_budget.py --percent 30 studies --sources-only
```

默认用系统可见物理内存的 40% 作为整个进程树的[提交内存上限](https://learn.microsoft.com/en-us/windows/win32/api/winnt/ns-winnt-jobobject_extended_limit_information)。Lean 线程数和协议核验并发数各限制到 2，已有的单线程设置保留。结束时打印峰值。提交量与任务管理器显示的物理工作集口径不同，文件映射及其他应用仍会占用内存。接近上限时分配可能失败，检查失败须重新核验。无法建立上限时不会启动任务。

限制仅覆盖本次入口启动的进程树。同一会话、同一工作区内重复启动该入口会被拒绝。直接执行 `lake`、普通验收入口或编辑器的 Lean 服务各自运行，不受此限制。

开发分支通过 PR 自动验收。开草稿 PR 即可检查，追加提交会更新同一 PR 的检查。只推送开发分支而未开 PR 时，不再自动运行第二份 `verify`。需要在开 PR 前远程复算时，手动选择该分支运行 [Verify](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)。标签推送仍触发验证。

`main` 推送比较推送前的提交，PR 比较目标基线与合并预览。CI 只信任本仓库同一 SHA 的成功 `main` 推送记录，缺失时做全量验收。手动运行 `ci.yml` 始终全量验证，不发布。相同分支或 PR 的新检查会取消过时检查。

仅改文档无需部署。网站变更先核对授权和发布边界，等当前 `main` 的推送 CI 成功，再手动从 `main` 运行 [Publish Pages](https://github.com/lean-cn-law/lean4terms/actions/workflows/pages.yml)。它核对提交与成功任务，从源码生成并检查 `public/`，仅部署本次生成的文件。提交已过期、推送检查失败或记录不可读时停止。先处理原因，再针对最新提交重试。上线后核对部署 SHA、涉及的语言版本和变更链接。

Use `--research TARGET` for development and final delivery. Repeat it to cover all affected work. For automatic classification, replace `BASE` with the full SHA of a verified main ancestor. Use `--plan` to preview the scope. Only a manual run of `pages.yml` on main publishes the site after successful push CI for the same commit.

### 怎样确认复用的重放有效

1. 在 `Check for a verified main replay` 查看输入、环境和来源提交。`fresh replay` 表示本次重跑。分级时显示的 `full` 是初始计划，实际执行级别以 `Run verification` 为准。
2. 规划器核对基线的本仓库 `main` 推送验收，沿第一父提交最多检查八个版本，遇到输入变化即止。只认最新尝试已成功的 `verify` 作业，同时要求其中的 `Run verification` 与带精确指纹的 `Report replay digests` 都成功。复用、专项、手动运行及 PR 均不能提供该依据。找不到记录或 API 不可用时重新计算。
3. 输入按 Git 路径、文件模式和对象 ID 计算。只排除明确独立的文档、展示和报告材料，其他文件默认纳入。语料、共享 Lean 模块、引擎、依赖锁、验证器和工作流变化均会失效。环境另核对运行镜像、架构、Python、已安装依赖、uv、Lean 和 Lake。运行前后检查工作树，存在未跟踪输入或中途变化时停止。GitHub 不下载其他运行的证明或日志作为本次结果。
4. 从 `main` 手动运行 `ci.yml` 始终先做全量。勾选 `benchmark` 可在同一检出再运行一次 `review` 对照，须已有匹配的全量推送记录。比较两个步骤和各子命令用时，注明是否命中编译缓存。整个工作流用时包含双份验收，不能当成常规增量耗时。
5. 离线入口 `python scripts/clean_gate.py --studies-from SHA` 只复查本地祖先、输入和工作树，不联网验证运行记录。仅在已核实对应完整重放和环境后使用，不能据此标注新的全量验证。没有依据时省略参数。手动对照和自动验收均不发布网站。

### 构建缓存与研究复算

[Lean 构建缓存](../.github/actions/lean-build/action.yml)只存 `.lake/build`。只有上游 `main` 的推送通过全量验收才能保存。默认分支缓存可能被其他工作流读取，切勿加入原文、密钥、运行记录或网页。

- 上游 `main` 非文档验收与手动 Pages 可以恢复精确匹配的编译产物。键包含系统、架构、工具链、Lake 配置、模块树、工作流和本地 Action。
- 同仓库且目标为 `main` 的 PR 仅在合并预览与基线的上述构建输入相同时尝试恢复。Fork PR、其他目标分支与手动冷构建均不使用该缓存。输入不同或缓存未精确命中时从源码构建。改动工作流后的首次运行也可能需要冷构建。
- PR 不执行缓存保存步骤。[GitHub 的缓存隔离规则](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching)允许 PR 读取默认分支缓存，PR 自身作用域的缓存不能供 `main` 恢复。精确键不证明来源，合并后仍独立验收，Pages 不读取 PR 提供的报告或网页。

缓存命中后仍执行相应级别的检查。需要独立冷构建时，从 `main` 手动运行 [Verify](https://github.com/lean-cn-law/lean4terms/actions/workflows/ci.yml)，勾选 `cold`。比较两次全量运行中 `Report replay digests` 的文件摘要，忽略运行目录的时间戳。若结果不同，暂停发布并核对提交、工具链和输入。

当前组合研究默认按可用处理器数最多并行四个任务。协议逐份导入，证书按实际输出的 `GuardBatch` 分段，各段独立运行 Lean 并检查公理，按原序合并后再次检查全部定理。长表达式限制同时执行的数量。内存紧张或需要对照时，将 `LEAN4TERMS_JOBS` 设为 `1` 后运行 `python scripts/clean_gate.py`，可选范围为 1 至 4。单任务使用整份证书。两种方式都保留原始 `discovery.lean`，分段调用的输入和输出摘要见本地研究验收记录。

## 运行前检查

- 在允许外部工作流运行前审查整个差异、提交历史和最近一次变更。特别检查工作流、依赖与构建钩子、Lean 元程序、生成器、外部 URL 和生成文件。没有可信隔离环境时仅做人读审查。不要在带有私密缓存的主工作树执行外部代码。
- PR 验证使用 GitHub 托管临时环境、只读仓库权限和关闭持久凭据的检出。不向外部代码注入密钥。避免用高权限事件检出和执行外部代码。只在维护者已审计的 main 上手动构建和发布，部署任务和普通验证分开。贡献者提供的预构建网页、证明日志和附件不能直接进入 Pages。
- [文件筛查](../scripts/check_contribution.py)按变化序号报告，不回显匹配内容。PR 使用目标分支版本的脚本，对合并预览与基线作比较。工作流本身也能随 PR 变化，须先审阅。首次引入该脚本的变更需要先让受信任基线具有脚本，再使用该 CI 步骤。
- 每次公开前，另查完整历史、未跟踪和忽略材料、第三方权利、人工授权与部署提交。日志只能证明相应输入和当次运行。变更后重新验收。参考 [GitHub Actions 安全使用指南](https://docs.github.com/en/actions/reference/security/secure-use)。

## 仓库设置和代码约束应分开核实

2026-12-15 的只读检查显示，默认工作流令牌为只读，禁止 Actions 创建或批准 PR。Issues、Discussions 和私密报告已开启。main 当时未受分支保护，外部工作流审批策略为首次贡献者。以 GitHub 实际设置为准。

建议维护者按以下顺序评估，本文不改变远端设置。

1. 在 [Actions 设置](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository)将外部 fork 运行审批扩展到所有外部贡献者。先审查差异再允许运行。单独检查 Pages 环境只允许 main 发布。
2. 在 [main 保护规则](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)要求 PR、最新提交的验证成功、清除过期审批并禁止强推与删除。先确认真实检查名和具备权限的评审者。只有一名维护者时，先落实第二名可评审人员或明确维护者操作流程，避免无人能合并。
3. [CODEOWNERS](../.github/CODEOWNERS)仅发起维护者评审请求。只有实际配置了对应保护规则，并具备足够的评审能力时，才能宣称已强制独立批准。代码审查与条款语义复核仍分别记录。

## 旧讨论与报告交接

维护[中文首页](../README.md)和[英文首页](../README_EN.md)时，两种语言的手写说明要一起审阅。按[资料索引](sources.md#如何更新)同步生成区。旧的 [README.zh-CN.md](../README.zh-CN.md) 保留章节导航。移动入口时也要检查站外的 Issue、评论和书签，逐条确认目标页与锚点。引用历史版本时保留原始版本标识。修正链接须保留他人的署名和判断。

有新依据时在原讨论记录版本和证据变化。已由报告承接的部分指出对应章节和遗留条件。决定归档时保留原链接和未决意见。关闭讨论不会改变复核状态。新报告的判断采用[报告清单](../research/reports/README.md)，沿用旧选题号的规则仅适用于原读本。

## Maintaining the original collections

For reusable properties, see the [rulebook and replay guide](../research/studies/analyzers.md). Bind typed inputs to existing interpretations, include alternative routes and unknowns, and run `uv run lean4terms analyze --check`. Keep company-specific rules in their own modules.

Start with a specific question and the clauses that could change the answer. Both trials lock the original package and Lean tree. Keep new studies separate and consult the [source map](sources.md) before proposing a change to a frozen file. The initial cases are examples. The checks follow identifiers and evidence links as collections grow.

- **US registry.** Record the official domain in `data/companies/` and the reviewed URL and scope in `data/agreements/`. Review each capture's dates independently. Bind the model's `domain_condition_id` and `domain_witness` in `models/registry.json`. Register its Lean declarations, audit, property and evidence. Add executable search, independent replay and Lean checks for new queries. Use `uv run lean4terms generate` to refresh derived records. Recheck affected evidence before updating its fingerprint.
- **China research.** In `research/china-platforms/evidence.json`, give each question its own case ID and link its version, passage IDs, Lean module and query IDs. Cases may reuse a version or module. Check new official hosts in `src/lean4terms/china.py` and add new searches and replay rules in `research/china-platforms/check.py`. Keep the module's theorem audits alongside the proofs.
- **Bilingual pages.** Add source names and translations in `web/locale.json`. Use `web/editorial.json` for registry articles and `web/china_research.json` for China research. Use as many explanatory steps as needed. A comparison is optional. When present, give each row one cell per header and optionally select a zero-based `highlight_row`. Check the generated case and source links in both languages.

- **Earlier reader selections.** Only select a study for the reader after recording its evidence and analysis. Use `research/publications/index.json` for that selection. Keep the Chinese analysis under the corresponding question heading in the relevant research report. Use `web/features.json` for company journeys, clause comparisons, topic assignments and reader stories. Map each published question to one report, either as an in-depth section or a related short note. Company studies reference those same IDs. Keep translations and bilingual rule summaries in `web/study.json`. After `uv run --frozen python scripts/publish_site.py`, check both languages from the company and topic directories. Only `public/` is the final Pages artifact. Do not commit generated pages.

The common gate checks the original collections and the thematic study. `uv run lean4terms coverage` reports combined counts for the two original collections, per-collection counts under `by_collection` and registry-specific evidence under `registry_details`. Publication requires a separate decision.

## 署名与来源 · Credits and provenance

`web/review.json` records references to existing discussion threads and opt-in contributor credits. Record independent review decisions separately in `research/publications/reviews.json`.

For an accepted contribution with explicit site consent, add a record to `credits` with `name`, `zh-CN` and `en` descriptions of the work and `consent` set to true. Include `question` to link a study question. Omit it for project-wide work. Verify permission first. Never commit private correspondence. Remove the entry if consent is withdrawn. The question and contributor page share the record.

## 独立复核与维护者操作

上文的分流、外部 PR 隔离和仓库设置适用于所有贡献。下列登记规则针对公众读本的选题。

1. 先搜问题编号、协议版本和同义说法。将重复线索链接到原帖，保留各自来源与不同解释。优先核对有具体反例的意见以及付款、账号访问问题。对照[复核指南](../CONTRIBUTING.md#recording-an-independent-opinion)，确认人审者未参与原分析，已说明利益关系和工具使用。存在影响独立性的关系，保留线索并另请无关人员复核。
2. 逐条核实官方版本、定义、适用对象、例外、期限和模型前提。记录一个可成立的例子与一个改变判断的对照。保存原作者和异议方的不同理由。意见不完整时向原帖询问，材料不足就维持待复核。匿名转述须经同意，私下回复或不能公开核对的材料不直接计入公开独立人审。
3. 在 `research/publications/reviews.json` 按时间追加决定，保留旧记录。写明此前提交和原文行、版本、对应规则和实际复验的命题。两种语言均记录原判断、证据、影响、复验结果和决定理由。原稿由 `base` 与 `previous` 定位。已核实的新材料改变模型或解释时，请复核人再确认修改后的内容。不要把旧意见迁到新输入上。
4. 运行专题核对及公开验收。改写只关联实际检验该改写的命题，不能凭存在证明就记入。涉及登记案例时，另按原登记流程处理。公开后回到原帖，给出依据、结果、修订记录和正文链接，说明哪些条件仍未确定，邀请异议。署名另征同意。
