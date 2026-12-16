import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396

open Lean4Terms.Agreements

-- 订约 · 选接受与使用取先，重大修改提前通知，未答复不当然免责
def paragraph_24 : Clause :=
  clause 24 "@24" "e4e879e94a78b07c" [
    express .parties .effect .provider [.«选择接受或使用较早时达成»] { alternatives := [.«选择接受订单协议», .«使用云产品服务»] },
    express .provider .duty .user [.«提前有效通知»] { required := [.«订单协议重大变动»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«继续使用»] },
    express .user .effect .provider [.«视为已读理解»] { required := [.«接受订单协议»] },
    express .user .advice .provider [.«重点关注限责和产品规则»],
    express .user .permission .provider [.«先向云求助»] { alternatives := [.«不同意», .«无法准确理解»] },
    express .user .ban .provider [.«进行后续操作»] { alternatives := [.«不同意», .«无法准确理解»] },
    express .user .effect .provider [.«视为阅读并同意»] { required := [.«使用云产品服务»] },
    express .user .ban .provider [.«以未读或未获解答主张无效或撤销»] { required := [.«使用云产品服务»] }]

-- 定义 · 章标题
def paragraph_547 : Clause :=
  clause 547 "一" "3acb5f7e07b82bf3" [] (reason := "章标题")

-- 范围 · 正文并入订单、服务协议与产品规则，不决定相互优先
def paragraph_552 : Clause :=
  clause 552 "@552" "8e1719ab5af95989" [
    express .parties .effect .provider [.«订购约定包含正文订单服务协议及产品规则»]] (needs := ["订购订单", "百度智能云用户服务协议@BC", "产品服务规则"])

-- 产品 · 服务具体范围须查产品页
def paragraph_627 : Clause :=
  clause 627 "@627" "23baa4ea78a18e11" [] (needs := ["智能云官网及产品规则"]) (reason := "服务具体范围须查产品页")

-- 规则 · 含定价、服务水平及赔偿标准
def paragraph_698 : Clause :=
  clause 698 "@698" "2b67ace8b5f8352b" [
    express .provider .power .user [.«按业务需要随时更新产品服务规则»]] (needs := ["产品服务等级协议及赔偿标准"])

-- 日历 · 工作日限中国大陆法定工作日
def paragraph_820 : Clause :=
  clause 820 "@820" "05457e7883cb0d50" [] (needs := ["中国大陆法定工作日历"]) (reason := "工作日限中国大陆法定工作日")

-- 订单 · 确认后自动形成含签章电子凭证
def paragraph_838 : Clause :=
  clause 838 "@838" "a832a2620699545a" [
    express .provider .effect .user [.«自动生成含产品时间配置金额及签章订单»] { required := [.«确认购买»] }]

-- 期限 · 以订单所列付费订阅期为准
def paragraph_921 : Clause :=
  clause 921 "@921" "2e890ed16d0e66aa" [
    express .provider .effect .user [.«订阅期限由订单显示确定»]] (needs := ["订购订单"])

-- 官网 · 含指定后续相关网址
def paragraph_951 : Clause :=
  clause 951 "@951" "d4343b787e3e9c73" [
    express .provider .power .user [.«更新指定官网»]]

-- 建议 · 限向云或关联方提供的产品改进建议及反馈
def paragraph_1014 : Clause :=
  clause 1014 "@1014" "2748ce230898d3f7" [] (reason := "限向云或关联方提供的产品改进建议及反馈")

-- 保证 · 章标题
def paragraph_1055 : Clause :=
  clause 1055 "二" "0e403c56661b501b" [] (reason := "章标题")

-- 相互 · 下列承诺互为相对方
def paragraph_1066 : Clause :=
  clause 1066 "二@1066" "9e22a62d299ac618" [] (reason := "下列承诺互为相对方")

-- 资格 · 双方资质与非经营备案区分
def paragraph_1088 : Clause :=
  clause 1088 "@1088" "ba4dc726ef49213a" [
    express .parties .duty .provider [.«保证签署及履约所需资质许可授权», .«取得所需文件并采取必要履约行动»],
    express .user .duty .provider [.«办非经营备案并保证真实有效»] { required := [.«非经营性互联网信息服务»] },
    express .user .duty .provider [.«及时在备案系统更新»] { required := [.«非经营性互联网信息服务», .«备案信息变化»] }] (sources := [1066])

-- 合法 · 合同另有规定除外
def paragraph_1252 : Clause :=
  clause 1252 "@1252" "0ed7a41b873b29e7" [
    express .parties .duty .provider [.«保证协议合法合规不损第三方»] { excluded := [.«另有约定»] }] (sources := [1066])

-- 继受 · 履行主体为承继人
def paragraph_1338 : Clause :=
  clause 1338 "@1338" "02b71f088fdea11d" [
    express .external .duty .provider [.«继续履行未完成义务»] { required := [.«协议期内发生合并并购或主体变更», .«承继主体»] }]

-- 用户 · 章标题
def paragraph_1400 : Clause :=
  clause 1400 "三" "abe60f50729c6aab" [] (reason := "章标题")

-- 了解 · 接受时知悉详情
def paragraph_1409 : Clause :=
  clause 1409 "@1409" "0b7b965f6f67460d" [
    express .user .permission .provider [.«使用云服务»] { required := [.«法律允许»] },
    express .user .duty .provider [.«确保知悉服务和全部产品规则»] { required := [.«接受订单协议»] }] (needs := ["产品服务等级协议及产品服务规则"])

-- 连贯 · 订购期间尽商业合理努力
def paragraph_1515 : Clause :=
  clause 1515 "@1515" "9719215db5fe68e8" [
    express .user .permission .provider [.«享受现有技术条件下服务»] { required := [.«订购期限内»] },
    express .provider .effort .user [.«尽商业合理努力提供连贯安全服务»] { required := [.«订购期限内»] }] (needs := ["产品服务等级协议及产品服务规则"])

-- 服务 · 以下两项限订购期限内
def paragraph_1630 : Clause :=
  clause 1630 "@1630" "d7a17abc83fc7bb6" [] (reason := "以下两项限订购期限内")

-- 工单 · 全天候系统不等于即时解决
def paragraph_1657 : Clause :=
  clause 1657 "三(1)" "29099178ac028af0" [
    express .provider .duty .user [.«全天候提供在线工单系统解答问题»] { required := [.«订购期限内»] }] (sources := [1630])

-- 排故 · 联系起算，排除用户原因、不可抗力和控制外事项
def paragraph_1698 : Clause :=
  clause 1698 "三(2)" "0e2910859e5f41cc" [
    express .provider .duty .user [.«联系后二十四小时内排障并恢复»] { required := [.«订购期限内», .«已联系智能云», .«非人为操作故障»], excluded := [.«用户原因», .«不可抗力», .«非云控制范围事项»] }] (sources := [1630])

-- 统计 · 数据错误有确证才排除平台基准，填错致错另判
def paragraph_1784 : Clause :=
  clause 1784 "@1784" "cbfaadabed9dba10" [
    express .user .duty .provider [.«准确填写订单»],
    express .provider .effect .user [.«计费统计以云为准»] { excluded := [.«有确证云数据错误»] },
    express .provider .disclaimer .user [.«计费统计错误责任»] { required := [.«用户订单错误导致计费错误»] },
    express .provider .noDuty .user [.«退还已付服务款»] { required := [.«用户订单错误导致计费错误»] }]

-- 支付 · 欠付时可拒绝终止及追讨
def paragraph_1894 : Clause :=
  clause 1894 "@1894" "79cea78e49e9f292" [
    express .user .duty .provider [.«按约支付服务款»],
    express .provider .power .user [.«单方拒绝或终止产品服务»] { required := [.«未按约支付»] },
    express .provider .claim .user [.«追讨欠款»] { required := [.«未按约支付»] }]

-- 软件 · 禁用盗版
def paragraph_1961 : Clause :=
  clause 1961 "@1961" "c413356eb5016d6b" [
    express .user .ban .provider [.«安装使用盗版软件»]]

-- 账号 · 归责不以授权为前提
def paragraph_1983 : Clause :=
  clause 1983 "@1983" "278be1dd7c2a2f25" [
    express .user .duty .provider [.«保障数据及访问口令完整保密»],
    express .user .effect .provider [.«账号下行为均视为本人»] { required := [.«账号发生操作»] },
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] },
    express .provider .disclaimer .user [.«未授权账号访问责任»] { required := [.«未授权访问»] },
    express .group .disclaimer .user [.«未授权账号访问责任»] { required := [.«未授权访问»] }]

-- 公开 · 限违规公开信息
def paragraph_2146 : Clause :=
  clause 2146 "@2146" "154db22d102b3086" [
    express .user .liability .provider [.«所存数据及信息内容责任»] { required := [.«存放数据»] },
    express .provider .power .user [.«直接更改或删除内容», .«停止提供产品服务»] { required := [.«账号上传发布的公开信息违反规范»] }]

-- 瑕疵 · 不可避免且仍须配合
def paragraph_2237 : Clause :=
  clause 2237 "@2237" "05b8567ae234ed49" [
    express .provider .disclaimer .user [.«产品服务无瑕疵保证»],
    express .provider .effect .user [.«不视为违约»] { required := [.«瑕疵依当时技术无法避免»] },
    express .user .duty .provider [.«配合解决瑕疵»] { required := [.«瑕疵依当时技术无法避免»] }]

-- 备份 · 用户负责与平台无完全备份义务并存
def paragraph_2355 : Clause :=
  clause 2355 "@2355" "2ff8bfdf865c986c" [
    express .user .duty .provider [.«备份数据»],
    express .user .liability .provider [.«数据备份责任»],
    express .provider .noDuty .user [.«完全备份用户数据»],
    express .provider .disclaimer .user [.«用户备份工作结果责任»]]

-- 合规 · 守法维护秩序，禁实施和便利
def paragraph_2414 : Clause :=
  clause 2414 "@2414" "6c7a5f53b8c47553" [
    express .user .duty .provider [.«守法合规维护网络秩序安全»],
    express .user .ban .provider [.«违法或违规行为»] (ways := [.direct, .assist])] (needs := ["网络安全法及电信条例等"])

-- 行为 · 含欺诈误导
def paragraph_2509 : Clause :=
  clause 2509 "三(1)@2509" "c197741a9a3551b6" [
    express .user .ban .provider [.«涉嫌博彩赌博私服外挂或欺诈误导»] (ways := [.direct, .assist])] (sources := [2414])

-- 营销 · 未经许可限定商业短信邮件
def paragraph_2552 : Clause :=
  clause 2552 "三(2)@2552" "827abfbd8a5c9a48" [
    express .user .ban .provider [.«发布违法违规虚假信息或骚扰营销»] (ways := [.direct, .assist]),
    express .user .ban .provider [.«发送商业短信邮件»] { excluded := [.«接收方许可»] } (ways := [.direct, .assist])] (sources := [2414])

-- 权利 · 包括百度及第三方
def paragraph_2599 : Clause :=
  clause 2599 "三(3)" "f707a0cb9c092781" [
    express .user .ban .provider [.«侵害云或第三方合法权益»] (ways := [.direct, .assist])] (sources := [2414])

-- 干扰 · 网络中断及非法行为
def paragraph_2644 : Clause :=
  clause 2644 "三(4)" "128fd406d7a06522" [
    express .user .ban .provider [.«导致网络中断或未经授权截取盗用干扰监测»] (ways := [.direct, .assist])] (sources := [2414])

-- 安全 · 含未遂
def paragraph_2693 : Clause :=
  clause 2693 "三(5)" "875dbf5d6a066285" [
    express .user .ban .provider [.«破坏或企图破坏网络安全»] (ways := [.direct, .assist])] (sources := [2414])

-- 配置 · 含未遂
def paragraph_2770 : Clause :=
  clause 2770 "三(6)" "1c834660621c8a0b" [
    express .user .ban .provider [.«改动或企图改动配置或破坏系统安全»] (ways := [.direct, .assist])] (sources := [2414])

-- 运行 · 包括影响他人使用
def paragraph_2808 : Clause :=
  clause 2808 "三(7)" "5d5175fc39103797" [
    express .user .ban .provider [.«破坏干扰运营或他人使用»] (ways := [.direct, .assist])] (sources := [2414])

-- 数据 · 包括企图
def paragraph_2850 : Clause :=
  clause 2850 "三(8)" "dde43a927508d9d4" [
    express .user .ban .provider [.«破译产品数据或刺探试取用户信息»] (ways := [.direct, .assist])] (sources := [2414])

-- 资质 · 未具备资质
def paragraph_2916 : Clause :=
  clause 2916 "三(9)" "f5203ecf8621305d" [
    express .user .ban .provider [.«利用云资源超资质经营»] (ways := [.direct, .assist])] (sources := [2414])

-- 其他 · 可能性即纳入
def paragraph_2953 : Clause :=
  clause 2953 "三(10)" "800a40b1c9590e6f" [
    express .user .ban .provider [.«其他可能不利云或致损行为»] (ways := [.direct, .assist])] (sources := [2414])

-- 提供 · 合法正当必要且明示并取得授权
def paragraph_2982 : Clause :=
  clause 2982 "@2982" "7807fcdd0589ca11" [
    express .user .possibility .provider [.«需提供本人或第三方信息»],
    express .user .duty .provider [.«保证收集提供合法正当必要», .«明示目的方式范围并获明确授权»] { required := [.«为履约收集提供相关信息»] }]

-- 分析 · 准确性尽力、参考使用与保密义务
def paragraph_3077 : Clause :=
  clause 3077 "@3077" "8c4d1e6349c06dc4" [
    express .provider .effort .user [.«合理努力争取分析验证准确»],
    express .provider .disclaimer .user [.«分析准确及特定用途适用保证»],
    express .provider .effect .user [.«结果仅供参考不替代商业决策»],
    express .provider .disclaimer .user [.«依据分析商业决策损失责任»] { required := [.«依据分析决策致损»] },
    express .user .duty .provider [.«对分析验证结果保密»] { required := [.«获得分析验证结果»] },
    express .user .ban .provider [.«向第三方提供或售卖分析验证结果»]]

-- 转用 · 书面许可例外
def paragraph_3267 : Clause :=
  clause 3267 "@3267" "1e562d5e5d83675d" [
    express .user .ban .provider [.«转售转租或提供产品服务给第三方»] { excluded := [.«智能云书面许可»] }]

-- 平台 · 章标题
def paragraph_3342 : Clause :=
  clause 3342 "四" "429b29476ed3ce1f" [] (reason := "章标题")

-- 订单 · 订单页面并入且同效
def paragraph_3355 : Clause :=
  clause 3355 "@3355" "990a88f24fbabbd8" [
    express .provider .duty .user [.«提供订单所示产品服务»],
    express .parties .effect .provider [.«订单页面全部内容并入且同效»]] (needs := ["订单页面"])

-- 收费 · 订单页面定价
def paragraph_3416 : Clause :=
  clause 3416 "@3416" "f6ab02ebfd0ae5ed" [
    express .provider .power .user [.«按资费标准收费»],
    express .provider .effect .user [.«具体资费以订单页面为准»]] (needs := ["订单页面"])

-- 开票 · 资质缺迟导致交付延误才免责
def paragraph_3464 : Clause :=
  clause 3464 "@3464" "65aa9eddcb8c6976" [
    express .provider .effect .user [.«开票事项依官网»],
    express .provider .power .user [.«要求开票资质证明»],
    express .provider .disclaimer .user [.«发票交付延误责任»] { alternatives := [.«未提供资质致迟延», .«迟交资质致迟延»] }] (needs := ["官网开票说明"])

-- 整改 · 直接措施与通知路径并列，逾期未改是后一条路径
def paragraph_3552 : Clause :=
  clause 3552 "@3552" "40ecded9e69133b5" [
    express .provider .power .user [.«监督及独立判断»],
    express .provider .power .user [.«通知要求改正», .«直接采取必要措施», .«直接更改删除上传内容», .«直接暂停终止使用权或服务»] { required := [.«发现订购违约»] },
    express .user .duty .provider [.«接通知后三工作日内改正»] { required := [.«接到改正通知»] },
    express .provider .power .user [.«逾期停止提供产品服务»] { required := [.«接到改正通知», .«已过三工作日»], excluded := [.«已经改正»] },
    express .user .liability .provider [.«由此造成损失»] { required := [.«因订购违约处置致损»] }] (sources := [820])

-- 备案 · 条文转述与经营者处置分开
def paragraph_3815 : Clause :=
  clause 3815 "@3815" "c5049ef50bc7c7a3" [
    express .authority .effect .provider [.«关闭网站注销备案»] { required := [.«备案信息不真实»] },
    express .user .duty .provider [.«保证备案信息真实有效»] { required := [.«提交备案»] },
    express .user .duty .provider [.«及时在备案系统更新»] { required := [.«备案信息变化»] },
    express .provider .power .user [.«依法关闭接入网站»] { required := [.«未及时更新致备案不准»] }] (needs := ["协议所引非经营性互联网备案管理办法"])

-- 结算 · 章标题
def paragraph_3951 : Clause :=
  clause 3951 "五" "ef4cfbd144302310" [] (reason := "章标题")

-- 预付 · 预付方式小标题
def paragraph_3958 : Clause :=
  clause 3958 "@3958" "2a5df75cb036e8a4" [] (reason := "预付方式小标题")

-- 预付 · 七天从下单起算，续费需提前付
def paragraph_3964 : Clause :=
  clause 3964 "五(1)" "77bab9c6dbebf18e" [
    express .provider .duty .user [.«支付全部服务费后提供服务»] { required := [.«预付费», .«已付清»] },
    express .provider .effect .user [.«订单自动失效»] { required := [.«预付费», .«下单后七天届满»], excluded := [.«及时支付»] },
    express .user .duty .provider [.«提前支付续费款»] { required := [.«预付费», .«到期希望继续使用»] }]

-- 余额 · 预充值、扣款与可拒绝
def paragraph_4056 : Clause :=
  clause 4056 "五(2)" "f4982e90b8c39736" [
    express .user .duty .provider [.«使用前预充值»] { required := [.«预付费»] },
    express .provider .effect .user [.«从账户扣服务款»] { required := [.«预付费», .«购买服务»] },
    express .provider .power .user [.«拒绝服务»] { required := [.«预付费», .«余额不足»] }] (sources := [3958])

-- 后付 · 后付方式小标题
def paragraph_4137 : Clause :=
  clause 4137 "@4137" "a64deba7b790329a" [] (reason := "后付方式小标题")

-- 周期 · 按量次等先开通后周期扣费
def paragraph_4143 : Clause :=
  clause 4143 "五(1)@4143" "cfad83c287c54151" [
    express .user .permission .provider [.«先开通服务»] { required := [.«按量或按次等后付费»] },
    express .provider .duty .user [.«按周期自动计量上期并扣减余额»] { required := [.«按量或按次等后付费»] }] (needs := ["官网计费项扣费规则"])

-- 余额 · 提醒不等于用户收到或服务不断
def paragraph_4268 : Clause :=
  clause 4268 "@4268" "26aaa81366e99a61" [
    express .provider .duty .user [.«提供余额不足提醒»] { required := [.«后付费»] },
    express .provider .disclaimer .user [.«余额不足停服及所致相关损失责任»] { required := [.«余额不足停服»] }] (needs := ["余额提醒及处理方式"])

-- 优惠 · 发放使用以官网为准
def paragraph_4352 : Clause :=
  clause 4352 "@4352" "e495b495543d44bd" [
    express .provider .effect .user [.«优惠活动按官网公布»]] (needs := ["官网优惠活动"])

-- 充值 · 多渠道，具体依官网
def paragraph_4394 : Clause :=
  clause 4394 "@4394" "0c20534362fa17c1" [
    express .user .permission .provider [.«经所列渠道充值»]] (needs := ["充值渠道及规则"])

-- 发票 · 可申请，金额程序另查
def paragraph_4464 : Clause :=
  clause 4464 "@4464" "3a48d4c5e8a326b2" [
    express .user .permission .provider [.«申请开票»]] (needs := ["官网开票说明"])

-- 保密 · 章标题
def paragraph_4516 : Clause :=
  clause 4516 "六" "7ff1c390c4db9fcf" [] (reason := "章标题")

-- 限制 · 第五款各项例外由后文给出，保留员工保密要求
def paragraph_4523 : Clause :=
  clause 4523 "@4523" "1f3899737265a5a1" [
    express .parties .ban .provider [.«向第三方透露对方保密资料»] { required := [.«合作中获知对方保密资料»], excluded := [.«符合保密条款排除事项»] },
    express .parties .duty .provider [.«严格约束接触资料员工»] { required := [.«合作中获知对方保密资料»], excluded := [.«符合保密条款排除事项»] }]

-- 减损 · 预防为最大努力，泄露后合理合作
def paragraph_4614 : Clause :=
  clause 4614 "@4614" "9f0a0728e6dcd6e3" [
    express .parties .effort .provider [.«尽最大努力保护保密资料»] { required := [.«合作中获知对方保密资料»], excluded := [.«符合保密条款排除事项»] },
    express .parties .duty .provider [.«合作采取一切合理措施减损»] { required := [.«发现保密资料泄露»], excluded := [.«符合保密条款排除事项»] }]

-- 延续 · 变更解除终止均不当然消灭
def paragraph_4678 : Clause :=
  clause 4678 "@4678" "03762ee931005f4a" [
    express .parties .effect .provider [.«保密义务持续»] { required := [.«原有保密义务»], alternatives := [.«协议变更», .«协议解除», .«协议终止»] }]

-- 定义 · 保密资料列举引语
def paragraph_4703 : Clause :=
  clause 4703 "@4703" "b0cfe2fe2871cc08" [] (reason := "保密资料列举引语")

-- 文件 · 包括折扣优惠
def paragraph_4717 : Clause :=
  clause 4717 "六(1)" "d929fbed5e45553b" [
    express .parties .effect .provider [.«属保密资料»] { required := [.«项目协议往来文件含折扣优惠»] }] (sources := [4703])

-- 经营 · 含技术和财务等
def paragraph_4784 : Clause :=
  clause 4784 "六(2)" "744046280cfe0e04" [
    express .parties .effect .provider [.«属保密资料»] { required := [.«所列经营客户技术财务等资料»] }] (sources := [4703])

-- 指定 · 披露前或当时指定
def paragraph_4864 : Clause :=
  clause 4864 "六(3)" "ffe73e15109a4ad0" [
    express .parties .effect .provider [.«属保密资料»] { required := [.«披露时或之前文字标识指定为商业秘密»] }] (sources := [4703])

-- 法定 · 需另核构成要件
def paragraph_4901 : Clause :=
  clause 4901 "六(4)" "5d400661639591aa" [
    express .parties .effect .provider [.«属保密资料»] { required := [.«其他符合法定商业秘密要件»] }] (sources := [4703]) (needs := ["商业秘密法定要件"])

-- 除外 · 下列九项不适用本条
def paragraph_4924 : Clause :=
  clause 4924 "@4924" "337735d71fe0de6a" [] (reason := "下列九项不适用本条")

-- 公知 · 公众领域
def paragraph_4937 : Clause :=
  clause 4937 "六(1)@4937" "7ac26584c0bb459d" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«已进入公众领域»] }] (sources := [4924])

-- 同行 · 正当获取、非保密、普遍了解均须
def paragraph_4953 : Clause :=
  clause 4953 "六(2)@4953" "4ba1d36432764137" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«正当取得», .«非保密», .«同行业普遍了解»] }] (sources := [4924])

-- 已知 · 事先知道且无义务
def paragraph_4990 : Clause :=
  clause 4990 "六(3)@4990" "2fbee0579b70e99a" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«披露前已知», .«无保密义务»] }] (sources := [4924])

-- 外部 · 最审慎判断
def paragraph_5020 : Clause :=
  clause 5020 "六(4)@5020" "0f203e703e4986b0" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«第三方披露», .«最审慎判断无需保密»] }] (sources := [4924])

-- 独立 · 接收方独立开发
def paragraph_5054 : Clause :=
  clause 5054 "六(5)" "6df6893213ad8d32" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«接收方独立开发»] }] (sources := [4924])

-- 同意 · 限书面
def paragraph_5072 : Clause :=
  clause 5072 "六(6)" "85d08298059373e0" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«披露方书面同意披露»] }] (sources := [4924])

-- 投标 · 仅限本协议且说明用途
def paragraph_5102 : Clause :=
  clause 5102 "六(7)" "be9eba8fcf4a8609" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«第三方招投标要求», .«提交协议本身», .«说明仅限投标»] }] (sources := [4924])

-- 服务 · 合理必要范围是保密例外，未明示一般访问权限
def paragraph_5138 : Clause :=
  clause 5138 "六(8)" "4e07d3c797ca9298" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«为用户要求的服务», .«云向第三方分享用户数据», .«合理必要范围»] }] (sources := [4924])

-- 法律 · 法定公开
def paragraph_5179 : Clause :=
  clause 5179 "六(9)" "e58b31cec79861f7" [
    express .parties .effect .provider [.«符合保密条款排除事项»] { required := [.«法律要求向机关机构公开»] }] (sources := [4924])

-- 数据 · 权属与技术协助排除访问限制
def paragraph_5204 : Clause :=
  clause 5204 "@5204" "665611964711216f" [
    express .user .effect .provider [.«完全拥有用户数据»] { required := [.«通过云服务处理的数据»] },
    express .provider .ban .user [.«访问用户数据»] { excluded := [.«为技术协助排障», .«为技术协助解决问题»] }]

-- 知产 · 章标题
def paragraph_5297 : Clause :=
  clause 5297 "七" "a92af941f09097b9" [] (reason := "章标题")

-- 产品 · 区分原有权利及产品服务，包括定制
def paragraph_5304 : Clause :=
  clause 5304 "@5304" "ceaecd98561f4272" [
    express .parties .effect .provider [.«非因本协议产生的知识产权归原权利方»],
    express .provider .effect .user [.«产品服务及相关技术文档知识产权归智能云»],
    express .user .permission .provider [.«使用订购产品服务»] { required := [.«订购期限内»] },
    express .parties .effect .provider [.«不因协议取得对方知识产权»] { excluded := [.«另有约定»] }]

-- 限制 · 含部分使用
def paragraph_5462 : Clause :=
  clause 5462 "@5462" "163114be293cd1e3" [
    express .user .ban .provider [.«租借仿制修改云产品技术或作其他商业使用», .«反向工程反编译反汇编或取得云目标程序源码»]]

-- 建议 · 使用授权、不可撤销让与、协助并列
def paragraph_5581 : Clause :=
  clause 5581 "@5581" "4fdf5973cb38df14" [
    express .provider .permission .user [.«不受限制使用建议»] { required := [.«提出产品改进建议»] },
    express .group .permission .user [.«不受限制使用建议»] { required := [.«提出产品改进建议»] },
    express .user .effect .provider [.«不可撤销让与全部建议权益»] { required := [.«提出产品改进建议»] },
    express .user .duty .provider [.«提供建议权益所需协助»] { required := [.«提出产品改进建议»] }] (sources := [1014])

-- 违约 · 章标题
def paragraph_5700 : Clause :=
  clause 5700 "八" "9b9659516661644e" [] (reason := "章标题")

-- 责任 · 双方适用
def paragraph_5713 : Clause :=
  clause 5713 "@5713" "a71a5d29579c7d3f" [
    express .parties .liability .provider [.«依法承担违约责任»] { required := [.«一方违约»] }]

-- 严重 · 提前终止权、拒退及送达生效
def paragraph_5734 : Clause :=
  clause 5734 "@5734" "499f8666fb915c57" [
    express .provider .power .user [.«提前终止订购协议», .«不退已付服务款»] { required := [.«严重违反订购协议»] },
    express .provider .effect .user [.«提前终止生效»] { required := [.«严重违反订购协议», .«已决定提前终止», .«提前终止通知已送达»] }]

-- 赔偿 · 履约相关损失及向第三方实付损害赔偿
def paragraph_5801 : Clause :=
  clause 5801 "@5801" "cba09318b81c30f7" [
    express .user .duty .provider [.«保障云及所列人员关联方免担相关责任»] { required := [.«履约所致或相关损失主张等»] },
    express .user .duty .provider [.«赔偿云向第三方实付赔偿»] { required := [.«履约所致或相关损失主张等», .«云已向第三方支付损害赔偿»] }]

-- 优惠 · 另有保密承诺，措施可并行
def paragraph_5953 : Clause :=
  clause 5953 "@5953" "3a36f6b4845366a6" [
    express .user .duty .provider [.«按规则保密折扣优惠»] { required := [.«享有折扣优惠»] }] (needs := ["优惠保密规则"])

-- 中止 · 一项或多项
def paragraph_6006 : Clause :=
  clause 6006 "八(1)" "7567a5c9196c8d03" [
    express .provider .power .user [.«单方暂时中止或终止部分全部优惠»] { required := [.«未按规则保密折扣优惠»] }] (sources := [5953])

-- 补款 · 可与中止并用
def paragraph_6031 : Clause :=
  clause 6031 "八(2)" "8e674bcd00e63343" [
    express .provider .claim .user [.«要求补足免费优惠对应费用»] { required := [.«未按规则保密折扣优惠»] }] (sources := [5953])

-- 赔偿 · 云原因需确证，标准另查
def paragraph_6062 : Clause :=
  clause 6062 "@6062" "e5e3bf0e1d165f17" [
    express .provider .duty .user [.«按服务赔偿标准赔偿»] { required := [.«确因智能云原因无法正常使用»] }] (needs := ["官网服务赔偿标准"])

-- 除外 · 以下各项限法律允许范围
def paragraph_6134 : Clause :=
  clause 6134 "@6134" "20f4dccf5432377d" [] (reason := "以下各项限法律允许范围")

-- 原因 · 下列无法正常使用的分项
def paragraph_6182 : Clause :=
  clause 6182 "八(1)@6182" "f6c4922d5139111e" [] (sources := [6134]) (reason := "下列无法正常使用的分项")

-- 排除 · 用户不能正常使用的情形
def paragraph_6208 : Clause :=
  clause 6208 "①" "c0627dac3063c0ec" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«无法正常使用», .«用户受攻击致数据丢失服务中断»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«无法正常使用», .«用户受攻击致数据丢失服务中断»] }] (sources := [6134, 6182])

-- 排除 · 用户不能正常使用的情形
def paragraph_6230 : Clause :=
  clause 6230 "②" "c812053f6b111a7d" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«无法正常使用», .«用户改系统网络配置致丢失中断»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«无法正常使用», .«用户改系统网络配置致丢失中断»] }] (sources := [6134, 6182])

-- 排除 · 用户不能正常使用的情形
def paragraph_6258 : Clause :=
  clause 6258 "③" "07115eedba6a86f4" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«无法正常使用», .«用户程序错误致服务异常»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«无法正常使用», .«用户程序错误致服务异常»] }] (sources := [6134, 6182])

-- 排除 · 用户不能正常使用的情形
def paragraph_6284 : Clause :=
  clause 6284 "④" "1734a9f56f9ddabb" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«无法正常使用», .«其他非云原因服务异常»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«无法正常使用», .«其他非云原因服务异常»] }] (sources := [6134, 6182])

-- 维护 · 短时中断与提前通知缺一不可
def paragraph_6308 : Clause :=
  clause 6308 "④(2)" "b508664c955a7bb1" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«服务器配置维护», .«需要短时中断», .«已提前通知»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«服务器配置维护», .«需要短时中断», .«已提前通知»] }] (sources := [6134])

-- 通路 · 非云原因阻塞致异常或中断
def paragraph_6349 : Clause :=
  clause 6349 "④(3)" "bc550c5b748dc763" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«非云原因互联网通路阻塞», .«造成异常或中断»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«非云原因互联网通路阻塞», .«造成异常或中断»] }] (sources := [6134])

-- 举例 · 仍需前述非云原因和后果
def paragraph_6407 : Clause :=
  clause 6407 "①@6407" "75cc931316db42f2" [
    express .provider .effect .user [.«属通路阻塞列举情形»] { required := [.«非云原因互联网通路阻塞», .«造成异常或中断», .«所列天灾»] }] (sources := [6349])

-- 举例 · 仍需前述非云原因和后果
def paragraph_6432 : Clause :=
  clause 6432 "②@6432" "23e2527259506496" [
    express .provider .effect .user [.«属通路阻塞列举情形»] { required := [.«非云原因互联网通路阻塞», .«造成异常或中断», .«战争敌对武装冲突等»] }] (sources := [6349])

-- 举例 · 仍需前述非云原因和后果
def paragraph_6468 : Clause :=
  clause 6468 "③@6468" "44a95c5cf06d793e" [
    express .provider .effect .user [.«属通路阻塞列举情形»] { required := [.«非云原因互联网通路阻塞», .«造成异常或中断», .«罢工骚乱恶意行为等»] }] (sources := [6349])

-- 举例 · 仍需前述非云原因和后果
def paragraph_6487 : Clause :=
  clause 6487 "④@6487" "b9bccebba1c8e50b" [
    express .provider .effect .user [.«属通路阻塞列举情形»] { required := [.«非云原因互联网通路阻塞», .«造成异常或中断», .«电力公用电信等故障»] }] (sources := [6349])

-- 举例 · 仍需前述非云原因和后果
def paragraph_6509 : Clause :=
  clause 6509 "⑤" "7d8c864bb399331e" [
    express .provider .effect .user [.«属通路阻塞列举情形»] { required := [.«非云原因互联网通路阻塞», .«造成异常或中断», .«政府政策管制电信调整等»] }] (sources := [6349])

-- 其他 · 外部规则须检验范围
def paragraph_6543 : Clause :=
  clause 6543 "⑤(4)" "603b225482b9f504" [
    express .provider .effect .user [.«不视为违约»] { required := [.«法律允许», .«产品规则另列免责情形»] },
    express .provider .disclaimer .user [.«服务异常责任»] { required := [.«法律允许», .«产品规则另列免责情形»] }] (sources := [6134]) (needs := ["产品服务规则"])

-- 限制 · 小标题
def paragraph_6573 : Clause :=
  clause 6573 "@6573" "83be56e9b55c285f" [] (reason := "小标题")

-- 间接 · 双方均适用，即使事先获知
def paragraph_6578 : Clause :=
  clause 6578 "@6578" "72ef1e5f38522e53" [
    express .parties .disclaimer .provider [.«对方特殊偶然间接附带损失责任»]]

-- 第三方 · 限履行本协议时
def paragraph_6665 : Clause :=
  clause 6665 "@6665" "ad89e514d758a829" [
    express .provider .disclaimer .userOrThird [.«第三方行为致损责任»] { required := [.«履约时第三方作为或不作为致损»] }]

-- 上限 · 限违约服务对应费用总额，不推定具体赔偿
def paragraph_6711 : Clause :=
  clause 6711 "@6711" "4ea28adfc1ce2f1f" [
    express .provider .effect .user [.«违约赔偿总额不超过相应服务费总额»] { required := [.«云承担订购违约赔偿责任»] }]

-- 争议 · 章标题
def paragraph_6755 : Clause :=
  clause 6755 "九" "748c0e6172944749" [] (reason := "章标题")

-- 诉讼 · 先协商，三十日内仍不成可诉
def paragraph_6762 : Clause :=
  clause 6762 "@6762" "7542fcb894c969aa" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .duty .provider [.«先友好协商»] { required := [.«因协议发生纠纷»] },
    express .parties .permission .provider [.«向北京海淀区人民法院起诉»] { required := [.«因协议发生纠纷», .«三十日内仍未协商解决»] }] (needs := ["协商起算及期限口径"])

-- 履行 · 限非争议部分
def paragraph_6867 : Clause :=
  clause 6867 "@6867" "832bd850b7f5b662" [
    express .parties .duty .provider [.«继续履行其余义务»] { required := [.«争议未决»] }]

-- 其他 · 章标题
def paragraph_6903 : Clause :=
  clause 6903 "十" "5356b5857ab53770" [] (reason := "章标题")

-- 补充 · 未尽事项才转官网
def paragraph_6908 : Clause :=
  clause 6908 "@6908" "c8ba04a22c14ee66" [
    express .provider .effect .user [.«以智能云官网信息为准»] { required := [.«订购协议未尽事项»] }] (needs := ["智能云官网公布信息"])

-- 优惠 · 限产品服务优惠
def paragraph_6932 : Clause :=
  clause 6932 "@6932" "438f00280f3a4ffa" [
    express .provider .power .user [.«合理处理及最终解释优惠活动»]]

-- 通知 · 发送日拟制，渠道不限示例
def paragraph_6987 : Clause :=
  clause 6987 "@6987" "ec742df3a16a7638" [
    express .provider .permission .user [.«网页站内邮件短信等通知»],
    express .provider .effect .user [.«当日视为送达»] { required := [.«通知已发送»] }]

-- 保留 · 未行使迟延或部分行使，留法定例外
def paragraph_7061 : Clause :=
  clause 7061 "@7061" "d5b5b72269eb7b8d" [
    express .parties .effect .provider [.«未行使不视为放弃»] { excluded := [.«法律另有规定»], alternatives := [.«未行使权利», .«迟延行使»] },
    express .parties .ban .provider [.«妨碍其他权利权力特权行使»] { required := [.«单独或部分行使»], excluded := [.«法律另有规定»] }]

-- 可分 · 其余仍有效
def paragraph_7139 : Clause :=
  clause 7139 "@7139" "342bd5d2741e2d6b" [
    express .parties .effect .provider [.«其余条款仍有效且有约束力»] { alternatives := [.«条款全部或部分无效», .«条款不可执行»] }]

-- 转让 · 需事先书面同意，违反无效
def paragraph_7190 : Clause :=
  clause 7190 "@7190" "c93019c6b47df9e8" [
    express .user .ban .provider [.«转让协议权利义务»] { excluded := [.«智能云事先书面同意»] },
    express .parties .effect .provider [.«转让无效»] { required := [.«违反条款转让»] }]

def agreement : Agreement where
  version := "baidu-cloud-onlineorder-cn-2a36f3962bcecc06"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_24, paragraph_547, paragraph_552, paragraph_627,
    paragraph_698, paragraph_820, paragraph_838, paragraph_921,
    paragraph_951, paragraph_1014, paragraph_1055, paragraph_1066,
    paragraph_1088, paragraph_1252, paragraph_1338, paragraph_1400,
    paragraph_1409, paragraph_1515, paragraph_1630, paragraph_1657,
    paragraph_1698, paragraph_1784, paragraph_1894, paragraph_1961,
    paragraph_1983, paragraph_2146, paragraph_2237, paragraph_2355,
    paragraph_2414, paragraph_2509, paragraph_2552, paragraph_2599,
    paragraph_2644, paragraph_2693, paragraph_2770, paragraph_2808,
    paragraph_2850, paragraph_2916, paragraph_2953, paragraph_2982,
    paragraph_3077, paragraph_3267, paragraph_3342, paragraph_3355,
    paragraph_3416, paragraph_3464, paragraph_3552, paragraph_3815,
    paragraph_3951, paragraph_3958, paragraph_3964, paragraph_4056,
    paragraph_4137, paragraph_4143, paragraph_4268, paragraph_4352,
    paragraph_4394, paragraph_4464, paragraph_4516, paragraph_4523,
    paragraph_4614, paragraph_4678, paragraph_4703, paragraph_4717,
    paragraph_4784, paragraph_4864, paragraph_4901, paragraph_4924,
    paragraph_4937, paragraph_4953, paragraph_4990, paragraph_5020,
    paragraph_5054, paragraph_5072, paragraph_5102, paragraph_5138,
    paragraph_5179, paragraph_5204, paragraph_5297, paragraph_5304,
    paragraph_5462, paragraph_5581, paragraph_5700, paragraph_5713,
    paragraph_5734, paragraph_5801, paragraph_5953, paragraph_6006,
    paragraph_6031, paragraph_6062, paragraph_6134, paragraph_6182,
    paragraph_6208, paragraph_6230, paragraph_6258, paragraph_6284,
    paragraph_6308, paragraph_6349, paragraph_6407, paragraph_6432,
    paragraph_6468, paragraph_6487, paragraph_6509, paragraph_6543,
    paragraph_6573, paragraph_6578, paragraph_6665, paragraph_6711,
    paragraph_6755, paragraph_6762, paragraph_6867, paragraph_6903,
    paragraph_6908, paragraph_6932, paragraph_6987, paragraph_7061,
    paragraph_7139, paragraph_7190]

end Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396
