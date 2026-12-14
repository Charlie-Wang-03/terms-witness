# 字节跳动九款产品的主协议研究与逐段索引

中国大陆留存版本 · 2026 年 12 月 14 日 · 独立语义复核待完成

## 一、企业报告导读

[企业综合报告《字节跳动的协议体系》](combined-remedies.md)从作品去向、争议归属、许可范围和参与方式四个问题，追踪一项决定需要哪些证据。三篇企业专项报告可独立阅读。

| 要复核的判断 | 完整论证 |
| --- | --- |
| 产品协议排除的免责依据，能否由官网条款补回？ | [火山引擎的责任限制](volcengine-liability.md) |
| 推迟推广许可，会不会影响作者维权与他人复用？ | [从上传到维权](creator-rights.md) |
| 删除禁令与主动抵制义务能否同时履行？ | [从禁止传播到禁止删除](content-governance.md) |

下列三节保存另有独立结论的研究笔记。查原文和证明可直接进入[版本索引](#五版本条文与证明索引)、[组合证明计数](#组合证明怎样计数)或[复算方法](#复算)。

## 二、一份发送记录，能否证明收回账号的条件已经满足？

核对账号收回的期限，先要确定时钟从发送提示还是从用户收到提示开始。

[今日头条第 3.9 条](https://www.toutiao.com/user_agreement/)先写了连续超过六个月未登录使用等情形下，平台有权收回账号。随后规定事前提示，并从用户收到提示起，再观察六个月。假定用户曾正常启用账号，没有其他闲置事由，提示是在闲置第七个月收到的。此时，第一段期间已经过去，第二段期间才刚开始。

现在让甲乙两人的发送记录、观察时间和期间活动完全相同。二人都没有再登录或使用。甲已收到提示，收悉后六个月已满。乙从未收到。[`noSendOnlyDecision`](../../Lean4Terms/Analysis/ByteDance/ToutiaoAgreement.lean)证明，任何只读取“已经发送”的判断方法，至少会在这两人中判错一个。缺少收悉证据时，还要把结果留作未知。这一判断只涉及收到提示后的收回承诺，不能单凭它断言平台在其他依据下也无权处置。

[红果短剧第 2.9 条](https://web.qznovel.com/wap-hongguo/dr-agreement-v2-ad.html)在第一段也写了六个月，收到提示后却只写“一定期限”。把两份文本接入同一个计时程序会怎样？固定已收悉、期间未登录也未使用，按整月计，给红果的第二段期限取两个假设值。

| 收悉后经过 | 假设红果期限 | 今日头条收回承诺 | 红果收回承诺 |
| --- | --- | --- | --- |
| 4 个月 | 4 个月 | 尚未到期 | 到期 |
| 6 个月 | 7 个月 | 到期 | 尚未到期 |

两个方向都可能出错。[`uniformExactly`](../../Lean4Terms/Analysis/ByteDance/PublicationAndRecovery.lean)证明，对所有观察时点都能共用判断结果的必要且充分条件，是红果另行确定的期限恰好也为六个月。表中的四个月、七个月都是反例参数。它们不代表红果的实际期限。

若要使这项承诺可核查，提示中可以列明起算事件、到期时间、哪些活动会中止回收，以及收悉有争议时采纳什么记录。只补一个天数，仍然解决不了甲乙两人的区别。

## 三、同一项许可，能从一个产品带到另一个产品吗？

这里先问用户能否使用服务。至于平台能否使用用户的作品，另见[作品授权专项报告](creator-rights.md)。

把使用者固定为自然人，使用合法、符合其他前提，许可尚未撤销。只改变用途。[八份许可的对照证明](../../Lean4Terms/Analysis/ByteDance/ServiceLicenses.lean)把各版不同的“个人”“非商业”表述对应到同一项用途事实。

| 用途 | 抖音 2.4、豆包 2.11、剪映 2.4、西瓜视频 2.4、今日头条 2.6、红果短剧 1.6、扣子第九节 | TRAE 第六节 |
| --- | --- | --- |
| 已知非商业 | 一般许可适用 | 一般许可适用 |
| 已知商业 | 超出该项一般许可 | 该项许可未以此限制 |
| 用途不明 | 无法判定 | 该项许可未以此限制 |

`commonResultExactly` 给出这八项一般许可判断一致的精确条件。这张表不能回答某段代码能否出售、某首配乐能否用于广告，也不能排除专项合同另有授权。尤其是 TRAE 第七节，平台不主张输出所有权，仍可保留输入或输出中原有内容的权利。

更细的限制藏在访问方式中。[扣子第 5.4 条第（15）项](https://www.coze.cn/legal/terms)和 [TRAE 第 5.3 条第（15）项](https://docs.trae.cn/ide_terms-of-service?lang=zh)都将“任何手动过程”列入限制。若手动打开服务本身也落入该项，一次原本符合一般许可条件的普通访问就同时命中禁止。若结合周围的抓取、复制、监控等用语，把它限于特定提取行为，结果就会改变。

`sharedAccessBoundary` 逐一比较两种解释与两类行为。`manualCarveOut` 验证一种修订思路，明确排除通过产品正常入口进行的普通手动访问，保留对所列提取行为的约束。结论限于这一项。是否另有行为限制、何为正常入口以及一般许可中的守约条件如何判定，仍需核对。

### 平台能决定退款，用户就能要求退款吗？

在同一份扣子协议里，付款对象也会改变结论。第七节先写即时提供的服务金额如何处理，又把购买 Token 的退款决定留给平台。第八节则对 Token 写了不可退款的限制。

考虑一笔已经购买的 Token。若第八节只排除持有者当然请求退回的权利，平台仍可选择批准或拒绝。若它连平台主动批准也一并禁止，两段话只在拒绝退款时还能同时满足。[两种读法的证明](../../Lean4Terms/Analysis/ByteDance/CozeAgreement.lean)把平台决定与用户请求分开。零次获批的样本无法区分这两种解释，一次批准即可使二者分出差异。这里没有假定平台曾批准过任何申请。

修订时可分别说明未消费余额能否按面值兑现、原购买交易能否酌情撤回，以及法律要求退款时按何种规则办理。若第八节本意仅指余额兑现，两节谈的对象就不同，上述同一退款对象的假设也应撤回。

## 四、自动执行把哪一步留给了人？

[TRAE 第七节及 14.8](https://docs.trae.cn/ide_terms-of-service?lang=zh)允许分析两种同时存在的情况。系统可能未经人工确认执行，用户仍须设置防护、测试和监控。若尚不清楚某项操作是否符合指令，按指令授权的拟制结果可能无法确定，通用代执行功能下的后果承担条款却仍可能适用。详见[`uncertainInstructionMatch`](../../Lean4Terms/Analysis/ByteDance/TraeAgreement.lean)。后台是否保存了指令、权限范围和执行差异，决定了复核人能否区分这两条路径。

[扣子品牌升级公告](https://docs.coze.cn/coze-brand-upgrade-for-personal)涉及的 TRAE 轻量版另有[标明 2026 年 12 月 18 日生效的协议](https://docs.coze.cn/guides_terms-of-service)。以下仅检验这份待生效文本。第 5.6 条列出资金流转、身份或协议授权、账号安全、云设备高风险操作，并承诺自动暂停。第 16.3 条不保证识别出所有重要操作。

假设一项支付操作客观上属于第一类，却没有被识别。以操作本身为准，暂停承诺仍被触发。若额外加入“系统识别成功”这一前提，承诺恰好会在漏识别时失效。[`missedOperation`](../../Lean4Terms/Analysis/ByteDance/TraeLiteAgreement.lean)证明，在已知属于重要操作的前提下，这两种读法只有在确认识别成功时才给出相同结果。后一个前提是研究用的对照解释，不能从不保证识别直接推得。

复核一次执行至少要分开记录操作类别、识别结果、是否实际暂停和用户确认。`silentTrace` 区分“没有暂停记录”和“已证实没有暂停”。`eventAloneInsufficient` 进一步证明，即使确知未暂停，仅凭这一事实也不能决定是否违反了该条建模的暂停义务，仍需知道操作类别。这里没有对真实产品是否漏识别、是否发生损害或法律责任作认定。

## 五、版本、条文与证明索引

九款产品对应十份主协议。火山引擎的两份总约分别建模。表中每个产品名链接到官方页面，版本列指向本次使用的模型，定位表记录各段用途、解释疑点和外部文件。官方页面可能已经更新，版本身份请以同目录的 `source.json` 和 `outline.json` 核对。日期只按来源标签记录。最后一列合计单份协议与组合证明涉及的单元，数字指向单份协议证明，跨协议文件另见[组合证明计数](#组合证明怎样计数)。

| 官方正文 | 版本及模型 | 逐段定位 | 正文 | 含规则 | 说明 | 展开记录 | 专项触达 |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| [抖音](https://www.douyin.com/draft/douyin_agreement/douyin_agreement_user.html?id=6773906068725565448) | [生效 2026-02-20](../../Lean4Terms/Corporations/ByteDance/Douyin/CN/UserAgreement/Effective20260220H12e8d0a1/Agreement.lean) | [D](../../corpus/ByteDance/Douyin/CN/UserAgreement/Effective20260220H12e8d0a1/reading.json) | 145 | 139 | 6 | 795 | [59](../../Lean4Terms/Analysis/ByteDance/DouyinAgreement.lean) |
| [豆包](https://www.doubao.com/legal/terms) | [生效 2026-09-17](../../Lean4Terms/Corporations/ByteDance/Doubao/CN/UserAgreement/Effective20260917H4741956f/Agreement.lean) | [B](../../corpus/ByteDance/Doubao/CN/UserAgreement/Effective20260917H4741956f/reading.json) | 135 | 130 | 5 | 739 | [56](../../Lean4Terms/Analysis/ByteDance/DoubaoAgreement.lean) |
| [剪映](https://lv.ulikecam.com/clause/agreement/pro) | [更新 2025-08-29](../../Lean4Terms/Corporations/ByteDance/Jianying/CN/UserAgreement/Updated20250829H5fe246ae/Agreement.lean) | [U](../../corpus/ByteDance/Jianying/CN/UserAgreement/Updated20250829H5fe246ae/reading.json) | 154 | 144 | 10 | 701 | [53](../../Lean4Terms/Analysis/ByteDance/JianyingAgreement.lean) |
| [火山引擎服务条款](https://docs.volcengine.com/docs/legal-agreements/volcano-engine-termsof-service?lang=zh) | [生效 2026-12-03](../../Lean4Terms/Corporations/ByteDance/Volcengine/CN/Terms/Effective20261203Ha1335441/Agreement.lean) | [VT](../../corpus/ByteDance/Volcengine/CN/Terms/Effective20261203Ha1335441/reading.json) | 136 | 124 | 12 | 340 | [77](../../Lean4Terms/Analysis/ByteDance/VolcengineTerms.lean) |
| [火山引擎产品和服务协议](https://docs.volcengine.com/docs/legal-agreements/products-and-services-agreement?lang=zh) | [生效 2026-12-03](../../Lean4Terms/Corporations/ByteDance/Volcengine/CN/ProductsAndServices/Effective20261203He3912308/Agreement.lean) | [VP](../../corpus/ByteDance/Volcengine/CN/ProductsAndServices/Effective20261203He3912308/reading.json) | 117 | 111 | 6 | 323 | [32](../../Lean4Terms/Analysis/ByteDance/VolcengineProductsAndServices.lean) |
| [西瓜视频](https://www.ixigua.com/user_agreement/) | [生效 2025-02-15](../../Lean4Terms/Corporations/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/Agreement.lean) | [X](../../corpus/ByteDance/Xigua/CN/UserAgreement/Effective20250215H45e427b5/reading.json) | 142 | 135 | 7 | 797 | [56](../../Lean4Terms/Analysis/ByteDance/XiguaAgreement.lean) |
| [今日头条](https://www.toutiao.com/user_agreement/) | [观察 2026-12-13](../../Lean4Terms/Corporations/ByteDance/Toutiao/CN/UserAgreement/Observed20261213H25eb4da4/Agreement.lean) | [Z](../../corpus/ByteDance/Toutiao/CN/UserAgreement/Observed20261213H25eb4da4/reading.json) | 143 | 131 | 12 | 637 | [56](../../Lean4Terms/Analysis/ByteDance/ToutiaoAgreement.lean) |
| [扣子](https://www.coze.cn/legal/terms) | [更新 2024-05-10](../../Lean4Terms/Corporations/ByteDance/Coze/CN/Terms/Updated20240510H786ba6b8/Agreement.lean) | [CT](../../corpus/ByteDance/Coze/CN/Terms/Updated20240510H786ba6b8/reading.json) | 193 | 184 | 9 | 954 | [70](../../Lean4Terms/Analysis/ByteDance/CozeAgreement.lean) |
| [TRAE](https://docs.trae.cn/ide_terms-of-service?lang=zh) | [更新 2026-12-11](../../Lean4Terms/Corporations/ByteDance/Trae/CN/Terms/Updated20261211H073876b1/Agreement.lean) | [TRC](../../corpus/ByteDance/Trae/CN/Terms/Updated20261211H073876b1/reading.json) | 151 | 147 | 4 | 798 | [61](../../Lean4Terms/Analysis/ByteDance/TraeAgreement.lean) |
| [红果短剧](https://web.qznovel.com/wap-hongguo/dr-agreement-v2-ad.html) | [生效 2026-08-13](../../Lean4Terms/Corporations/ByteDance/Hongguo/CN/UserAgreement/Effective20260813H5a39740a/Agreement.lean) | [HG](../../corpus/ByteDance/Hongguo/CN/UserAgreement/Effective20260813H5a39740a/reading.json) | 161 | 152 | 9 | 901 | [61](../../Lean4Terms/Analysis/ByteDance/HongguoAgreement.lean) |
| 合计 | | | 1477 | 1397 | 80 | 6985 | 581 |

**另列版本。** [TRAE 轻量版](https://docs.coze.cn/guides_terms-of-service)按 2026 年 12 月 18 日标注的生效日单列。[模型](../../Lean4Terms/Corporations/ByteDance/TraeLite/CN/Terms/Effective20261218H6099b825/Agreement.lean)包含 193 个正文单元，187 个含规则，6 个保留说明，展开为 882 条记录。18 个单元进入[专项证明](../../Lean4Terms/Analysis/ByteDance/TraeLiteAgreement.lean)。它不进入上表的合计，也不能替代 TRAE 的主协议。

**版本空白。** 扣子取公开留存的 2024 年文本。现有证据不足以确定每名用户在品牌迁移期间实际接受的版本。今日头条只确认观察日期。剪映、扣子和 TRAE 的更新日期不能直接当作生效日期。登录账号相同、服务由关联公司提供或品牌发生变更，都不能单独证明同一份合同继续适用。平台外部规则、支付渠道、个别通知和另行签署的合同仍须逐一核查。

### 如何看待“覆盖”

- **原文位置。** 1,477 个正文单元都有独立声明。标题、目录、网页导航等结构位置另存。80 个不独立产生规则的正文单元保留理由，其中包括由下级分项继承的引导语。TRAE 第 5.3 条两个（13）分别保留。扣子第 16.1 条开头的条件残缺，模型保留待定条件，未替原文补入“违反”。
- **规则。** 1,397 个单元展开出 6,985 条记录。制作、复制、发布等动作会拆开，不同解释也会分别记载。`everyRuleHasWitness` 证明每条记录都存在能触发它的抽象输入。3,707 条带条件的记录含 6,130 处条件输入。`everyInputMatters` 固定其余证据，依次改变每处输入，验证规则能区分肯定、否定和未知。检验任选条件时，明确排除其他选项。该证明不能发现原文有而模型根本没有写入的条件，也不能保证所有输入现实可达。
- **具体性质。** 表中最后一列按有专项证明直接使用的正文单元去重，计入[单份协议](agreements.json)与[跨协议比较](combinations.json)，排除整份协议的通用检查。581 个单元进入了这类证明，占含规则单元的 41.6%，占全部正文的 39.3%，每个单元可能只检验了部分动作。其余单元保留模型与通用检查，不能据此宣称已逐条查清冲突。十份协议共 261 处外部引用，含重复指向，不能视为已取得 261 份配套协议。

逐段核对带来了哪些增量？在这 581 个单元里，516 个与[原有选段](README.md)没有任何字符交集。例如西瓜视频第 4.3 条的删除限制，只看原来选入的片段便容易错过。这个比较计量的是本库原有证据片段与证明的距离，无法用来估算独立问题的数量。

### 组合证明怎样计数

[企业综合报告](combined-remedies.md)和三篇专项报告引用了六组组合证明，也引用了部分单份协议的既有性质。下面仅核算六组组合证明的增量。这 32 项组合定理实际引用 470 个不同正文单元。按版本和单元去重，其中 32 个已有其他专项证明，438 个首次进入专项证明。轻量版、素材许可、会员协议、账号注销等单列文件不在此处分母内。

以下按问题区分两类证明。一类把同一个推断放到整组清单上逐项检验，例如一份书面许可是否会同时排除对允许、协助和直接实施的限制。另一类固定具体条款，改变事实或解释，比较下游结果。两类均用到的新增单元只计入“新增含具体推导”。19 项具体推导实际引用了 49 个单元，其中 13 个过去已进入其他证明。

| 主协议 | 原有专项 | 新增仅成组检验 | 新增含具体推导 | 当前专项 / 含规则 |
| --- | ---: | ---: | ---: | ---: |
| 抖音 | 15 | 40 | 4 | 59 / 139 |
| 豆包 | 15 | 38 | 3 | 56 / 130 |
| 剪映 | 7 | 44 | 2 | 53 / 144 |
| 火山引擎服务条款 | 7 | 66 | 4 | 77 / 124 |
| 火山引擎产品和服务协议 | 8 | 15 | 9 | 32 / 111 |
| 西瓜视频 | 23 | 32 | 1 | 56 / 135 |
| 今日头条 | 15 | 36 | 5 | 56 / 131 |
| 扣子（历史版本） | 24 | 44 | 2 | 70 / 184 |
| TRAE | 15 | 44 | 2 | 61 / 147 |
| 红果短剧 | 14 | 43 | 4 | 61 / 152 |
| 合计 | 143 | 402 | 36 | 581 / 1,397 |

计数可从[组合证明依赖表](combinations.json)复算。按下表列出的 13 项成组检验和其余 19 项具体推导分别对条款取并集，扣除[单份协议](agreements.json)和其他组合证明已用的正文单元。为避免把整组清单的引用算成对每一项的个别研究，投诉反证和并存原因两项也归入成组检验。

| 证明文件 | 归入成组检验的定理 |
| --- | --- |
| [损失与责任](../../Lean4Terms/Analysis/ByteDance/CloudLossAllocation.lean) | `cooperationSurvives`、`parallelCause`、`noGuaranteeStillRequiresConduct` |
| [账号及服务处置](../../Lean4Terms/Analysis/ByteDance/CloudRemedies.lean) | `siteUseBridge`、`storageBridge`、`noAutomaticCascade`、`complaintAlone` |
| [作品保护](../../Lean4Terms/Analysis/ByteDance/ProtectionMandate.lean) | 四项均比较具体条款 |
| [许可范围](../../Lean4Terms/Analysis/ByteDance/ConsentScope.lean) | `asymmetricExceptions`、`localExceptionsOnly` |
| [参与方式](../../Lean4Terms/Analysis/ByteDance/Participation.lean) | `indirectWitnesses`、`assistanceAcrossSystems` |
| [内容分类](../../Lean4Terms/Analysis/ByteDance/ContentClassification.lean) | `distributionRequiresClassification`、`sameDistributionDifferentErasure` |

这些证明的强度并不相同。逐项构造可触发的输入只证明该组合有见证。三值穷举覆盖给定变量的所有赋值，未枚举现实中所有合同、事件或证据。金额比较则对任意自然数成立。条文被引用一次，也可能只检验了其中一个动作。尚有 816 个含规则的正文单元没有进入专项证明。平台实际执行、独立语义复核及法律评价均须另行取证。

### 复算

在项目根目录用锁定环境运行。前四条从编译后的协议中提取规则，条号可替换为定位表中的字符起点。两条构建命令分别检查已有对照及六组组合证明，最后一条核对全部登记依赖。另有留存原件时，可在最后一条命令后加 `--full-source`。

```sh
uv run --frozen lean4terms agreement Xigua --clause 4.3
uv run --frozen lean4terms agreement Hongguo --clause 2.9
uv run --frozen lean4terms agreement Coze --clause '@8941'
uv run --frozen lean4terms agreement TraeLite --clause 5.6
lake build Lean4Terms.Analysis.ByteDance.ServiceLicenses Lean4Terms.Analysis.ByteDance.PublicationAndRecovery
lake build Lean4Terms.Analysis.ByteDance.ContentClassification Lean4Terms.Analysis.ByteDance.Participation Lean4Terms.Analysis.ByteDance.ConsentScope Lean4Terms.Analysis.ByteDance.CloudRemedies Lean4Terms.Analysis.ByteDance.ProtectionMandate Lean4Terms.Analysis.ByteDance.CloudLossAllocation
uv run --frozen python research/studies/check.py
```

可从输出里的 `targeted_properties` 进入对应定理。若认为某个反例不成立，最有价值的复核材料是能排除该输入的具体版本、条号、定义、例外或操作证据。
