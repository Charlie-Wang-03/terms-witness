import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672

open Lean4Terms.Agreements

-- 范围 · 适用主体含团队，仅取自然人会员
def paragraph_32 : Clause :=
  clause 32 "@32" "a6f155077962a1d3" [] (reason := "适用主体含团队，仅取自然人会员")

-- 会员资格 · 合法网盘账号或第三方登录账号，充值含受赠
def paragraph_423 : Clause :=
  clause 423 "1.1" "ff959e5d22864782" [
    express .user .permission .provider [.«享有对应权益»] { required := [.«会员充值»], alternatives := [.«合法网盘账号», .«第三方登录账号»] }]

-- 权益内容 · 特权页面界定具体清单
def paragraph_620 : Clause :=
  clause 620 "1.2" "e8bb4390c31091b0" [
    express .provider .power .user [.«调整会员权益»] { required := [.«市场情况需要»] }] (needs := ["特权介绍"])

-- 会员规则 · 说明会员规则的文件范围
def paragraph_802 : Clause :=
  clause 802 "1.3" "46939cdf0b27d669" [] (reason := "说明会员规则的文件范围")

-- 更新 · 更新告知与接受是两件事
def paragraph_877 : Clause :=
  clause 877 "1.4" "8408577545bc954b" [
    express .provider .duty .user [.«告知更新»] { required := [.«会员条款更新»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }]

-- 冲突顺位 · 对照三份文件各自核实冲突
def paragraph_1045 : Clause :=
  clause 1045 "1.5.1" "9bfd9d7222fc4b16" [
    express .provider .priority .user [.«会员协议优先»] { required := [.«同一事项冲突»] } (takesPriority := ["网盘服务@BN", "特权介绍", "自动续费@BR"])] (needs := ["网盘服务@BN", "特权介绍", "自动续费@BR"])

-- 纳入 · 新规则必须正式发布
def paragraph_1140 : Clause :=
  clause 1140 "1.5.2" "68f0b8f59121e8bb" [
    express .provider .effect .user [.«纳入会员协议»] { required := [.«相关规则正式发布»] }] (needs := ["会员业务规则"])

-- 账号管理 · 限本人负有的保管责任
def paragraph_1242 : Clause :=
  clause 1242 "2.1.1" "0cafdf065111173d" [
    express .user .duty .provider [.«保管凭据»] { required := [.«会员账号»] }]

-- 账号验证 · 未通过不自动中止
def paragraph_1322 : Clause :=
  clause 1322 "2.1.2" "1eaf28b694703679" [
    express .provider .power .user [.«验证账号安全»],
    express .provider .power .user [.«中止服务»] { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 平台范围 · 从产品剥离的使用不获授权
def paragraph_1508 : Clause :=
  clause 1508 "2.2.1(1)" "80a580fae9626026" [
    express .user .ban .provider [.«非法剥离会员服务»]]

-- 获取渠道 · 须核渠道与手段
def paragraph_1618 : Clause :=
  clause 1618 "2.2.1(2)" "509e6477565ce3b2" [
    express .provider .power .user [.«取消会员服务»] { required := [.«非法获取会员»] }]

-- 使用方式 · 活动另须核规则
def paragraph_1761 : Clause :=
  clause 1761 "2.2.1(3)" "36b8ba22597d8626" [
    express .user .duty .provider [.«使用官方或授权方式»] { required := [.«使用会员或参加活动»] }]

-- 活动 · 要求依活动规则
def paragraph_1988 : Clause :=
  clause 1988 "2.2.1(4)" "1349d221d53a2006" [
    express .user .duty .provider [.«遵守活动规则»] { required := [.«参加会员活动»] }] (needs := ["活动规则"])

-- 使用限制 · 许可限非商业私人用途
def paragraph_2131 : Clause :=
  clause 2131 "2.2.2(1)" "4915d5a5be0d1da4" [
    express .user .permission .provider [.«私人使用»] { required := [.«守约合法», .«非商业目的»] },
    express .user .ban .provider [.«商业使用服务»]]

-- 转供 · 交付账号另生处置权
def paragraph_2213 : Clause :=
  clause 2213 "2.2.2(2)" "7342091aadbab751" [
    express .user .ban .provider [.«交第三方使用»],
    express .provider .power .user [.«中止服务», .«终止服务»] { required := [.«交第三方使用»] }]

-- 账号区分 · 多账号登录分别识别
def paragraph_2362 : Clause :=
  clause 2362 "2.2.3(1)" "fe95cf5537f0bf06" [
    express .provider .effect .user [.«独立识别账号»] { required := [.«同人多个会员账号»] }]

-- 转移 · 仅列充值记录和视频，不外推到全部文件
def paragraph_2416 : Clause :=
  clause 2416 "2.2.3(2)" "911f52a243259431" [
    express .user .ban .provider [.«跨账号转移充值记录», .«跨账号转移视频数据»] { required := [.«不同网盘账号»] }]

-- 设备限制 · 区分阈值与超限后处置
def paragraph_2511 : Clause :=
  clause 2511 "2.2.4" "ef5da4d543fa35f4" [
    express .user .ban .provider [.«超六设备使用»] { required := [.«开通会员»] },
    express .user .ban .provider [.«超两设备并发»] { required := [.«开通会员»] },
    express .provider .duty .user [.«视情中止或终止»] { required := [.«开通会员»], alternatives := [.«超过六设备», .«并发超过两设备»] }]

-- 账号恢复 · 要求举证，不保证找回
def paragraph_2661 : Clause :=
  clause 2661 "2.2.5" "d0ad42ac49d0d296" [
    express .user .duty .provider [.«提供真实有效找回证明»] { required := [.«丢失凭据请求恢复»] },
    express .provider .possibility .user [.«找回失败»] { required := [.«材料未通过验证»] }]

-- 主动删除 · 删与清空并列，不把封禁视为清空
def paragraph_2886 : Clause :=
  clause 2886 "2.2.6" "dfdacd5f5f405e8d" [
    express .provider .duty .user [.«同步删除在线数据», .«不再保留对应数据»] { required := [.«自行删除», .«自行清空»] }]

-- 特权 · 具体内容取决于充值和活动
def paragraph_3061 : Clause :=
  clause 3061 "3.1.1" "170a1ba343a75190" [
    express .user .permission .provider [.«享有对应权益»] { required := [.«开通会员»] }]

-- 调整 · 业务需要和权益变更分开
def paragraph_3134 : Clause :=
  clause 3134 "3.1.2" "a9dceeb8507a7261" [
    express .provider .power .user [.«调整会员权益»] { required := [.«业务发展需要»] }]

-- 虚拟商品 · 已付成功开通，不涵盖退款例外
def paragraph_3341 : Clause :=
  clause 3341 "@3341" "c57a23f14c3f2d8d" [
    express .provider .duty .user [.«提供会员服务»] { required := [.«扣款成功»] },
    express .user .ban .provider [.«转售会员产品»]]

-- 退费条件 · 事由列举仅给出入口，不推定必退
def paragraph_3452 : Clause :=
  clause 3452 "@3452" "e40795c71a2d355c" [
    express .provider .effect .user [.«进入退费例外»] { alternatives := [.«重大瑕疵致完全不能使用», .«协议另有退费约定», .«依法必须退款», .«度友同意退款»] }]

-- 非官方渠道 · 不保护非官方取得的产品
def paragraph_3542 : Clause :=
  clause 3542 "@3542" "2f184f80530fc6fb" [
    express .provider .power .user [.«中止服务», .«终止服务»] { required := [.«非官方渠道获取»] }]

-- 体验差异 · 版本设备等条件可能影响实际服务
def paragraph_3640 : Clause :=
  clause 3640 "3.3" "20f5a354328ddbd7" [
    express .provider .possibility .user [.«权益体验不同»] { required := [.«版本设备或其他第三方差异»] }]

-- 收费 · 接受赠与和付费均有相应路径
def paragraph_3761 : Clause :=
  clause 3761 "3.4" "e70b225c23bd8d99" [
    express .user .permission .provider [.«享有对应权益»] { alternatives := [.«按标准付费», .«认可的其他获得方式»] }]

-- 技术差错 · 提出申诉、核实和可办理分层
def paragraph_4070 : Clause :=
  clause 4070 "3.5.1" "ac989cf5ebbeb17b" [
    express .user .permission .provider [.«提出退款申诉»] { required := [.«产品技术原因»], alternatives := [.«购买时重复扣款», .«无法享受所购服务»] },
    express .provider .power .user [.«办理退款»] { required := [.«产品技术原因», .«提供信息并配合», .«核实属实»], alternatives := [.«购买时重复扣款», .«无法享受所购服务»] }]

-- 禁止开通 · 为自己或他人均适用
def paragraph_4244 : Clause :=
  clause 4244 "3.5.2" "30641e9fdc99bbc8" [] (reason := "为自己或他人均适用")

-- 个人目的 · 禁止非个人开通
def paragraph_4274 : Clause :=
  clause 4274 "3.5.2(1)" "cc6ce227b70ad111" [
    express .user .ban .provider [.«非个人目的开通»]]

-- 程序 · 禁止通过列举程序开通
def paragraph_4306 : Clause :=
  clause 4306 "3.5.2(2)" "3e6aac700c84c6b1" [
    express .user .ban .provider [.«自动程序开通»]]

-- 诚信 · 不正当手段独立判断
def paragraph_4357 : Clause :=
  clause 4357 "3.5.2(3)" "01817c966fffd46a" [
    express .user .ban .provider [.«不正当开通»]]

-- 途径 · 确认指定方式
def paragraph_4396 : Clause :=
  clause 4396 "3.5.2(4)" "75a6b99d0a60d5bb" [
    express .user .ban .provider [.«非指定方式开通»]]

-- 他人权益 · 对象含平台
def paragraph_4425 : Clause :=
  clause 4425 "3.5.2(5)" "f07bc1f7f1677b2a" [
    express .user .ban .provider [.«侵权开通»]]

-- 其他限制 · 外部规范需核定
def paragraph_4460 : Clause :=
  clause 4460 "3.5.2(6)" "12ccd5d2cb23c3ea" [
    express .user .ban .provider [.«违反规定开通»]]

-- 代充风险 · 非法途径引致损失须另核因果及法定责任
def paragraph_4501 : Clause :=
  clause 4501 "3.5.3" "d340209cf6bd193c" [] (reason := "非法途径引致损失须另核因果及法定责任")

-- 服务期限 · 付款、到期、主动终止、会员注销与退订不同
def paragraph_4735 : Clause :=
  clause 4735 "3.6.1" "ea393414306b631a" [
    express .provider .effect .user [.«会员期开始»] { required := [.«选择并购买会员»], excluded := [.«另有约定»] },
    express .provider .effect .user [.«会员期结束»] { excluded := [.«另有约定»], alternatives := [.«到期», .«主动终止会员», .«注销会员资格»] },
    express .user .permission .provider [.«申请连续采购»] { required := [.«选择并购买会员»] }] (needs := ["自动续费@BR"])

-- 故障时间 · 限列举原因的合理时间
def paragraph_4944 : Clause :=
  clause 4944 "3.6.2" "2058ab64d4ee59bf" [
    express .provider .noDuty .user [.«补偿故障时长»] { required := [.«列举合理维护故障时间»] }]

-- 商业信息 · 仅记录接触可能，未判定单独营销授权
def paragraph_5130 : Clause :=
  clause 5130 "3.7" "d3ef198e499f02aa" [
    express .provider .possibility .user [.«接触商业信息»] { required := [.«使用»] }]

-- 划线价 · 比较基准不作为实际扣款额
def paragraph_5297 : Clause :=
  clause 5297 "@5297" "8c2367cdf74b6efd" [] (reason := "比较基准不作为实际扣款额")

-- 未划线价 · 交易还受页面条件影响
def paragraph_5313 : Clause :=
  clause 5313 "@5313" "7aa7c30980c8ead2" [] (reason := "交易还受页面条件影响")

-- 折扣 · 价格术语，未获取具体页面
def paragraph_5362 : Clause :=
  clause 5362 "@5362" "b83bde8f69a500c9" [] (reason := "价格术语，未获取具体页面")

-- 折上减 · 优惠需另行核算
def paragraph_5393 : Clause :=
  clause 5393 "@5393" "bb99f08eb2c9a696" [] (reason := "优惠需另行核算")

-- 月均价 · 均摊口径不等于月度扣款
def paragraph_5449 : Clause :=
  clause 5449 "@5449" "35f089a57917d3cd" [] (reason := "均摊口径不等于月度扣款")

-- 违约类型 · 后续各行为分别判断
def paragraph_5487 : Clause :=
  clause 5487 "4.1" "e4ccee16075d16a9" [] (reason := "后续各行为分别判断")

-- 条款 · 不替代具体条款
def paragraph_5515 : Clause :=
  clause 5515 "4.1.1" "eb774220da9ca592" [
    express .user .ban .provider [.«违反会员约定»]]

-- 法规 · 法律评价留待外部复核
def paragraph_5531 : Clause :=
  clause 5531 "4.1.2" "c4a25106fbe39660" [
    express .user .ban .provider [.«违反法规政策»]]

-- 平台运行 · 仅在相关服务内
def paragraph_5568 : Clause :=
  clause 5568 "4.1.3" "f661c6ce59ca4dc9" [
    express .user .ban .provider [.«干扰平台运行»]]

-- 系统安全 · 具体认定须另证
def paragraph_5596 : Clause :=
  clause 5596 "4.1.4" "17ecd9e492365f6c" [
    express .user .ban .provider [.«危害系统安全»]]

-- 活动损害 · 原段没有独立可见编号
def paragraph_5618 : Clause :=
  clause 5618 "@5618" "35244e6a26bae9da" [
    express .user .ban .provider [.«损害相关方活动权益»]]

-- 权利侵犯 · 需有权机构认定
def paragraph_5686 : Clause :=
  clause 5686 "4.1.6" "7d925a0410a20b14" [
    express .user .ban .provider [.«经认定侵害第三方权益»]]

-- 非法利益 · 转售是例示
def paragraph_5714 : Clause :=
  clause 5714 "4.1.7" "d205f19c64d20eb7" [
    express .user .ban .provider [.«借会员非法牟利»]]

-- 其他侵权 · 保留兜底范围
def paragraph_5760 : Clause :=
  clause 5760 "4.1.8" "11e8b461a9a78d30" [
    express .user .ban .provider [.«侵害相关方权益»]]

-- 技术不当使用 · 所列方式产生指定影响
def paragraph_5783 : Clause :=
  clause 5783 "4.1.9" "3e772cd030e438aa" [
    express .user .ban .provider [.«作弊扩容»]]

-- 违约处理 · 举报可触发判断，不能视为已违约
def paragraph_5845 : Clause :=
  clause 5845 "4.2" "5e09a1e7dac521ed" [
    express .provider .power .user [.«独立判断»] { alternatives := [.«发现会员违约», .«收到违约举报»] }]

-- 信息处置 · 按相应规则
def paragraph_5923 : Clause :=
  clause 5923 "4.2(1)" "497c0406ab46fa90" [
    express .provider .power .user [.«删除或屏蔽相关信息»] { required := [.«判断会员违约»] }]

-- 暂停终止 · 可部分实施
def paragraph_5950 : Clause :=
  clause 5950 "4.2(2)" "ed9efab38239ceb5" [
    express .provider .power .user [.«中止服务», .«终止服务»] { required := [.«判断会员违约»] }]

-- 扣减时长 · 对应违约期间
def paragraph_5980 : Clause :=
  clause 5980 "4.2(3)" "9cc06ea10878acf7" [
    express .provider .power .user [.«扣减违约期间时长»] { required := [.«判断会员违约»] }]

-- 功能限制 · 选择具体受限功能
def paragraph_6009 : Clause :=
  clause 6009 "4.2(4)" "7c3542c94b53cbb4" [
    express .provider .power .user [.«限制存储或下载»] { required := [.«判断会员违约»] }]

-- 费用 · 保留法律明确责任
def paragraph_6041 : Clause :=
  clause 6041 "4.2(5)" "de4754d881223e5b" [
    express .provider .noDuty .user [.«退还会员费»] { required := [.«判断会员违约»], excluded := [.«法定另规»] }]

-- 特定作弊 · 存在额外事实，不能套用于他产品
def paragraph_6124 : Clause :=
  clause 6124 "4.2(6)" "a08dcb758c93e394" [
    express .provider .power .user [.«封禁账号», .«删除文件»] { required := [.«网盘特定作弊威胁»] }]

-- 损失 · 须有因果
def paragraph_6242 : Clause :=
  clause 6242 "@6242" "5bdcc8bb1b3290b9" [
    express .user .duty .provider [.«赔偿直接间接损失»] { required := [.«用户行为致平台关联方损失»] }]

-- 对外责任 · 追偿以后续实际承担为条件
def paragraph_6336 : Clause :=
  clause 6336 "@6336" "953910452c5c498d" [
    express .provider .power .user [.«追偿»] { required := [.«平台代用户对外承担责任»] }]

-- 结束事由 · 以下四类情形不能视为全部已经发生
def paragraph_6417 : Clause :=
  clause 6417 "5.1" "868a29dfa4cabcd9" [] (reason := "以下四类情形不能视为全部已经发生")

-- 主动终止 · 未续费到期归入本项
def paragraph_6438 : Clause :=
  clause 6438 "5.1.1" "3f9516e3200cd545" [
    express .provider .effect .user [.«主动结束情形»] { required := [.«到期未续费»] }]

-- 违约处置 · 须有实际中止终止
def paragraph_6471 : Clause :=
  clause 6471 "5.1.2" "60fe581fd06f93bb" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«因违约实施会员中止终止»] }]

-- 部门要求 · 须区分事件和措施
def paragraph_6502 : Clause :=
  clause 6502 "5.1.3" "780992106d22c2c6" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«监管或不可抗力致中止终止»] }]

-- 其他原因 · 有规范或业务前提
def paragraph_6543 : Clause :=
  clause 6543 "5.1.4" "b2638fd4212b6884" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«法律或业务要求中止终止»] }]

-- 通知 · 时序为中止或终止之后
def paragraph_6583 : Clause :=
  clause 6583 "5.2" "bec1cc13a7cc06eb" [
    express .provider .effort .user [.«事后通知»] { required := [.«会员已中止或终止»] },
    express .user .permission .provider [.«咨询客服»] { required := [.«不能登录或享受服务»] }]

-- 善后 · 后续适用共同前件
def paragraph_6645 : Clause :=
  clause 6645 "5.3" "e12e8daba2853563" [] (reason := "后续适用共同前件")

-- 免责 · 法律责任保留
def paragraph_6660 : Clause :=
  clause 6660 "5.3.1" "7ffab5415744b600" [
    express .provider .disclaimer .user [.«中止终止责任»] { required := [.«会员已中止或终止»], excluded := [.«法定另规»] }]

-- 费用原则 · 保留法律与约定例外
def paragraph_6708 : Clause :=
  clause 6708 "5.3.2" "426ef1c93e60cdcd" [
    express .provider .effect .user [.«已收费不退»] { required := [.«会员已中止或终止», .«费用已收»], excluded := [.«法定另规», .«协议另有退费约定»] }]

-- 未决交易 · 决定交易及费用走向是裁量
def paragraph_6741 : Clause :=
  clause 6741 "5.3.3" "bb029a52936a3c56" [
    express .provider .power .user [.«决定退费», .«决定交易继续或终止»] { required := [.«会员已中止或终止», .«平台交易仍在进行»] }]

-- 变更异议 · 保留停止部分服务的选择
def paragraph_6811 : Clause :=
  clause 6811 "5.4" "0e6471573b1743e9" [
    express .user .permission .provider [.«取消并停止对应服务»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }]

-- 异议终止 · 仅针对终止所在月及此前已享受部分
def paragraph_6929 : Clause :=
  clause 6929 "5.5" "df8d3e424ff3fb89" [
    express .user .permission .provider [.«提出终止会员»] { required := [.«不同意变更»] },
    express .provider .effect .user [.«已享受部分不退»] { required := [.«因异议请求终止会员»] }]

-- 紧急处置 · 无法预告仍承诺事后说明
def paragraph_7033 : Clause :=
  clause 7033 "5.6" "b75e098f72cc5f4f" [
    express .provider .power .user [.«中断网络服务», .«终止服务»] { required := [.«合法理由»] },
    express .provider .duty .user [.«发布情况说明»] { required := [.«紧急变更后解除紧急情况»] }]

-- 会员内容 · 对内容属性的责任排除
def paragraph_7220 : Clause :=
  clause 7220 "6.1" "4b96f488c574091b" [
    express .provider .disclaimer .user [.«用户内容质量»] { required := [.«用户上传发布传输»] }]

-- 使用风险 · 需用户独立判断
def paragraph_7324 : Clause :=
  clause 7324 "6.2" "95235ce1ab13eb07" [
    express .user .duty .provider [.«独立判断合法使用»] { required := [.«使用分享或下载»] }]

-- 外部故障 · 非平台原因限定
def paragraph_7411 : Clause :=
  clause 7411 "6.3" "1fdb88b839afae8c" [
    express .provider .disclaimer .user [.«账号财产损失»] { required := [.«非平台原因所列故障致损»] }]

-- 损失 · 法律明确规定除外
def paragraph_7502 : Clause :=
  clause 7502 "6.4" "ea40c8dd52963b4c" [
    express .provider .disclaimer .user [.«人身财务损失»] { required := [.«使用中受损»], excluded := [.«法定另规»] }]

-- 跨产品封禁 · 同时定位服务协议的相同触发条件
def paragraph_7614 : Clause :=
  clause 7614 "6.5" "1124225da1da8178" [
    express .provider .effect .user [.«网盘使用中断»] { required := [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致»] },
    express .provider .power .user [.«拒退剩余权益费用»] { required := [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致», .«有剩余付费权益»] }]

-- 短信未达 · 需停旧号未换绑导致
def paragraph_7730 : Clause :=
  clause 7730 "6.6" "0c9d44cbf5845b01" [
    express .user .liability .provider [.«未收到扣费通知后果»] { required := [.«停号未换绑致未收到扣费短信»] }]

-- 送达 · 可多渠道，发送与实际收悉分开
def paragraph_7831 : Clause :=
  clause 7831 "@7831" "d3968500e5d04a1c" [
    express .provider .effect .user [.«发送日视为送达»] { required := [.«按指定渠道发送»] },
    express .user .duty .provider [.«保持联系方式有效»] { required := [.«会员账号»] }]

-- 准据法 · 限文本选择
def paragraph_8080 : Clause :=
  clause 8080 "8.1" "bbab80d8a5209c0f" [
    express .provider .effect .user [.«适用中国法»]]

-- 争议 · 协商未果才有指定诉讼选择
def paragraph_8117 : Clause :=
  clause 8117 "8.2" "070833b54d0619e4" [
    express .user .permission .provider [.«向度友所在地法院起诉»] { required := [.«争议协商不成»] }]

-- 权利保留 · 未行使不表示放弃
def paragraph_8188 : Clause :=
  clause 8188 "8.3" "f2651378cf8f4653" [
    express .provider .effect .user [.«不构成放弃»] { required := [.«未行使约定权利»] }]

-- 可分性 · 局部无效不牵连其余条款
def paragraph_8231 : Clause :=
  clause 8231 "8.4" "849efd2166185870" [
    express .provider .effect .user [.«其余条款有效»] { required := [.«部分条款无效»] }]

-- 解释 · 权限受法律边界约束
def paragraph_8287 : Clause :=
  clause 8287 "8.5" "95974d167435d239" [
    express .provider .power .user [.«解释会员协议»] { required := [.«法律允许范围»] }]

def agreement : Agreement where
  version := "baidu-netdisk-membership-cn-8a9eb67213b79301"
  operator := "北京度友科技有限公司及其关联公司"
  clauses := [
    paragraph_32, paragraph_423, paragraph_620, paragraph_802,
    paragraph_877, paragraph_1045, paragraph_1140, paragraph_1242,
    paragraph_1322, paragraph_1508, paragraph_1618, paragraph_1761,
    paragraph_1988, paragraph_2131, paragraph_2213, paragraph_2362,
    paragraph_2416, paragraph_2511, paragraph_2661, paragraph_2886,
    paragraph_3061, paragraph_3134, paragraph_3341, paragraph_3452,
    paragraph_3542, paragraph_3640, paragraph_3761, paragraph_4070,
    paragraph_4244, paragraph_4274, paragraph_4306, paragraph_4357,
    paragraph_4396, paragraph_4425, paragraph_4460, paragraph_4501,
    paragraph_4735, paragraph_4944, paragraph_5130, paragraph_5297,
    paragraph_5313, paragraph_5362, paragraph_5393, paragraph_5449,
    paragraph_5487, paragraph_5515, paragraph_5531, paragraph_5568,
    paragraph_5596, paragraph_5618, paragraph_5686, paragraph_5714,
    paragraph_5760, paragraph_5783, paragraph_5845, paragraph_5923,
    paragraph_5950, paragraph_5980, paragraph_6009, paragraph_6041,
    paragraph_6124, paragraph_6242, paragraph_6336, paragraph_6417,
    paragraph_6438, paragraph_6471, paragraph_6502, paragraph_6543,
    paragraph_6583, paragraph_6645, paragraph_6660, paragraph_6708,
    paragraph_6741, paragraph_6811, paragraph_6929, paragraph_7033,
    paragraph_7220, paragraph_7324, paragraph_7411, paragraph_7502,
    paragraph_7614, paragraph_7730, paragraph_7831, paragraph_8080,
    paragraph_8117, paragraph_8188, paragraph_8231, paragraph_8287]

end Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672
