import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1

open Lean4Terms.Agreements

-- 订约 · 个人或组织选择桌面服务前还需阅读所列云协议，具体版本另核
def paragraph_3913 : Clause :=
  clause 3913 "@3913" "abe8ec2fe2134b92" [
    express .user .duty .provider [.«阅读理解搭子及关联规则»] { required := [.«接受或继续使用前»] },
    express .user .permission .provider [.«咨询云客服»] { required := [.«条款有疑问»] }] (needs := ["百度智能云用户服务协议@BC", "百度智能云线上订购协议@BO", "百度智能云隐私政策", "百度千帆相关协议"])

-- 确认 · 确认即约束双方，不同意应立即停用
def paragraph_4163 : Clause :=
  clause 4163 "@4163" "06e2124d7d98b033" [
    express .parties .effect .provider [.«搭子条款生效»] { alternatives := [.«勾选确认», .«点击同意», .«继续使用确认», .«其他确认»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意搭子条款»] }] (sources := [3913])

-- 用户 · 界定通过智能云开通使用的个人或组织
def paragraph_4289 : Clause :=
  clause 4289 "@4289" "27f46b836ec70fe6" [] (reason := "界定通过智能云开通使用的个人或组织")

-- 产品 · 说明桌面智能体的目标使用者及基本功能
def paragraph_4320 : Clause :=
  clause 4320 "@4320" "fe5d57691402af2b" [] (reason := "说明桌面智能体的目标使用者及基本功能")

-- 平台 · 界定支撑模型调用的平台和运营范围
def paragraph_4386 : Clause :=
  clause 4386 "@4386" "d27a5a1542bb102f" [] (reason := "界定支撑模型调用的平台和运营范围")

-- 数据 · 客户数据包括凭证、日志和个人信息等
def paragraph_4428 : Clause :=
  clause 4428 "@4428" "9e47ca6cb0e5c0f8" [] (reason := "客户数据包括凭证、日志和个人信息等")

-- 服务 · 基础运行和适配服务
def paragraph_4511 : Clause :=
  clause 4511 "@4511" "9c883bdb7eee9eac" [
    express .provider .duty .user [.«提供运行环境网络配置和模型适配»]]

-- 边界 · 引出服务边界及责任分配
def paragraph_4547 : Clause :=
  clause 4547 "@4547" "d1a671d5de18d182" [] (reason := "引出服务边界及责任分配")

-- 本地操作 · 依据明确授权执行，过程与结果归责用户
def paragraph_4558 : Clause :=
  clause 4558 "@4558" "c5cc34d33903c234" [
    express .provider .effect .user [.«本地执行指令»] { required := [.«明确授权范围内»] },
    express .user .effect .provider [.«视为主动操作»] { required := [.«搭子执行操作»] },
    express .user .liability .provider [.«承担操作过程及结果»] { required := [.«搭子执行操作»] }]

-- 复核 · 错误具有可能性，关键任务要求人工复核
def paragraph_4632 : Clause :=
  clause 4632 "@4632" "ea5f881ee83658d2" [
    express .provider .possibility .user [.«生成或执行偏差»],
    express .user .duty .provider [.«审慎判断避免过度依赖»],
    express .user .duty .provider [.«人工复核»] { alternatives := [.«关键操作», .«重要数据»] }]

-- 集成 · 自行接入风险免责保留法定例外
def paragraph_4712 : Clause :=
  clause 4712 "@4712" "8e3703810ffe14bf" [
    express .provider .disclaimer .user [.«自行集成安全合规稳定风险»] { required := [.«用户开发配置或接入外部集成»], excluded := [.«法律法规另有规定»] }]

-- 下游 · 应用的业务模式、内容与合规归责用户
def paragraph_4792 : Clause :=
  clause 4792 "@4792" "653e13f10ee00bb0" [
    express .user .liability .provider [.«承担下游应用运营合规责任»] { required := [.«对外提供应用»] }]

-- 技能 · 默认含自研与第三方，敏感任务慎用，可调整并自担风险
def paragraph_4854 : Clause :=
  clause 4854 "@4854" "faea85fe967d3077" [
    express .provider .effect .user [.«默认包含两类技能»],
    express .external .effect .provider [.«独立控制第三方技能»] { required := [.«使用第三方技能»] },
    express .provider .disclaimer .user [.«担保或监督第三方技能»] { required := [.«使用第三方技能»] },
    express .user .advice .provider [.«避免直接依赖默认配置»] { alternatives := [.«敏感操作», .«关键操作»] },
    express .user .permission .provider [.«增删修改停用技能»],
    express .user .duty .provider [.«配置使用前评估数据权限与合规影响»],
    express .user .liability .provider [.«承担配置技能风险»] { alternatives := [.«使用默认配置», .«使用第三方技能»] }]

-- 限制 · 有理由的合理限制与不配合后果分开
def paragraph_5236 : Clause :=
  clause 5236 "@5236" "26182b0ce3b8aa84" [
    express .provider .power .user [.«合理限制部署网络资源»] { alternatives := [.«安全需要», .«合规需要», .«运营管理需要»] },
    express .user .duty .provider [.«配合服务限制»] { required := [.«合理限制已提出»] },
    express .provider .power .user [.«拒绝提供服务», .«限制服务»] { required := [.«不配合合理限制»] }]

-- 计费 · 积分金额和扣减算法指向外部说明
def paragraph_5317 : Clause :=
  clause 5317 "@5317" "c5ca947bfe1972ed" [] (needs := ["积分及计费说明", "积分扣减逻辑"]) (reason := "积分金额和扣减算法指向外部说明")

-- 广告 · 可委托发送，频次按实际提供
def paragraph_5341 : Clause :=
  clause 5341 "@5341" "95e7b78903febfa8" [
    express .provider .permission .user [.«自行或委托发送展示广告等信息»],
    express .provider .duty .user [.«依法开展广告»]]

-- 权属 · 客户数据归用户，处理限于委托履约必要范围
def paragraph_5481 : Clause :=
  clause 5481 "@5481" "f19b6be944a19cfa" [
    express .user .effect .provider [.«享有客户数据所有权和知识产权»],
    express .provider .permission .user [.«处理客户数据»] { required := [.«用户委托», .«履约必要范围内»] }] (sources := [4428])

-- 保护 · 区分措施标准和合理努力
def paragraph_5538 : Clause :=
  clause 5538 "@5538" "3353935189b41cd9" [
    express .provider .duty .user [.«依法处理客户数据», .«采取不低于行业标准的技术管理措施»],
    express .provider .effort .user [.«保障客户数据安全»]]

-- 上传 · 必要且合法例外适用于主动干预，敏感上传另需主动授权
def paragraph_5589 : Clause :=
  clause 5589 "@5589" "0c2b78b1c625afba" [
    express .user .liability .provider [.«自负数据操作责任»] { required := [.«用户进行数据操作»] },
    express .provider .ban .user [.«主动干预采集处理客户数据»] { excluded := [.«提供服务必要且合法»] },
    express .provider .duty .user [.«遵循最小权限»],
    express .provider .ban .user [.«上传文件内容等敏感信息至云端»] { excluded := [.«用户主动授权上传»] }]

-- 事故 · 本人原因所致的数据事件才触发本段免责
def paragraph_5726 : Clause :=
  clause 5726 "@5726" "5ec998c761c80bdc" [
    express .user .duty .provider [.«使用前了解服务»],
    express .provider .disclaimer .user [.«数据安全事故责任»] { required := [.«用户自身原因导致数据事件»] }]

-- 个资 · 依法同意或其他合法基础均可，处理不当另行归责
def paragraph_5824 : Clause :=
  clause 5824 "@5824" "13d17f3376284ba2" [
    express .user .duty .provider [.«合规收集使用存储传输», .«确保已同意或有其他合法基础»] { required := [.«数据含个人信息»] },
    express .user .liability .provider [.«承担不当处理个人信息责任»] { required := [.«个人信息处理不当»] }] (needs := ["个人信息保护法"])

-- 禁用 · 包括恶意执行、窃取和侵权传播
def paragraph_5949 : Clause :=
  clause 5949 "@5949" "6e29d329dd07d1e4" [
    express .user .ban .provider [.«违法侵权使用», .«危害系统网络安全»]]

-- 提交 · 文件数据及任务须合法合规
def paragraph_6019 : Clause :=
  clause 6019 "@6019" "a5ae0683afd82d3b" [
    express .user .duty .provider [.«确保提交合法且符合公序良俗»],
    express .user .ban .provider [.«提交涉密违法低俗或侵权内容»]]

-- 环境 · 运行安全与外部技能选择
def paragraph_6079 : Clause :=
  clause 6079 "@6079" "d6b1bb28065371a2" [
    express .user .duty .provider [.«自行安全配置运行环境», .«审慎引入并避免风险插件»]]

-- 凭证 · 限本人使用，违规损失自负
def paragraph_6138 : Clause :=
  clause 6138 "@6138" "bbedf3b05cce7bcc" [
    express .user .duty .provider [.«严管凭证», .«仅本人使用账户»],
    express .user .ban .provider [.«泄露凭证», .«出借或转售账户»],
    express .user .liability .provider [.«自负凭证账户违规损失»] { required := [.«违反凭证账户要求产生损失»] }]

-- 备份 · 自行备份义务允许另约
def paragraph_6223 : Clause :=
  clause 6223 "@6223" "2d2d7b650e937da0" [
    express .user .duty .provider [.«自行备份相关数据»] { excluded := [.«双方另有备份约定»] },
    express .parties .priority .provider [.«另行备份约定优先»] { required := [.«双方另有备份约定»] } (takesPriority := ["另行备份约定"])] (needs := ["另行备份约定"])

-- 公众服务 · 以下四项只针对拟面向公众提供相关服务的情形
def paragraph_6284 : Clause :=
  clause 6284 "@6284" "ddd26bcd665c9844" [] (reason := "以下四项只针对拟面向公众提供相关服务的情形")

-- 风险 · 公众服务的评估与防范
def paragraph_6340 : Clause :=
  clause 6340 "@6340" "b273861e2b53592a" [
    express .user .duty .provider [.«安全评估识别防范风险»] { required := [.«拟面向公众提供生成式或其他人工智能服务»] }] (sources := [6284])

-- 手续 · 依规定备案、评估与标识
def paragraph_6361 : Clause :=
  clause 6361 "@6361" "a11cdf02bde451ce" [
    express .user .duty .provider [.«办理算法备案安全评估等手续», .«履行标识义务»] { required := [.«拟面向公众提供生成式或其他人工智能服务»] }] (sources := [6284])

-- 审核 · 建立内容审核机制
def paragraph_6398 : Clause :=
  clause 6398 "@6398" "20473d79cee142a7" [
    express .user .duty .provider [.«建立审核机制防范不良生成»] { required := [.«拟面向公众提供生成式或其他人工智能服务»] }] (sources := [6284])

-- 准入 · 提供前取得许可或完成必要审查
def paragraph_6422 : Clause :=
  clause 6422 "@6422" "3efd59108c0a74d9" [
    express .user .duty .provider [.«提供前取得许可或完成必要审查»] { required := [.«拟面向公众提供生成式或其他人工智能服务»] }] (sources := [6284])

-- 后果 · 限用户未履行上述义务引发的后果
def paragraph_6451 : Clause :=
  clause 6451 "@6451" "e27660cc43ed9e1e" [
    express .provider .disclaimer .user [.«公众服务合规后果»] { required := [.«未履行公众服务合规义务导致后果»] }] (sources := [6340, 6361, 6398, 6422])

-- 试用 · 公测或试用不承诺可靠可用
def paragraph_6482 : Clause :=
  clause 6482 "@6482" "9e94bb5bafca401b" [
    express .provider .noDuty .user [.«承诺可用性可靠性»] { alternatives := [.«公测中», .«试用中»] },
    express .user .liability .provider [.«自负测试试用后果»] { alternatives := [.«公测中», .«试用中»] }]

-- 技术 · 服务、千帆、相关技术文档权属和逆向限制
def paragraph_6561 : Clause :=
  clause 6561 "@6561" "4d71ede9e66cc7e3" [
    express .provider .effect .user [.«享有服务平台文档知识产权»],
    express .user .ban .provider [.«反向工程反汇编反编译», .«尝试获取服务源代码»]]

-- 数据 · 重申用户客户数据知识产权
def paragraph_6671 : Clause :=
  clause 6671 "@6671" "866313448a9e9541" [
    express .user .effect .provider [.«享有客户数据知识产权»]] (sources := [4428])

-- 衍生 · 自行开发成果归用户并须避免侵权
def paragraph_6697 : Clause :=
  clause 6697 "@6697" "e8e7f13100eae7bd" [
    express .user .effect .provider [.«享有衍生作品知识产权»] { required := [.«基于搭子开发衍生作品»] },
    express .user .duty .provider [.«确保开发使用不侵犯他人知识产权»] { required := [.«基于搭子开发衍生作品»] }]

-- 计费 · 再次引用积分规则
def paragraph_6796 : Clause :=
  clause 6796 "@6796" "c5ca947bfe1972ed" [] (needs := ["积分及计费说明", "积分扣减逻辑"]) (reason := "再次引用积分规则")

-- 支付 · 以公示支付方式为准
def paragraph_6820 : Clause :=
  clause 6820 "@6820" "48d00275d7ecf308" [
    express .user .duty .provider [.«按公示方式按时足额支付费用»] { required := [.«应付服务费用»] }]

-- 欠费 · 逾期后还需催告与合理期限届满
def paragraph_6861 : Clause :=
  clause 6861 "@6861" "9f2d10d5d4415c44" [
    express .user .duty .provider [.«按期支付费用»] { required := [.«应付服务费用»] },
    express .provider .power .user [.«暂停搭子服务», .«终止搭子服务»] { required := [.«未按期支付», .«云方催告», .«合理期限内仍未支付»] },
    express .user .liability .provider [.«自负欠费处置后果»] { required := [.«因欠费被暂停或终止服务»] }]

-- 赔偿 · 限故意或重大过失直接造成的直接经济损失与前十二个月实付上限
def paragraph_6955 : Clause :=
  clause 6955 "@6955" "a4a74ea2518562fc" [
    express .provider .liability .user [.«在责任前十二个月协议实付上限内赔偿»] { required := [.«服务中直接导致直接经济损失»], alternatives := [.«云方故意», .«云方重大过失»] }]

-- 排除 · 列明不赔的损失类别
def paragraph_7039 : Clause :=
  clause 7039 "@7039" "51e7289e4d69a9ab" [
    express .provider .disclaimer .user [.«赔偿间接附带利润或数据损失»]]

-- 终端 · 用户向下游提供应用时不形成云方合同关系
def paragraph_7098 : Clause :=
  clause 7098 "@7098" "43baf0d55fc1fd80" [
    express .provider .effect .user [.«与终端用户不成立合同»] { required := [.«对外提供应用»] },
    express .provider .disclaimer .user [.«承担下游连带责任»] { required := [.«对外提供应用»] }]

-- 外部资源 · 纠纷自决、无客服与赔偿条件分开
def paragraph_7161 : Clause :=
  clause 7161 "@7161" "64b766f11b397833" [
    express .user .duty .provider [.«与第三方解决争议»] { required := [.«第三方资源软件技术争议»] },
    express .provider .disclaimer .user [.«第三方资源纠纷责任»] { required := [.«第三方资源软件技术争议»] },
    express .provider .noDuty .user [.«提供第三方资源客服»],
    express .user .liability .provider [.«赔偿云方»] { required := [.«第三方资源争议致云方损害或被诉»] }]

-- 设备 · 技术措施与结果保证区分
def paragraph_7323 : Clause :=
  clause 7323 "@7323" "73880eb02fa1cb5a" [
    express .provider .duty .user [.«按行业标准审慎保护终端信息数据»],
    express .provider .noDuty .user [.«保证终端信息数据安全»]]

-- 调整 · 提前通知是变更权条件
def paragraph_7389 : Clause :=
  clause 7389 "@7389" "a613884934c7ab71" [
    express .provider .power .user [.«修改中止中断或取消服务»] { required := [.«业务调整等原因», .«已提前通知»] },
    express .provider .disclaimer .user [.«调整所致损失赔偿»] { required := [.«前述调整致损»] }]

-- 生成 · 引出模型生成内容注意事项
def paragraph_7476 : Clause :=
  clause 7476 "@7476" "798ba8402d15201f" [] (reason := "引出模型生成内容注意事项")

-- 依赖 · 不保证输出，需理性合法使用并告知下游
def paragraph_7518 : Clause :=
  clause 7518 "第七条(1)" "ed9e5873d77ecbb5" [
    express .provider .noDuty .user [.«保证生成内容合法真实准确可靠完整不侵权»],
    express .provider .effect .user [.«输出不代表平台立场»],
    express .user .duty .provider [.«理性依法使用生成技术», .«避免依赖沉迷»],
    express .user .duty .provider [.«告知下游生成限制»] { required := [.«有下游用户»] }] (sources := [7476])

-- 判断 · 不替代专业意见，法定例外与风控责任并存
def paragraph_7712 : Clause :=
  clause 7712 "第七条(2)" "bfc3052fc61b40f0" [
    express .provider .effect .user [.«输出仅供参考不作专业意见»],
    express .provider .possibility .user [.«同输入不同输出»],
    express .user .advice .provider [.«咨询专业人士»] { required := [.«可能有重大影响»] },
    express .user .duty .provider [.«独立判断不以输出作为行动依据», .«完善风控审核及应急»],
    express .user .liability .provider [.«自担判断或行动后果»] { required := [.«依据输出作出判断或操作»] },
    express .provider .disclaimer .user [.«输出风险损失赔偿»] { required := [.«输出风险致损»], excluded := [.«法律明确规定»] }] (sources := [7476])

-- 商用 · 提醒商用侵权风险与用户赔偿条件
def paragraph_8127 : Clause :=
  clause 8127 "第七条(3)" "e888c33159df074a" [
    express .user .advice .provider [.«谨慎商用»],
    express .user .duty .provider [.«确保合法使用输出»],
    express .user .liability .provider [.«自担使用后果»] { required := [.«使用输出»] },
    express .user .liability .provider [.«赔偿平台»] { required := [.«使用输出致平台损失»] }] (sources := [7476])

-- 立场 · 可能错误冒犯，引用不构成背书
def paragraph_8257 : Clause :=
  clause 8257 "第七条(4)" "9bbe0992a1545995" [
    express .provider .possibility .user [.«输出错误残缺或冒犯»],
    express .provider .effect .user [.«输出不代表平台立场», .«引用不代表认可或关联»]] (sources := [7476])

-- 期限 · 停用并注销与另有约定终止事由分别判断
def paragraph_8362 : Clause :=
  clause 8362 "@8362" "b645d270bd0bd97b" [
    express .parties .effect .provider [.«搭子条款生效»] { required := [.«确认接受»] },
    express .parties .effect .provider [.«搭子协议终止»] { required := [.«停止使用搭子», .«完成账户注销»] },
    express .parties .effect .provider [.«搭子协议终止»] { required := [.«约定终止情形已发生»] }]

-- 修订 · 修订须提前通知，通知发出后继续使用视为接受
def paragraph_8410 : Clause :=
  clause 8410 "@8410" "a20a6533137dca37" [
    express .provider .power .user [.«修订搭子条款»] { alternatives := [.«业务发展», .«技术更新», .«监管要求»] },
    express .provider .duty .user [.«提前通知修订»] { required := [.«修订搭子条款时»] },
    express .user .effect .provider [.«视为接受修订»] { required := [.«通知发出后仍使用搭子»] }]

-- 终止 · 下列情形逐项区分终止效果与形成权
def paragraph_8501 : Clause :=
  clause 8501 "@8501" "64667c00b66ea891" [] (reason := "下列情形逐项区分终止效果与形成权")

-- 停用 · 用户可随时同时停用并注销
def paragraph_8518 : Clause :=
  clause 8518 "@8518" "f352e1a6088f66f0" [
    express .user .power .provider [.«停用并注销账户»]] (sources := [8501])

-- 违约 · 须由非严重违约方书面通知行权
def paragraph_8537 : Clause :=
  clause 8537 "@8537" "fd61a749d6d3c8bb" [
    express .parties .power .provider [.«书面通知终止搭子协议»] { required := [.«对方严重违约»] }] (sources := [8501])

-- 届满 · 届满且未续费或未继续开通
def paragraph_8569 : Clause :=
  clause 8569 "@8569" "7ca226001ac5e1c7" [
    express .parties .effect .provider [.«搭子协议终止»] { required := [.«服务期限届满»], alternatives := [.«未续费», .«未继续开通»] }] (sources := [8501])

-- 欠费 · 经催告逾合理期限仍未付才可终止协议
def paragraph_8593 : Clause :=
  clause 8593 "@8593" "85e70e4da73e3416" [
    express .provider .power .user [.«终止搭子协议»] { required := [.«未按期支付», .«云方催告», .«合理期限内仍未支付»] }] (sources := [8501])

-- 善后 · 用户清理和平台必要留存可并存
def paragraph_8639 : Clause :=
  clause 8639 "@8639" "7535655386b47172" [
    express .user .duty .provider [.«提前备份转移», .«立即停止使用», .«删除或销毁客户数据及配置»] { required := [.«搭子协议终止时»] },
    express .provider .power .user [.«保留必要日志与备份»] { required := [.«搭子协议终止时», .«合理期限内», .«合规审计安全追溯目的»] }]

-- 适用法 · 订立至争议解决适用中国法
def paragraph_8743 : Clause :=
  clause 8743 "@8743" "9ee3b3e7acb4eac1" [
    express .parties .effect .provider [.«适用中华人民共和国法律»]]

-- 争议 · 先协商再可向海淀有管辖权法院起诉
def paragraph_8782 : Clause :=
  clause 8782 "@8782" "e378051560f637b2" [
    express .parties .duty .provider [.«友好协商»] { required := [.«搭子协议相关争议»] },
    express .parties .permission .provider [.«向海淀有管辖权法院起诉»] { required := [.«搭子协议相关争议», .«协商不成»] }]

-- 第三方 · 模型插件接口独立提供，争议直接发生于用户与第三方
def paragraph_8866 : Clause :=
  clause 8866 "@8866" "9f5fee650442a120" [
    express .provider .possibility .user [.«包含第三方服务»],
    express .user .duty .provider [.«遵守第三方条款»] { required := [.«使用第三方服务»] },
    express .external .possibility .provider [.«拒绝生成输出»] { required := [.«输入有害或不当»] },
    express .user .effect .provider [.«直接与第三方发生争议»] { required := [.«因使用服务与第三方产生争议»] }] (needs := ["第三方服务条款"])

def agreement : Agreement where
  version := "baidu-dumate-serviceagreement-cn-72c554e1dc4a867e"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_3913, paragraph_4163, paragraph_4289, paragraph_4320,
    paragraph_4386, paragraph_4428, paragraph_4511, paragraph_4547,
    paragraph_4558, paragraph_4632, paragraph_4712, paragraph_4792,
    paragraph_4854, paragraph_5236, paragraph_5317, paragraph_5341,
    paragraph_5481, paragraph_5538, paragraph_5589, paragraph_5726,
    paragraph_5824, paragraph_5949, paragraph_6019, paragraph_6079,
    paragraph_6138, paragraph_6223, paragraph_6284, paragraph_6340,
    paragraph_6361, paragraph_6398, paragraph_6422, paragraph_6451,
    paragraph_6482, paragraph_6561, paragraph_6671, paragraph_6697,
    paragraph_6796, paragraph_6820, paragraph_6861, paragraph_6955,
    paragraph_7039, paragraph_7098, paragraph_7161, paragraph_7323,
    paragraph_7389, paragraph_7476, paragraph_7518, paragraph_7712,
    paragraph_8127, paragraph_8257, paragraph_8362, paragraph_8410,
    paragraph_8501, paragraph_8518, paragraph_8537, paragraph_8569,
    paragraph_8593, paragraph_8639, paragraph_8743, paragraph_8782,
    paragraph_8866]

end Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1
