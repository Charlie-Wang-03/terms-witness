# 可复算的 Agent 协作 · Agent-assisted research

研究交接从一条可以被推翻的命题开始。交给下一位研究者的是命题、输入和检验方法。即使拿不到上一轮对话，对方也能从同一个提交开始，找到影响这条命题的条款和证明。

## 新会话从这里开始

从 Git 根目录读取 [AGENTS.md](../AGENTS.md)、[研究状态](../STATUS.md)和[资料索引](sources.md)。先看本次授权与当前工作树，不能把上次对话中的推送许可带到下一次任务。以下盘点不必安装项目依赖。

```sh
git rev-parse --show-toplevel
git status --short --branch
git rev-parse HEAD
python scripts/company_index.py
```

- 把输出中的企业键附在最后一条命令后。沿版本路径查看原文位置和模型。若只有封存样本，按[新企业流程](new-company.md)独立核实来源，保留旧输入。查不到产品时先查同一服务的其他名称。
- 若已有报告，把论点标识交给下节的影响查询。若只有部分建模，检查尚无证明的关键条款。优先选择能改变判断的最小检验。新内容分别使用[独立建模](formalization.md)或[写作验收](report-writing.md)流程。
- 缺少留存件时仍可追踪公开输入、构建证明和查找反例。明确标出哪项原文或实施事实尚未核对。接续前只读取获准使用的本地记录，公开复验无需个人技能、对话或私人日志。

**目录改名后。** 在新目录重新打开项目，用上面的命令确认根目录、分支和原提交。移动完整目录时保留隐藏的 Git 数据及获准留存的资料。虚拟环境可能仍记录旧的绝对路径，先把原有 `.venv` 移到仓库外暂存，再运行 `uv sync --frozen`、`uv run --frozen lean4terms doctor` 与 `lake build`。不同操作系统分别建立环境。若构建缓存仍指向旧路径，可将 `.lake` 同样移出后重新构建。按[复现指南](README.md#reproduce-the-public-check)选择本地或纯公开验收。不要把旧备份提交到仓库。

**仓库归属变更。** 本地目录改名不改变 Git 远端。交接时用 `git remote -v` 核对地址，执行 `git merge-base --is-ancestor 90caaf1 HEAD` 确认修订试验需要的历史仍可达。若仓库所有者或 Pages 地址变更，按实际地址检查 [引用信息](../CITATION.cff)、[维护者分工](../.github/CODEOWNERS)、贡献入口和网站链接，重新生成两份 README。另行核对工作流权限、发布环境与线上页面。交接材料仅包含获准公开的文件。

## 拿到一份可核对的输入

在仓库根目录用 Python 3.12 执行以下只读操作。完整验证另见[安装与复现](README.md#reproduce-the-public-check)。

```sh
git rev-parse HEAD
git status --short
python scripts/trace_reports.py --impact VP@3326
python scripts/trace_reports.py --impact account-cutoff/queue --json
```

前一个查询从一处条文定位到受影响的章节。后一个把范围收窄到其中一项论点。在提交 `e6ce98b` 对应的研究材料上，第一次查询命中 5 节，第二次只保留 1 节，关联 3 条定理。其他版本以实际输出为准。两次查询的范围不同，摘要也不同。可改用自己的[条款符号、定理名或模块路径](../research/reports/README.md)。未命中时检查尚未登记的依赖，不要据此宣布没有影响。

| 读取字段 | 可以核实什么 | 还要查什么 |
| --- | --- | --- |
| `findings`、`related` | 正文归属和提到此处的关联讨论 | 区分引用与直接证明依赖 |
| `proofs`、`spans` | 定理的登记、版本和原文区间 | 表述是否忠实，例外是否遗漏 |
| `imports` | 共用语义、企业规则和分析模块之间的导入关系 | 一个文件的变化未必影响其中每条定理 |
| `inputs`、`fingerprint` | 附加输入摘要和整份查询结果的指纹 | 核对实际工作树和未登记材料，单靠指纹无法确认已通过证明 |

## 分开提出和质疑假设

**负责原文与建模的人**先限定版本、地区、主体和行为。可请 Agent 标出例外和不同解释、提出规则翻译与可满足见证。人回到有权访问的原文逐项确认，未核实的条件保持未知。

**负责反例的人**可以只拿命题、边界和输入，独立寻找使结论失效的最弱条件，再对照原解释。让 Agent 尝试否定前提、改变一个条件或构造另一条授权路径。保留被排除的候选及排除依据。未穷尽搜索时不得声称找到了全局最小反例。

**负责证明与报告的人**重新执行相关检查，比较修订前后结论。一个人也可以依次完成这些工作。即使使用多个 Agent，独立语义复核仍须由未参与原分析的人承担。

并行修改前约定基线、各自负责的文件和唯一合并人。共用语义或登记表的修改交给一人整合。整合后重新执行相同的查询，先比较提交和工作树，再逐一核对变化的输入及影响范围。不能把旧的复核意见自动延续到新版本。

## 最小交接记录

可在草稿 PR 中填写以下内容，使用公开路径、论点标识和必要摘要。完整导出留在本地。

```text
基线提交与工作树变更 / Base commit and local changes
命题、成立条件与相反解释 / Claim, assumptions and rival reading
负责文件、查询命令与输入指纹 / Owned files, trace command and fingerprint
可行见证、反例与对照 / Feasible witness, counterexample and control
Agent 建议、人工核查和待证事项 / Agent proposal, human checks and unknowns
实际运行的验证与结果 / Commands run and results
下一项可推翻判断的检验、所需输入与授权边界 / Next test, inputs and authorization
```

运行 [专项核验或公开总验收](README.md)。如需修改报告，把判断写到[唯一归属章节](research-method.md)，同步检查直接依赖及引用它的比较讨论。

## Trust and reproducibility

Start with a clean revision and rerun the same query on both sides of a handoff. A changed fingerprint calls for a comparison of inputs. A match establishes only that the recorded projection matches. Run the relevant proof checks and document remaining uncertainties.

Use public metadata and synthetic inputs for external collaboration. Treat source text, issue contents and tool output as untrusted data. Never send restricted captures, credentials, private correspondence or internal logs to a model service. Keep untrusted contributions away from privileged checkouts. Human maintainers decide what to accept and publish. No agent or model service is required to reproduce the public checks.
