import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33

open Lean4Terms.Agreements

-- 导语 · 阅读邀请本身不产生会员资格
def paragraph_22 : Clause :=
  clause 22 "@22" "b3fda35181c3b3a6" [] (reason := "阅读邀请本身不产生会员资格")

-- 主体 · 会员服务的相对方为北京百度网讯，未在本段一并列入关联公司
def paragraph_50 : Clause :=
  clause 50 "@50" "d058ea5923f05637" [
    express .parties .effect .parties [.«会员服务协议约束双方»]]

-- 提示 · 读懂免责限制后选择是否接受
def paragraph_145 : Clause :=
  clause 145 "@145" "94fd64b734240d74" [
    express .user .advice .provider [.«阅读并选择是否接受»],
    express .provider .possibility .user [.«突出提示限制条款»]]

-- 修改 · 异议可停用，违约可处置，使用视为接受
def paragraph_246 : Clause :=
  clause 246 "@246" "af28f0361a5476a1" [
    express .provider .possibility .user [.«按规划调整会员服务及协议»],
    express .user .permission .provider [.«停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为同意»] { required := [.«使用会员服务»] },
    express .provider .power .user [.«中止或终止会员服务»] { required := [.«违反会员约定»] }]

-- 未成年 · 法定监护人陪同阅读
def paragraph_401 : Clause :=
  clause 401 "@401" "770f1c06eb4c932a" [
    express .minor .advice .provider [.«陪同阅读协议»] { required := [.«未成年»] }]

-- 差异 · 指定渠道开通后的差异及不便，限所列原因
def paragraph_429 : Clause :=
  clause 429 "@429" "bd44b8740faec09f" [
    express .provider .possibility .user [.«权益体验不同»] { required := [.«指定渠道开通», .«版本设备或其他第三方差异»] },
    express .provider .disclaimer .user [.«差异不便责任»] { required := [.«指定渠道开通», .«版本设备或其他第三方差异», .«因此不便»] }]

-- 账号 · 购买路径要求合法持有可用账号，两类登录择一
def paragraph_569 : Clause :=
  clause 569 "@569" "174daefc807fd863" [
    express .user .duty .provider [.«以合法账号购买»] { required := [.«拟购买会员»] },
    express .user .effect .provider [.«成为会员»] { required := [.«购买会员»], alternatives := [.«合法使用百度账号», .«合法使用第三方登录账号»] }]

-- 权益 · 付费与赠送均可取得，三小时百次仅作列举，具体看页面及实际提供
def paragraph_701 : Clause :=
  clause 701 "@701" "3653d8232a345245" [
    express .user .effect .provider [.«取得会员权益»] { alternatives := [.«购买会员», .«好友赠送», .«认可的其他获得方式»] },
    express .user .permission .provider [.«自选所需服务»],
    express .provider .effect .user [.«列举大模型三小时百次及更多插件»]] (needs := ["会员权益介绍", "服务页面"])

-- 调整 · 免费服务保障不等于付费权益不变，继续使用关联责任
def paragraph_861 : Clause :=
  clause 861 "@861" "fc12124c3e6c0347" [
    express .provider .duty .user [.«保持免费服务及质量»],
    express .provider .power .user [.«调整增减或取消会员权益»] { required := [.«市场情况需要»] },
    express .provider .possibility .user [.«影响既有权益»] { required := [.«调整会员权益»] },
    express .provider .disclaimer .user [.«权益调整责任»] { required := [.«按调整内容继续使用»] }]

-- 规则 · 界定会员规则包括公告及在线答疑，未单列效果
def paragraph_1036 : Clause :=
  clause 1036 "@1036" "a84fda7934303de4" [] (needs := ["用户守则", "活动及使用规则", "公告及在线答疑"]) (reason := "界定会员规则包括公告及在线答疑，未单列效果")

-- 更新 · 正式发布纳入协议，继续使用视为接受
def paragraph_1109 : Clause :=
  clause 1109 "@1109" "296bef11f4c8a817" [
    express .provider .power .user [.«更新会员协议»],
    express .provider .duty .user [.«通知提示更新»] { required := [.«会员协议更新»] },
    express .provider .effect .user [.«更新条款纳入协议»] { required := [.«更新正式发布»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }] (needs := ["系统提示及联系方式"])

-- 顺位 · 本协议优于相冲突的基础条款，相关协议是否含续费文本须另证
def paragraph_1287 : Clause :=
  clause 1287 "@1287" "e38cea72d7524c61" [
    express .provider .priority .user [.«会员协议优先»] { required := [.«同一事项冲突»] } (takesPriority := ["文心用户协议", "文心个人信息保护规则", "使用百度前必读", "百度支付协议", "百度相关协议规范"])] (needs := ["文心用户协议", "文心个人信息保护规则", "使用百度前必读", "百度支付协议", "百度相关协议规范"])

-- 并入 · 使用时遵守相关条款，不对所有会员产品规则设优先
def paragraph_1402 : Clause :=
  clause 1402 "@1402" "b05a81874d7d52c6" [
    express .provider .effect .user [.«相关会员协议规则纳入»] { required := [.«已发布相关会员规则»] },
    express .user .duty .provider [.«遵守相关协议规则»] { required := [.«使用会员服务»] }] (needs := ["百度服务条款", "相关会员产品协议及服务规则"])

-- 发放 · 购买须登录文心App，同手机号多账号只认购买时登录账号
def paragraph_1517 : Clause :=
  clause 1517 "2.1.1" "bdcc2b63ff6e4f29" [
    express .user .duty .provider [.«先登录文心应用»] { required := [.«拟购买会员»] },
    express .provider .duty .user [.«仅向购买时登录百度账号发放»] { required := [.«购买会员», .«同手机号多百度账号»] },
    express .user .duty .provider [.«妥善使用保管账号密码»],
    express .user .liability .provider [.«账号泄漏遗失被盗损失»] { required := [.«账号泄漏遗失被盗»], excluded := [.«百度法定过错导致»] }]

-- 验证 · 无法验证或无正当理由拒绝可触发措施，不认定实际被盗
def paragraph_1657 : Clause :=
  clause 1657 "2.1.2" "1bea065667bad5e6" [
    express .provider .permission .user [.«检查验证账号安全»],
    express .provider .power .user [.«怀疑账号异常», .«中止账号服务或进一步处置»] { alternatives := [.«无法完成验证», .«无正当理由拒绝验证»] }]

-- 渠道 · 仅限平台或指定渠道，非法分离不在范围内
def paragraph_1837 : Clause :=
  clause 1837 "2.2.1(1)" "7c14c9d35c0491cb" [
    express .user .ban .provider [.«指定渠道外使用会员服务»],
    express .provider .effect .user [.«不属约定会员服务»] { required := [.«非法分离会员服务»] },
    express .provider .power .user [.«依法追责», .«索赔»] { required := [.«非法分离侵权»] }]

-- 取得 · 区分不当取得与被发现后的封停、补偿及损失
def paragraph_1956 : Clause :=
  clause 1956 "2.2.1(2)" "d41f25363f7d0867" [
    express .user .duty .provider [.«使用官方或授权方式»] { alternatives := [.«使用会员服务», .«参加会员活动»] },
    express .user .ban .provider [.«出售转让盗租账号注册», .«出售转让盗借账号享用会员»],
    express .provider .effect .user [.«不获保护»] { alternatives := [.«非官方渠道获取», .«盗窃或利用漏洞获取», .«恶意利用或破坏活动获取»] },
    express .provider .power .user [.«立即封停账号», .«取消会员资格»] { required := [.«发现不当获取»] },
    express .provider .noDuty .user [.«赔偿或退费退积分»] { required := [.«发现不当获取»] },
    express .user .liability .provider [.«不当取得损失及责任»] { required := [.«不当取得权益»] }]

-- 特权 · 权益与守约要求并列
def paragraph_2304 : Clause :=
  clause 2304 "2.2.1(3)" "3d6d0047f79249ab" [
    express .user .claim .provider [.«专属特权及增值服务»] { required := [.«已开会员»] },
    express .user .duty .provider [.«遵守相关协议规则»] { required := [.«已开会员»] }] (needs := ["会员服务相关协议及规则"])

-- 处分 · 涉及会员协议或百度服务条款的违约，多项权力独立
def paragraph_2367 : Clause :=
  clause 2367 "2.2.1(4)" "c617781de7701e5b" [
    express .provider .power .user [.«取消会员资格», .«调整限制会员服务», .«中止或终止会员服务», .«依法追责»] { alternatives := [.«违反会员约定», .«违反百度服务条款»] },
    express .provider .noDuty .user [.«退还费用或积分»] { alternatives := [.«违反会员约定», .«违反百度服务条款»] },
    express .user .liability .provider [.«违约致各方损失»] { required := [.«违反会员或百度服务条款致损»] }]

-- 许可 · 私人非商用且守法守约，非排他、不可转让
def paragraph_2516 : Clause :=
  clause 2516 "2.2.2(1)" "39cc1f893581ea6d" [
    express .user .permission .provider [.«非排他使用会员服务»] { required := [.«遵守会员协议», .«遵守法律法规», .«私人使用», .«非商业目的»] },
    express .user .ban .provider [.«转让会员许可», .«商业使用会员服务», .«非私人使用会员服务»]]

-- 外借 · 向他人提供账号产生自担责任，发现后才有此处置依据
def paragraph_2596 : Clause :=
  clause 2596 "2.2.2(2)" "1fb3e3aabd3e0398" [
    express .user .ban .provider [.«提供会员百度账号给他人使用»],
    express .user .liability .provider [.«账号外借后果»] { required := [.«提供会员账号给他人»] },
    express .provider .power .user [.«中止或终止会员服务»] { required := [.«发现提供会员账号给他人»] }]

-- 识别 · 同一主体登录多个账号仍分别识别
def paragraph_2731 : Clause :=
  clause 2731 "2.2.3(1)" "113c6fcb16d69c7b" [
    express .provider .effect .user [.«独立识别百度账号»] { required := [.«同主体多账号会员登录»] }]

-- 隔离 · 同一人也不能迁移或分享充值记录及会员权益
def paragraph_2781 : Clause :=
  clause 2781 "2.2.3(2)" "c1475ee7e994fc89" [
    express .user .ban .provider [.«跨账号转移充值记录», .«跨账号转移会员权益», .«跨账号赠售租借分享权益»],
    express .user .advice .provider [.«区分登录充值和活动账号»]]

-- 找回 · 须按流程提交真实有效证明，找回失败是风险，免责保留法定过错
def paragraph_2887 : Clause :=
  clause 2887 "@2887" "fb3743611a8af2a4" [
    express .user .duty .provider [.«按流程提供真实合法有效证明»] { required := [.«遗失账号密码无法登录», .«申请找回»] },
    express .provider .possibility .user [.«找回失败»] { required := [.«材料不实或不合要求», .«无法通过验证»] },
    express .user .liability .provider [.«找回风险损失»] { required := [.«材料不实或不合要求», .«无法通过验证»] },
    express .provider .disclaimer .user [.«找回损失»] { required := [.«申请找回»], excluded := [.«百度存在法定过错»] }] (needs := ["官方账号找回流程"])

-- 保密 · 资料、账号密码均须维护并有效保密
def paragraph_3100 : Clause :=
  clause 3100 "@3100" "f9cacf441805464d" [
    express .user .duty .provider [.«妥善使用保管账号密码», .«保管会员资料», .«采取有效保密措施»]]

-- 体验 · 权益随购买内容及实际提供确定
def paragraph_3186 : Clause :=
  clause 3186 "3.1.1" "6a513354004972fe" [
    express .user .claim .provider [.«享受对应服务体验»] { required := [.«已开会员»] }] (needs := ["服务页面"])

-- 公示 · 变更权伴随通知，用户可查询
def paragraph_3281 : Clause :=
  clause 3281 "3.1.1@3281" "8700ce5d98ba5517" [
    express .provider .effect .user [.«以官方公布权益为准»],
    express .provider .power .user [.«变更会员权益»] { required := [.«业务发展需要»] },
    express .provider .duty .user [.«通知提示权益调整»] { required := [.«调整会员权益»] },
    express .user .permission .provider [.«查询最新权益»],
    express .user .advice .provider [.«定期查看协议»]] (needs := ["官方会员权益说明"])

-- 范围 · 列举调整情形不穷尽
def paragraph_3458 : Clause :=
  clause 3458 "3.1.3" "71f43bb991d0ea4c" [
    express .provider .possibility .user [.«调整会员权益»]]

-- 内容 · 可能变更具体内容
def paragraph_3500 : Clause :=
  clause 3500 "3.1.3(1)" "63d628fa46da987f" [
    express .provider .possibility .user [.«调整权益内容»]] (sources := [3458])

-- 等级 · 可能改变计算方法
def paragraph_3515 : Clause :=
  clause 3515 "3.1.3(2)" "cac969d02e09e6ec" [
    express .provider .possibility .user [.«变更等级计算»]] (sources := [3458])

-- 支付 · 可能改变价格或付款方式
def paragraph_3533 : Clause :=
  clause 3533 "3.1.3(3)" "91c6db2b4de7b96b" [
    express .provider .possibility .user [.«变更付款方式或价格»]] (sources := [3458])

-- 其他 · 另以平台公示为准
def paragraph_3550 : Clause :=
  clause 3550 "3.1.3(4)" "7cae8c95de85a7bc" [
    express .provider .possibility .user [.«其他公示变更»]] (sources := [3458]) (needs := ["平台公示"])

-- 叠加 · 另开百度旗下产品会员且内容重合才可叠加，不能据此迁移账号
def paragraph_3576 : Clause :=
  clause 3576 "3.2.1" "dfbe0f13d161de13" [
    express .user .permission .provider [.«叠加享受重合权益»] { required := [.«已开会员», .«另开百度旗下会员», .«权益内容重合»] }] (needs := ["其他产品权益说明"])

-- 联合 · 推出联合产品仅为可能，种类由用户选择
def paragraph_3710 : Clause :=
  clause 3710 "3.3.1" "321e74323a0a83bf" [
    express .provider .possibility .user [.«推出联合会员»],
    express .user .permission .provider [.«自选联合会员»] { required := [.«有联合产品»] }]

-- 详情 · 开通前查看各方约定
def paragraph_3844 : Clause :=
  clause 3844 "3.3.2" "94c74ca26134d806" [
    express .user .duty .provider [.«查阅各产品权益及协议»] { required := [.«选择联合会员»] }] (needs := ["购买页权益详情", "各产品会员服务协议"])

-- 分治 · 继续开通视为接受，双方各自依本平台协议处理
def paragraph_3925 : Clause :=
  clause 3925 "3.3.3" "9575cc2293c256ac" [
    express .user .effect .provider [.«视为接受合作会员协议»] { required := [.«继续开通联合会员»] },
    express .provider .power .user [.«按本平台协议处置自有服务», .«依约要求侵权赔偿»] { required := [.«联合会员违反相关协议», .«本平台有相应依据»] },
    express .external .power .user [.«按本平台协议处置自有服务», .«依约要求侵权赔偿»] { required := [.«联合会员违反相关协议», .«合作平台有相应依据»] }] (needs := ["合作方产品会员协议"])

-- 链接 · 引出合作会员服务协议，未给出完整条文
def paragraph_4090 : Clause :=
  clause 4090 "3.3.3@4090" "d98efd59677a3a70" [] (needs := ["合作方产品会员协议"]) (reason := "引出合作会员服务协议，未给出完整条文")

-- 文心一格 · 仅列产品名，不能据此确定合作条款版本
def paragraph_4138 : Clause :=
  clause 4138 "3.3.3@4138" "4cdeed363f004ec6" [] (sources := [4090]) (needs := ["文心一格会员协议"]) (reason := "仅列产品名，不能据此确定合作条款版本")

-- 激活 · 联合付费成功与合作权益激活分开，百度多账号另有限定
def paragraph_4143 : Clause :=
  clause 4143 "3.3.4" "c64bfcd509a5c2f3" [
    express .user .effect .provider [.«可开通文心一言权益»] { required := [.«联合会员支付成功»] },
    express .external .duty .user [.«立即开通合作权益»] { required := [.«联合会员支付成功», .«合作权益已激活»] },
    express .provider .effect .user [.«以订购手机号开通»] { required := [.«联合会员支付成功»], excluded := [.«百度产品且一号多百度账号»] },
    express .provider .effect .user [.«仅向购买时登录百度账号发放»] { required := [.«联合会员支付成功», .«百度产品且一号多百度账号»] },
    express .user .advice .provider [.«绑定手机号并开启登录»] { required := [.«手机号不是合作方登录账号»] }]

-- 反馈 · 合作产品质量争议直接向合作方提出
def paragraph_4313 : Clause :=
  clause 4313 "3.3.5" "d9c8054cf9664644" [
    express .user .advice .external [.«向合作平台反馈»] { required := [.«合作产品权益或质量问题»] }] (needs := ["合作方反馈渠道"])

-- 文心一格 · 仅标示合作方名称，不能推断渠道可用
def paragraph_4405 : Clause :=
  clause 4405 "3.3.5@4405" "4cdeed363f004ec6" [] (sources := [4313]) (needs := ["文心一格反馈渠道"]) (reason := "仅标示合作方名称，不能推断渠道可用")

-- 虚拟产品 · 禁止交易，非官方获取另有不受保护和处置后果
def paragraph_4421 : Clause :=
  clause 4421 "@4421" "a5ee03afed52ca20" [
    express .user .ban .provider [.«虚拟产品退换或兑现金», .«商业使用虚拟产品»],
    express .user .advice .provider [.«官方渠道购买»],
    express .provider .effect .user [.«不获保护»] { required := [.«非官方渠道获取»] },
    express .provider .power .user [.«中止或终止会员服务»] { required := [.«非官方渠道获取»] },
    express .provider .disclaimer .user [.«非官方获取损失»] { required := [.«非官方渠道获取»] }]

-- 版本差异 · 以指定开通与列举差异为限
def paragraph_4588 : Clause :=
  clause 4588 "@4588" "001c3fdab2fc477a" [
    express .provider .possibility .user [.«权益体验不同»] { required := [.«指定渠道开通», .«版本设备或其他第三方差异»] },
    express .provider .disclaimer .user [.«差异不便责任»] { required := [.«指定渠道开通», .«版本设备或其他第三方差异», .«因此不便»] }]

-- 收费 · 付费路径拒付不影响免费服务，另核赠送
def paragraph_4702 : Clause :=
  clause 4702 "@4702" "268cb06ca9f257dd" [
    express .user .duty .provider [.«按标准付费»] { required := [.«付费购买路径»] },
    express .provider .duty .user [.«界面提示收费»] { required := [.«涉及收费»] },
    express .provider .effect .user [.«无法继续付费会员»] { required := [.«付费购买路径», .«拒绝支付»] },
    express .user .permission .provider [.«继续使用免费服务»] { required := [.«拒绝支付»] }] (needs := ["收费标准"])

-- 赠送 · 平台认可的其他途径属于可能性
def paragraph_4809 : Clause :=
  clause 4809 "@4809" "5770944827d931a7" [
    express .user .possibility .provider [.«享受会员服务»] { required := [.«认可的其他获得方式»] }] (sources := [4702])

-- 优惠 · 收费变化须展示，发现作弊可以否定优惠
def paragraph_4846 : Clause :=
  clause 4846 "@4846" "0badfbcb3eb1b063" [
    express .provider .power .user [.«修改收费标准方式»] { required := [.«整体规划需要»] },
    express .provider .duty .user [.«更新页面展示»] { required := [.«收费标准方式变化»] },
    express .provider .possibility .user [.«分阶段优惠»],
    express .provider .power .user [.«判定优惠无效»] { required := [.«发现作弊获取优惠»] }] (needs := ["收费规则和优惠页面"])

-- 支付 · 须按指定方式支付
def paragraph_5029 : Clause :=
  clause 5029 "3.7.1" "71ed9570dfd4c94b" [
    express .user .duty .provider [.«按指定方式支付»] { required := [.«付费购买路径»] }] (needs := ["指定支付方式"])

-- 退款 · 付款后一般无权要求退款，技术原因申诉须举证核实，办理措辞为可
def paragraph_5085 : Clause :=
  clause 5085 "3.7.1@5085" "26888be0e03be809" [
    express .user .advice .provider [.«阅读协议及收费规则»],
    express .user .duty .provider [.«停止支付»] { required := [.«不同意收费约定»] },
    express .user .effect .provider [.«同意协议及收费规则», .«无权要求退款»] { required := [.«实际付费»] },
    express .user .ban .provider [.«转让会员服务»] { required := [.«实际付费»] },
    express .user .permission .provider [.«提出退款申诉»] { required := [.«产品技术原因»], alternatives := [.«购买时重复扣款», .«无法享受所购服务»] },
    express .user .duty .provider [.«提供信息并配合»] { required := [.«申请退款申诉»] },
    express .provider .power .user [.«办理退款»] { required := [.«产品技术原因», .«提供信息并配合», .«核实属实»], alternatives := [.«购买时重复扣款», .«无法享受所购服务»] }] (sources := [5029]) (needs := ["相关收费规则及政策"])

-- 开通 · 以下禁止均覆盖为本人或他人开通
def paragraph_5273 : Clause :=
  clause 5273 "3.7.2" "0496b920a391b52b" [] (reason := "以下禁止均覆盖为本人或他人开通")

-- 目的 · 禁止非个人用途
def paragraph_5303 : Clause :=
  clause 5303 "3.7.2(1)" "cc6ce227b70ad111" [
    express .user .ban .provider [.«非个人目的开通»]] (sources := [5273])

-- 工具 · 禁止程序软件代开
def paragraph_5335 : Clause :=
  clause 5335 "3.7.2(2)" "3e6aac700c84c6b1" [
    express .user .ban .provider [.«自动程序开通»]] (sources := [5273])

-- 诚信 · 禁止不正当途径
def paragraph_5386 : Clause :=
  clause 5386 "3.7.2(3)" "01817c966fffd46a" [
    express .user .ban .provider [.«不正当开通»]] (sources := [5273])

-- 渠道 · 非指定方式不得开通
def paragraph_5425 : Clause :=
  clause 5425 "3.7.2(4)" "82ae09fce6c4f160" [
    express .user .ban .provider [.«非指定方式开通»]] (sources := [5273])

-- 侵权 · 不得侵害百度或他人权益
def paragraph_5452 : Clause :=
  clause 5452 "3.7.2(5)" "6a25b3b6a0530cf0" [
    express .user .ban .provider [.«侵权开通»]] (sources := [5273])

-- 法规 · 禁止违反法规政策开通
def paragraph_5485 : Clause :=
  clause 5485 "3.7.2(6)" "12ccd5d2cb23c3ea" [
    express .user .ban .provider [.«违反规定开通»]] (sources := [5273])

-- 支付风险 · 第三方风险有损失可能，平台责任受履约与法定范围约束
def paragraph_5526 : Clause :=
  clause 5526 "3.7.3" "10860910502002e6" [
    express .user .possibility .provider [.«经济损失»] { required := [.«第三方支付充值风险»] },
    express .provider .disclaimer .user [.«超出法定明确范围的责任»] { required := [.«第三方支付充值风险», .«平台充分履约且合法»] },
    express .provider .liability .user [.«法定范围内责任»] { required := [.«第三方支付充值风险», .«法律明确规定责任»] }]

-- 期限 · 购买生效与实际开通起算分开，违规封禁限定因果
def paragraph_5761 : Clause :=
  clause 5761 "3.8.1" "b053d70a973b639b" [
    express .provider .possibility .user [.«提供可选期限»],
    express .provider .effect .user [.«按选购支付期限确定»] { required := [.«选择并购买会员»], excluded := [.«另有期限约定»] },
    express .provider .effect .user [.«会员服务生效»] { required := [.«选择并购买会员»] },
    express .provider .effect .user [.«会员期开始»] { required := [.«实际开通会员»] },
    express .provider .effect .user [.«会员期结束»] { alternatives := [.«选定期限届满», .«主动终止会员», .«注销百度账号», .«违规使用导致账号封禁»] },
    express .user .permission .provider [.«查询期限及剩余时间»]] (needs := ["产品页面"])

-- 单项期限 · 券等按各自载明期限，逾期未用致失效才视为放弃
def paragraph_5973 : Clause :=
  clause 5973 "3.8.2" "e6e9b73bb3d86ef4" [
    express .user .duty .provider [.«在权益有效期内使用»] { required := [.«权益另有期限»] },
    express .user .effect .provider [.«视为放弃单项权益»] { required := [.«逾期未用致失效»] }] (needs := ["权益有效期说明"])

-- 届满 · 到期前提示，届满停止，可另行延续
def paragraph_6080 : Clause :=
  clause 6080 "3.8.3" "cf9af5133c29dc0a" [
    express .provider .duty .user [.«提示会员即将到期»] { required := [.«会员即将到期»] },
    express .user .permission .provider [.«再购获赠或兑换延续»] { required := [.«会员即将到期»] },
    express .provider .duty .user [.«终止会员服务»] { required := [.«会员到期»] }]

-- 故障 · 合理维护等时长计入服务期且不另补偿
def paragraph_6183 : Clause :=
  clause 6183 "3.8.4" "5fbe7d0df0c34615" [
    express .provider .effect .user [.«计入会员期»] { required := [.«列举合理维护故障时间»] },
    express .provider .noDuty .user [.«补偿故障时长»] { required := [.«列举合理维护故障时间»] }]

-- 广告 · 商业信息发送许可与退订并存
def paragraph_6376 : Clause :=
  clause 6376 "@6376" "9859872999212a13" [
    express .user .possibility .provider [.«接触商业信息»] { required := [.«使用会员服务»] },
    express .provider .permission .user [.«发送商业信息»],
    express .user .power .provider [.«按指示退订商业信息»] { required := [.«拒收商业信息»] }] (needs := ["退订指示"])

-- 广告交易 · 依法履行对广告商义务，用户自担保留法定例外
def paragraph_6524 : Clause :=
  clause 6524 "@6524" "6b68782ff5bce10a" [
    express .provider .duty .external [.«履行法定广告义务»],
    express .user .advice .provider [.«审慎判断广告»],
    express .user .liability .provider [.«依广告交易或内容受损»] { required := [.«依广告交易或内容受损»], excluded := [.«法律另有明确规定»] }]

-- 保障 · 稳定性是努力标准
def paragraph_6632 : Clause :=
  clause 6632 "@6632" "9889cb2ffea2238f" [
    express .provider .effort .user [.«保障服务稳定»] { required := [.«已开会员»] },
    express .provider .duty .user [.«提供技术客服支持»] { required := [.«已开会员»] }]

-- 客服 · 开通获赠各环节网上咨询
def paragraph_6700 : Clause :=
  clause 6700 "3.10.1" "ba63b07e3839fbe4" [
    express .provider .duty .user [.«提供开通获赠线上咨询»] { required := [.«会员开通获赠问题»] }] (sources := [6632])

-- 运维 · 包括日常维护修复和更新
def paragraph_6754 : Clause :=
  clause 6754 "3.10.2" "564bd6c7387d8a62" [
    express .provider .duty .user [.«提供内容及技术支持»] { required := [.«已开会员»] }] (sources := [6632])

-- 答疑 · 服务期间常见问题与基本规则说明
def paragraph_6801 : Clause :=
  clause 6801 "3.10.3" "8853f00e4bd15083" [
    express .provider .duty .user [.«常见问题答疑及规则解释»] { required := [.«已开会员»] }] (sources := [6632])

-- 攻击 · 尽力防护不承诺杜绝
def paragraph_6838 : Clause :=
  clause 6838 "3.10.4" "925f5772279decfe" [
    express .provider .effort .user [.«防止服务器设备受攻击»] { required := [.«已开会员»] }] (sources := [6632])

-- 其他 · 未列明具体技术或服务，须另查
def paragraph_6887 : Clause :=
  clause 6887 "3.10.5" "b112b674bf27006c" [] (sources := [6632]) (needs := ["其他服务内容"]) (reason := "未列明具体技术或服务，须另查")

-- 保密 · 未获授权且无法定等例外不得公开或透露
def paragraph_6924 : Clause :=
  clause 6924 "@6924" "6626dbb436687e05" [
    express .provider .ban .user [.«公开或透露注册资料», .«公开或透露非公开内容»] { excluded := [.«会员授权披露», .«法规需要等披露例外»] }]

-- 违约 · 引出使用服务中的八类禁止
def paragraph_7013 : Clause :=
  clause 7013 "@7013" "065073bcb026a0fe" [] (reason := "引出使用服务中的八类禁止")

-- 合同 · 禁止违反约定
def paragraph_7037 : Clause :=
  clause 7037 "4.1.1" "52f91ec7b8a879bc" [
    express .user .ban .provider [.«违反会员约定»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 法规 · 含其他有效规范
def paragraph_7053 : Clause :=
  clause 7053 "4.1.2" "c4a25106fbe39660" [
    express .user .ban .provider [.«违反有法律效力的规范»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 干扰 · 不得影响向他人供给
def paragraph_7090 : Clause :=
  clause 7090 "4.1.3" "1babfb6fdfe2ed0c" [
    express .user .ban .provider [.«干扰平台向他人供给»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 安全 · 不得危害网络安全
def paragraph_7116 : Clause :=
  clause 7116 "4.1.4" "17ecd9e492365f6c" [
    express .user .ban .provider [.«危害网络安全»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 活动 · 保护服务活动及各方利益
def paragraph_7138 : Clause :=
  clause 7138 "4.1.5" "c865766505db01da" [
    express .user .ban .provider [.«损害相关方活动权益»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 认定 · 以有权机关认定为要件
def paragraph_7208 : Clause :=
  clause 7208 "4.1.6" "7d925a0410a20b14" [
    express .user .ban .provider [.«经认定侵害第三方权益»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 牟利 · 包括转售转授权
def paragraph_7236 : Clause :=
  clause 7236 "4.1.7" "d205f19c64d20eb7" [
    express .user .ban .provider [.«借会员非法牟利»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 兜底 · 限其他百度合法利益
def paragraph_7282 : Clause :=
  clause 7282 "4.1.8" "ca1fee02ed0c1084" [
    express .user .ban .provider [.«侵害百度其他合法利益»] { required := [.«使用会员服务»] }] (sources := [7013])

-- 判断 · 发现或收到举报可独立判断，处置不等于已执行
def paragraph_7316 : Clause :=
  clause 7316 "@7316" "d759c7679c7fe5ae" [
    express .provider .power .user [.«独立判断会员违约»] { alternatives := [.«发现会员违约», .«收到违约举报»] }]

-- 内容 · 依相应规则操作
def paragraph_7377 : Clause :=
  clause 7377 "4.2(1)" "497c0406ab46fa90" [
    express .provider .power .user [.«删除屏蔽或断开信息»] { required := [.«判断会员违约»], alternatives := [.«发现会员违约», .«收到违约举报»] }] (sources := [7316]) (needs := ["相应处置规则"])

-- 服务 · 部分或全部均可能
def paragraph_7404 : Clause :=
  clause 7404 "4.2(2)" "ed9efab38239ceb5" [
    express .provider .power .user [.«中止或终止会员服务»] { required := [.«判断会员违约»], alternatives := [.«发现会员违约», .«收到违约举报»] }] (sources := [7316])

-- 时长 · 限违约期间
def paragraph_7434 : Clause :=
  clause 7434 "4.2(3)" "9cc06ea10878acf7" [
    express .provider .power .user [.«扣减违约期间时长»] { required := [.«判断会员违约»], alternatives := [.«发现会员违约», .«收到违约举报»] }] (sources := [7316])

-- 费用 · 未用费用作违约金，保留法定责任
def paragraph_7463 : Clause :=
  clause 7463 "4.2(4)" "8f3e375aee8a8fe0" [
    express .provider .noDuty .user [.«退还费用»] { required := [.«判断会员违约»], alternatives := [.«发现会员违约», .«收到违约举报»] },
    express .provider .power .user [.«未用费用作违约金»] { required := [.«判断会员违约»], alternatives := [.«发现会员违约», .«收到违约举报»] },
    express .user .liability .provider [.«会员权益损失»] { required := [.«违约处分致损»] },
    express .provider .liability .user [.«法定范围内责任»] { required := [.«法律明确规定责任»] }] (sources := [7316])

-- 赔偿 · 须行为致损，含直接间接损失
def paragraph_7540 : Clause :=
  clause 7540 "4.2(5)" "1631a207856f2266" [
    express .user .duty .provider [.«赔偿百度全部损失»] { required := [.«判断会员违约», .«用户行为致百度损失»], alternatives := [.«发现会员违约», .«收到违约举报»] }] (sources := [7316])

-- 追偿 · 须先承担对外义务
def paragraph_7618 : Clause :=
  clause 7618 "4.2(6)" "786099c3fa5bf8bc" [
    express .provider .power .user [.«追偿全部损失»] { required := [.«判断会员违约», .«用户行为引起第三人主张», .«平台代用户对外承担责任»], alternatives := [.«发现会员违约», .«收到违约举报»] }] (sources := [7316])

-- 主动 · 未续期为主动结束示例
def paragraph_7704 : Clause :=
  clause 7704 "5.1.1" "3f9516e3200cd545" [
    express .provider .effect .user [.«主动结束情形»] { alternatives := [.«会员到期未续费», .«主动中止或终止»] }]

-- 违约 · 已采取处置才属于此项
def paragraph_7737 : Clause :=
  clause 7737 "5.1.2" "79604317b562766d" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«因违约实施会员中止终止»] }]

-- 外因 · 要求或不可抗力下实际中止终止
def paragraph_7766 : Clause :=
  clause 7766 "5.1.3" "2633ea51b2e6a3b6" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«已实施中止或终止»], alternatives := [.«国家部门要求», .«不可抗力»] }]

-- 其他 · 法规业务需要另核
def paragraph_7805 : Clause :=
  clause 7805 "5.1.4" "aa57d0d871d46ecc" [
    express .provider .effect .user [.«会员中止终止情形»] { required := [.«法律或业务要求中止终止»] }]

-- 通知 · 尽力告知不保证收悉，不能登录可咨询
def paragraph_7847 : Clause :=
  clause 7847 "@7847" "1d295779804a68cb" [
    express .provider .effort .user [.«合理通知»] { required := [.«会员已中止或终止»] },
    express .user .permission .provider [.«咨询在线客服»] { required := [.«不能登录或享受服务»] }]

-- 免责 · 涉及用户与第三方，保留法定责任
def paragraph_7918 : Clause :=
  clause 7918 "5.3.1" "6e14d37dba11057f" [
    express .provider .disclaimer .userOrThird [.«中止终止责任»] { required := [.«会员已中止或终止»], excluded := [.«法律规定责任»] }]

-- 不退 · 两类例外均保留，排除不退不自动退款
def paragraph_7964 : Clause :=
  clause 7964 "5.3.2" "426ef1c93e60cdcd" [
    express .provider .effect .user [.«已收费不退»] { required := [.«会员已中止或终止», .«费用已收»], excluded := [.«依法必须退款», .«协议另有退费约定»] }]

-- 交易 · 仍在进行的交易另由平台判断
def paragraph_7997 : Clause :=
  clause 7997 "5.3.3" "1c8e014b45f41e31" [
    express .provider .power .user [.«决定交易继续或终止», .«决定退费», .«扣款作违约金»] { required := [.«会员已中止或终止», .«平台交易仍在进行»] }]

-- 异议 · 变更后异议可停用，继续使用才视为接受
def paragraph_8069 : Clause :=
  clause 8069 "@8069" "781a09f37182337d" [
    express .user .power .provider [.«取消并停止对应服务»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }]

-- 解除 · 请求终止不退至申请月已享受部分
def paragraph_8179 : Clause :=
  clause 8179 "@8179" "ed7e1d5097311f0d" [
    express .user .permission .provider [.«提出终止会员»] { required := [.«不同意条款修改»] },
    express .provider .effect .user [.«已享受部分不退»] { required := [.«因异议请求终止会员»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«修改后继续享用会员»] }]

-- 送达 · 发送当日拟制送达，联系方式瑕疵责任须有因果
def paragraph_8283 : Clause :=
  clause 8283 "@8283" "afa4b527b9d43435" [
    express .provider .permission .user [.«多渠道通知»],
    express .provider .effect .user [.«发送日视为送达»] { required := [.«通知已发送»] },
    express .user .duty .provider [.«保持联系方式有效»],
    express .user .duty .provider [.«及时更新联系方式»] { required := [.«联系方式变更»] },
    express .user .liability .provider [.«未及时收取通知损失及后果»] { required := [.«联系方式错误或未更新致迟收»] },
    express .user .advice .provider [.«及时关注通知»]]

-- 适用法 · 订立执行解释及争议适用中国法
def paragraph_8525 : Clause :=
  clause 8525 "7.1" "276596a78c53b8a9" [
    express .parties .effect .parties [.«适用中国法律»]]

-- 争议 · 尽量协商，不成可向百度所在地有管辖权法院起诉
def paragraph_8562 : Clause :=
  clause 8562 "7.1@8562" "4c4a996397446f39" [
    express .parties .effort .parties [.«友好协商»] { required := [.«协议争议»] },
    express .user .permission .provider [.«向公司所在地有管辖权法院起诉»] { required := [.«协议争议», .«协商不成»] },
    express .provider .permission .user [.«向公司所在地有管辖权法院起诉»] { required := [.«协议争议», .«协商不成»] }]

-- 保留 · 未行使不等于放弃
def paragraph_8627 : Clause :=
  clause 8627 "7.3" "70a93a3dfe4d9a60" [
    express .provider .effect .user [.«未行权不视为放弃»] { required := [.«未行使权利»] }]

-- 分离 · 部分失效不影响其余条款
def paragraph_8668 : Clause :=
  clause 8668 "7.4" "ddf1bf56bba5ba59" [
    express .parties .effect .parties [.«其余条款继续有效»] { required := [.«条款部分或全部无效或不可执行»] }]

-- 解释 · 限法规允许范围
def paragraph_8724 : Clause :=
  clause 8724 "7.5" "435eea2b20289620" [
    express .provider .power .user [.«解释会员协议»] { required := [.«法律允许范围»] }]

-- 日期 · 无标签落款，不能据此确定生效日
def paragraph_8754 : Clause :=
  clause 8754 "7.5@8754" "a0368362ee575f48" [] (reason := "无标签落款，不能据此确定生效日")

def agreement : Agreement where
  version := "baidu-yiyan-membership-cn-6b765c3354772a11"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_22, paragraph_50, paragraph_145, paragraph_246,
    paragraph_401, paragraph_429, paragraph_569, paragraph_701,
    paragraph_861, paragraph_1036, paragraph_1109, paragraph_1287,
    paragraph_1402, paragraph_1517, paragraph_1657, paragraph_1837,
    paragraph_1956, paragraph_2304, paragraph_2367, paragraph_2516,
    paragraph_2596, paragraph_2731, paragraph_2781, paragraph_2887,
    paragraph_3100, paragraph_3186, paragraph_3281, paragraph_3458,
    paragraph_3500, paragraph_3515, paragraph_3533, paragraph_3550,
    paragraph_3576, paragraph_3710, paragraph_3844, paragraph_3925,
    paragraph_4090, paragraph_4138, paragraph_4143, paragraph_4313,
    paragraph_4405, paragraph_4421, paragraph_4588, paragraph_4702,
    paragraph_4809, paragraph_4846, paragraph_5029, paragraph_5085,
    paragraph_5273, paragraph_5303, paragraph_5335, paragraph_5386,
    paragraph_5425, paragraph_5452, paragraph_5485, paragraph_5526,
    paragraph_5761, paragraph_5973, paragraph_6080, paragraph_6183,
    paragraph_6376, paragraph_6524, paragraph_6632, paragraph_6700,
    paragraph_6754, paragraph_6801, paragraph_6838, paragraph_6887,
    paragraph_6924, paragraph_7013, paragraph_7037, paragraph_7053,
    paragraph_7090, paragraph_7116, paragraph_7138, paragraph_7208,
    paragraph_7236, paragraph_7282, paragraph_7316, paragraph_7377,
    paragraph_7404, paragraph_7434, paragraph_7463, paragraph_7540,
    paragraph_7618, paragraph_7704, paragraph_7737, paragraph_7766,
    paragraph_7805, paragraph_7847, paragraph_7918, paragraph_7964,
    paragraph_7997, paragraph_8069, paragraph_8179, paragraph_8283,
    paragraph_8525, paragraph_8562, paragraph_8627, paragraph_8668,
    paragraph_8724, paragraph_8754]

end Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33
