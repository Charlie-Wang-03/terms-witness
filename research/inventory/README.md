# 协议全文盘点

## 百度企业研究

[通知与用户选择](../articles/baidu-notice/report.md) · [智能云改正与维护](../articles/baidu-cloud/report.md) · [候选问题与误报](../articles/baidu-notice/search.md) · [逐项复核](../articles/baidu-notice/review.md) · [复算说明](../articles/README.md) · [通知证据](../reports/baidu-notice.json) · [智能云证据](../reports/baidu-cloud.json)

[企业综合报告](../articles/baidu/report.md) · [网盘会员与续费专项报告](../articles/baidu-netdisk/report.md) · [搭子训练与许可专项报告](../articles/baidu-dumate/report.md) · [逐节证据](../reports/baidu.json) · [网盘证据](../reports/baidu-netdisk.json) · [搭子证据](../reports/baidu-dumate.json)

[百度协议覆盖与官网缺口](baidu-coverage.md)逐版列出十一个目录中的十七份文本，含百度搭子 DuMate 的服务协议、个人付费及续费、隐私政策。每份文本由[独立协议](../../Lean4Terms/Corporations/Baidu)和[组合证明](../../Lean4Terms/Analysis/Baidu)核对条件、例外和不同解释。另通过[账号与产品选段](../articles/baidu/evidence.json)及[支付与时间选段](../articles/baidu-netdisk/evidence.json)复算专项问题。文库限所见帮助页。文心与文心一言分列版本，不推定新旧文件同时约束同一订单。[早期留出研究](../holdout/Baidu/Account/CN/UserAgreement/Observed20261213Hbfc673b3.rules)保持封存。与本次账号正文对照时，排除页面题名和页脚，仅忽略空白，文字相同。两次抓取及提取方式不同，不据此宣称发生了协议修订。

在仓库根目录用 `python scripts/company_index.py Baidu` 查版本及正文。运行 `lake build` 后，用 `uv run --frozen python research/articles/baidu/replay.py` 对照独立枚举与 Lean 的逐项输出。三组输入分别改变处分及关联事实、技术差错与其他例外、指令和取消的相对时刻。有限复算不能代替 [Lean 全称证明](../articles/baidu-netdisk/Settlement.lean)或人对原文解释的复核。

全库搜索与固定样本共用原有搜索程序。若条件表超出预算使前一批的检验延后，全库入口按 Lean 中实际验证的表号核实归属，记录变动并拒绝遗漏或重复。超出预算的表仍然不算通过。

## 字节跳动企业研究

**企业综合报告**　[字节跳动产品协议体系研究——九款产品的授权范围、责任分配与救济条件](combined-remedies.md)

**企业专项报告**

- [火山引擎账号注销与后付费结算研究——计量截止、延迟出账与结清证明](../articles/account-cutoff/report.md)
- [剪映付费素材的商业使用研究——素材许可、会员权益与书面同意](../articles/commercial-assets/report.md)
- [火山引擎产品协议与官网条款研究——责任限制的并行适用及例外范围](volcengine-liability.md)
- [字节跳动内容产品协议研究——作品许可、第三方复用与维权委托](creator-rights.md)
- [西瓜视频内容治理条款研究——作者纠正、记录保存与传播限制](content-governance.md)

[十份主协议的版本与逐段索引](mainland-agreements.md)列出官方来源、证明覆盖与复算方法。账号收回、软件许可、退款和自动执行的对照论证见综合报告附录。

## 从原文到证明

从一份完整的留存文本出发，可以看到哪些段落被研究过，哪些从未进入选段，以及一段原文可能关联多少条旧记录。这里的“触及”只要求字符区间相交。要判断规则是否真正进入 Lean，还要逐项核对条件、例外、主体、对象和证明的实际依赖。

[剪映和火山引擎](editing-cloud.md)新增六份独立合同，含素材授权、付费与自动续费、官网服务、产品服务和账号注销。按版本选择协议，可直接核对正文位置、规则与专项证明。

## 从两份主协议读起

[独立 Lean 协议与证明](agreements.md) 使用下列两份初读的正文位置。全文盘点仍按旧选段统计，独立协议另报逐条建模与专项证明。

- [豆包用户协议 · 2026-09-17 生效](../../corpus/ByteDance/Doubao/CN/UserAgreement/Effective20260917H4741956f/reading.json) 的 14 章中，原有选段只触及第 1、2、6、9 章的正文。比如 B01 处理的是 2.2.3 中依赖输出的后果。它不能回答 2.2 的用途限制与 9.1 的权利归属如何共存。还应区分 9.2 的授权对象。2.5 中任务指令之后的两段无编号提示也应分开核读。
- [抖音用户服务协议 · 2026-02-20 生效](../../corpus/ByteDance/Douyin/CN/UserAgreement/Effective20260220H12e8d0a1/reading.json) 有 16 章。旧选段 D19 一次横跨 5.3 的引导语和 9 个子项。相反，D13 至 D16 都触及 3.12，并延伸到下一章标题。前者不能自动算作十项规则已经建模，后者不能给第 4 章正文增加四次覆盖。第 12.2 条的期限终点还要联读具体单项协议。
- 豆包 12.5、抖音 13.2 指向含未成年人素材的发布行为。直接按章排除未成年人条款，会遗漏可能约束成年发布者的内容。初读中的“混合适用”专门保留这类线索。

以上均为初读问题，尚待独立语义复核。不能据此断言存在违法、冲突或可利用漏洞。

## 如何查阅

在根目录执行。前六条只读取元数据。版本代号可以换成目录中的完整路径或版本 ID。

```sh
uv run lean4terms inventory
uv run lean4terms inventory --markdown
uv run lean4terms inventory B --clause '5.2.2(22).iii'
uv run lean4terms inventory D --unselected
uv run lean4terms inventory D19
uv run lean4terms inventory CT --clause '@14834'
uv run lean4terms inventory --full-source --check
uv run lean4terms inventory --reader --check
```

- 默认给出逐版本统计。指定版本查看整份清单。条号查询包含下级编号和有明确上下文的续段。同号以 `@起点` 区分。旧选段可使用组合研究编号、中国专题 passage ID、早期 source ID、`prior.M24` 等历史记录。查询返回每个交集的起止、来源范围、摘要和可追溯的相关记录。
- `--markdown` 输出无原文的逐版本索引、最长正文位置、重点待查位置和各份已登记协议的逐条核读表。合并表中的计数随数据生成。核读表单列外部材料、适用性、初步角色和需要验证的问题。
- `--full-source` 需要被忽略的原始响应和提取文本，重建全部结构并逐项比对。`--reader` 额外生成仅限本机的 `.cache/inventory/index.html`，可搜索原文、展开旧选段、按未选正文或外部线索筛选。目录含第三方原文，不得加入仓库或站点。阅读器只嵌入转义后的文本，浏览器不需要网络。
- 只有重建时使用 `uv run lean4terms inventory --regenerate --check`。它会重写生成的结构文件。先对照留存件审查 [边界和疑点](profiles.json)，再核对变动。若核读锚点已失效，必须重新读对应文本，不能只更新摘要。用 `uv run python research/studies/check.py --full-source` 联查抽取、来源、历史比较与 Lean。无私有语料时去掉最后的参数。

## 材料边界和缺文

[在研版本目录](../studies/catalog.json) 按公司、产品、地区、协议、版本列出留存件。另纳入微软服务协议 2025 年生效的历史 PDF，代号 MSA25。公告、帮助页、隐私政策、服务协议和历史版本分列。字节跳动大陆组与 USDS 美国组分别核算。火山指火山引擎。当前目录不能作为集团全部产品或现行有效协议的分母。观察时已取得、但标注生效日仍在未来的版本单列看待，包括 2026-12-16 的 TPC 及 2026-12-18 的 CL、CQ、LP。

|线索|当前能核实的范围|仍需取得或核对|
|---|---|---|
|豆包 1、2、3、4、5、7、12、13 章|G、GA、DB 可回查对应候选材料|工作任务、账号与隐私的版本是否相符，云盘、AI 分身、企业场景、侵权投诉、备案、公约、各端开源声明等外链|
|抖音 1、3、4、6、8、12、13、14 章|I 是隐私政策候选|企业机构账号、注销须知、社区规则、标识公告、投诉指引、单项服务、公约和备案所对应的实际版本|
|Epic 商店赠礼|GiftRoute 的 supplements 登记两页在线参考|公告和退款例外帮助页均缺可逐段回放的留存全文|
|微软服务协议|新旧协议本身可比|更新说明页仅登记链接，不能代替两版协议|
|豆包隐私政策 G、飞书隐私政策 FP|1.11 和 1.18.1 各有重号|保留原号和独立位置，核查标题与正文关系|
|DB、FS、FP、CT|有跳号或跨章编号异常|例如 CT 在 16.3 后显示 14.4。核对来源排版及提取方式，不能补号或推断删改原因|
|TRAE 轻享版 LP|6.3.1 至 6.3.3 同块连排，已单独定位|核查共同引导语和例外范围|

## 如何解释数据

1. 每个版本目录的 `outline.json` 由留存件生成。每行依次为起点、终点、结构类型、规范化编号、HTML 列表深度和该段 UTF-8 的 SHA-256。区间使用规范化文本的 Unicode 码点，左闭右开，保留间隙空白。以版本、位置及摘要联合定位。章节和条号供导航，编号不代表推定的规则优先级。
2. 结构单元包括网页外围、目录、题名、日期、标题、附件入口和分隔。扣除这些版面单元后，正文按编号、子项、无编号段、表格行首和其余单元格计数。正文也会含定义、提示和共用引导语。PDF 存在跨页断行，网页可能有重复表头、合并单元格、无障碍文本或截断的图像说明。西瓜的渲染留存件、飞书内嵌文本和 PDF 分别处理。字符还原无法证明网页视觉关系、图片、外链、动态状态或客户端另行提示已完整取得。
3. `reading.json` 以起点为键，依次为段摘要前缀、初步角色、适用域、主题、待查问题、外部线索。个人候选、组织场景、未成年人或监护人、混合适用、结构说明均保留。`@代号` 只提示本库有候选材料，不推定自动并入或同时适用。其他文档保留结构位置，未逐项复核。
4. `unselected` 表示正文与旧选段无交集，`selected` 可能只有局部交集。每条命中单列 whole、partial 或 layout。多个来源触及同一单元只计一次。相关解释、分析、模型、登记声明和专题查询用于回查。`related_model_pending` 表示仍待逐项确认。结构盘点不会自动给段落贴上已建模、已证明或法律结论的标签。
5. 无缓存校验覆盖版本身份、目录双向匹配、边界、连续性、各版笔记与单元哈希的绑定。豆包和抖音两份主协议另核编号序列。binding 将切分配置、单元和旧选段一起摘要，帮助发现过期映射。它无法独立验证服务器响应或替代完整来源核对，也无法判断切分和解释是否正确。

## 跨协议规则的独立复算

[复算程序](paired_rules.py)只读取本次导出的 Lean 规则及公开版本目录。先在仓库根目录运行 `uv run --frozen python research/studies/check.py`，打开命令输出目录中的 `execution.json`，查找 `paired_rules`。单独复算时运行 `uv run --frozen python research/inventory/paired_rules.py <导出目录>`，将最后一个参数替换为该次含有 `agreement-*.json` 的目录。复算程序核对输入版本和导出规模，记录实际文件摘要。手工提供的文件需先与同一提交的导出核对。

| 对照 | 固定的条件 | 改变的条件 |
| --- | --- | --- |
| [参与方式](../../Lean4Terms/Analysis/ByteDance/Participation.lean) | 同一条文、主体与行为 | 在触发条件的所有三值组合下，比较直接实施、允许和协助 |
| [许可范围](../../Lean4Terms/Analysis/ByteDance/ConsentScope.lean) | 区分信息使用与一般行为 | 检验书面许可的作用域及事先许可、法律允许是否传递到各行为 |
| [损失限制](../../Lean4Terms/Analysis/ByteDance/CloudLossAllocation.lean) | 同一服务、损失与冲突，固定适用及顺位前提 | 对特殊违约、另有书面约定及官网条款让位分别取是、否、未知，复算[修订前后的变化](volcengine-liability.md) |

计数单位是某项检查下的一组输入。参与方式与信息使用以条款内的行为为单位，普通行为逐规则枚举，损失限制按三项条件的组合计数。`loss_transitions` 单列合并后的限制适用性怎样变化。不同检查可能复用事实，不能用输入数估计缺陷数、发生概率或条款覆盖率。复算使用独立的三值求值程序，证据仍来自同一份形式化翻译。解释是否忠实须另行审查。
