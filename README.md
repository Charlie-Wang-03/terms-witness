# Lean4Terms

**企业协议与平台规则形式化研究 · Formal Verification of Enterprise Agreements**

[中文研究站](https://charlie-wang-03.github.io/terms-witness/zh-CN/) · [English site](https://charlie-wang-03.github.io/terms-witness/) · [研究方法](docs/research-method.md) · [Repository guide](docs/README.md) · [参与贡献](CONTRIBUTING.md)

多份协议共同适用时，一份协议保留的权利，会不会被另一份协议的例外抵消？改写一条规则消除了冲突，又有哪些人失去了原有保护？

Lean4Terms 把特定版本的条款翻译为 Lean 4 中的规则，保留不同解释、例外和未知事实。我们搜索能推翻结论的条件，重放反例，再检验修订能否消除问题并保留原有权利。报告标明哪些判断已经证明、哪些依赖解释、哪些仍缺事实。

What can a set of agreements guarantee when their rules interact? Lean4Terms models versioned terms in Lean 4, searches for counterexamples and tests proposed revisions against the protections they should preserve. The studies cover selected mainland Chinese and US agreements. A proof establishes a result within its model. The interpretation, actual practice and legal effect each require separate evidence.

![Source passages, formal models, Z3 search, witness replay, Lean checks and review](assets/readme/workflow.svg)

<!-- research:begin -->
## 研究报告 · Reports

7 篇报告的 30 项论点关联 21 个文档版本、96 条不同的 Lean 定理。同一定理可以支撑多个章节。

| 类型 · Scope | 中文原稿 · Chinese text | Research question |
| --- | --- | --- |
| 企业综合 · Company | [字节跳动的协议体系：九款产品中的规则结构、权利配置与制度缺口](research/inventory/combined-remedies.md) | What follows a work or a payment across nine ByteDance products? |
| 企业专项 · Focus | [账号已经停用，欠费短信从何而来？](research/articles/account-cutoff/report.md) | Two zeroes cannot certify a final bill |
| 企业专项 · Focus | [剪映付费素材的商用许可困境](research/articles/commercial-assets/report.md) | How far does a commercial-use label go? |
| 企业专项 · Focus | [从禁止传播到禁止删除：内容治理条款的内在张力](research/inventory/content-governance.md) | When can an author resist circulation without deleting a post? |
| 企业专项 · Focus | [从上传到维权：字节跳动内容产品的授权链条](research/inventory/creator-rights.md) | What changes when a grant starts at publication? |
| 企业专项 · Focus | [火山引擎：一项责任限制如何在两份协议之间重新生效](research/inventory/volcengine-liability.md) | Can another agreement restore an exclusion? |
| 跨企业专题 · Comparative | [平台发出了通知，用户还有机会回应吗？](research/articles/notice-opportunity/report.md) | What makes a notice actionable? |

Across the repository, the [catalog](research/studies/catalog.json) lists 78 document versions. The [agreement registry](research/inventory/agreements.json) contains 14 standalone Lean models. A model may cover only part of an agreement. Report counts refer to cited evidence only.

<details><summary>实验与方法研究 · Experiments and methods</summary>

- [冲突归零，谁的权利变了？](research/repair/README.md) · Zero conflicts. Whose rights changed?
- [推翻第一个反例之后](research/reasoning/README.md) · After the first counterexample fails
- [一条例外能免掉另一项义务吗？](research/transfer/README.md) · Can an exception travel to another duty?
- [注册完成，包括哪些步骤？](research/holdout/README.md) · When is registration complete?
- [一份协议，哪些条款真的进入了证明？](research/inventory/README.md) · What reaches a proof?
- [两张相同的回执，两个删除结果](research/semantics/README.md) · One receipt, two deletion outcomes
- [有异议和已申诉，哪一步触发举证？](research/studies/discovery.md) · What triggers an evidence duty?

</details>
<!-- research:end -->

## 从报告追到证明 · Trace a claim

安装 Python 3.12 与 [uv](https://docs.astral.sh/uv/)。以下查询只用公开记录。省略最后一行的 `--impact VP@3326` 可检查整份报告目录。

```sh
uv sync --frozen
uv run --frozen python scripts/trace_reports.py --impact VP@3326
```

The query returns the affected sections and an input fingerprint. Add `--json` to inspect the source spans, theorem names and imported modules. This traces dependencies. Run the checks below to verify the proofs.

[版本与条款](corpus/) → [共用语义](Lean4Terms/Domains/) → [企业协议模型](Lean4Terms/Corporations/) → [推导与反例](Lean4Terms/Analysis/) → [报告与证据映射](research/reports/README.md)

## Agent 辅助研究 · Agent-assisted research

一个 Agent 可以沿条款定位提出形式化翻译。另一个可以固定同一份输入，寻找使推论失效的例外。接手者依据 Git 提交、证明依赖和输入摘要，复算争议点。人负责选择解释、审查证据并决定如何表述结论。

[复现一次研究交接](docs/agent-research.md) · [Agent instructions](AGENTS.md)

Use the trace as a shared, versioned brief. An agent can propose a formalization, another can challenge it, and a maintainer can rerun the checks without a chat transcript or a model API. Agents propose hypotheses. Lean checks formal proofs. Independent review requires a human.

## Reproduce the public check

Use [Lean 4.36.0](https://lean-lang.org/) and a Git checkout including commit `90caaf1`, the baseline for the [repair experiment](research/repair/README.md). After `uv sync --frozen`, run the same offline check as CI in a clean checkout.

```sh
python scripts/clean_gate.py --require-no-private-cache
```

The check validates evidence links, replays solver witnesses, builds Lean proofs, audits dependencies, tests the tools and generates both language editions. Open `public/zh-CN/index.html` or `public/index.html`. Logs stay under `artifacts/runs/`. The [reproduction guide](docs/README.md) covers individual checks, archived experiments and local source verification.

公开验收无需协议全文。本地已留存原文时运行 `python scripts/clean_gate.py`。有限搜索的结论受输入范围约束。当前报告为研究草稿，独立语义复核进展见[研究状态](STATUS.md)。

## 共同维护 · Contribute

- **开源贡献者**可改进形式化翻译、证明、搜索与复算工具。Developers can extend models, proofs and tooling.
- **企业相关岗位**可依据公开文件核实版本、主体和执行条件。Company practitioners can clarify public terms and procedures.
- **法律与行业从业者**可提出替代解释，复核结论成立的条件。Domain reviewers can challenge interpretations and test their consequences.

[贡献指南](CONTRIBUTING.md) · [维护与交接](GOVERNANCE.md) · [私密安全报告](SECURITY.md)

项目由 [Yichuan Wang (@Charlie-Wang-03)](https://github.com/Charlie-Wang-03) 发起并维护。Cite the software using [CITATION.cff](CITATION.cff). For a report, include its title, section and Git revision.

Original code and models use [Apache-2.0](LICENSE). Original reports use [CC BY 4.0](reports/LICENSE.md). [Third-party terms](THIRD_PARTY_NOTICES.md) remain with their rights holders.
