# 项目治理 · Governance

Lean4Terms 由 [LEAN-CHINA-LAW 开源社区](https://github.com/lean-cn-law)托管，研究企业协议及平台规则在不同解释下能推出什么。项目接受代码、证明、原文定位、解释异议、行业说明及研究写作方面的贡献。

## 责任与决定

[Yichuan Wang (@Charlie-Wang-03)](https://github.com/Charlie-Wang-03) 是发起人兼主要维护者，负责研究方向、形式化模型、工具链和发布维护。组织所有者管理组织权限，项目维护者依据仓库权限和下表分工处理研究与发布。[CODEOWNERS](.github/CODEOWNERS) 用于请求代码审阅。拥有管理权限或通过代码审阅均不能代替独立语义复核。

| 事项 | 谁作判断 | 留下什么依据 |
| --- | --- | --- |
| 条款与模型的对应 | 研究作者提出，独立复核人核对 | 版本、定位、解释、替代读法和利益关系 |
| 推导、反例与修订 | 贡献者复现，维护者审查 | 非空前提、对照、证明范围、未决项和实际运行结果 |
| 争议与更正 | 维护者整理相反意见 | 在对应章节或原讨论中说明采纳、排除、保留分歧或待补证的理由 |
| 合并与公开 | 有相应权限的维护者执行 | 经审查的提交、来源和许可边界、验证结果与人工批准 |

有合并权限的维护者可以接收标明边界的研究草稿。作者不能独立复核自己的解释。企业说明须区分个人意见与获授权的正式说明。重要企业结论需独立语义复核、必要的专业法律审查和明确发布批准。证据不足时保留草稿或分歧。对决定有异议可在原讨论附上新依据，涉及隐私或项目安全请走[私密渠道](SECURITY.md)。

## 贡献与署名

按[贡献指南](CONTRIBUTING.md)提交一条有依据的纠错、补充版本定位或复现反例，都可以参与研究。Git 保留提交者与作者记录。报告引用按实际作者、章节和版本标注，沿用已有成果时保留出处。网站另行展示姓名须经本人明确同意，维护者受理更正和撤回。社区托管不改变既有贡献归属，也不表示其他项目或企业认可某项结论。

## 新维护者与交接

有意持续维护一项研究或工具的贡献者，可以在已有 PR 或 [Discussions](https://github.com/lean-cn-law/lean4terms/discussions) 提出负责范围，附上可复算的贡献和已知利益关系。现有维护者与本人确认职责、审查边界和可投入时间，再按实际需要授予权限。代码审阅、研究复核和部署可分开承担。

职责变更时，交接双方对照[研究输入与核验命令](docs/agent-research.md)，列出仍需复核的解释和未决修改，更新本页和审阅路由，核对实际权限。未获得授权前不代表企业、组织或其他贡献者发言。不得在交接中传递私人凭据或整份受限语料。

## Attribution and decisions

The [LEAN-CHINA-LAW community](https://github.com/lean-cn-law) hosts Lean4Terms. [Yichuan Wang](https://github.com/Charlie-Wang-03) is the Founder & Lead Maintainer. Organization owners manage organization access. Project maintainers handle research decisions and releases within their permissions. Contributors can propose stewardship of a research area or tool through a PR or GitHub Discussions. Agree on scope, review responsibilities and access before assuming a role. Preserve authorship when responsibility changes.

Maintainers explain decisions in the relevant thread or report. Conflicting readings remain open when evidence is inconclusive. Code review, independent interpretation review, legal assessment and publication approval are separate decisions. Authors and automated tools cannot provide independent human review of their own work.

Use [CITATION.cff](CITATION.cff) for software attribution. For reports, credit the authors of the work you used and cite the section and revision. Separate website credit is opt-in under the [contribution guide](CONTRIBUTING.md).
