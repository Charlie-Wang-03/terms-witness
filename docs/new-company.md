# 从一家企业开始研究

立项先写下要检验的现实损失、最强反证和验证改写的价值。[案例调查](../research/disputes/README.md)若只有法院节录，可先做局部专项，保留未知主体。仅当新企业材料能解决现有材料回答不了的问题时扩大目录。

接手时先找已经存在的版本、解释和证明。选择一项可能失败的保障，沿同一个主体的同一次行为，查清哪些产品规则会改变结论。第一份成果可以是排除一项疑似冲突。

## 先盘点，再决定是否新增

在仓库根目录用 Python 3.12 运行。前两条分别查看主目录和封存样本的分布、指定企业的已有研究，第三条查询已经写入报告的论证。

```sh
python scripts/company_index.py
python scripts/company_index.py Alibaba
python scripts/trace_reports.py --impact T
```

企业键取自[版本目录](../research/studies/catalog.json)首段。查不到键时，检查别名、其他地区、曾用名和[两轮](../research/holdout/sources.json)[样本](../research/transfer/sources.json)。封存样本可以帮助定位原始问题。要建立新模型，应另行核对实际版本，保留首次输入与结果。未命中报告只能说明尚未登记相应引用。

| 现有材料 | 接下来做什么 |
| --- | --- |
| 只有历史研究、新闻或帮助页面 | 核对官方文本及引用关系，区分背景材料与合同依据 |
| 已有同一文档同一版本 | 复用版本号和目录，补充未覆盖的条款、解释或性质 |
| 已有独立模型 | 检查解释、例外和证明实际依赖，优先研究跨条款后仍缺失的推论 |
| 同名协议已换版 | 保留旧版，单独登记新版，比较哪些结论受限于原有条件 |

## 从一份协议扩展到产品矩阵

1. **画清关系。** 区分集团、签约主体、服务提供者、实际控制者与权利人。分开地区、个人或组织身份、年龄、付费状态与适用期间。产品共用登录方式，仍要另证授权、债务或处置结果能否传递。
2. **提出可反驳的主张。** 写出所需保障、触发事件、最强反解和能够改变判断的证据。把主协议、附属规则、优先条款、流程说明分别放到对应环节。明确哪些版本未取得或未纳入。
3. **先验证最小范围。** 完成[一份协议的登记和独立建模](formalization.md)。确认见证能成立、反例能重放、原文能回查后，再沿明确的引用或共同事实增加下一份协议。无依据的共享条件保持未知。
4. **比较组合前后。** 固定主体、事件和时间，说明新增规则改变哪项结论。区分确定覆盖、解释分歧和执行事实缺失。只有单份文档无法推出的新判断才值得发展为矩阵层面的主张。
5. **选择正文。** 按[写作与验收指南](report-writing.md)确定企业综合、企业专项或跨企业专题。保留未覆盖与被排除部分。先完成论证，再决定是否产生新报告。

## 在网站查证

[主目录](../research/studies/catalog.json)的每个企业自动获得独立的中英文协议与证明页。它们从版本、独立与组合证明登记、报告证据中生成。选段与早期研究列出引用该版本的相关模块。同一模块可能涉及多个版本，不能据此推定每条定理都适用于该文档。只参与封存试验的企业单列在接手命令中。网站的企业研究页按报告和证据索引分区，不会为缺少研究稿的企业虚构报告。

新增报告时在[版面设置](../web/journal.json)的 `groups` 登记企业键和中英文名称。可在 `products`、`documents` 补充中文显示名，缺省沿用目录名。确有逐段解读需要时，在 `indexes` 中追加带独立短名和企业归属的索引稿。普通企业页不需要手写索引。索引不计为报告。维护[报告清单](../research/reports/README.md)后按[复现指南](README.md#reproduce-a-result)同步摘要、生成网站和核验。

验收时从企业页进入版本页，核查文档日期的含义、原文链接、模型登记和引用该版本的章节。再从章节逆向核对定理和选段。两个方向都能定位到同一版本后，按[协作指南](agent-research.md)记录未解决的问题。

## Starting a company study

Run `python scripts/company_index.py` from the repository root, then pass a company key to inspect its editions, agreement models, report sections and frozen trials. Establish the contracting parties and a falsifiable claim before extending coverage. Follow the [formalization guide](formalization.md) for a new edition and the [editorial criteria](report-writing.md) for a report. Keep the historical trial inputs intact.
