# 百度协议覆盖与官网缺口

[综合报告](../articles/baidu/report.md) · [网盘专项](../articles/baidu-netdisk/report.md) · [搭子专项](../articles/baidu-dumate/report.md) · [逐段模型](../../Lean4Terms/Corporations/Baidu) · [组合证明](../../Lean4Terms/Analysis/Baidu)

## 版本与正文

[通知与用户选择](../articles/baidu-notice/report.md)比较十七份文本，[智能云专项](../articles/baidu-cloud/report.md)另行检验改正期限、直接停服和维护免责。两篇共用[专项证明](../articles/baidu-notice/Notice.lean)，与独立协议、组合登记分别计数。[候选问题](../articles/baidu-notice/search.md)按代号列出规则枚举与例外对照，[复核表](../articles/baidu-notice/review.md)列出条号、相反解释与未明事实。全规则的局部穷举没有枚举任意条款间的全部组合。

范围为中国大陆成年个人用户。2026 年 12 月 15 日观察的十四份文本，加上 12 月 16 日从[百度搭子 DuMate](https://www.dumate.cn/)核对的三份文本，共十一个产品或账号目录、十七份独立模型。服务协议涵盖组织时保留主体提示，个人分析不自动适用于组织。早期封存的账号样本另计。

下表的代号链接到版本记录，产品名链接到官方入口，定理数链接到相应证明。正文按原文位置分段，排除题名、目录、日期和页面结构。“说明”属于正文，记录定义、示例或引导语等未单列规范的理由。其余段落可以有多项规则。定理数包括整体见证及条件敏感性证明，不等于发现数。选段研究另有证据，不在这里重复计数。

| 版本 | 官方入口 | 正文 | 其中说明 | 独立定理 | 复核重点 |
| --- | --- | ---: | ---: | ---: | --- |
| [`BA`](../../corpus/Baidu/Account/CN/UserAgreement/Observed20261215H82546a84/source.json) | [百度账号](https://passport.baidu.com/static/passpc-account/html/protocal.html?lang=zh-CN) | 99 | 10 | [9](../../Lean4Terms/Analysis/Baidu/Account.lean) | 注销申请与处分联动 |
| [`BN`](../../corpus/Baidu/Netdisk/CN/ServiceAgreement/Effective20260707H3bda766f/source.json) | [网盘服务](https://pan.baidu.com/disk/duty_mobi) | 92 | 20 | [8](../../Lean4Terms/Analysis/Baidu/Storage.lean) | 存储、封禁与资料取回 |
| [`BV`](../../corpus/Baidu/Netdisk/CN/Membership/Observed20261215H8a9eb672/source.json) | [网盘会员](https://pan.baidu.com/disk/vipduty) | 88 | 12 | [8](../../Lean4Terms/Analysis/Baidu/Membership.lean) | 资格、设备与剩余费用 |
| [`BR`](../../corpus/Baidu/Netdisk/CN/AutoRenewal/Observed20261215H55c70bd2/source.json) | [网盘自动续费](https://pan.baidu.com/disk/autoduty) | 26 | 0 | [8](../../Lean4Terms/Analysis/Baidu/Renewal.lean) | 取消、代扣与旧指令 |
| [`BP`](../../corpus/Baidu/MobileApp/CN/SoftwareAgreement/Observed20261215Hf2348029/source.json) | [百度移动应用](https://s.bdstatic.com/common/agreement/ios.html) | 203 | 25 | [11](../../Lean4Terms/Analysis/Baidu/MobileApp.lean) | 发帖、处置及内容授权 |
| [`BT`](../../corpus/Baidu/Tieba/CN/UserAgreement/Observed20261215Hdb0b0978/source.json) | [贴吧](https://tieba.baidu.com/tb/eula.html) | 138 | 18 | [10](../../Lean4Terms/Analysis/Baidu/Tieba.lean) | 同步分发和各端处置 |
| [`BM`](../../corpus/Baidu/Maps/CN/UserTerms/Observed20261215Hd25f1ade/source.json) | [地图](https://map.baidu.com/zt/client/service/index.html) | 181 | 46 | [11](../../Lean4Terms/Analysis/Baidu/Maps.lean) | 账号回收与许可延续 |
| [`BF`](../../corpus/Baidu/Translate/CN/ServiceAgreement/Observed20261215Hb2798c5d/source.json) | [翻译](https://fanyi.baidu.com/static/webpage/agreement.html) | 127 | 31 | [9](../../Lean4Terms/Analysis/Baidu/Translate.lean) | 冻结权限及优先适用 |
| [`BE`](../../corpus/Baidu/Wenxin/CN/UserAgreement/Effective20251222Ha37fd6d9/source.json) | [文心](https://ernie.baidu.com/web/src/pages/webuserprivacy/index.html) | 138 | 27 | [10](../../Lean4Terms/Analysis/Baidu/Wenxin.lean) | 实名、账户退出与申诉 |
| [`BI`](../../corpus/Baidu/Yiyan/CN/Membership/Observed20261215H6b765c33/source.json) | [文心一言会员](https://yiyanapp.baidu.com/app/payprivacy/vip) | 102 | 9 | [8](../../Lean4Terms/Analysis/Baidu/YiyanMembership.lean) | 购买账号及联合会员激活 |
| [`BJ`](../../corpus/Baidu/Yiyan/CN/AutoRenewal/Observed20261215Hdc60502f/source.json) | [文心一言自动续费](https://yiyanapp.baidu.com/talk/payprivacy/vipauto) | 29 | 2 | [8](../../Lean4Terms/Analysis/Baidu/YiyanRenewal.lean) | 委托与执行时点 |
| [`BW`](../../corpus/Baidu/Wenku/CN/HelpTerms/Observed20261215H52beaa19/source.json) | [文库帮助页](https://www.baidu.com/search/wenku/help.html) | 235 | 79 | [10](../../Lean4Terms/Analysis/Baidu/WenkuHelp.lean) | 上传转换、积分与副本 |
| [`BC`](../../corpus/Baidu/Cloud/CN/ServiceAgreement/Observed20261215Hb03d7a09/source.json) | [智能云用户服务](https://cloud.baidu.com/event/app/userServicesAgreement.html) | 103 | 5 | [10](../../Lean4Terms/Analysis/Baidu/CloudService.lean) | 同实名账号处置与资源销毁 |
| [`BO`](../../corpus/Baidu/Cloud/CN/OnlineOrder/Observed20261215H2a36f396/source.json) | [智能云线上订购](https://cloud.baidu.com/iam/agreement-v2.html) | 118 | 22 | [10](../../Lean4Terms/Analysis/Baidu/CloudOrder.lean) | 改正通知、欠费及救济 |
| [`BD`](../../corpus/Baidu/DuMate/CN/ServiceAgreement/Updated20261201H72c554e1/source.json) | [百度搭子服务](https://cloud.baidu.com/doc/Dumate/s/0mmu8q4r3) | 61 | 10 | [10](../../Lean4Terms/Analysis/Baidu/DuMate.lean) | 本地执行、上传和欠费催告 |
| [`BDP`](../../corpus/Baidu/DuMate/CN/PersonalSubscription/Effective20260507H555abd28/source.json) | [百度搭子个人订阅](https://cloud.baidu.com/doc/Dumate/s/ymowkv4zo) | 152 | 17 | [12](../../Lean4Terms/Analysis/Baidu/DuMateSubscription.lean) | 退款、积分、续费附录及训练 |
| [`BDI`](../../corpus/Baidu/DuMate/CN/PrivacyPolicy/Effective20260321H99aea836/source.json) | [百度搭子隐私](https://cloud.baidu.com/doc/Dumate/s/Wmnenpwbj) | 164 | 23 | [10](../../Lean4Terms/Analysis/Baidu/DuMatePrivacy.lean) | 系统授权、备份与跨产品注销 |

十七份文本合计 2,056 个正文单元，其中 356 个说明单元。其余 1,700 个单元导出 3,393 项规则效果，同一条件下的不同动作分别计数。每条规则均检查条件是否可满足，并逐项改变条件的真、假和未知值。另有 248 个正文单元由具体命题直接引用。逐段登记不能说明每一种解释、操作流程和例外都已经单独证明。

162 项独立定理之外，[组合登记](combinations.json)另列十个百度模块的 63 项定理。例如 [DuMateScope](../../Lean4Terms/Analysis/Baidu/DuMateScope.lean) 比较了本地文件授权与上传、网盘资料与账号注销、云订单与搭子欠费，以及不同产品的续费指令。组合检验保留各自条件，并不认定不同版本一定同时适用。

[搭子训练开关研究](../articles/baidu-dumate/Training.lean)另有 15 项专项定理，检验两种许可解释和修订效果，未重复计入上表及组合登记。

### 版本限制

- 文心一言两份文本有 2023 年 10 月 25 日落款，日期性质未明。文心用户协议单列。文库覆盖所见帮助页的说明、使用条款和版权提示，无法由此确认现行会员规则。
- 搭子付费文本正文与自动续费附录属于同一版本。隐私政策按落款的生效日期登记，正文更新日期与文档页时间见版本记录。付费文本提及的用户协议与服务协议需对照订单证据。积分扣减规则、千帆协议、具体技能提供方及支付渠道条款仍需另行取证。
- 贴吧第 1.3 条链接到[移动应用另一入口](https://mbd.baidu.com/baiduapp/static/mbd/baiduapp/agreement/agreement_harmony.html)。12 月 16 日提取的该入口正文未见“贴吧”，与表中 BP 的第 1.1、4.1.1 条有差别。因此保留外部引用，未把该链接直接绑定到 BP。文库帮助页另指向知道协议，核对时未取得可验证正文。
- 对照时应保留原文入口、观察日期和哈希。另一移动应用入口的原始与规范化 SHA-256 分别为 `9e462a579319fd734c885585671351d9245eab4a039d56c368c7f66de1c53658`、`a3453c7889ce5348b8cea94045bf6e2b004e84075c15ac5dc9ffbfda48886987`。该次比对未列入独立模型数。

## 官网目录缺口

2026 年 12 月 16 日核对[百度产品大全](https://www.baidu.com/more/)。按页面展示名去重，77 项中“百度搜索 API”重复一次，得到 76 个名称。下表首行七个名称可与登记目录对应，其余 69 个尚未按该名称单独核对协议。分类供查找使用。每个名称可能对应多个版本、入口或经营者，不能把它们换算成缺失协议份数。账号、移动应用、文心和文心一言等目录也不能与官网名称逐一配对。

| 目录对照 | 名称数 | 官网名称 | 需确认的范围 |
| --- | ---: | --- | --- |
| 名称对应登记产品 | 7 | 百度翻译、地图、文库、百度网盘、贴吧、百度智能云、百度搭子 | 仍限表中版本，尤其文库只有帮助页，智能云不含各项产品文档。 |
| 同品牌的其他服务或入口 | 6 | 百度翻译App、百度人工翻译、地图掘金、文心助手、百度网盘企业版、百度搜索 API | 核对客户端、独立注册、企业身份和产品专项规则。名称相似不能直接共用版本。 |
| 文本中另有指引 | 2 | 知道、百家号 | 文库提及知道协议，移动应用第 4.1.1 条另列百家号协议。均缺对应版本。 |
| 内容、搜索与社区 | 16 | 好看视频、视频、新闻、图片、百度识图、百度学术、百度百聘、hao123、百科、经验、百度安全社区、百度众测、百度社团赞助平台、宝宝知道、百度教育、百度热搜 | 发布者、阅读者及内容来源方的适用规则需分开。 |
| 智能工具、软件与终端 | 12 | 库库AI、小度商城、DUEROS、一刻相册、秒哒、百度手机输入法、百度手机助手、百度手机卫士、百度脑图工具、如流、百度输入法、MCPworld | 核对客户端、云存储、设备和订阅各自的服务主体。 |
| 交易、专业服务与游戏 | 13 | 爱采购、爱企查、有驾、百度健康、百度取证、度小满支付、康波•财经、百度信誉、hao123游戏•手游、百度游戏、百度移动开放平台、百度游戏开放平台、度小满理财 | 先查实际经营者、地区和个人用户是否适用，避免把第三方链接当作集团签约证据。 |
| 营销、网站及开发者服务 | 20 | 百度营销中心、百度智能门户、爱番番、商业推广、观星盘、百度大脑、百度数据开放平台、百度搜索资源平台、百度统计、百度联盟、百度营销、百度指数、百度移动统计、百度开发者中心、百度商业服务市场、百度精算、百度语音、百度SSP媒体服务、百度云推送、百度移动云测试中心 | 区分个人开发者、经营者与组织，以及控制台显示的计费和服务规则。 |

目录仅用于发现线索。不能由链接推定集团归属、签约主体、协议现行性或平台实际执行。该次目录原始与规范化 SHA-256 分别为 `2d5097ddea3918503800324609709e166ef037163a53dd36bf9d08669f76ffe2`、`eca906d8942e34f260c17b76210254bed6cb4c96727b025450bbd974390ad10b`。

## 复算入口

在仓库根目录运行 `python scripts/company_index.py Baidu` 查看每个版本对应的模型、证明和报告。用 `python scripts/trace_reports.py --impact BDI@15940` 查找网盘资料影响注销的段落，位置按规范化文本的字符偏移计。相同编号只在相应版本内有意义。

`python research/studies/check.py` 从 Lean 对象导出规则、核对正文、见证、公理和定理依赖。另有获准留存的本地完整响应时，使用 `python research/studies/check.py --sources-only --full-source --edition BDI` 复核该版原始响应、提取结果和分段，其他版本替换代号。公开材料不提供完整原文。上述检查无法代替独立语义复核。
