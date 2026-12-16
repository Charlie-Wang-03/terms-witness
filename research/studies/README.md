# 从协议版本到 Lean 声明

本页说明主目录及组合研究。[资料索引](../../docs/sources.md)另列独立协议、封存实验、修订验证和网站发布入口。

`lean4terms lookup` 在本地读取证据和模型清单。它按已有引用关系检索，不会替研究者判断条款适用性。下面三种查法分别按产品、文件和一条规范定位。

```sh
uv run lean4terms lookup ByteDance/Volcengine
uv run lean4terms lookup ByteDance/Volcengine/CN/CancellationFAQ
uv run lean4terms lookup VC01
```

[百度账号与产品研究](../inventory/README.md#百度企业研究)按[产品与版本](../inventory/baidu-coverage.md)分别建立独立模型，另有跨产品证明和报告选段。查验处分范围、退款顺位或退订时点时，应同时核对[组合证明](../../Lean4Terms/Analysis/Baidu)及[报告专用证据](../articles/README.md)。

[字节跳动产品组合研究](matrix/README.md) 沿账号、交易、内容与数据四条路径，检查身份迁移、扣款顺序、分发许可和删除范围。美国版单列。

[火山引擎联合模型与研究报告](volcengine/README.md)给出生命周期、状态转换与条文对照，以及不同解释下的证明。

[通用分析器](analyzers.md)从已建模规则生成候选。`lookup` 返回的 `rulebooks` 可用于定位哪些分析器输入依赖该解释。

## 读一条证据链

1. 从[目录](catalog.json)找到企业、产品、地区、文件名与版本。目录用于研究归类。集团名称不决定缔约主体，同一集团下的账号、授权和法律义务也不能自动合并。
2. 打开[火山引擎注销 FAQ 的来源记录](../../corpus/ByteDance/Volcengine/CN/CancellationFAQ/Updated20260713H36a2fd47/source.json)与[规范表](../../corpus/ByteDance/Volcengine/CN/CancellationFAQ/Updated20260713H36a2fd47/norms.json)。在 FAQ 第 4 项，VC01 表示以往消费的账单可能延后出现。原文位置按提取文本的 Unicode 码点计，含起点，不含终点。
3. [解释](interpretations.json)把多个规范放在一起，注明采用的读法。[模型](models.json)列出 Lean 模块、解释、定理和改写检查。[分析](analyses.json)可以组合多个模型，也可以只登记尚未建模的解释。三种记录分别按各自的键解析，关联只看显式引用。
4. [组合证明](../../Lean4Terms/Analysis/ByteDance/DelayedBillRelinking.lean)导入关联账号条件和出账状态两个模块。在同一轮注销、以进入关闭状态代表处理完成的假设下，保持经过天数相同，只改变是否因延迟账单失败，重新关联的条件就可能有不同真值。第 45 天有具体见证，另有对任意不少于 45 天的证明。没有模拟重新申请、人工干预或真实服务。

查询返回的声明是所关联模块的复核范围。单条规范未必是每个证明的必要前提。按整份文件查询时，`registry` 和 `china_cases` 分列已有两套独立核验的材料。

## 新增或修订

以下说明针对既有组合研究模型。新企业先按[来源与独立协议指南](../../docs/formalization.md)登记，独立协议的证明入口导入根文件。只有扩展本节原有模型与分析器时才修改其统一导入。

- 在 `corpus/<企业>/<产品>/<地区>/<文件>/<版本>/` 放置 `norms.json`。新增来源放 `source.json`。既有[美国来源](../../data/versions)和[中国专题](../china-platforms/evidence.json)按原版本 ID 读取，避免重复维护。新增官方域名需在相应核验器中检查来源范围。
- 版本名采用明示生效日（Effective）、明示更新日（Updated）或观察日（Observed），后接 H 和版本摘要前八位以区分同日采集。完整身份以目录中的版本 ID 和来源记录为准。变更文本另建版本，不覆盖旧记录。发布日期、更新日、观察时间和未知值均保留原字段。
- 条款键由条号或标题与选段摘要前十位组成。同一选段拆出的不同规范在条款键下分别命名。短号如 VC01 用于兼容原索引，须唯一且不重用。解释使用含完整版本目录和条款键的引用。分别写清主体、条件、规范类型、效果、例外及未知事项。对有分歧的读法分别登记。
- [Foundations](../../Lean4Terms/Foundations) 提供通用语义。[Domains](../../Lean4Terms/Domains) 放跨企业可复用的业务定义。[Corporations](../../Lean4Terms/Corporations) 放特定版本的企业规则。[Analysis](../../Lean4Terms/Analysis) 组合规则并检验命题。单一文档的规则沿用证据目录，多协议分析用企业或专题及性质命名。在 [Analysis.lean](../../Lean4Terms/Analysis.lean) 导入模型，登记全部声明和可满足性见证。自动生成的代码只通过生成器更新。
- [阅读索引](../publications/index.json)单独选择文章，旧题号仅用于出版、翻译和复核历史。允许同一模型服务于多项分析。文章引用多模型分析时用 `model` 明确选出展示的模块。仅新增研究不要求增加页面。
- [换版比较](../versions/README.md)沿规范引用定位受影响的分析。来源、解释或证明有变化时，重新检查相关结论和复核状态。

## 核验

```sh
lake build
uv run lean4terms verify --all
uv run python research/china-platforms/check.py
uv run python research/studies/check.py
python scripts/clean_gate.py
```

前三项证明审计分别按原登记库、中国专题和组合研究核算。总验收包含三者。本地有完整留存件时，另执行 `uv run lean4terms corpus verify --mode full` 和 `uv run python research/studies/check.py --full-source`。核对摘要和选段无法代替独立语义复核、法律意见或发布批准。
