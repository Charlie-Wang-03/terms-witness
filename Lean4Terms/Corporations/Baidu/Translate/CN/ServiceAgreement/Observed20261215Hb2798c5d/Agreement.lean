import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d

open Lean4Terms.Agreements

-- 接受 · 使用视为接受及具备相应能力，健康咨询字样不单独证明产品功能
def paragraph_29 : Clause :=
  clause 29 "@29" "a4fa538f09330973" [
    express .user .advice .provider [.«阅读协议及平台声明»],
    express .user .permission .provider [.«选择不用»] { required := [.«不同意»] },
    express .user .effect .provider [.«视为同意», .«视为具备相应能力»] { required := [.«使用»] }] (needs := ["百度免责声明", "百度知识产权声明", "百度隐私保护声明"])

-- 总则 · 章标题
def paragraph_230 : Clause :=
  clause 230 "第一章" "6bd29ea697fbbd7c" [] (reason := "章标题")

-- 服务 · 界定产品提供语言翻译服务
def paragraph_237 : Clause :=
  clause 237 "第一条" "ddb9cc2f7afc3799" [] (reason := "界定产品提供语言翻译服务")

-- 归属 · 产品所有、经营及管理归属
def paragraph_266 : Clause :=
  clause 266 "第二条" "e8b23099058e31f6" [
    express .provider .effect .user [.«产品所有经营管理权归百度»]]

-- 免责 · 章标题
def paragraph_294 : Clause :=
  clause 294 "第二章" "b9e5893e54f83fa9" [] (reason := "章标题")

-- 委托 · 用户违法或侵权时可拒译，完成后须保障百度免损
def paragraph_303 : Clause :=
  clause 303 "第三条" "634bca5fd68494b4" [
    express .provider .disclaimer .user [.«翻译内容合法真实及侵权责任»],
    express .user .ban .provider [.«委托翻译违法或侵权内容»],
    express .provider .power .user [.«拒绝翻译»] { required := [.«委托内容违法或侵权»] },
    express .user .liability .provider [.«已译违法侵权后果»] { required := [.«委托内容违法或侵权», .«翻译完毕»] },
    express .user .duty .provider [.«保障百度免损»] { required := [.«委托内容违法或侵权», .«翻译完毕»] },
    express .provider .claim .user [.«要求赔偿全部损失»] { required := [.«委托内容违法或侵权», .«翻译完毕», .«因此致百度损失»] }]

-- 机器 · 默认自动生成，服务另有说明例外，声明免责
def paragraph_467 : Clause :=
  clause 467 "第四条" "d9c5d72436a41836" [
    express .provider .effect .user [.«机器自动生成未经人工编辑»] { excluded := [.«产品或服务另有说明»] },
    express .provider .disclaimer .user [.«结果正确合法保证», .«输入及译文致损责任»],
    express .provider .effect .user [.«不代表认可输入或结果»]] (needs := ["产品或服务说明"])

-- 异议 · 限专家增强版，十日未明示起算点，质量排除须两个条件
def paragraph_656 : Clause :=
  clause 656 "第五条" "6c0e00c3772db405" [
    express .user .duty .provider [.«十日内线上退回修改»] { required := [.«专家增强版», .«对译文有异议»] },
    express .user .effect .provider [.«视为满意»] { required := [.«专家增强版», .«异议期限已过»], excluded := [.«十日内线上退回»] },
    express .provider .effect .user [.«个别差异不认定质量问题»] { required := [.«专家增强版», .«整体无明显背反», .«个别词汇差异不明显»] },
    express .provider .effect .user [.«不代表认可输入或结果»] { required := [.«专家增强版»] },
    express .provider .disclaimer .user [.«输入及译文致损责任»] { required := [.«专家增强版»] }] (needs := ["异议期限起算依据"])

-- 会员 · 超级会员有编辑和上传权限，免责限用户修改上传所致
def paragraph_873 : Clause :=
  clause 873 "第六条" "120cd608037cb0b8" [
    express .user .permission .provider [.«编辑机器译文», .«上传术语语料干预»] { required := [.«超级会员»] },
    express .provider .disclaimer .user [.«自改上传引起的侵权纠纷损失»] { required := [.«用户自行修改或上传致损»] }]

-- 自主 · 是否使用已有编辑及语料功能由用户选择，不保证开通
def paragraph_964 : Clause :=
  clause 964 "第七条" "2506f97726f82bac" [
    express .user .permission .provider [.«选择是否编辑译文»] { required := [.«提供编辑功能»] },
    express .user .permission .provider [.«选择是否导入管理语料»] { required := [.«提供语料功能»] }]

-- 记忆 · 文件智能增强只在本账号生效
def paragraph_1044 : Clause :=
  clause 1044 "第八条" "fefa51d2ab48432c" [
    express .provider .effect .user [.«自改译文加入记忆并增强后续翻译», .«增强结果仅本账号生效»] { required := [.«文件智能增强», .«自愿修改译文»] },
    express .provider .ban .user [.«跨账号共享增强结果»] { required := [.«文件智能增强»] }]

-- 术语 · 术语来自外部机构，参考使用风险另列
def paragraph_1157 : Clause :=
  clause 1157 "第九条" "78edb0408eceb8aa" [
    express .provider .effect .user [.«智能术语仅供参考»],
    express .provider .disclaimer .user [.«术语内容质量责任»],
    express .provider .disclaimer .user [.«术语使用后果»] { required := [.«自行使用术语»] }] (needs := ["第三方术语库"])

-- 上传 · 用户保证享有合法权益，发布争议责任自负
def paragraph_1282 : Clause :=
  clause 1282 "第十条" "bef93754272bad77" [
    express .user .duty .provider [.«保证上传发布享有合法权益»] { required := [.«用户上传或发布»] },
    express .user .liability .provider [.«发布内容权利纠纷责任»] { alternatives := [.«发布内容权利争议», .«发布内容侵权»] }]

-- 输入 · 不视为隐私资料的表述不等于完成匿名化
def paragraph_1361 : Clause :=
  clause 1361 "第十一条" "06e6871b9b9e0d6c" [
    express .provider .effect .user [.«输入不视为隐私资料»] { required := [.«用户输入»] }]

-- 故障 · 及时修复和损失免责并列，另可不预告暂停
def paragraph_1430 : Clause :=
  clause 1430 "第十二条" "90c5b8442fecb893" [
    express .provider .duty .user [.«及时处理修复»] { required := [.«故障影响正常运行»] },
    express .provider .disclaimer .user [.«故障纠纷损失»] { required := [.«故障影响正常运行»] },
    express .provider .power .user [.«不事先通知暂停部分或全部服务»]]

-- 费用 · 章标题
def paragraph_1550 : Clause :=
  clause 1550 "第三章" "eb8dfe41156816e4" [] (reason := "章标题")

-- 套餐 · 存在免费及付费路径，计费细节看页面
def paragraph_1559 : Clause :=
  clause 1559 "第十三条" "55d3c60676cff56e" [
    express .provider .effect .user [.«部分服务免费»],
    express .user .permission .provider [.«购买会员或企业套餐»] { required := [.«支持购买的服务»] }] (needs := ["计费收费支付页面"])

-- 调价 · 变更或开始收费前通知，异议停用
def paragraph_1640 : Clause :=
  clause 1640 "第十四条" "043d6e16d11fe915" [
    express .provider .possibility .user [.«修改收费标准方式»] { required := [.«实际需要»] },
    express .provider .duty .user [.«事前页面通知或公告»] { alternatives := [.«收费标准方式变化», .«开始收费»] },
    express .user .duty .provider [.«停止使用»] { required := [.«不同意收费约定»] }] (needs := ["服务页面"])

-- 权利 · 章标题
def paragraph_1738 : Clause :=
  clause 1738 "第四章" "696a230799d4aeae" [] (reason := "章标题")

-- 通知 · 权利人书面通知与平台处理反馈
def paragraph_1747 : Clause :=
  clause 1747 "第十五条" "26668475a937ac79" [
    express .user .duty .provider [.«事先书面权利通知»] { required := [.«发现平台侵权»] },
    express .provider .duty .user [.«依法移除或修改机器译文», .«反馈权利人»] { required := [.«收到有效权利通知»] }] (needs := ["中国法规及规范性文件"])

-- 权属 · 提供可行使的权属凭据
def paragraph_1903 : Clause :=
  clause 1903 "1" "7e90a6c2ea2a6fa1" [
    express .user .duty .provider [.«提交权属证明»] { required := [.«发出权利通知»] }] (sources := [1747])

-- 内容 · 同时列出输入和输出
def paragraph_1945 : Clause :=
  clause 1945 "2" "256350d111d0c3d1" [
    express .user .duty .provider [.«描述涉嫌侵权内容并提供输入输出»] { required := [.«发出权利通知»] }] (sources := [1747])

-- 侵害 · 指明结果如何侵害权益
def paragraph_1993 : Clause :=
  clause 1993 "3" "3d86406074ff8f20" [
    express .user .duty .provider [.«指明译文侵害权益»] { required := [.«发出权利通知»] }] (sources := [1747])

-- 联络 · 身份材料按个人与单位区分
def paragraph_2028 : Clause :=
  clause 2028 "4" "de2a8b3f9689cfbf" [
    express .user .duty .provider [.«提交真实姓名地址电话传真电邮»] { required := [.«发出权利通知»] },
    express .user .duty .provider [.«提交身份证或护照复印件»] { required := [.«发出权利通知», .«自然人»] },
    express .organization .duty .provider [.«提交单位登记证明复印件»] { required := [.«发出权利通知», .«单位»] }]

-- 声明 · 真实性声明包含后列三项
def paragraph_2105 : Clause :=
  clause 2105 "5" "4728e8255590e3fa" [
    express .user .duty .provider [.«提交通知真实性声明»] { required := [.«发出权利通知»] }] (sources := [1747])

-- 主体 · 声明自身权利人身份
def paragraph_2133 : Clause :=
  clause 2133 "5(1)" "62c4f9cb2c6e76ab" [
    express .user .duty .provider [.«声明本人为权利人»] { required := [.«发出权利通知»] }] (sources := [2105])

-- 侵权 · 声明侵害本人权利
def paragraph_2153 : Clause :=
  clause 2153 "5(2)" "0cb57a0b0ffc2460" [
    express .user .duty .provider [.«声明内容侵害本人权益»] { required := [.«发出权利通知»] }] (sources := [2105])

-- 失实 · 承诺失实责任
def paragraph_2182 : Clause :=
  clause 2182 "5(3)" "26e35c5dec645053" [
    express .user .duty .provider [.«声明承担失实责任»] { required := [.«发出权利通知»] }] (sources := [2105])

-- 陈述 · 另需充分真实准确的陈述
def paragraph_2223 : Clause :=
  clause 2223 "6" "d42e13c412a00356" [
    express .user .duty .provider [.«加入权利身份及真实性陈述»] { required := [.«发出权利通知»] }] (sources := [1747])

-- 授权 · 权利人或获授权者择一陈述，未免除第五项
def paragraph_2241 : Clause :=
  clause 2241 "6@2241" "dc896e8643fb1a74" [
    express .user .duty .provider [.«保证信息充分真实准确», .«声明权利人或授权资格»] { required := [.«发出权利通知»] }] (sources := [2223])

-- 签章 · 个人签署，机构另盖章
def paragraph_2332 : Clause :=
  clause 2332 "7" "ffff2f6f4155b2ce" [
    express .user .duty .provider [.«签署权利通知»] { required := [.«发出权利通知»] },
    express .organization .duty .provider [.«加盖公章»] { required := [.«发出权利通知», .«依法成立组织»] }] (sources := [1747])

-- 寄送 · 材料及七项书面通知一并寄往列明地址
def paragraph_2366 : Clause :=
  clause 2366 "7@2366" "6574030045daf42e" [
    express .user .duty .provider [.«书面寄送完整材料及联系方式»] { required := [.«发出权利通知»] }] (sources := [1747]) (needs := ["权利通知邮寄地址"])

-- 地址 · 仅指定产品事务组地址，实际收件另核
def paragraph_2411 : Clause :=
  clause 2411 "7@2411" "0c653691361c70c2" [] (sources := [2366]) (reason := "仅指定产品事务组地址，实际收件另核")

-- 邮编 · 附属地址信息
def paragraph_2434 : Clause :=
  clause 2434 "7@2434" "2cd7d1f2b6f60eb2" [] (sources := [2366]) (reason := "附属地址信息")

-- 责任 · 失实后果由提交者承担，不确定时建议先咨询
def paragraph_2446 : Clause :=
  clause 2446 "第十六条" "63f2b168a3794f2f" [
    express .user .liability .provider [.«通知失实所致责任»] { required := [.«权利通知失实»] },
    express .user .advice .provider [.«先咨询专业人士»] { required := [.«不确定是否侵权»] }]

-- 规范 · 章标题
def paragraph_2552 : Clause :=
  clause 2552 "第五章" "f14a2f8a55858e83" [] (reason := "章标题")

-- 承诺 · 使用期间承诺的引导语
def paragraph_2563 : Clause :=
  clause 2563 "第十七条" "2fa81533559bffdc" [] (reason := "使用期间承诺的引导语")

-- 守约 · 包括信息发布及交易，损害与赔偿分别触发
def paragraph_2586 : Clause :=
  clause 2586 "第十七条.a)" "624f8c8d1338556b" [
    express .user .duty .provider [.«遵守法律诚信公德及协议», .«维护公共及他人合法权益»] { required := [.«使用»] },
    express .user .liability .provider [.«独立承担违规后果并赔偿»] { required := [.«违反使用承诺致损»] },
    express .provider .disclaimer .user [.«违规后果责任»] { required := [.«违反使用承诺致损»] },
    express .user .duty .provider [.«赔偿百度全部损失»] { required := [.«违反使用承诺致百度不利后果»] }] (sources := [2563])

-- 运营 · 禁止失实诋毁及操纵信用
def paragraph_2781 : Clause :=
  clause 2781 "第十七条.b)" "b8d5b5359c9fb35b" [
    express .user .ban .provider [.«妨碍正常运营», .«虚构歪曲事实不当评价», .«不当操纵信用»]] (sources := [2563])

-- 使用 · 合理使用边界与事先书面同意分别核实
def paragraph_2874 : Clause :=
  clause 2874 "第十七条.c)" "48d2670b50b065e9" [
    express .user .ban .provider [.«超合理范围利用数据»],
    express .user .ban .provider [.«站外复制传播使用展示资料»] { excluded := [.«事先书面同意»] }] (sources := [2563])

-- 活动 · 运行及服务活动均受保护
def paragraph_2966 : Clause :=
  clause 2966 "第十七条.d)" "2466e1f97111a1c1" [
    express .user .ban .provider [.«限制干扰破坏服务活动»]] (sources := [2563])

-- 影响 · 包括潜在不利行为
def paragraph_3010 : Clause :=
  clause 3010 "第十七条.e)" "674cda9df5aac3d5" [
    express .user .ban .provider [.«可能妨碍服务或其他用户使用»]] (sources := [2563])

-- 处理 · 引出使用过程中的分项约定
def paragraph_3051 : Clause :=
  clause 3051 "第十八条" "9ed9c692a532a68c" [] (reason := "引出使用过程中的分项约定")

-- 单方 · 依认定适用处理无需提前通知同意
def paragraph_3073 : Clause :=
  clause 3073 "第十八条.a)" "211cbd7d56733d0f" [
    express .provider .power .user [.«单方认定违反承诺»] { required := [.«使用»] },
    express .provider .power .user [.«依规则处理或终止服务»] { required := [.«已认定违反承诺»] },
    express .provider .noDuty .user [.«事先通知或取得同意»] { required := [.«已认定违反承诺»] }] (sources := [3051]) (needs := ["相关处理规则"])

-- 交易 · 限维护秩序安全需要
def paragraph_3146 : Clause :=
  clause 3146 "第十八条.b)" "302810386c04c1a6" [
    express .provider .power .user [.«暂停交易», .«关闭订单»] { required := [.«交易秩序安全需要»] }] (sources := [3051])

-- 公示 · 生效司法行政文书或平台怀疑皆可触发
def paragraph_3202 : Clause :=
  clause 3202 "第十八条.c)" "4fe6a6073009d5e0" [
    express .provider .power .user [.«公示涉嫌违法违约行为»] { alternatives := [.«生效文书确认违法侵权», .«平台认为涉嫌违规»] }] (sources := [3051])

-- 异议 · 站外行为需影响，异议时用户保存证据
def paragraph_3307 : Clause :=
  clause 3307 "第十八条.d)" "d94fdae087ae6f95" [
    express .provider .power .user [.«单方定性及处置»] { alternatives := [.«翻译平台内行为», .«站外行为影响翻译及用户»] },
    express .user .duty .provider [.«自行保存证据»] { required := [.«对处理有异议»] },
    express .user .liability .provider [.«证据不足后果»] { required := [.«对处理有异议», .«不能充分举证»] }] (sources := [3051])

-- 第三方 · 涉嫌行为致损须独立担责和保障平台
def paragraph_3460 : Clause :=
  clause 3460 "第十八条.e)" "0cb9c64385cd7a3e" [
    express .user .liability .provider [.«涉嫌违法违约致第三方损害»] { required := [.«涉嫌违法违约致第三方损害»] },
    express .user .duty .provider [.«保障百度免损»] { required := [.«涉嫌违法违约致第三方损害»] }] (sources := [3051])

-- 平台 · 索赔或监管处罚等也可触发
def paragraph_3533 : Clause :=
  clause 3533 "第十八条.f)" "c672eb5e2a785a13" [
    express .user .duty .provider [.«赔偿全部损失及合理费用»] { alternatives := [.«涉嫌行为损害平台», .«涉嫌行为致平台被索赔», .«涉嫌行为致平台受处罚»] }] (sources := [3051])

-- 免责 · 以下为非穷尽原因，各项仅限相应损失
def paragraph_3637 : Clause :=
  clause 3637 "第十九条" "e5444ccebed0649c" [] (reason := "以下为非穷尽原因，各项仅限相应损失")

-- 使用 · 使用或未能使用
def paragraph_3699 : Clause :=
  clause 3699 "第十九条.a)" "28e11c9138753232" [
    express .provider .disclaimer .user [.«使用或未能使用所致损失»]] (sources := [3637])

-- 账号 · 未经批准使用改动
def paragraph_3713 : Clause :=
  clause 3713 "第十九条.b)" "e6b93ed105fa4c06" [
    express .provider .disclaimer .user [.«第三方未经批准用号改数据损失»]] (sources := [3637])

-- 获取 · 通过服务取得标的
def paragraph_3739 : Clause :=
  clause 3739 "第十九条.c)" "ffa3c0ecabf01157" [
    express .provider .disclaimer .user [.«购买获取商品数据等费用损失»]] (sources := [3637])

-- 误解 · 用户误解服务
def paragraph_3782 : Clause :=
  clause 3782 "第十九条.d)" "945d8b4325807e4f" [
    express .provider .disclaimer .user [.«误解服务损失»]] (sources := [3637])

-- 其他 · 限非百度翻译原因
def paragraph_3794 : Clause :=
  clause 3794 "第十九条.e)" "bdcd05125220a2ab" [
    express .provider .disclaimer .user [.«其他服务损失»] { excluded := [.«因百度翻译原因»] }] (sources := [3637])

-- 模型 · 章标题
def paragraph_3824 : Clause :=
  clause 3824 "第六章" "e44608e6b7ce21b9" [] (reason := "章标题")

-- 专业 · 生成回复仅供参考，需专业服务时咨询
def paragraph_3843 : Clause :=
  clause 3843 "第二十条" "81ac2b13fd3df1c4" [
    express .provider .effect .user [.«非平台立场且不能代替专业解答»],
    express .user .ban .provider [.«作为专业意见建议»],
    express .user .duty .provider [.«咨询专业人士并在指导下决策»] { required := [.«需要专业服务»] },
    express .user .liability .provider [.«依生成内容行动后果»] { required := [.«据生成内容判断或操作»] },
    express .user .advice .provider [.«审慎理性依法使用»]]

-- 表头 · 备案类型字段
def paragraph_4071 : Clause :=
  clause 4071 "第二十条@4071" "1feb7e6460ed787c" [] (sources := [3843]) (reason := "备案类型字段")

-- 表头 · 模型名称字段
def paragraph_4076 : Clause :=
  clause 4076 "第二十条@4076" "b6003aa5599d3be7" [] (sources := [3843]) (reason := "模型名称字段")

-- 表头 · 备案号字段
def paragraph_4084 : Clause :=
  clause 4084 "第二十条@4084" "c9d7a42af45c18b1" [] (sources := [3843]) (reason := "备案号字段")

-- 表头 · 公示链接字段
def paragraph_4088 : Clause :=
  clause 4088 "第二十条@4088" "72a218efd11ca27b" [] (sources := [3843]) (reason := "公示链接字段")

-- 类型 · 生成服务备案行
def paragraph_4095 : Clause :=
  clause 4095 "第二十条@4095" "047552704da9f8ac" [] (sources := [3843]) (reason := "生成服务备案行")

-- 名称 · 仅标示文心一言模型，未指向会员合同
def paragraph_4107 : Clause :=
  clause 4107 "第二十条@4107" "7b24200b9ed53090" [] (sources := [4095]) (reason := "仅标示文心一言模型，未指向会员合同")

-- 标识 · 备案号不作为条款生效日
def paragraph_4112 : Clause :=
  clause 4112 "第二十条@4112" "2d95a4c9bcc8c477" [] (sources := [4095]) (reason := "备案号不作为条款生效日")

-- 公示 · 生成服务备案链接
def paragraph_4141 : Clause :=
  clause 4141 "第二十条@4141" "4ddd5f7b3753e7e2" [] (sources := [4095]) (needs := ["生成服务备案公示"]) (reason := "生成服务备案链接")

-- 类型 · 合成服务算法备案行
def paragraph_4198 : Clause :=
  clause 4198 "第二十条@4198" "66164489a85ed019" [] (sources := [3843]) (reason := "合成服务算法备案行")

-- 名称 · 仅标示文心模型算法
def paragraph_4209 : Clause :=
  clause 4209 "第二十条@4209" "0d441f6c6bfd69a1" [] (sources := [4198]) (reason := "仅标示文心模型算法")

-- 标识 · 算法备案号
def paragraph_4217 : Clause :=
  clause 4217 "第二十条@4217" "3295fc4cfb5b3ce9" [] (sources := [4198]) (reason := "算法备案号")

-- 公示 · 算法备案链接
def paragraph_4244 : Clause :=
  clause 4244 "第二十条@4244" "19d2185bc98e728a" [] (sources := [4198]) (needs := ["文心大模型算法备案公示"]) (reason := "算法备案链接")

-- 输出 · 保障以合理努力为限，法定例外另核
def paragraph_4301 : Clause :=
  clause 4301 "第二十一条" "7470ca4cdf47984d" [
    express .provider .disclaimer .user [.«输出合法真实准确完整保证»] { required := [.«已尽合理努力»] },
    express .user .duty .provider [.«独立判断输出»],
    express .user .liability .provider [.«使用输出风险»] { required := [.«使用输出»] },
    express .provider .disclaimer .user [.«使用输出损失»] { required := [.«使用输出»], excluded := [.«法律另有明确规定»] }]

-- 迭代 · 新增调整停止及测试皆为可能
def paragraph_4499 : Clause :=
  clause 4499 "第二十二条" "3c1021dd979ae94d" [
    express .provider .possibility .user [.«增改中止终止或调整服务»] { alternatives := [.«技术迭代», .«法规变化»] },
    express .provider .possibility .user [.«内外测试»] { required := [.«新增服务功能»] }]

-- 保障 · 现状提供与努力保护并存，达到上限可能暂停
def paragraph_4609 : Clause :=
  clause 4609 "第二十三条" "b78939254c7bbf41" [
    express .provider .disclaimer .user [.«除法定明确规定外责任», .«不中断无错可修复及满足要求保证»],
    express .provider .effort .user [.«提供技术安全保障»],
    express .provider .possibility .user [.«暂停账号»] { required := [.«期间请求达到预警上限»] }] (needs := ["风险预警标准"])

-- 投诉 · 一般期限为收到后十五工作日，进一步核查须及时先联系
def paragraph_4876 : Clause :=
  clause 4876 "第二十四条" "d659ad6f94a17c3c" [
    express .user .permission .provider [.«投诉举报»] { required := [.«发现服务或生成内容违法失德侵权»] },
    express .provider .duty .user [.«尽快核查依法合理处置及答复»] { required := [.«收到投诉举报»] },
    express .provider .duty .user [.«十五工作日内核查反馈»] { required := [.«收到投诉举报», .«一般情况»] },
    express .provider .duty .user [.«及时先行联系»] { required := [.«收到投诉举报», .«需进一步核查»] }]

-- 信息 · 章标题
def paragraph_5040 : Clause :=
  clause 5040 "第七章" "c421d37d549f0488" [] (reason := "章标题")

-- 隐私 · 未尽事项适用总则，不一致本协议优先
def paragraph_5052 : Clause :=
  clause 5052 "第二十五条" "68030ef97c7a660b" [
    express .provider .effect .user [.«按所需服务收集使用个人信息»] { required := [.«使用»] },
    express .provider .effect .user [.«适用隐私总则»] { required := [.«本协议未尽事项»] },
    express .provider .priority .user [.«翻译协议优先»] { required := [.«同一事项冲突»] } (takesPriority := ["百度隐私政策总则"])] (needs := ["百度隐私政策总则"])

-- 注册 · 部分功能先注册并保证准确
def paragraph_5194 : Clause :=
  clause 5194 "1@5194" "76171b7364a7b990" [
    express .user .duty .provider [.«先注册百度账号»] { required := [.«使用需注册功能»] },
    express .user .duty .provider [.«保证注册资料真实准确», .«保管账号密码资料»] { required := [.«注册中»] },
    express .user .ban .provider [.«注册资料含违法不良信息»],
    express .user .liability .provider [.«账号资料相关后果»] { required := [.«账号资料致损»] }] (sources := [5052])

-- 账号 · 账号密码确认身份，禁止转让或授权
def paragraph_5305 : Clause :=
  clause 5305 "2@5305" "da8febe6913ac1fe" [
    express .provider .effect .user [.«按账号密码识别身份»],
    express .user .duty .provider [.«先注册百度账号»] { required := [.«使用需注册功能»], excluded := [.«已有百度账号»] },
    express .user .ban .provider [.«转让账号», .«授权第三方使用账号»],
    express .user .duty .provider [.«妥善保管账号信息»],
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] }] (sources := [5052])

-- 资格 · 完成注册或其他允许方式使用须具备资格
def paragraph_5470 : Clause :=
  clause 5470 "3@5470" "98e863296217393b" [
    express .user .duty .provider [.«具备相应权利及行为能力»] { alternatives := [.«完成注册», .«其他允许方式实际使用»] },
    express .user .liability .provider [.«不具资格使用后果»] { required := [.«不具主体资格»] },
    express .guardian .liability .provider [.«不具资格使用后果»] { required := [.«不具主体资格»] },
    express .provider .power .user [.«注销账号», .«永久冻结账号»] { required := [.«不具主体资格»] },
    express .provider .claim .user [.«向用户及监护人索偿»] { required := [.«不具主体资格»] }] (sources := [5052])

-- 非个人信息 · 匿名化记录为例，独占使用受保护期限限制
def paragraph_5624 : Clause :=
  clause 5624 "第二十六条" "0344521fac4c79cf" [
    express .provider .effect .user [.«非个人信息归百度专有»] { required := [.«使用中形成或提供非个人信息»] },
    express .provider .permission .user [.«独占存储使用复制修订编辑», .«独占发布展示翻译分发转授权», .«制作衍生及纳入其他作品»] { required := [.«使用中形成或提供非个人信息», .«法定保护期限内»] }]

-- 修改 · 通常可查看修改，身份类可能受限
def paragraph_5823 : Clause :=
  clause 5823 "第二十七条" "0fd61f99c194d32b" [
    express .user .permission .provider [.«浏览修改提交信息»] { required := [.«一般情况»] },
    express .provider .possibility .user [.«无法修改身份等信息»] { required := [.«安全和识别考虑»] }]

-- 更新 · 有理由怀疑错误即可询问要求改正或直接处置
def paragraph_5892 : Clause :=
  clause 5892 "第二十八条" "c9f6f27c37cf7726" [
    express .user .duty .provider [.«及时更新资料联系方式»] { required := [.«使用»] },
    express .provider .power .user [.«询问或通知改正», .«删除相关资料», .«暂停中断终止部分或全部服务»] { required := [.«有合理理由认为资料不实不全或错误»] },
    express .provider .disclaimer .user [.«资料处置责任»] { required := [.«已因资料问题处置»] },
    express .user .liability .provider [.«资料处置直接间接损失及不利后果»] { required := [.«已因资料问题处置»] }]

-- 披露 · 监管要求和初判侵权面向不同对象
def paragraph_6080 : Clause :=
  clause 6080 "第二十九条" "7c8c7c178554fe91" [
    express .provider .permission .authority [.«提供用户信息及交易记录»] { required := [.«司法行政监管要求»] },
    express .provider .permission .external [.«提供必要身份信息»] { required := [.«涉嫌侵害他人权益», .«初步判断侵权存在»] }]

-- 保证 · 违规信息可依法依约删除屏蔽或终止，赔偿限致损
def paragraph_6220 : Clause :=
  clause 6220 "第三十条" "f8919e65afdaaee1" [
    express .user .duty .provider [.«遵守法律国家利益公序道德及真实性»] { required := [.«使用»] },
    express .provider .power .user [.«删除屏蔽相关信息», .«终止服务»] { required := [.«信息违反第三十条»] },
    express .user .duty .provider [.«赔偿百度全部损失»] { required := [.«信息违反第三十条», .«因此致百度损失»] }]

-- 法律 · 禁止形成或提供违宪违法内容
def paragraph_6369 : Clause :=
  clause 6369 "第三十条.a)" "d507997db2fbdc33" [
    express .user .ban .provider [.«提供形成违宪违法信息»]] (sources := [6220])

-- 公共利益 · 涵盖国家安全及秩序等
def paragraph_6386 : Clause :=
  clause 6386 "第三十条.b)" "0e0c1d6728a1bc35" [
    express .user .ban .provider [.«宣扬实施损害国家利益民族团结社会秩序»]] (sources := [6220])

-- 有害 · 限列举违法有害言行
def paragraph_6455 : Clause :=
  clause 6455 "第三十条.c)" "725650b593b56802" [
    express .user .ban .provider [.«宣扬实施仇恨谣言色情暴力等有害言行»]] (sources := [6220])

-- 不良 · 包括虚假骚扰隐私
def paragraph_6560 : Clause :=
  clause 6560 "第三十条.d)" "a3b4128f937e1bfb" [
    express .user .ban .provider [.«宣扬实施虚假侵害骚扰等不良行为»]] (sources := [6220])

-- 说明 · 非法行为说明信息
def paragraph_6618 : Clause :=
  clause 6618 "第三十条.e)" "ae942c05477ac111" [
    express .user .ban .provider [.«宣扬提供非法行为说明»]] (sources := [6220])

-- 权益 · 涉及个人信息及财产等
def paragraph_6639 : Clause :=
  clause 6639 "第三十条.f)" "f8f4eedaff896f10" [
    express .user .ban .provider [.«宣扬实施侵权»]] (sources := [6220])

-- 信息 · 收集存储具有被禁用途
def paragraph_6695 : Clause :=
  clause 6695 "第三十条.g)" "86e18f2821996d91" [
    express .user .ban .provider [.«收集存储其他用户个人信息»] { required := [.«用于禁止活动»] }] (sources := [6220])

-- 程序 · 覆盖可能损害运行或未授权取数程序
def paragraph_6735 : Clause :=
  clause 6735 "第三十条.h)" "6d30b2779e316c4d" [
    express .user .ban .provider [.«提供形成恶意软件程序信息»]] (sources := [6220])

-- 其他 · 法律行政法规兜底
def paragraph_6811 : Clause :=
  clause 6811 "第三十条.i)" "8178e03961c1bd44" [
    express .user .ban .provider [.«提供形成其他法定禁止信息»]] (sources := [6220])

-- 变更 · 章标题
def paragraph_6832 : Clause :=
  clause 6832 "第八章" "eeec5f39e4d923c1" [] (reason := "章标题")

-- 冻结 · 本产品权限暂冻与永冻分开，示例不穷尽
def paragraph_6844 : Clause :=
  clause 6844 "第三十一条" "3a34b69b0a9b3fd4" [
    express .provider .power .user [.«暂停中断终止部分或全部服务», .«暂时冻结翻译权限», .«永久冻结翻译权限»],
    express .provider .noDuty .user [.«事先通知服务暂停中断终止或冻结»],
    express .provider .disclaimer .userOrThird [.«服务暂停中断终止或冻结责任»]]

-- 资料 · 主要用户信息有瑕疵为示例
def paragraph_6971 : Clause :=
  clause 6971 "第三十一条.a)" "05a79fa413f9e580" [
    express .provider .effect .user [.«终止协议冻结权限情形»] { required := [.«主要信息不实不全或无效»] }] (sources := [6844])

-- 判断 · 以平台判断违法违约为例
def paragraph_7004 : Clause :=
  clause 7004 "第三十一条.b)" "3bf01840918068ba" [
    express .provider .effect .user [.«终止协议冻结权限情形»] { required := [.«平台判断违法或违反协议精神»] }] (sources := [6844])

-- 再注册 · 终止后涉嫌直接间接或借名再注册
def paragraph_7035 : Clause :=
  clause 7035 "第三十一条.c)" "c4f6bc5c7202948f" [
    express .provider .effect .user [.«终止协议冻结权限情形»] { required := [.«终止后涉嫌再次注册使用»] }] (sources := [6844])

-- 修改 · 须明示并通知拒绝
def paragraph_7078 : Clause :=
  clause 7078 "第三十一条.d)" "dc0d9b5097979778" [
    express .provider .effect .user [.«终止协议冻结权限情形»] { required := [.«协议或规则变更», .«明示并通知拒绝变更»] }] (sources := [6844])

-- 删除 · 权限永久冻结或注销后可处置信息
def paragraph_7123 : Clause :=
  clause 7123 "第三十二条" "4f4c6e67800698c7" [
    express .provider .power .user [.«删除或其他处理账号内容信息»] { alternatives := [.«翻译权限永久冻结», .«翻译权限注销»] },
    express .provider .disclaimer .user [.«账号信息处置责任»] { alternatives := [.«翻译权限永久冻结», .«翻译权限注销»] }]

-- 留存 · 合同终止后仍可保存并向曾违规者主张权利
def paragraph_7192 : Clause :=
  clause 7192 "第三十三条" "0b52050e8df03bda" [
    express .provider .permission .user [.«继续保存用户及全部交易信息»] { required := [.«合同关系终止»] },
    express .provider .power .user [.«继续主张权利»] { required := [.«合同关系终止», .«服务期内违法违约»] }]

-- 交易 · 暂停中断终止前的交易分两种履行状态
def paragraph_7306 : Clause :=
  clause 7306 "第三十四条" "913325164d26fa3c" [] (reason := "暂停中断终止前的交易分两种履行状态")

-- 未履行 · 既存合同尚未实际履行
def paragraph_7362 : Clause :=
  clause 7362 "第三十四条.a)" "ae8596e327bb1216" [
    express .provider .power .user [.«删除合同及物品信息»] { required := [.«服务暂停中断或终止», .«此前已与用户或服务商订约», .«合同尚未履行»] }] (sources := [7306])

-- 部分履行 · 已履行一部分可决定删除并可通知
def paragraph_7433 : Clause :=
  clause 7433 "第三十四条.b)" "c2d2eaded470e21f" [
    express .provider .power .user [.«决定删除交易信息», .«同时通知交易对方»] { required := [.«服务暂停中断或终止», .«此前已与用户或服务商订约», .«合同部分履行»] }] (sources := [7306])

-- 风险 · 处理产生争议费用自担
def paragraph_7533 : Clause :=
  clause 7533 "第三十四条.c)" "fe4767d245704e11" [
    express .user .liability .provider [.«交易处置争议损失费用»] { required := [.«已处理先前交易»] },
    express .user .duty .provider [.«保障平台免受损失费用»] { required := [.«已处理先前交易»] }] (sources := [7306])

-- 知识产权 · 章标题
def paragraph_7598 : Clause :=
  clause 7598 "第九章" "26090d495e966655" [] (reason := "章标题")

-- 产权 · 权利人含授权第三方和服务商，不推定默示许可
def paragraph_7611 : Clause :=
  clause 7611 "第三十五条" "ddf0b3ceb1164f2c" [
    express .provider .effect .user [.«内容知识产权归相应权利人», .«无默示许可»],
    express .provider .possibility .user [.«内容受各国法律及国际公约保护»]]

-- 许可 · 以下限制共同要求书面许可
def paragraph_7864 : Clause :=
  clause 7864 "第三十六条" "c2431e706b1b40e3" [] (reason := "以下限制共同要求书面许可")

-- 内容 · 未书面许可禁止部分或全部利用
def paragraph_7884 : Clause :=
  clause 7884 "第三十六条.a)" "ddfff9498251c60f" [
    express .user .ban .provider [.«修改发布转载出售复制内容», .«反向工程编译或反汇编», .«自动监视内容», .«制作衍生分销执行呈现等利用»] { excluded := [.«书面许可»] }] (sources := [7864])

-- 商标 · 未书面许可时也不得声称有权处置
def paragraph_7983 : Clause :=
  clause 7983 "第三十六条.b)" "ba3429a2c4351f3d" [
    express .user .ban .provider [.«展示使用申请注册或处置百度商标», .«声称有权处理百度商标»] { excluded := [.«书面许可»] }] (sources := [7864])

-- 附则 · 章标题
def paragraph_8183 : Clause :=
  clause 8183 "第十章" "8f009d121af6a298" [] (reason := "章标题")

-- 修订 · 公布后继续使用才推定接受
def paragraph_8190 : Clause :=
  clause 8190 "第三十七条" "478a9458aac8134b" [
    express .provider .power .user [.«修改协议»],
    express .provider .duty .user [.«在服务页面公布修订»] { required := [.«协议修订»] },
    express .user .advice .provider [.«查看最新条款»],
    express .user .effect .provider [.«视为接受变更»] { required := [.«修订公布后继续使用»] }]

-- 无效 · 无效违法或不可执行条款须近义替换
def paragraph_8307 : Clause :=
  clause 8307 "第三十八条" "cab19b9cd56b4570" [
    express .parties .duty .parties [.«用最接近原意条款替代»] { required := [.«条款无效违法或不可执行»] },
    express .parties .effect .parties [.«其余条款继续有效»] { required := [.«条款无效违法或不可执行»] }]

-- 转让 · 用户需事先书面同意，平台仅列三类受让人
def paragraph_8417 : Clause :=
  clause 8417 "第三十九条" "90edc59f730de696" [
    express .user .ban .provider [.«转让协议或权利义务»] { excluded := [.«事先书面同意»] }]

-- 关联 · 子公司或关联方无需用户同意
def paragraph_8506 : Clause :=
  clause 8506 "第三十九条(1)" "bf5ea9de976eef89" [
    express .provider .power .user [.«未经用户同意转让部分或全部权利»] { required := [.«受让人为子公司或关联方»] }] (sources := [8417])

-- 收购 · 股权业务或资产收购方
def paragraph_8522 : Clause :=
  clause 8522 "第三十九条(2)" "0becaf80c6f4a4bf" [
    express .provider .power .user [.«未经用户同意转让部分或全部权利»] { required := [.«受让人为收购方»] }] (sources := [8417])

-- 继承 · 并购交易继承人
def paragraph_8544 : Clause :=
  clause 8544 "第三十九条(3)" "633e5a63f4f8c56d" [
    express .provider .power .user [.«未经用户同意转让部分或全部权利»] { required := [.«受让人为并购继承人»] }] (sources := [8417])

-- 效力 · 违约转让无效
def paragraph_8560 : Clause :=
  clause 8560 "第三十九条@8560" "44a443e45cc4477f" [
    express .parties .effect .parties [.«转让无效»] { required := [.«违反协议转让»] }] (sources := [8417])

-- 标题 · 标题无解释限制作用
def paragraph_8579 : Clause :=
  clause 8579 "第四十条" "06fd78451cc6b143" [
    express .provider .effect .user [.«标题不限制含义»],
    express .user .advice .provider [.«阅读具体条款»]]

-- 保留 · 未行使不放弃权利救济
def paragraph_8656 : Clause :=
  clause 8656 "第四十一条" "d026e303e0a92140" [
    express .provider .effect .user [.«未行权不视为放弃»] { required := [.«未行使权利»] }]

-- 通知 · 发送途径择一即可
def paragraph_8732 : Clause :=
  clause 8732 "第四十二条" "c82540e6efb9ed95" [
    express .provider .permission .user [.«任选列明通知途径»]]

-- 公告 · 平台或百度官网
def paragraph_8779 : Clause :=
  clause 8779 "第四十二条(1)" "c43df62e7059d111" [
    express .provider .permission .user [.«平台或官网公告»]] (sources := [8732])

-- 电话 · 预留手机短信或电话
def paragraph_8803 : Clause :=
  clause 8803 "第四十二条(2)" "b03bf512a4d50107" [
    express .provider .permission .user [.«短信或电话通知»] { required := [.«已提供手机号»] }] (sources := [8732])

-- 书面 · 以提供地址为前提
def paragraph_8829 : Clause :=
  clause 8829 "第四十二条(3)" "ab99094a178836a4" [
    express .provider .permission .user [.«寄送书面通知»] { required := [.«已提供通讯地址»] }] (sources := [8732])

-- 送达 · 发送或发布当日拟制送达，另有查收义务
def paragraph_8853 : Clause :=
  clause 8853 "第四十二条@8853" "daa23d74f023f94b" [
    express .provider .effect .user [.«发送或发布日视为送达»] { alternatives := [.«通知已发送», .«通知已发布»] },
    express .user .duty .provider [.«查收通知»] { alternatives := [.«通知已发送», .«通知已发布»] }] (sources := [8732])

-- 解释 · 限法规允许范围内网讯及关联公司
def paragraph_8895 : Clause :=
  clause 8895 "第四十三条" "35dc671960295d6f" [
    express .provider .power .user [.«解释翻译协议»] { required := [.«法律允许范围»] }]

-- 控制 · 投票权与委派权均要求严格过半，实际控制独立
def paragraph_8943 : Clause :=
  clause 8943 "第四十四条" "0fce52c7626de4a9" [
    express .provider .effect .user [.«构成控制»] { alternatives := [.«持有超过半数投票权», .«有权委派过半管理成员», .«实际决定或控制运营»] },
    express .provider .effect .user [.«构成关联方»] { alternatives := [.«控制该实体», .«受该实体控制», .«同受第三方控制»] }]

-- 致谢 · 礼貌结语不新增义务
def paragraph_9089 : Clause :=
  clause 9089 "第四十四条@9089" "1287a361ea6d5e2f" [] (reason := "礼貌结语不新增义务")

def agreement : Agreement where
  version := "baidu-translate-serviceagreement-cn-b2798c5d40f92933"
  operator := "百度公司（第43条另列北京百度网讯科技有限公司及其关联公司为解释主体）"
  clauses := [
    paragraph_29, paragraph_230, paragraph_237, paragraph_266,
    paragraph_294, paragraph_303, paragraph_467, paragraph_656,
    paragraph_873, paragraph_964, paragraph_1044, paragraph_1157,
    paragraph_1282, paragraph_1361, paragraph_1430, paragraph_1550,
    paragraph_1559, paragraph_1640, paragraph_1738, paragraph_1747,
    paragraph_1903, paragraph_1945, paragraph_1993, paragraph_2028,
    paragraph_2105, paragraph_2133, paragraph_2153, paragraph_2182,
    paragraph_2223, paragraph_2241, paragraph_2332, paragraph_2366,
    paragraph_2411, paragraph_2434, paragraph_2446, paragraph_2552,
    paragraph_2563, paragraph_2586, paragraph_2781, paragraph_2874,
    paragraph_2966, paragraph_3010, paragraph_3051, paragraph_3073,
    paragraph_3146, paragraph_3202, paragraph_3307, paragraph_3460,
    paragraph_3533, paragraph_3637, paragraph_3699, paragraph_3713,
    paragraph_3739, paragraph_3782, paragraph_3794, paragraph_3824,
    paragraph_3843, paragraph_4071, paragraph_4076, paragraph_4084,
    paragraph_4088, paragraph_4095, paragraph_4107, paragraph_4112,
    paragraph_4141, paragraph_4198, paragraph_4209, paragraph_4217,
    paragraph_4244, paragraph_4301, paragraph_4499, paragraph_4609,
    paragraph_4876, paragraph_5040, paragraph_5052, paragraph_5194,
    paragraph_5305, paragraph_5470, paragraph_5624, paragraph_5823,
    paragraph_5892, paragraph_6080, paragraph_6220, paragraph_6369,
    paragraph_6386, paragraph_6455, paragraph_6560, paragraph_6618,
    paragraph_6639, paragraph_6695, paragraph_6735, paragraph_6811,
    paragraph_6832, paragraph_6844, paragraph_6971, paragraph_7004,
    paragraph_7035, paragraph_7078, paragraph_7123, paragraph_7192,
    paragraph_7306, paragraph_7362, paragraph_7433, paragraph_7533,
    paragraph_7598, paragraph_7611, paragraph_7864, paragraph_7884,
    paragraph_7983, paragraph_8183, paragraph_8190, paragraph_8307,
    paragraph_8417, paragraph_8506, paragraph_8522, paragraph_8544,
    paragraph_8560, paragraph_8579, paragraph_8656, paragraph_8732,
    paragraph_8779, paragraph_8803, paragraph_8829, paragraph_8853,
    paragraph_8895, paragraph_8943, paragraph_9089]

end Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d
