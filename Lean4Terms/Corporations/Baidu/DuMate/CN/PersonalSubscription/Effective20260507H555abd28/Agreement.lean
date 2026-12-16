import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28

open Lean4Terms.Agreements

-- 范围 · 个人订阅包括自动续费附录
def paragraph_4185 : Clause :=
  clause 4185 "1.1" "dc89e681c5ec5c6a" [
    express .user .effect .provider [.«适用个人订阅专约»] { required := [.«付费订阅使用搭子个人版»] }]

-- 成立 · 订购或使用触发，其他适用文件共同构成协议，用户协议名称待对版
def paragraph_4248 : Clause :=
  clause 4248 "1.2" "8ba61d8cf8facb60" [
    express .user .duty .provider [.«阅读付费协议»],
    express .user .ban .provider [.«继续操作或使用»] { required := [.«不同意付费协议»] },
    express .parties .effect .provider [.«专约与适用协议共同生效»] { alternatives := [.«订购搭子个人版», .«使用搭子个人版»] }] (needs := ["百度搭子用户协议", "百度搭子隐私政策@BDI"])

-- 能力 · 区分相应能力与完全能力，未成年人需陪同
def paragraph_4433 : Clause :=
  clause 4433 "1.3" "d5f0eec6158f7941" [
    express .user .duty .provider [.«取得监护人知情同意»] { required := [.«不具相应行为能力»] },
    express .user .duty .provider [.«事先取得监护人同意»] { required := [.«不具完全行为能力»] },
    express .minor .duty .provider [.«在监护人指导陪同下阅读判断»],
    express .user .liability .provider [.«依法承担相应责任»] { required := [.«不具相应行为能力»] },
    express .guardian .liability .provider [.«依法承担相应责任»] { required := [.«被监护人不具相应能力»] }]

-- 补充 · 未约定事项依适用协议规则补充
def paragraph_4649 : Clause :=
  clause 4649 "1.4" "6419fc9ae1257cd2" [
    express .parties .effect .provider [.«适用其他协议规则»] { required := [.«本专约未明确约定»] }] (needs := ["其他适用协议及规则"])

-- 订阅 · 个人账号按所选套餐享有权益
def paragraph_4702 : Clause :=
  clause 4702 "2.1" "54508bdbdd1793ff" [
    express .user .effect .provider [.«按套餐享受订阅权益»] { required := [.«已开通个人订阅»] }]

-- 用户 · 指登录注册账号且拟开通个人付费的用户
def paragraph_4871 : Clause :=
  clause 4871 "2.2" "e4e3049dead3f701" [] (reason := "指登录注册账号且拟开通个人付费的用户")

-- 账号 · 开通付费所用的百度注册账号
def paragraph_4937 : Clause :=
  clause 4937 "2.3" "b3585d013809e4f5" [] (reason := "开通付费所用的百度注册账号")

-- 订阅账号 · 以与订阅服务绑定为准
def paragraph_4974 : Clause :=
  clause 4974 "2.4" "3b077dff5a64f72b" [] (reason := "以与订阅服务绑定为准")

-- 普通账号 · 未绑定订阅的账号
def paragraph_5002 : Clause :=
  clause 5002 "2.5" "132a5387c45f79dd" [] (reason := "未绑定订阅的账号")

-- 积分 · 消费工具，用量按页面，登录后可查
def paragraph_5027 : Clause :=
  clause 5027 "2.6" "2fa0e6da5b2375ee" [
    express .user .effect .provider [.«兑换量依页面»],
    express .user .permission .provider [.«查询积分余额及获取规则»] { required := [.«已登录»] }]

-- 路径 · 客户端设置中的积分消耗入口
def paragraph_5181 : Clause :=
  clause 5181 "@5181" "f2efb99745c791ff" [] (sources := [5027]) (reason := "客户端设置中的积分消耗入口")

-- 术语 · 其他适用协议规则补足未定义术语
def paragraph_5199 : Clause :=
  clause 5199 "2.7" "7ebc4851589d2f6d" [
    express .parties .effect .provider [.«采用其他协议术语含义»] { required := [.«本专约未定义»] }] (needs := ["其他适用协议及规则"])

-- 类别 · 可选Pro或Max，变更应通知
def paragraph_5270 : Clause :=
  clause 5270 "@5270" "80a9de8c4248fc83" [
    express .user .permission .provider [.«选择个人订阅档位»],
    express .provider .power .user [.«调整订阅类别名称权益»] { required := [.«实际需要»] },
    express .provider .duty .user [.«适当通知»] { required := [.«调整订阅类别名称权益时»] }]

-- 权益 · 专属内容以页面实际展示为准，示例不作固定承诺
def paragraph_5393 : Clause :=
  clause 5393 "3.2.1" "6378d29a3b752ec2" [
    express .user .effect .provider [.«享有页面展示专属权益»] { alternatives := [.«开通Pro», .«开通Max»] },
    express .provider .possibility .user [.«更新订阅权益»]]

-- 增购 · 按月赠分，套餐有效才可增购，免费版暂不支持
def paragraph_5550 : Clause :=
  clause 5550 "3.2.2" "0a52d74c62eae79c" [
    express .user .effect .provider [.«按档每月获赠订阅积分»] { alternatives := [.«开通Pro», .«开通Max»] },
    express .user .permission .provider [.«增购积分»] { required := [.«套餐有效»], alternatives := [.«开通Pro», .«开通Max»] },
    express .provider .effect .user [.«暂不支持积分增购»] { required := [.«免费版»] },
    express .user .permission .provider [.«查询积分及有效期»]]

-- 路径 · 积分消耗入口
def paragraph_5693 : Clause :=
  clause 5693 "@5693" "f2efb99745c791ff" [] (sources := [5550]) (reason := "积分消耗入口")

-- 兑换 · 自愿兑换，放弃兑换不影响有效期内专属权益
def paragraph_5711 : Clause :=
  clause 5711 "3.2.3" "0d76f73cd98576d1" [
    express .user .permission .provider [.«选择积分兑换功能»] { required := [.«订阅有效期内»] },
    express .provider .duty .user [.«显著提示兑换功能»] { required := [.«提供积分兑换功能»] },
    express .user .duty .provider [.«阅读兑换提示»] { required := [.«选择兑换前»] },
    express .user .effect .provider [.«专属权益不受影响»] { required := [.«订阅有效期内», .«选择不兑换»] }]

-- 免费 · 以实际开放为准
def paragraph_5848 : Clause :=
  clause 5848 "3.2.4" "83a24ff88f94880e" [
    express .user .possibility .provider [.«获取免费或限免服务»]]

-- 保证 · 另约除外，用户自行评估
def paragraph_5922 : Clause :=
  clause 5922 "3.2.4(1)" "fce48df91e6a8c3a" [
    express .provider .noDuty .user [.«保证免费服务»] { required := [.«使用免费服务»], excluded := [.«另有约定»] },
    express .user .duty .provider [.«自行评估适用性及后果»] { required := [.«使用免费服务前»] }] (sources := [5848])

-- 限制 · 风控限制、下架与尽量通知
def paragraph_5984 : Clause :=
  clause 5984 "3.2.4(2)" "78ca9f6b8d884839" [
    express .provider .possibility .user [.«限制免费服务»] { required := [.«风控等原因»] },
    express .provider .possibility .user [.«调整或提前下架免费服务»],
    express .provider .effort .user [.«合理期限提前通知»] { required := [.«免费服务变动»] },
    express .provider .disclaimer .user [.«免费服务变动责任»] { required := [.«免费服务变动»] }] (sources := [5848])

-- 开通 · 购买步骤及成功付款缺一不可，内容按套餐和页面
def paragraph_6094 : Clause :=
  clause 6094 "3.3.1" "94543058c6c04120" [
    express .user .effect .provider [.«开通个人订阅并取得套餐权益»] { required := [.«完成购买步骤», .«确认支付成功»] }]

-- 变动 · 有效期内调整应通知且可查询
def paragraph_6230 : Clause :=
  clause 6230 "3.3.2" "9397b204e1202445" [
    express .provider .possibility .user [.«调整已购权益»] { required := [.«订阅有效期内»] },
    express .provider .duty .user [.«通知权益调整»] { required := [.«调整已购权益时»] },
    express .user .permission .provider [.«查询调整详情»] { required := [.«调整已购权益时»] }]

-- 使用 · 登录绑定账号为使用前提
def paragraph_6315 : Clause :=
  clause 6315 "3.3.3" "a9319b1a7c2f2c2b" [
    express .user .duty .provider [.«登录订阅账号»] { required := [.«使用订阅服务»] }] (needs := ["百度搭子用户协议账号条款"])

-- 终端 · 登录总量与同时在线量分开，未提供具体上限
def paragraph_6390 : Clause :=
  clause 6390 "3.3.4" "9939daf61c8aa00d" [
    express .provider .effect .user [.«限制登录和同时在线终端数»],
    express .provider .power .user [.«限制登录», .«限制使用», .«中断或终止服务»] { alternatives := [.«登录终端超限», .«同时在线终端超限»] }]

-- 届满 · 将未续费或继续购买按两者均未发生读取，换档情形待核
def paragraph_6492 : Clause :=
  clause 6492 "3.3.5" "193cd0725795a05b" [
    express .user .effect .provider [.«恢复普通账号», .«失去订阅权益»] { required := [.«订阅期满»], excluded := [.«已续费», .«续购其他档»] }]

-- 续费 · 月年连续订阅以购买页为准
def paragraph_6567 : Clause :=
  clause 6567 "3.3.6" "9d46ba3f0ee67c7e" [
    express .provider .effect .user [.«支持连续包月包年»],
    express .provider .possibility .user [.«调整续费类型及权益»] { alternatives := [.«业务发展», .«需求变化»] }]

-- 查询 · 登录订阅账号查权益和期限
def paragraph_6713 : Clause :=
  clause 6713 "3.3.7" "15bc2f7117e0e1d8" [
    express .user .permission .provider [.«查询付费权益»] { required := [.«已开通个人订阅», .«登录订阅账号»] }]

-- 路径 · 设置中的订阅管理
def paragraph_6768 : Clause :=
  clause 6768 "@6768" "60ece929dcfe628b" [] (sources := [6713]) (reason := "设置中的订阅管理")

-- 训练 · 加密、严格去标识且不可重识别才可能用于训练，设置可关闭
def paragraph_6786 : Clause :=
  clause 6786 "3.3.8" "a31a432bb53e9462" [
    express .provider .possibility .user [.«评估分析并训练服务数据与回复»] { required := [.«使用搭子付费服务», .«安全加密», .«严格去标识化», .«无法重识别个人»], excluded := [.«已关闭优化设置»] },
    express .user .power .provider [.«关闭训练优化设置»]]

-- 路径 · 账号与安全中的优化体验开关
def paragraph_6925 : Clause :=
  clause 6925 "@6925" "ef90c679ad4a9747" [] (sources := [6786]) (reason := "账号与安全中的优化体验开关")

-- 用途 · 积分可用于列举及其他服务
def paragraph_6962 : Clause :=
  clause 6962 "3.4.1" "719c1b24c3995b83" [
    express .user .permission .provider [.«积分兑换平台功能»]]

-- 执行 · 任务执行示例
def paragraph_7031 : Clause :=
  clause 7031 "@7031" "cddc2d5891adde28" [
    express .user .permission .provider [.«积分兑换任务执行»]] (sources := [6962])

-- 技能 · 技能调用示例
def paragraph_7039 : Clause :=
  clause 7039 "@7039" "3f19cfd132c7aab7" [
    express .user .permission .provider [.«积分兑换技能调用»]] (sources := [6962])

-- 生成 · 多模态示例
def paragraph_7049 : Clause :=
  clause 7049 "@7049" "28ed2ebd098686ac" [
    express .user .permission .provider [.«积分兑换多模态生成»]] (sources := [6962])

-- 分析 · 分析和可视化示例
def paragraph_7063 : Clause :=
  clause 7063 "@7063" "ca8fe7b609a1f0c7" [
    express .user .permission .provider [.«积分兑换分析及可视化»]] (sources := [6962])

-- 充值 · 积分充值和订阅订单分开
def paragraph_7072 : Clause :=
  clause 7072 "3.4.1@7072" "6080ad6413da8954" [
    express .user .effect .provider [.«兑换量依页面», .«积分限约定搭子功能»],
    express .provider .effect .user [.«不支持积分退款或反向换币»] { required := [.«充值积分成功»] }]

-- 有效期 · 类型影响期限，可查记录
def paragraph_7194 : Clause :=
  clause 7194 "3.4.2" "4c8434d433b20800" [
    express .user .effect .provider [.«期限依积分类型»],
    express .user .permission .provider [.«查看余额获得消耗记录»]]

-- 路径 · 设置中的积分消耗
def paragraph_7259 : Clause :=
  clause 7259 "@7259" "f2efb99745c791ff" [] (sources := [7194]) (reason := "设置中的积分消耗")

-- 异议 · 以页面记录为据，核实错误后须改正
def paragraph_7277 : Clause :=
  clause 7277 "3.4.2@7277" "4b6fd036e6f34267" [
    express .user .effect .provider [.«页面记录作为使用依据»],
    express .user .permission .provider [.«联系公司»] { required := [.«积分记录有异议»] },
    express .provider .duty .user [.«更正积分记录»] { required := [.«核查确认积分记录错误»] }]

-- 收取 · 公司或指定方收取，渠道费不固定
def paragraph_7365 : Clause :=
  clause 7365 "3.4.3" "ec0f42cf4fcf17fa" [
    express .provider .effect .user [.«公司或指定方收取积分费用»] { required := [.«充值积分»] },
    express .external .possibility .provider [.«收取渠道手续费»] { required := [.«充值积分»] },
    express .user .duty .provider [.«注意手续费选择充值方式»] { required := [.«充值积分»] }]

-- 错充 · 需审慎核实账号金额，用户原因错充致损自担
def paragraph_7476 : Clause :=
  clause 7476 "3.4.4" "c9e514d9afa7812a" [
    express .user .duty .provider [.«按需购买核实设备账号手机号金额»] { required := [.«充值积分»] },
    express .user .liability .provider [.«自担错充损失»] { required := [.«用户原因错充致损»] },
    express .provider .disclaimer .user [.«错充赔偿补偿»] { required := [.«用户原因错充致损»] }]

-- 差额 · 发现错误可纠正，少发确认后应补，多发仅授权扣差
def paragraph_7701 : Clause :=
  clause 7701 "3.4.5" "81c6e5b3f9e7a343" [
    express .provider .power .user [.«纠正处理错误»] { required := [.«发现积分处理错误»] },
    express .provider .duty .user [.«尽快补足差额»] { required := [.«确认积分处理错误», .«实收积分少于应收»] },
    express .provider .power .user [.«直接扣除差额»] { required := [.«发现积分处理错误», .«实收积分多于应收»] }]

-- 标价 · 按实际购买界面
def paragraph_7892 : Clause :=
  clause 7892 "4.1.1" "4775951bdabd5653" [
    express .user .effect .provider [.«收费依购买页»]]

-- 兑换量 · 取购买或兑换时标示
def paragraph_7942 : Clause :=
  clause 7942 "4.1.2" "d123fd8dfa283a01" [
    express .user .effect .provider [.«收费及兑换量依交易时页面»]]

-- 调价 · 一般公布生效，已购不变，续费另购用新价
def paragraph_8024 : Clause :=
  clause 8024 "4.1.3" "44887d2976315762" [
    express .provider .possibility .user [.«调整价格»] { required := [.«市场经营权益等原因»] },
    express .provider .effect .user [.«调价自公布生效»] { required := [.«已公布调价»] },
    express .user .effect .provider [.«既购权益不变»] { required := [.«调价生效前已购»] },
    express .user .effect .provider [.«适用新价»] { required := [.«调价已生效»], alternatives := [.«届满续费», .«另购»] },
    express .provider .duty .user [.«通知虚拟权益调价»] { required := [.«自动续费已开通», .«虚拟权益调价»] },
    express .provider .effort .user [.«保障用户合法权益»] { required := [.«自动续费已开通», .«虚拟权益调价»] }]

-- 价格解释 · 另有页面说明除外
def paragraph_8241 : Clause :=
  clause 8241 "4.1.4" "ebcd03a16c3a757b" [
    express .parties .priority .provider [.«页面另行说明优先»] { required := [.«页面另有价格说明»] } (takesPriority := ["购买界面及权益详情"])] (needs := ["购买界面及权益详情"])

-- 成交 · 促销等可改变成交价格，取结算页
def paragraph_8306 : Clause :=
  clause 8306 "4.1.4(1)" "9f8980b62e1e1958" [
    express .user .effect .provider [.«以订单结算价格为准»] { excluded := [.«页面另有价格说明»] }] (sources := [8241])

-- 异常 · 显示异常及时联系补正
def paragraph_8406 : Clause :=
  clause 8406 "4.1.4(2)" "1dbb789ed2bf1210" [
    express .user .effect .provider [.«以订单结算价格为准»] { required := [.«价格显示异常»], excluded := [.«页面另有价格说明»] },
    express .user .duty .provider [.«立即联系补正»] { required := [.«发现价格异常»] }] (sources := [8241])

-- 登录 · 另约除外
def paragraph_8529 : Clause :=
  clause 8529 "4.2.1" "4946851fd53d5121" [
    express .user .duty .provider [.«登录用户账号»] { required := [.«开通或购买付费服务»], excluded := [.«本协议另有约定»] }]

-- 支付 · 方式依指定终端页面
def paragraph_8579 : Clause :=
  clause 8579 "4.2.2" "9cb0118dfb135398" [
    express .user .duty .provider [.«按指示以指定方式支付»] { required := [.«购买付费服务»] }]

-- 退款 · 引出条件与流程
def paragraph_8664 : Clause :=
  clause 8664 "4.2.3" "8241aeda24fbdb5f" [] (reason := "引出条件与流程")

-- 申请 · 实付起算，月季与年分流，含赠分；批准才回收
def paragraph_8676 : Clause :=
  clause 8676 "@8676" "d56833cf1c65c6d1" [
    express .user .permission .provider [.«申请订单退款»] { required := [.«实付后24小时内»], alternatives := [.«月付», .«季付»], excluded := [.«已用订单积分含活动赠分»] },
    express .user .permission .provider [.«申请订单退款»] { required := [.«年付», .«实付后七个自然日内»], excluded := [.«已用订单积分含活动赠分»] },
    express .provider .effect .user [.«回收全部订单积分及已有周边», .«停止其他订单权益»] { required := [.«退款审批通过»] }] (sources := [8664])

-- 渠道 · 部分第三方主导咨询与进度，百度合理协助
def paragraph_8861 : Clause :=
  clause 8861 "@8861" "998e3e2cdc41f21e" [
    express .provider .effect .user [.«咨询进度依第三方»] { required := [.«部分第三方渠道申请退款»] },
    express .provider .duty .user [.«合理协助退款»] { required := [.«部分第三方渠道申请退款»] }] (sources := [8664])

-- 工单 · 先确认条件再登录反馈，客服跟进
def paragraph_8929 : Clause :=
  clause 8929 "@8929" "3215e9f27c8aed9e" [
    express .user .duty .provider [.«核对条件登录客户端提交反馈»] { required := [.«发起工单退款»] },
    express .provider .duty .user [.«客服联系处理»] { required := [.«提交退款工单»] }] (sources := [8664])

-- 退订 · 列举退订方式
def paragraph_9008 : Clause :=
  clause 9008 "4.2.4" "6a3191103fa41114" [
    express .user .power .provider [.«退订自动续费»]]

-- 端内 · 订阅管理中的常见入口依页面
def paragraph_9041 : Clause :=
  clause 9041 "4.2.4@9041" "b14719725534294f" [
    express .user .permission .provider [.«端内退订»]] (sources := [9008])

-- 渠道 · 无法端内操作或卸载时
def paragraph_9098 : Clause :=
  clause 9098 "4.2.4@9098" "e3b46e3647894abb" [
    express .user .permission .provider [.«支付渠道退订»] { alternatives := [.«端内无法操作», .«已卸载应用»] }] (sources := [9008])

-- 支付宝 · 支付宝用户路径分组
def paragraph_9133 : Clause :=
  clause 9133 "4.2.4(1)" "24aa604661e6ed5c" [] (sources := [9098]) (reason := "支付宝用户路径分组")

-- 关闭 · 支付设置中确认关闭
def paragraph_9144 : Clause :=
  clause 9144 "4.2.4@9144" "bd73ac91f7965f0f" [
    express .user .permission .provider [.«支付宝关闭服务»] { required := [.«支付宝用户»], alternatives := [.«端内无法操作», .«已卸载应用»] }] (sources := [9133])

-- 微信 · 微信用户路径分组
def paragraph_9226 : Clause :=
  clause 9226 "4.2.4(2)" "5354d54642df81bb" [] (sources := [9098]) (reason := "微信用户路径分组")

-- 关闭 · 钱包支付设置中确认关闭
def paragraph_9236 : Clause :=
  clause 9236 "4.2.4@9236" "214d9b2fe7e19807" [
    express .user .permission .provider [.«微信关闭扣费»] { required := [.«微信支付用户»], alternatives := [.«端内无法操作», .«已卸载应用»] }] (sources := [9226])

-- 苹果 · 苹果支付路径分组
def paragraph_9316 : Clause :=
  clause 9316 "4.2.4(3)" "28558c128d36bb66" [] (sources := [9098]) (reason := "苹果支付路径分组")

-- 苹果 · 当前未开通苹果连续包月，咨询不等于可签约
def paragraph_9339 : Clause :=
  clause 9339 "4.2.4@9339" "b1a4c81d777f0bdc" [
    express .provider .effect .user [.«暂未开通苹果连续包月»],
    express .user .permission .provider [.«联系苹果客服»] { required := [.«苹果渠道订阅疑问»] }] (sources := [9316])

-- 旧令 · 退订前已有授权与是否已扣分开
def paragraph_9401 : Clause :=
  clause 9401 "4.2.4@9401" "fc6a7f89d9ea2854" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«退订前已授权扣款指令»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«退订前已授权扣款指令», .«该指令已扣款»] }] (sources := [9008])

-- 退订效果 · 保留当期，状态以实际签约为准
def paragraph_9459 : Clause :=
  clause 9459 "4.2.4@9459" "7d3182cf1be505a4" [
    express .provider .effect .user [.«当期权益不变», .«下一周期起不再自动扣费»] { required := [.«支付渠道已退订»] },
    express .provider .possibility .user [.«状态显示延迟»] { required := [.«支付渠道已退订»] },
    express .user .effect .provider [.«以实际签约状态为准»]] (sources := [9008])

-- 更新 · 优化可伴随下线，保障为努力
def paragraph_9541 : Clause :=
  clause 9541 "5.1" "405a1a5bf0ce6a8c" [
    express .provider .possibility .user [.«更新优化或调整下线权益»] { required := [.«改善体验完善服务»] },
    express .provider .effort .user [.«保障用户权益»] { required := [.«服务更新优化»] }]

-- 本人 · 限本人使用，转授权需书面同意，可疑使用可立即处置
def paragraph_9643 : Clause :=
  clause 9643 "5.2" "31a1d661d13efdca" [
    express .user .duty .provider [.«本人注册账号使用并妥善保管密码»],
    express .user .ban .provider [.«赠借出租转让售卖或许可他人使用账号权益»] { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停或终止服务权益»] { alternatives := [.«发现非本人使用», .«有合理理由认为非本人使用»] },
    express .user .liability .provider [.«自担账号损失»] { required := [.«泄漏遗失被盗等损失»], excluded := [.«搭子或公司过错»] }]

-- 使用 · 购买时了解详情，限期使用
def paragraph_9880 : Clause :=
  clause 9880 "5.3" "f695510c7da9327c" [
    express .user .permission .provider [.«使用已购服务权益»] { required := [.«购买完成», .«订阅有效期内»] },
    express .user .duty .provider [.«查阅理解购买页面及权益详情»] { required := [.«购买时»] }]

-- 变动 · 外部原因致权益受阻须通知
def paragraph_10062 : Clause :=
  clause 10062 "5.4" "e35e2b867645cd6e" [
    express .provider .duty .user [.«适当通知»] { required := [.«法规政府情势等致付费权益受阻»] },
    express .provider .disclaimer .user [.«相关损失»] { required := [.«法规政府情势等致付费权益受阻»] },
    express .user .permission .provider [.«联系公司»] { required := [.«有疑问»] }]

-- 不当使用 · 以下行为触发作废、不退费及追偿，区分损失与获利
def paragraph_10181 : Clause :=
  clause 10181 "5.5" "fe531a7825ad883e" [
    express .provider .power .user [.«取消或作废付费权益», .«按第七条采取措施»] { required := [.«存在所列不当开通使用»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«存在所列不当开通使用»] },
    express .user .liability .provider [.«自负不当使用后果»] { required := [.«存在所列不当开通使用»] },
    express .provider .claim .user [.«追偿»] { required := [.«存在所列不当开通使用», .«造成公司损失»] },
    express .provider .claim .user [.«返还获利»] { required := [.«存在所列不当开通使用», .«取得转让等收益或非法获利»] }]

-- 取得 · 未授权渠道取得或恶意利用
def paragraph_10362 : Clause :=
  clause 10362 "5.5(1)" "6fcd76c0c41ea5a0" [
    express .user .ban .provider [.«盗取利用缺陷或未授权渠道获取权益», .«恶意利用破坏权益»]] (sources := [10181])

-- 营利 · 商用例外限营利项
def paragraph_10495 : Clause :=
  clause 10495 "5.5(2)" "46e1d1ec8d30a433" [
    express .user .ban .provider [.«营利使用付费权益»] { excluded := [.«单项允许商业用途»] },
    express .user .ban .provider [.«非法获利», .«销售转移许可或有偿出借权益»]] (sources := [10181])

-- 修改 · 非法变更记录或使用
def paragraph_10585 : Clause :=
  clause 10585 "5.5(3)" "a474abd644dd0203" [
    express .user .ban .provider [.«非法篡改期限消费交易状态», .«非法方式或目的使用服务»]] (sources := [10181])

-- 技术 · 包含协助
def paragraph_10655 : Clause :=
  clause 10655 "5.5(4)" "939d9b67baef9751" [
    express .user .ban .provider [.«破坏篡改付费服务保护措施»] (ways := [.direct, .assist])] (sources := [10181])

-- 侵权 · 包括公司和第三方
def paragraph_10716 : Clause :=
  clause 10716 "5.5(5)" "39361bfd345fbef8" [
    express .user .ban .provider [.«利用付费权益侵权»]] (sources := [10181])

-- 未成年 · 包括涉嫌危害
def paragraph_10761 : Clause :=
  clause 10761 "5.5(6)" "ff5861297f368a8a" [
    express .user .ban .provider [.«危害或涉嫌危害未成年人»]] (sources := [10181])

-- 其他 · 保留平台规则
def paragraph_10789 : Clause :=
  clause 10789 "5.5(7)" "8b88345611db6593" [
    express .user .ban .provider [.«其他违法违约违规使用»]] (sources := [10181]) (needs := ["相关平台规则"])

-- 投诉 · 内容须有权且不侵权，接诉核实才可据此移除
def paragraph_10819 : Clause :=
  clause 10819 "5.6" "2ea3a4993280fe5b" [
    express .user .duty .provider [.«确保原创或合法授权含转授权», .«确保内容不侵权»] { required := [.«提供内容»] },
    express .user .liability .provider [.«自担侵权及移除损失»] { required := [.«违反内容权利保证»] },
    express .provider .power .user [.«移除侵权内容»] { required := [.«违反内容权利保证», .«收到权利人投诉», .«依规则核实»] },
    express .provider .claim .user [.«追偿»] { required := [.«内容侵权致公司损失»] },
    express .provider .power .user [.«按第七条采取措施»] { required := [.«内容侵权致公司损失»] }] (needs := ["相关平台规则"])

-- 设备 · 自备设备费用
def paragraph_11179 : Clause :=
  clause 11179 "5.7" "26499c3e48845d2a" [
    express .user .duty .provider [.«自备设备承担接入成本»]]

-- 营销 · 可能发送，可按随附选项退订
def paragraph_11283 : Clause :=
  clause 11283 "5.8" "cbbf2bc29c41457c" [
    express .provider .possibility .user [.«发送推荐福利优惠信息»],
    express .user .permission .provider [.«关闭退订营销信息»] { required := [.«不同意接收»] }]

-- 停止 · 引出中止终止类别
def paragraph_11405 : Clause :=
  clause 11405 "6.1" "417baf971e4a16ca" [] (reason := "引出中止终止类别")

-- 主动 · 包括届满未续和注销
def paragraph_11432 : Clause :=
  clause 11432 "6.1(1)" "c61e7984392ae513" [
    express .user .effect .provider [.«属付费中止或终止情形»] { alternatives := [.«主动中止或终止», .«到期未续费», .«注销用户账号»] }] (sources := [11405])

-- 违约 · 公司实际处置为条件
def paragraph_11486 : Clause :=
  clause 11486 "6.1(2)" "8d7379dafb46499a" [
    express .provider .effect .user [.«属付费中止或终止情形»] { required := [.«公司因违约中止或终止»] }] (sources := [11405])

-- 监管 · 包括不可抗力
def paragraph_11516 : Clause :=
  clause 11516 "6.1(3)" "18e6155297f62f5f" [
    express .provider .effect .user [.«属付费中止或终止情形»] { required := [.«公司因监管要求或不可抗力中止或终止»] }] (sources := [11405])

-- 法定 · 其他法定事由
def paragraph_11560 : Clause :=
  clause 11560 "6.1(4)" "06325f0dfb1c29d1" [
    express .provider .effect .user [.«属付费中止或终止情形»] { required := [.«法定应中止或终止»] }] (sources := [11405])

-- 通知 · 可确保收到提示但无义务
def paragraph_11586 : Clause :=
  clause 11586 "6.2" "eb039fdf9dd02cd9" [
    express .provider .power .user [.«确保收到特别通知»] { required := [.«付费服务中止或终止»] },
    express .provider .noDuty .user [.«确保收到特别通知»] { required := [.«付费服务中止或终止»] },
    express .user .permission .provider [.«联系客服»] { required := [.«发现无法正常使用»] }]

-- 后果 · 仅适用第六条列出的中止或终止
def paragraph_11648 : Clause :=
  clause 11648 "6.3" "98ef43e550016166" [] (sources := [11405]) (reason := "仅适用第六条列出的中止或终止")

-- 责任 · 法定责任例外
def paragraph_11673 : Clause :=
  clause 11673 "6.3.1" "32bd3da14d429bfd" [
    express .provider .disclaimer .userOrThird [.«中止终止责任»] { required := [.«第六条中止或终止»], excluded := [.«法律规定的责任»] }] (sources := [11648])

-- 退费 · 协议特别约定除外
def paragraph_11708 : Clause :=
  clause 11708 "6.3.2" "32d00e3ff8db0653" [
    express .provider .effect .user [.«已收费不退»] { required := [.«第六条中止或终止»], excluded := [.«本协议特别约定退费»] }] (sources := [11648])

-- 数据 · 有权但无义务保留
def paragraph_11736 : Clause :=
  clause 11736 "6.3.3" "5469f76b561bcd5a" [
    express .provider .power .user [.«确保用户数据保留»] { required := [.«第六条中止或终止»] },
    express .provider .noDuty .user [.«确保用户数据保留»] { required := [.«第六条中止或终止»] }] (sources := [11648])

-- 终止 · 已生权义不受影响，特定损失须赔偿
def paragraph_11775 : Clause :=
  clause 11775 "6.4" "98048a9973b6e1bd" [
    express .user .effect .provider [.«无权要求继续服务权益及已终止义务»] { required := [.«付费服务终止»] },
    express .parties .effect .provider [.«终止前权义不变»] { required := [.«付费服务终止»] },
    express .user .liability .provider [.«赔偿公司损失费用»] { required := [.«用户原因致公司被索赔或处罚等»] }]

-- 索赔 · 用户违规所致第三方主张
def paragraph_11925 : Clause :=
  clause 11925 "7.1" "d7d8b9a9d11d54a1" [
    express .user .liability .provider [.«独立承担第三方索赔»] { required := [.«用户违规引发第三方主张»] },
    express .user .liability .provider [.«赔偿公司损失费用»] { required := [.«用户违规引发第三方主张», .«造成公司损失»] }]

-- 禁行 · 违法内容、犯罪、网络及侵权行为与发现后处置权
def paragraph_12024 : Clause :=
  clause 12024 "7.2" "602e6462164be082" [
    express .user .duty .provider [.«遵守法律及公序良俗»],
    express .user .ban .provider [.«危害网络或国家安全利益», .«煽动颠覆分裂宣扬恐怖极端民族仇恨», .«传播暴力色情或编传扰序虚假信息», .«实施诈骗洗钱勒索赌博等犯罪», .«侵害他人合法权益»],
    express .provider .power .user [.«管理账号和权限»] { required := [.«发现第七条所列行为»] }]

-- 警示 · 可要求整改
def paragraph_12273 : Clause :=
  clause 12273 "7.2.1" "d57b02ada081b2f2" [
    express .provider .power .user [.«警示并要求整改»] { alternatives := [.«发现第七条所列行为», .«适用第七条措施的转引条件成立»] }] (sources := [12024])

-- 终止 · 允许拒开或不预告终止，已终止时无需退费
def paragraph_12300 : Clause :=
  clause 12300 "7.2.2" "95c779da4c07b5db" [
    express .provider .power .user [.«拒绝开通», .«无通知立即终止全部或部分权益»] { alternatives := [.«发现第七条所列行为», .«适用第七条措施的转引条件成立»] },
    express .provider .noDuty .user [.«退费»] { required := [.«依第七条立即终止»] }] (sources := [12024])

-- 限制 · 权限范围可部分或全部
def paragraph_12350 : Clause :=
  clause 12350 "7.2.3" "c4f66f727908488f" [
    express .provider .power .user [.«限制冻结部分或全部功能权限»] { alternatives := [.«发现第七条所列行为», .«适用第七条措施的转引条件成立»] }] (sources := [12024])

-- 封禁 · 暂时与永久并列
def paragraph_12380 : Clause :=
  clause 12380 "7.2.4" "c321c118ff2396c9" [
    express .provider .power .user [.«暂时冻结», .«永久封禁或冻结»] { alternatives := [.«发现第七条所列行为», .«适用第七条措施的转引条件成立»] }] (sources := [12024])

-- 购买 · 可限制后续购买或享受
def paragraph_12409 : Clause :=
  clause 12409 "7.2.5" "46e956860b96aca0" [
    express .provider .power .user [.«限制禁止购买或继续享受»] { alternatives := [.«发现第七条所列行为», .«适用第七条措施的转引条件成立»] }] (sources := [12024])

-- 索赔 · 公司或平台可要求合理费用等
def paragraph_12440 : Clause :=
  clause 12440 "7.2.5@12440" "8aa65005f9301f32" [
    express .provider .claim .user [.«赔偿损失及合理费用»] { required := [.«用户行为造成公司损失»] }] (sources := [12024])

-- 报告 · 可保存信息并报告有关机关
def paragraph_12522 : Clause :=
  clause 12522 "7.3" "4b397c37b07a2191" [
    express .provider .power .user [.«保存用户账号信息», .«向主管公安司法机关报告»] { required := [.«发生相关违法违规犯罪行为»] }]

-- 上限 · 排除法律禁止情形，前十二个月仅计涉事产品服务实付
def paragraph_12600 : Clause :=
  clause 12600 "7.4" "38b6fbf69e9521d4" [
    express .provider .effect .user [.«责任限直接损失及事前十二个月涉事产品实付上限»] { required := [.«发生协议责任»], excluded := [.«法律禁止责任限制»] },
    express .provider .disclaimer .user [.«商誉收入业务中断数据利润等损失»] { excluded := [.«法律禁止责任限制»] }]

-- 知识产权 · 他人法定权益保留，另约或事前书面同意排除所列禁令
def paragraph_12768 : Clause :=
  clause 12768 "8.1" "45d0bf03fe4088fe" [
    express .provider .effect .user [.«享有软件服务信息知识产权»] { excluded := [.«他人依法享有相应权利»] },
    express .user .ban .provider [.«商用公司内容», .«逆向或影响原有功能», .«破解或尝试破解安全保密措施», .«爬取存储缓存下载镜像资源», .«开发同类产品服务»] { excluded := [.«本协议另有约定», .«公司事先书面同意»] } (ways := [.direct, .assist, .allow]),
    express .user .liability .provider [.«承担全部损失»] { required := [.«违反知识产权限制致损»] }]

-- 来源 · 公司与创作者分别享权，越界致损须负责
def paragraph_13243 : Clause :=
  clause 13243 "8.2" "6379991a11e47e62" [
    express .provider .effect .user [.«自有或获授权享有公司内容权利»],
    express .external .effect .provider [.«享有创作者内容权利»],
    express .user .ban .provider [.«超使用规则处分或使用两类内容»],
    express .user .liability .provider [.«承担全部损失»] { required := [.«越界使用处分致损»] }] (needs := ["付费服务使用规则"])

-- 责任 · 公司与创作者各自负责，争议尽力协助
def paragraph_13535 : Clause :=
  clause 13535 "8.3" "52af462f41011b20" [
    express .provider .liability .user [.«公司内容合法合规责任»],
    express .external .liability .provider [.«创作者内容全部责任»],
    express .user .permission .provider [.«向公司投诉»] { alternatives := [.«创作者内容违法侵权», .«与创作者争议»] },
    express .provider .effort .user [.«协助解决»] { required := [.«与创作者争议»] },
    express .provider .disclaimer .user [.«创作者纠纷责任»] { required := [.«与创作者争议»] }]

-- 许可 · 两项授权对象不同，免费全球永久及转授权仅标入优化许可
def paragraph_13764 : Clause :=
  clause 13764 "8.4" "f03f81ef73bf6551" [
    express .provider .permission .user [.«免费全球永久优化模型服务», .«转让或分许可再许可优化权»] { alternatives := [.«输入内容», .«生成内容», .«发布内容», .«传播内容»] },
    express .provider .permission .user [.«品牌宣传推广研究»] { alternatives := [.«输入内容», .«上传内容», .«发布内容», .«传播内容»] }]

-- 风险 · 支付违法风险下依法协助不作责任依据
def paragraph_14014 : Clause :=
  clause 14014 "9.1" "cd4db2c4a04a93ee" [
    express .provider .noDuty .user [.«追究不法分子或代赔»] { required := [.«支付违法风险»] },
    express .provider .duty .user [.«法律允许范围内帮助»] { required := [.«支付违法风险»] },
    express .provider .effect .user [.«帮助不构成担责依据»] { required := [.«提供支付风险帮助»] }]

-- 外因 · 中断或数据损失免责，尽可能预告
def paragraph_14228 : Clause :=
  clause 14228 "9.2" "e4bf1cda79a62a00" [
    express .provider .disclaimer .user [.«中断数据损失赔偿»] { required := [.«所列不可控或难预见风险导致中断或数据损失»] },
    express .provider .noDuty .user [.«退费»] { required := [.«所列不可控或难预见风险导致中断或数据损失»] },
    express .provider .effort .user [.«事先通告»] { required := [.«所列技术等风险»] }]

-- 中断 · 公司过错触发恢复及补偿，形式不固定
def paragraph_14442 : Clause :=
  clause 14442 "9.3" "48090319de33ab57" [
    express .provider .duty .user [.«尽快恢复权益», .«按实际情况补偿»] { required := [.«公司过错致异常中断或不可用»] },
    express .provider .effort .user [.«保障用户权益»] { required := [.«公司过错致异常中断或不可用»] }]

-- 自因 · 不能提供或错误须由用户原因导致
def paragraph_14561 : Clause :=
  clause 14561 "9.4" "119ff5ddc99fef12" [
    express .user .liability .provider [.«自担服务错误损失»] { required := [.«用户原因致无法服务或错误并致损»] },
    express .provider .disclaimer .user [.«服务错误责任»] { required := [.«用户原因致无法服务或错误并致损»] }]

-- 账号 · 账号失效遗失封停为示例
def paragraph_14633 : Clause :=
  clause 14633 "9.4(1)" "2ba7547a0d957a0b" [
    express .user .effect .provider [.«属用户原因示例»] { required := [.«账号失效遗失或封停»] }] (sources := [14561])

-- 支付 · 绑定账户问题为示例
def paragraph_14654 : Clause :=
  clause 14654 "9.4(2)" "fff0327e00d1ca89" [
    express .user .effect .provider [.«属用户原因示例»] { required := [.«绑定支付银行账户原因»] }] (sources := [14561])

-- 密码 · 告知密码致损为示例
def paragraph_14722 : Clause :=
  clause 14722 "9.4(3)" "582fdda8f4845da9" [
    express .user .effect .provider [.«属用户原因示例»] { required := [.«向他人告知密码致损»] }] (sources := [14561])

-- 过错 · 故意重大过失为示例
def paragraph_14752 : Clause :=
  clause 14752 "9.4(4)" "b1cd9f54ea179403" [
    express .user .effect .provider [.«属用户原因示例»] { required := [.«用户故意或重大过失致财损»] }] (sources := [14561])

-- 外部 · 须遵守有约束力的第三方规则
def paragraph_14777 : Clause :=
  clause 14777 "9.5" "f6a3233bb470470e" [
    express .user .duty .provider [.«同意遵守第三方规则»] { required := [.«付费涉及第三方服务»] },
    express .user .duty .provider [.«与第三方解决争议»] { required := [.«第三方付费服务争议»] },
    express .provider .disclaimer .userOrThird [.«第三方服务争议责任»] { required := [.«第三方付费服务争议»] }] (needs := ["第三方协议规则"])

-- 运营 · 可变更存续或内容，保障为努力
def paragraph_14900 : Clause :=
  clause 14900 "9.6" "34f911d6d068dced" [
    express .provider .possibility .user [.«停止或调整服务权益»] { required := [.«运营市场政策等因素»] },
    express .user .effect .provider [.«以实际可用权益为准»],
    express .provider .effort .user [.«保障用户权益»]]

-- 保证 · 以下不保证项非否定所有义务
def paragraph_15032 : Clause :=
  clause 15032 "9.7" "84d651748753310f" [] (reason := "以下不保证项非否定所有义务")

-- 预期 · 适用性和预期
def paragraph_15089 : Clause :=
  clause 15089 "9.7(1)" "55e7fd06299bf193" [
    express .provider .noDuty .user [.«保证符合要求或预期»]] (sources := [15032])

-- 质量 · 无干扰、及时安全可靠无误
def paragraph_15129 : Clause :=
  clause 15129 "9.7(2)" "4a64235beb129afb" [
    express .provider .noDuty .user [.«保证及时安全可靠无误无干扰»]] (sources := [15032])

-- 修复 · 不承诺所有错误及时修复
def paragraph_15178 : Clause :=
  clause 15178 "9.7(3)" "a36d2fce77cdee72" [
    express .provider .noDuty .user [.«保证所有错误及时更正»]] (sources := [15032])

-- 改进 · 合理意见应考虑
def paragraph_15213 : Clause :=
  clause 15213 "9.7@15213" "7891da87399e56c7" [
    express .provider .duty .user [.«充分考虑合理意见»] { required := [.«收到合理意见»] },
    express .provider .duty .user [.«不断优化功能服务»]]

-- 反馈 · 客户端反馈的响应
def paragraph_15293 : Clause :=
  clause 15293 "10.1" "6ac625554ce4d498" [
    express .user .permission .provider [.«客户端反馈疑问投诉建议»],
    express .provider .duty .user [.«及时响应处理»] { required := [.«收到服务反馈»] }]

-- 投诉 · 投诉必要信息可给当事方或部门，用户负责真实性
def paragraph_15368 : Clause :=
  clause 15368 "10.2" "6dfe98cf7cf754f1" [
    express .provider .power .user [.«提供投诉必要信息»] { alternatives := [.«被他人投诉», .«拟投诉他人»] },
    express .user .duty .provider [.«保证投诉材料真实合法有效»] { required := [.«提供投诉材料»] }]

-- 未成年 · 监护人同意前不能使用；联系方式交叉指向第十二条，入口待核
def paragraph_15514 : Clause :=
  clause 15514 "11.1" "e03c73b376dea6c5" [
    express .minor .duty .provider [.«监护人指导阅读», .«取得监护人同意»] { required := [.«未满十八周岁»] },
    express .guardian .permission .provider [.«通知公司处理»] { required := [.«未成年未获同意»] },
    express .provider .power .user [.«限制相关账号功能»] { required := [.«未成年未获同意»] }]

-- 信息 · 展示须同意并允许依约处理
def paragraph_15664 : Clause :=
  clause 15664 "11.2" "963d9bf48de038fd" [
    express .user .advice .provider [.«谨慎发布未成年信息»],
    express .user .duty .provider [.«取得权利人同意并许可依约处理»] { required := [.«展示未成年肖像声音等»] },
    express .provider .power .user [.«处理侵权内容», .«视情况通知»] { required := [.«内容侵害未成年人»], alternatives := [.«权利人通知», .«保护未成年人需要»] }]

-- 引导 · 三方分别承担
def paragraph_15844 : Clause :=
  clause 15844 "11.3" "e80453533eea4682" [
    express .provider .effort .user [.«共同保护未成年人»],
    express .guardian .duty .provider [.«履行监护关注安全引导合理上网»],
    express .minor .duty .provider [.«在监督下合理使用避免沉迷»]]

-- 公约 · 青少年须遵守
def paragraph_15977 : Clause :=
  clause 15977 "11.4" "dd876b2219eb75d0" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»] { required := [.«青少年用户»] }] (needs := ["全国青少年网络文明公约"])

-- 学习 · 青少年学习要求
def paragraph_16006 : Clause :=
  clause 16006 "11.4(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«善于学习»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«浏览不良信息»] { required := [.«青少年用户»] }] (sources := [15977])

-- 交流 · 友好交流
def paragraph_16026 : Clause :=
  clause 16026 "11.4(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«诚信交流»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«侮辱欺诈»] { required := [.«青少年用户»] }] (sources := [15977])

-- 保护 · 自护要求
def paragraph_16046 : Clause :=
  clause 16046 "11.4(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«随意见网友»] { required := [.«青少年用户»] }] (sources := [15977])

-- 秩序 · 网络秩序
def paragraph_16066 : Clause :=
  clause 16066 "11.4(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护网络安全»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«破坏网络秩序»] { required := [.«青少年用户»] }] (sources := [15977])

-- 健康 · 身心健康
def paragraph_16086 : Clause :=
  clause 16086 "11.4(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«维护身心健康»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«沉迷虚拟时空»] { required := [.«青少年用户»] }] (sources := [15977])

-- 提示 · 引出监护人特别提示
def paragraph_16106 : Clause :=
  clause 16106 "11.5" "a6cfb88effd04a67" [] (reason := "引出监护人特别提示")

-- 监护 · 可推定同意不等于实际取得
def paragraph_16119 : Clause :=
  clause 16119 "11.5(1)" "b773ce6df5dd41c6" [
    express .guardian .duty .provider [.«指导监督注册使用»] { required := [.«被监护人使用付费服务»] },
    express .provider .power .user [.«认为已获监护同意»] { required := [.«被监护人申请注册»] }]

-- 支付 · 防范擅自支付
def paragraph_16194 : Clause :=
  clause 16194 "11.5(2)" "29f47b1e35b3ed2f" [
    express .guardian .duty .provider [.«保管支付设备账户密码»] { required := [.«被监护人使用付费服务»] }]

-- 法律 · 适用中国法，抵触时尽量依目的解释
def paragraph_16297 : Clause :=
  clause 16297 "12.1" "72e34100eded7a7e" [
    express .parties .effect .provider [.«适用中华人民共和国法律»],
    express .parties .duty .provider [.«依法依目的重释»] { required := [.«条款因抵触法律无效»] },
    express .parties .effect .provider [.«其余有效»] { required := [.«条款因抵触法律无效»] }]

-- 争议 · 签署地海淀，协商不成诉讼
def paragraph_16421 : Clause :=
  clause 16421 "12.2" "392d8cd334531c5b" [
    express .parties .effect .provider [.«签署地海淀»],
    express .parties .effort .provider [.«友好协商»] { required := [.«协议争议»] },
    express .parties .duty .provider [.«提交海淀有管辖权法院»] { required := [.«协议争议», .«协商不成»] }]

-- 标题 · 只便于阅读
def paragraph_16517 : Clause :=
  clause 16517 "12.3" "c08a78b5fb12ae37" [
    express .parties .effect .provider [.«标题不影响解释»]]

-- 独立 · 排除担保及特定关系
def paragraph_16558 : Clause :=
  clause 16558 "12.4" "cc0759b69c4b7451" [
    express .parties .effect .provider [.«独立主体不构成代理合伙合营雇佣», .«不构成明示默示担保条件»]]

-- 分离 · 其余条款继续约束
def paragraph_16631 : Clause :=
  clause 16631 "12.5" "67fcd532dd4b69ab" [
    express .parties .effect .provider [.«其余有效»] { alternatives := [.«部分无效», .«部分不可执行»] }]

-- 附录 · 限冲突事项，选连续订阅并确认才视为同意
def paragraph_16690 : Clause :=
  clause 16690 "@16690" "c70bffe59aef9a33" [
    express .provider .priority .user [.«续费附录优先»] { required := [.«附录与付费协议冲突»] } (takesPriority := ["百度搭子付费协议正文"]),
    express .user .effect .provider [.«视为同意续费附录»] { required := [.«选择连续订阅», .«确认后继续操作或使用»] }] (needs := ["百度搭子付费协议正文"])

-- 代扣 · 由渠道决定时点，苹果仅举例；成功后才延长
def paragraph_16896 : Clause :=
  clause 16896 "@16896" "7ca4b2b68aff9530" [
    express .provider .permission .user [.«委托渠道代扣下一期»] { required := [.«已开通付费服务», .«选择自动续费», .«计费周期即将到期»] },
    express .user .effect .provider [.«以实际扣费时间为准»] { required := [.«渠道自定扣费周期»] },
    express .provider .effect .user [.«自动延长一期»] { required := [.«续费扣款成功»] }] (needs := ["支付渠道扣费规则"])

-- 周期 · 月年类型依购买页，可调整
def paragraph_17201 : Clause :=
  clause 17201 "@17201" "c201c803292b163e" [
    express .user .permission .provider [.«选择页面所示续费类型»],
    express .provider .possibility .user [.«调整续费类型及权益»] { alternatives := [.«业务发展», .«需求变化»] }]

-- 免密 · 选择后可免验证扣款
def paragraph_17364 : Clause :=
  clause 17364 "附录3(1)" "451906d1373535a2" [
    express .external .permission .provider [.«免验证代扣下一期»] { required := [.«选择自动续费»] }]

-- 连续 · 用户退订与公司取消均为例外
def paragraph_17440 : Clause :=
  clause 17440 "附录3(2)" "becd95d05623e4be" [
    express .provider .effect .user [.«不限次数自动续订扣款»] { required := [.«选择自动续费»], excluded := [.«主动退订», .«公司取消自动续费»] }]

-- 尝试 · 未主动退订时允许按渠道规则在到期后一定期限尝试，不推定时长
def paragraph_17495 : Clause :=
  clause 17495 "附录3(3)" "811d7206521782bb" [
    express .provider .permission .user [.«余额不足仍可尝试扣款»] { required := [.«选择自动续费», .«到期后渠道允许期限内»], excluded := [.«主动退订»] }] (needs := ["支付渠道扣费规则"])

-- 延长 · 顺延针对不可抗力，余额问题用户自担
def paragraph_17580 : Clause :=
  clause 17580 "附录3(4)" "379857efcb6e952a" [
    express .provider .effect .user [.«自动延长一期»] { required := [.«续费扣款成功»] },
    express .provider .effect .user [.«顺延扣费至成功»] { required := [.«期满前扣费周期不可抗力致扣费异常»] },
    express .user .duty .provider [.«关注支付账户余额»] { required := [.«选择自动续费»] },
    express .user .liability .provider [.«自担续费失败损失»] { required := [.«账户问题或余额不足致续费风险损失»] }]

-- 提示 · 以扣费日为基准，渠道仅可能另行提示
def paragraph_17765 : Clause :=
  clause 17765 "@17765" "726758cf8a851e37" [
    express .provider .duty .user [.«扣费日五日之前提示»] { required := [.«安排续期扣费»] },
    express .external .possibility .provider [.«发送续费提示»] { required := [.«安排续期扣费»] }]

-- 调价 · 有效期内调价通知，不接受可退订，按期退订例外
def paragraph_17875 : Clause :=
  clause 17875 "@17875" "dff827f41dfc29ca" [
    express .provider .power .user [.«调整自动续费套餐价格»],
    express .provider .duty .user [.«通知续费调价»] { required := [.«续费有效期内对应调价»] },
    express .provider .effect .user [.«自调整时或通知生效日生效»] { required := [.«续费调价»] },
    express .user .permission .provider [.«退订自动续费»] { required := [.«不同意调价»] },
    express .provider .effect .user [.«当期届满终止»] { required := [.«因不同意调价退订»] },
    express .provider .effect .user [.«委托扣款不可撤销»] { required := [.«已委托支付渠道扣款»], excluded := [.«主动按期退订»] }]

-- 退订 · 期满前取消，部分渠道末24小时可能已扣，成功才延长
def paragraph_18105 : Clause :=
  clause 18105 "@18105" "43bf1edf1a4eba83" [
    express .user .power .provider [.«继续或退订自动续费»],
    express .user .duty .provider [.«期满前操作退订»] { required := [.«选择退订»] },
    express .provider .effect .user [.«当期届满终止»] { required := [.«已退订»] },
    express .external .effect .provider [.«继续代扣后续服务费»] { required := [.«未及时退订»] },
    express .provider .effect .user [.«延期至下期届满»] { required := [.«未及时退订»] },
    express .external .possibility .provider [.«已完成下期代扣»] { required := [.«部分提前扣费渠道», .«期满前24小时内取消»] },
    express .provider .effect .user [.«延期至下期届满»] { required := [.«部分提前扣费渠道», .«期满前24小时内取消», .«续费扣款成功»] }] (needs := ["支付渠道规则"])

-- 路径 · 订阅管理为常见路径
def paragraph_18391 : Clause :=
  clause 18391 "@18391" "71df587a543a061a" [
    express .user .permission .provider [.«端内退订»]]

-- 旧令 · 先授权后退订，扣款不退以该指令为限
def paragraph_18442 : Clause :=
  clause 18442 "@18442" "fe0b9ce274418ec4" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«退订前已授权扣款指令»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«退订前已授权扣款指令», .«该指令已扣款»] }]

-- 停止 · 运营策略可停止，须事前通知
def paragraph_18511 : Clause :=
  clause 18511 "@18511" "57a676ecbf9d6814" [
    express .provider .power .user [.«停止提供自动续费»] { required := [.«运营策略需要»] },
    express .provider .duty .user [.«停止前通知»] { required := [.«拟停止自动续费»] },
    express .provider .effect .user [.«当期届满终止»] { required := [.«公司停止自动续费»] }]

def agreement : Agreement where
  version := "baidu-dumate-personalsubscription-cn-555abd285aac252b"
  operator := "北京百度网讯科技有限公司及/或关联方"
  clauses := [
    paragraph_4185, paragraph_4248, paragraph_4433, paragraph_4649,
    paragraph_4702, paragraph_4871, paragraph_4937, paragraph_4974,
    paragraph_5002, paragraph_5027, paragraph_5181, paragraph_5199,
    paragraph_5270, paragraph_5393, paragraph_5550, paragraph_5693,
    paragraph_5711, paragraph_5848, paragraph_5922, paragraph_5984,
    paragraph_6094, paragraph_6230, paragraph_6315, paragraph_6390,
    paragraph_6492, paragraph_6567, paragraph_6713, paragraph_6768,
    paragraph_6786, paragraph_6925, paragraph_6962, paragraph_7031,
    paragraph_7039, paragraph_7049, paragraph_7063, paragraph_7072,
    paragraph_7194, paragraph_7259, paragraph_7277, paragraph_7365,
    paragraph_7476, paragraph_7701, paragraph_7892, paragraph_7942,
    paragraph_8024, paragraph_8241, paragraph_8306, paragraph_8406,
    paragraph_8529, paragraph_8579, paragraph_8664, paragraph_8676,
    paragraph_8861, paragraph_8929, paragraph_9008, paragraph_9041,
    paragraph_9098, paragraph_9133, paragraph_9144, paragraph_9226,
    paragraph_9236, paragraph_9316, paragraph_9339, paragraph_9401,
    paragraph_9459, paragraph_9541, paragraph_9643, paragraph_9880,
    paragraph_10062, paragraph_10181, paragraph_10362, paragraph_10495,
    paragraph_10585, paragraph_10655, paragraph_10716, paragraph_10761,
    paragraph_10789, paragraph_10819, paragraph_11179, paragraph_11283,
    paragraph_11405, paragraph_11432, paragraph_11486, paragraph_11516,
    paragraph_11560, paragraph_11586, paragraph_11648, paragraph_11673,
    paragraph_11708, paragraph_11736, paragraph_11775, paragraph_11925,
    paragraph_12024, paragraph_12273, paragraph_12300, paragraph_12350,
    paragraph_12380, paragraph_12409, paragraph_12440, paragraph_12522,
    paragraph_12600, paragraph_12768, paragraph_13243, paragraph_13535,
    paragraph_13764, paragraph_14014, paragraph_14228, paragraph_14442,
    paragraph_14561, paragraph_14633, paragraph_14654, paragraph_14722,
    paragraph_14752, paragraph_14777, paragraph_14900, paragraph_15032,
    paragraph_15089, paragraph_15129, paragraph_15178, paragraph_15213,
    paragraph_15293, paragraph_15368, paragraph_15514, paragraph_15664,
    paragraph_15844, paragraph_15977, paragraph_16006, paragraph_16026,
    paragraph_16046, paragraph_16066, paragraph_16086, paragraph_16106,
    paragraph_16119, paragraph_16194, paragraph_16297, paragraph_16421,
    paragraph_16517, paragraph_16558, paragraph_16631, paragraph_16690,
    paragraph_16896, paragraph_17201, paragraph_17364, paragraph_17440,
    paragraph_17495, paragraph_17580, paragraph_17765, paragraph_17875,
    paragraph_18105, paragraph_18391, paragraph_18442, paragraph_18511]

end Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28
