# 从一份文本到独立的 Lean 协议

先用[研究方法](research-method.md)判断需要证明的是顺序、不变量、证据能否区分两种情形，还是修订前后的保障。只有案时节录时走[专项证据](../research/articles/README.md)，不要补造版本或默认确认法律后果。

目标是让一个版本能单独导入、逐段查证，且别人能从同样的输入推翻一项错误判断。要先选定研究范围，参见[新增企业](new-company.md)。以下路径均相对仓库根目录，环境与版本见[安装指南](README.md#reproduce-the-public-check)。

## 先区分研究对象

| 研究目的 | 入口与登记 |
| --- | --- |
| 让整份文本成为可独立导入的对象 | 本页流程，[独立协议登记](../research/inventory/agreements.json) |
| 证明两份或更多独立协议组合后的性质 | [组合证明](../research/inventory/combinations.json)，明确各自前提及连接条件 |
| 仅对一处争议给出专项模型 | [专项研究](../research/articles/README.md)，一份证据清单和同目录的单个 Lean 文件 |
| 扩展既有分析器或重放历史研究 | 按[组合研究](../research/studies/README.md)及对应登记维护，保留原始锁和首轮输出 |

已选段、已建模、已进入专项证明是三个不同判断。它们的分母各不相同。独立模型也可能保留外部文件缺失或暂不翻译的条文。

## 一、确定来源与身份

1. 经授权留存官方响应，记录原始入口、实际获取地址、带时区的观察时间、地区和语言。分别记录发布、生效和更新日期，未知值留空并在 `date_evidence` 说明理由。保留版本适用的主体及文本内例外。原始响应与提取正文分别计算字节长度和 SHA-256。
2. 新增版本的公共记录放在 `corpus/企业/产品/地区/文件/版本/` 下。键使用以大写字母开头的稳定英文名称。版本依次取明示生效日、更新日、观察日，前缀分别为 `Effective`、`Updated`、`Observed`，拼接八位日期、`H` 与版本指纹前八位。见[版本解析](../src/lean4terms/studies.py)。
3. 在[来源登记](../research/studies/origins.json)按 `企业/产品/地区` 复用或增加经核实的路线。直接获取时写 `host`，入口与获取地址必须完全相同。发生跳转时改写为完整的 `entry` 和 `target` 一对，含查询参数。同域换路径也须登记。默认用 `htmlparser_text_nfc_v1`，其他已支持的解析器在路线中显式写 `normalizer`。每条路线须有版本使用，不允许通配符、重复路线、无关域名或从页面自动授信。新增解析方式须实现并复核[提取](../research/studies/check.py)和[分段](../src/lean4terms/partition.py)，不能只改标签。
4. 参照[已有元数据](../corpus/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/source.json)填写 `source.json`。普通网页的 `id` 为 `agreement_id`、连字符和原始响应摘要前 16 位。必须渲染时采用渲染件摘要并另存原始响应、渲染证据及说明。在[主目录](../research/studies/catalog.json)把路径绑定到唯一的 `version_id` 和未使用的大写字母 `alias`。已有早期来源沿用原 ID，避免复制。地区与语言限现有研究范围。
5. 在有权访问留存件的本地环境里，普通响应和正文分别用版本 ID 加 `.html` 和 `.txt` 存于忽略的 `.cache/sources/`。渲染件另用 `.dom.html`。特殊解析器依各自协议处理。不得公开响应、全文、凭据或临时访问链接。

## 二、把位置与解释分开

- 在同目录的 `norms.json` 记录选段。每个版本至少有一个研究选段。编号由版本别名和数字组成。起点包含、终点不包含，按规范化文本的 Unicode 字符计数，摘要取该段 UTF-8 字节。条款键由归一化条号或标题、连字符和选段摘要前十位构成。写明主体、条件、规范类型、效果和例外。数据格式参见[真实选段](../corpus/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/norms.json)。
- 在[分段配置](../research/inventory/profiles.json)以别名登记正文范围 `body`，按需标记目录、标题起点与拆分位置。在正文之外保留页眉、导航等结构。首次构建前审查边界。
- 以下命令中的 `ALIAS` 换成真实别名。第一条只查公开登记，第二条读取指定版本的本地留存件并新建缺失的 `outline.json`，第三条复算比对。已有索引直接从第三条开始。单版核验不读取其他企业的原文，不代表全库来源核验。

```sh
uv run --frozen python research/studies/check.py --sources-only
uv run --frozen python research/studies/check.py --sources-only --full-source --edition ALIAS --init-outline
uv run --frozen python research/studies/check.py --sources-only --full-source --edition ALIAS
```

索引有差异时先确认版本、分段配置和解释位置。新文本另建版本。更正同版切分须审查受影响的全部定位，按[全文盘点](../research/inventory/README.md)重建并复查差异，不手改生成物。按每行起点填写 `reading.json`，依次为段摘要前 16 位、角色、适用域、主题、问题和外部线索。保留结构行。正文要交代为何纳入、存疑或排除。

## 三、翻译协议并提出性质

以[独立入口](../Lean4Terms/Corporations/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/Agreement.lean)和[分析模块](../Lean4Terms/Analysis/ByteDance/XiguaAgreement.lean)核对声明形状。复用结构，重新判断具体语义。

1. 在 `Lean4Terms/Corporations/` 下镜像版本路径，按实际制度拆分声明。每个非结构单元对应一个 `Clause`，以 `art` 开头或用 `paragraph_起点` 命名，绑定起点与摘要前缀。核对父段、适用条件、对象和例外。给出规则或无法翻译的具体理由。需要外部文件时显式保留依赖。
2. 用[通用语义](../Lean4Terms/Domains/Terms/Agreement.lean)区分义务、请求权、许可、禁止、权力和实际结果。未知保持未知，优先关系须有依据。竞争解释分别检验。版本入口 `Agreement.lean` 只导入 Std、基础层、领域层或本版本模块，提供带版本 ID、运营者和有序条款的 `agreement`。
3. 将专项分析写在 `Lean4Terms/Analysis/企业/` 下独立模块中，直接导入该版本入口。先证明 `witnesses`，再给关键非平凡前提提供可行见证、相反对照及真正检验主张的定理。说明量词、范围和未知输入。禁用占位证明、未经审查的公理及绕过内核的判定。只证明结构检查通过，不能回答条款间的实质问题。
4. 在[独立协议登记](../research/inventory/agreements.json)按别名填写分析模块 `module`、每条定理实际依赖的条款符号 `proofs` 和早期模型衔接 `adapters`。没有衔接时填空对象。整份协议性质可依赖 `agreement`，不得以此掩盖可定位的条款依赖。跨协议命题另建分析模块，在[组合登记](../research/inventory/combinations.json)用至少两个版本的 `别名.符号` 标明依赖。
5. 在[根导入文件](../Lean4Terms.lean)导入新增分析模块。保留 `Lean4Terms/Analysis.lean` 给原有模型与规则集。原始封存文件不得覆盖。根导入等已封存输入变化时，审查差异、计算变更文件的 SHA-256，只在[当前复算清单](../research/repair/replay.json)更新对应路径，并复核[修订实验](../research/repair/README.md)。不得批量接受未审查的摘要变化。

## 四、让其他人能推翻判断

```sh
python scripts/clean_gate.py --research ALIAS --plan
python scripts/clean_gate.py --research ALIAS
```

将 `ALIAS` 替换为协议别名。仅修改证明时可以指定完整定理名。按[研究专项验收](maintenance.md#verification)核对导出的条款与段落一一对应、所用术语及例外有出处、证明依赖与登记吻合。查看本次运行目录的 `execution.json` 和协议导出。改动组合搜索或冻结修订实验时，分别补跑 `uv run --frozen python research/studies/check.py` 或 `uv run --frozen python research/repair/verify.py`。有限搜索生成候选，须重放并经 Lean 核验证据。未命中只限于所选域。对照竞争解释、原裁决和修订后结果，说明哪一项新增事实能推翻结论。

有权读取留存件时，可用 `uv run --frozen python research/studies/check.py --sources-only --full-source --edition ALIAS` 单独比对该版本。按照[写作与验收指南](report-writing.md)定位唯一正文，交付时复用覆盖最终输入的专项记录。公开验收、独立语义复核和发布决定分别记录。

## Independent agreement checklist

Register the source route, edition, selected norms and segmentation profile. Reproduce the outline from the authorized local capture. Bind each substantive unit to its Lean declaration, provide feasible premises and register actual proof dependencies. Import the analysis from the project root and review changes against the frozen replay. Record interpretation review separately from kernel verification.
