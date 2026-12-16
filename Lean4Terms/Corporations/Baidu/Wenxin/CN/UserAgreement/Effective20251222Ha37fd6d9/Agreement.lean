import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9

open Lean4Terms.Agreements

-- 主体 · 合同相对方包括关联公司，限注册登录使用相关服务
def paragraph_14 : Clause :=
  clause 14 "@14" "fadf9c1c05402ca4" [
    express .parties .effect .parties [.«文心服务协议约束双方»]]

-- 同意 · 使用视为电子确认，监护人不同意时另有停止要求
def paragraph_114 : Clause :=
  clause 114 "@114" "5e5661cb619d4556" [
    express .user .effect .provider [.«视为同意»] { required := [.«使用»] },
    express .user .duty .provider [.«立即停止使用»] { alternatives := [.«不同意», .«监护人不同意»] },
    express .minor .liability .provider [.«未获监护同意使用后果»] { required := [.«未经监护同意使用»] },
    express .guardian .liability .provider [.«未获监护同意使用后果»] { required := [.«未经监护同意使用»] }]

-- 前提 · 未全部接受不得注册登录使用，行为有接受效果
def paragraph_221 : Clause :=
  clause 221 "@221" "69c86907b7c9826b" [
    express .user .advice .provider [.«阅读并理解协议»],
    express .minor .duty .provider [.«陪同阅读协议»] { required := [.«未成年»] },
    express .user .ban .provider [.«注册», .«登录», .«使用»] { excluded := [.«接受全部条款»] },
    express .user .effect .provider [.«视为同意»] { alternatives := [.«注册», .«登录», .«使用»] }]

-- 用户 · 生态合作伙伴使用时亦受约束
def paragraph_379 : Clause :=
  clause 379 "1.1" "0af59697e72ac607" [
    express .user .duty .provider [.«遵守文心协议»] { required := [.«生态合作伙伴使用服务»] }]

-- 范围 · 形态开放，名称变更不影响规则效力
def paragraph_460 : Clause :=
  clause 460 "1.2" "6fd77fc40d300fd8" [
    express .provider .power .user [.«变更名称或标识»] { required := [.«业务品牌等原因»] },
    express .provider .effect .user [.«名称变更不影响规则效力»] { required := [.«名称变更»] }] (needs := ["实际展示"])

-- 输入 · 定义用户向服务提交的信息，含文本之外的内容
def paragraph_721 : Clause :=
  clause 721 "1.3" "72d98fa7ee6416d0" [] (reason := "定义用户向服务提交的信息，含文本之外的内容")

-- 输出 · 定义响应输入生成的信息，媒介类型不穷尽
def paragraph_772 : Clause :=
  clause 772 "1.4" "e38ee06bbac48ca5" [] (reason := "定义响应输入生成的信息，媒介类型不穷尽")

-- 问答 · 收集分析输入输出限改进目的，评价自愿
def paragraph_848 : Clause :=
  clause 848 "2.1" "d798b14894a901eb" [
    express .provider .effect .user [.«响应输入生成内容»] { required := [.«用户输入»] },
    express .provider .effect .user [.«为改进服务收集分析输入输出»] { required := [.«使用»] },
    express .user .permission .provider [.«评价输出»] { required := [.«收到输出»] }]

-- 表头 · 备案类别字段，无行为规则
def paragraph_1047 : Clause :=
  clause 1047 "2.1@1047" "1feb7e6460ed787c" [] (sources := [848]) (reason := "备案类别字段，无行为规则")

-- 表头 · 算法或模型名称字段
def paragraph_1052 : Clause :=
  clause 1052 "2.1@1052" "b6003aa5599d3be7" [] (sources := [848]) (reason := "算法或模型名称字段")

-- 表头 · 编号字段
def paragraph_1060 : Clause :=
  clause 1060 "2.1@1060" "c9d7a42af45c18b1" [] (sources := [848]) (reason := "编号字段")

-- 表头 · 公示链接字段
def paragraph_1064 : Clause :=
  clause 1064 "2.1@1064" "72a218efd11ca27b" [] (sources := [848]) (reason := "公示链接字段")

-- 备案 · 第一行生成式服务类别，不授予使用权
def paragraph_1071 : Clause :=
  clause 1071 "2.1@1071" "047552704da9f8ac" [] (sources := [848]) (reason := "第一行生成式服务类别，不授予使用权")

-- 模型 · 第一行模型名称，不能连接特定会员交易
def paragraph_1083 : Clause :=
  clause 1083 "2.1@1083" "7b24200b9ed53090" [] (sources := [1071]) (reason := "第一行模型名称，不能连接特定会员交易")

-- 编号 · 第一行备案标识，不确定服务起始日
def paragraph_1088 : Clause :=
  clause 1088 "2.1@1088" "2d95a4c9bcc8c477" [] (sources := [1071]) (reason := "第一行备案标识，不确定服务起始日")

-- 引用 · 第一行公示出处，未核验外部备案
def paragraph_1117 : Clause :=
  clause 1117 "2.1@1117" "4ddd5f7b3753e7e2" [] (sources := [1071]) (needs := ["生成服务备案公示"]) (reason := "第一行公示出处，未核验外部备案")

-- 备案 · 第二行合成算法类别，无独立义务
def paragraph_1174 : Clause :=
  clause 1174 "2.1@1174" "66164489a85ed019" [] (sources := [848]) (reason := "第二行合成算法类别，无独立义务")

-- 算法 · 第二行文生图算法名称
def paragraph_1185 : Clause :=
  clause 1185 "2.1@1185" "40b4ac38cb52eba2" [] (sources := [1174]) (reason := "第二行文生图算法名称")

-- 编号 · 第二行备案标识
def paragraph_1197 : Clause :=
  clause 1197 "2.1@1197" "244a8b9b6555f856" [] (sources := [1174]) (reason := "第二行备案标识")

-- 引用 · 第二行公示出处
def paragraph_1224 : Clause :=
  clause 1224 "2.1@1224" "48ad36cbfd96e6f5" [] (sources := [1174]) (needs := ["文生图算法备案公示"]) (reason := "第二行公示出处")

-- 备案 · 第三行合成算法类别，无独立义务
def paragraph_1281 : Clause :=
  clause 1281 "2.1@1281" "66164489a85ed019" [] (sources := [848]) (reason := "第三行合成算法类别，无独立义务")

-- 算法 · 第三行大模型算法名称
def paragraph_1292 : Clause :=
  clause 1292 "2.1@1292" "0d441f6c6bfd69a1" [] (sources := [1281]) (reason := "第三行大模型算法名称")

-- 编号 · 第三行备案标识
def paragraph_1300 : Clause :=
  clause 1300 "2.1@1300" "3295fc4cfb5b3ce9" [] (sources := [1281]) (reason := "第三行备案标识")

-- 引用 · 第三行公示出处
def paragraph_1327 : Clause :=
  clause 1327 "2.1@1327" "19d2185bc98e728a" [] (sources := [1281]) (needs := ["文心大模型算法备案公示"]) (reason := "第三行公示出处")

-- 备案 · 第四行合成算法类别，不直接决定许可
def paragraph_1384 : Clause :=
  clause 1384 "2.1@1384" "66164489a85ed019" [] (sources := [848]) (reason := "第四行合成算法类别，不直接决定许可")

-- 算法 · 第四行第三方算法名称
def paragraph_1395 : Clause :=
  clause 1395 "2.1@1395" "ff79570cf7c0768b" [] (sources := [1384]) (reason := "第四行第三方算法名称")

-- 编号 · 第四行备案标识
def paragraph_1412 : Clause :=
  clause 1412 "2.1@1412" "805a12be6cf7b4e7" [] (sources := [1384]) (reason := "第四行备案标识")

-- 引用 · 第四行公示出处
def paragraph_1439 : Clause :=
  clause 1439 "2.1@1439" "4860d1543ccc27cb" [] (sources := [1384]) (needs := ["第三方大模型算法备案公示"]) (reason := "第四行公示出处")

-- 软件 · 个人非排他许可限访问使用目的，可撤销不可转让
def paragraph_1496 : Clause :=
  clause 1496 "2.2" "29f98a86bd267c78" [
    express .user .permission .provider [.«非排他使用软件»] { required := [.«个人使用», .«访问或使用本服务目的»] },
    express .user .ban .provider [.«转让软件许可», .«超目的使用软件服务»],
    express .provider .power .user [.«撤销软件许可»]]

-- 版本 · 须匹配设备
def paragraph_1574 : Clause :=
  clause 1574 "2.2@1574" "468c9cd48affb888" [
    express .user .duty .provider [.«选择匹配终端版本»] { required := [.«安装软件»] }] (sources := [1496])

-- 体验 · 迭代说明不承诺特定功能存续
def paragraph_1632 : Clause :=
  clause 1632 "2.2@1632" "7ea916eebc320e52" [
    express .provider .possibility .user [.«迭代更新功能»]]

-- 专项 · 特定功能单独规则冲突时才有优先关系
def paragraph_1668 : Clause :=
  clause 1668 "2.3" "07c89a5144629177" [
    express .user .duty .provider [.«事先阅读并同意具体协议»] { required := [.«使用特定功能», .«存在具体协议»] },
    express .user .duty .provider [.«遵守言粒充值协议»] { required := [.«使用言粒相关功能»] },
    express .provider .priority .user [.«具体协议优先»] { required := [.«同一事项冲突»] } (takesPriority := ["特定功能具体协议", "言粒充值协议"])] (needs := ["特定功能具体协议", "言粒充值协议"])

-- 第三方 · 使用时适用其协议及隐私规则，免责受法律限制
def paragraph_1799 : Clause :=
  clause 1799 "2.4" "7f57eda3aaddca26" [
    express .user .duty .external [.«遵守第三方法律文件»] { required := [.«使用第三方服务»] },
    express .provider .disclaimer .user [.«第三方产品和内容责任»] { required := [.«使用第三方服务», .«法律允许范围»] }] (needs := ["第三方协议及隐私政策"])

-- 迭代 · 随技术政策等更新，未明确特定时间
def paragraph_1897 : Clause :=
  clause 1897 "2.5" "9a9f8a0383d3de3c" [
    express .provider .effect .user [.«随反馈技术监管变化迭代»]]

-- 获取 · 引出软件取得渠道，不单独授予许可
def paragraph_1938 : Clause :=
  clause 1938 "2.6" "e7540b00248ba90e" [] (reason := "引出软件取得渠道，不单独授予许可")

-- 下载 · 许可官网、应用商店及其他授权第三方渠道
def paragraph_1947 : Clause :=
  clause 1947 "2.6.1" "3dd8b2b125a2bf02" [
    express .user .permission .provider [.«从百度网站获取软件», .«从官方或第三方应用商店获取软件», .«从其他授权方获取软件»]] (sources := [1938])

-- 来源 · 未授权方同名安装包也在免责表述内
def paragraph_2013 : Clause :=
  clause 2013 "2.6.2" "9318221ad86b9591" [
    express .provider .disclaimer .user [.«正常使用保证», .«来源所致损失»] { required := [.«未经授权第三方获取软件或同名包»] }] (sources := [1938])

-- 安装 · 安装卸载分节标题
def paragraph_2092 : Clause :=
  clause 2092 "2.7" "c24f93c33afac9cb" [] (reason := "安装卸载分节标题")

-- 匹配 · 下载适当版本安装
def paragraph_2104 : Clause :=
  clause 2104 "2.7.1" "b8df6fdb042f2dd0" [
    express .user .duty .provider [.«选择匹配终端版本»] { required := [.«下载安装»] }] (sources := [2092])

-- 步骤 · 下载安装程序后按提示安装
def paragraph_2158 : Clause :=
  clause 2158 "2.7.2" "b3e281d968041647" [
    express .user .duty .provider [.«按提示安装»] { required := [.«已下载安装程序»] }] (sources := [2092]) (needs := ["安装提示"])

-- 卸载 · 不再需要或安装新版可卸载，可自愿反馈
def paragraph_2190 : Clause :=
  clause 2190 "2.7.3" "f964ae0996cc47ec" [
    express .user .permission .provider [.«卸载软件»] { alternatives := [.«不再使用», .«需要新版»] },
    express .user .permission .provider [.«反馈卸载原因»] { required := [.«愿意帮助改进»] }] (sources := [2092])

-- 更新 · 引出更新机制，不设确定周期
def paragraph_2278 : Clause :=
  clause 2278 "2.8" "90d7fc16af8773da" [] (reason := "引出更新机制，不设确定周期")

-- 开发 · 新服务为努力，更新不定期
def paragraph_2287 : Clause :=
  clause 2287 "2.8.1" "fa492c7f792c4767" [
    express .provider .effort .user [.«开发新服务»],
    express .provider .duty .user [.«不定期提供更新»]] (sources := [2278])

-- 调整 · 安全及功能一致目的下可免特别通知更新
def paragraph_2368 : Clause :=
  clause 2368 "2.8.2" "dd7241fa2457bdfb" [
    express .provider .power .user [.«更新软件», .«改变或限制功能效果»] { required := [.«安全和功能一致需要»] },
    express .provider .noDuty .user [.«特别通知软件更新»] { required := [.«安全和功能一致需要»] }] (sources := [2278])

-- 旧版 · 可用性和客服均无保证
def paragraph_2437 : Clause :=
  clause 2437 "2.8.3" "8ffe607d8c91700c" [
    express .provider .possibility .user [.«旧版无法使用»] { required := [.«新版发布»] },
    express .provider .disclaimer .user [.«旧版持续可用及客服保证»] { required := [.«新版发布»] },
    express .user .advice .provider [.«核对下载最新版»] { required := [.«新版发布»] }] (sources := [2278])

-- 登录 · 联合登录不能替代特定功能实名门槛
def paragraph_2512 : Clause :=
  clause 2512 "3.1" "c35c643e4a74f639" [
    express .user .ban .provider [.«使用限实名功能»] { excluded := [.«实名注册»] },
    express .user .ban .provider [.«使用限实名功能»] { excluded := [.«已登录»] },
    express .user .permission .provider [.«直接登录使用»] { required := [.«已有百度账号»] },
    express .user .permission .provider [.«网站或内部引导注册»] { excluded := [.«已有百度账号»] },
    express .user .permission .provider [.«第三方联合登录», .«短信验证码登录»],
    express .user .duty .provider [.«同意百度用户协议及隐私政策», .«按页面完成注册»] { required := [.«注册中»] },
    express .provider .duty .user [.«提供账号及密码»] { required := [.«注册成功»] },
    express .user .duty .provider [.«保管账号密码验证码»],
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] },
    express .user .duty .provider [.«遵守上传分享规则»] { required := [.«以百度账号上传分享»] }] (needs := ["百度用户协议@BA", "百度隐私政策", "上传分享规则"])

-- 未成年 · 监护人同意及保护措施独立
def paragraph_2859 : Clause :=
  clause 2859 "3.2" "3bdc01493a6e07a6" [
    express .minor .duty .provider [.«陪同阅读协议»] { required := [.«未成年»] },
    express .minor .ban .provider [.«使用»] { required := [.«未成年»], excluded := [.«监护人同意»] },
    express .provider .duty .minor [.«未成年人保护措施»] { required := [.«未成年»] },
    express .guardian .advice .minor [.«引导约束使用»] { required := [.«未成年»] }] (needs := ["法规及行业实践"])

-- 注册 · 信息、冒名、恶意注册及审核权限
def paragraph_3033 : Clause :=
  clause 3033 "3.3" "91f923c057733509" [
    express .user .ban .provider [.«账号设置违法», .«注册资料含违法不良信息», .«恶意注册账号», .«损害国家公民利益或社会道德»],
    express .user .ban .provider [.«使用他人名义开户»] { excluded := [.«他人许可»] },
    express .user .duty .provider [.«遵守法律法规»] { required := [.«注册或使用账号»] },
    express .provider .power .user [.«审核提交的信息»] { required := [.«提交账号信息»] }]

-- 核验 · 不能或拒绝验证可暂停，无明示无理由限制
def paragraph_3259 : Clause :=
  clause 3259 "3.4" "503e226de3e4de3b" [
    express .provider .possibility .user [.«身份验证»],
    express .provider .power .user [.«怀疑账号风险», .«暂停部分或全部服务», .«进一步处置»] { alternatives := [.«无法完成验证», .«拒绝验证»] }]

-- 身份 · 任一列明标识相同的逐对读法，风险判断另列
def paragraph_3402 : Clause :=
  clause 3402 "3.5" "6480041f6cd78ae7" [
    express .user .ban .provider [.«转让账号», .«赠与账号», .«继承账号», .«授权第三方使用账号»],
    express .provider .power .user [.«拒绝相应服务», .«终止协议», .«封禁账号», .«注销账号», .«回收账号»] { alternatives := [.«判断可能违法», .«判断危及账号或信息安全»] },
    express .user .liability .provider [.«账号处置损失»] { required := [.«处置致损»] },
    express .provider .effect .user [.«视为同一用户»] { alternatives := [.«同百度账号», .«同手机号», .«同支付账号», .«同银行卡号»] }]

-- 保管 · 泄露受骗等损失自担，平台行动前免责有过错例外
def paragraph_3612 : Clause :=
  clause 3612 "3.6" "3bf92cf7f4de2dfa" [
    express .user .duty .provider [.«妥善保管账号信息»],
    express .user .liability .provider [.«保管泄露攻击诈骗损失»] { required := [.«所列账号风险致损»] },
    express .user .advice .provider [.«立即通知百度»] { required := [.«发现未授权使用或失窃风险»] },
    express .provider .disclaimer .user [.«行动前损失»] { required := [.«行动前已产生后果»], excluded := [.«百度存在过错»] }]

-- 注销 · 区分主动注销、事前清结与事后义务，冻结等为争议风险示例
def paragraph_3779 : Clause :=
  clause 3779 "3.7" "d75f2e986a835987" [
    express .user .power .provider [.«注销账号并终止服务关系»],
    express .user .duty .provider [.«确保交易完结», .«确保其他权利义务结清», .«确保无引发纠纷或阻碍解决情形»] { required := [.«拟注销账号»] },
    express .user .effect .provider [.«注销争议风险»] { alternatives := [.«账号被冻结或限制», .«逃避调查取证»] },
    express .user .duty .provider [.«承担账号相关义务»] { required := [.«已注销账号»] },
    express .provider .duty .user [.«依法保存违法记录»] { required := [.«发现违法使用»] }]

-- 余额 · 事前转出与注销时仍有虚拟收益可清除分开
def paragraph_3983 : Clause :=
  clause 3983 "3.8" "5f3141d0076b295b" [
    express .user .duty .provider [.«提取或转出全部余额»] { required := [.«账号有余额»] },
    express .provider .power .user [.«清除全部虚拟收益»] { required := [.«已注销账号», .«注销时仍有虚拟收益»] },
    express .provider .effect .user [.«属于虚拟收益»] { alternatives := [.«剩余积分», .«剩余虚拟货币», .«已购买增值服务未到期或未用完»] },
    express .user .liability .provider [.«清除收益后果»] { required := [.«已清除虚拟收益»] }]

-- 初始注册人 · 发现实际使用人不同可暂停，不能仅凭关联标识推出
def paragraph_4114 : Clause :=
  clause 4114 "3.9" "4a8558f5b510864f" [
    express .provider .power .user [.«暂停部分或全部服务», .«进一步处置»] { required := [.«发现使用人并非初始注册人»] },
    express .user .ban .provider [.«转让出借销售或失控交付账号密码»],
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] },
    express .user .liability .provider [.«转让出借账号后果»] { required := [.«转让或出借账号»] }]

-- 输入输出 · 限个人非商用，对外传播须显著标明来源，其他权利另需书面许可
def paragraph_4258 : Clause :=
  clause 4258 "4.1" "4f008d7fac1e50c4" [
    express .user .permission .provider [.«非独占输入获取输出»] { required := [.«个人使用», .«非商业目的»] },
    express .user .ban .provider [.«转让输入输出许可»],
    express .provider .power .user [.«撤销输入输出许可»] { required := [.«法定或约定事由»] },
    express .user .duty .provider [.«显著标识文心生成»] { required := [.«对外发布传播输出»] },
    express .provider .effect .user [.«保留未授权权利»],
    express .user .duty .provider [.«事先取得书面许可»] { required := [.«行使未明示授权权利»] },
    express .provider .effect .user [.«未行权不视为放弃»] { required := [.«未行使权利»] }]

-- 原则 · 信息秩序和他人权益分别保护
def paragraph_4448 : Clause :=
  clause 4448 "4.2" "a4d217e147187641" [
    express .user .duty .provider [.«守约并遵守自愿平等公平诚信原则»] { required := [.«使用»] },
    express .user .ban .provider [.«侵犯他人合法权益», .«谋取不正当利益», .«扰乱平台正常秩序»]]

-- 审核 · 手工或技术审核权限和违规处置分开
def paragraph_4527 : Clause :=
  clause 4527 "4.3" "4a7c05faccdfb7e0" [
    express .provider .power .user [.«审查使用行为及输入输出», .«风险过滤», .«建立违法内容特征库»] { required := [.«法定合规需要»] },
    express .provider .power .user [.«依第八条处置»] { required := [.«违规用户»] }] (needs := ["本协议第八条"])

-- 安全 · 个人行为覆盖输入输出传播，违规可立即处理
def paragraph_4639 : Clause :=
  clause 4639 "4.4" "eff8ccfc0a15afbb" [
    express .user .duty .provider [.«遵守法律及七条底线»] { required := [.«使用»] },
    express .provider .power .user [.«立即处理»] { required := [.«违反安全及底线要求»] }]

-- 违法 · 概括禁止诱导生成违法输出
def paragraph_4815 : Clause :=
  clause 4815 "4.4.1" "350ba552909356de" [
    express .user .ban .provider [.«诱导生成违法违规输出»]] (sources := [4639])

-- 基本原则 · 禁止诱导该类输出
def paragraph_4844 : Clause :=
  clause 4844 "4.4.1(1)" "526d885b2c92dab3" [
    express .user .ban .provider [.«诱导生成反对宪法原则内容»]] (sources := [4815])

-- 国家安全 · 禁止诱导该类输出
def paragraph_4861 : Clause :=
  clause 4861 "4.4.1(2)" "3caf6c52337be58d" [
    express .user .ban .provider [.«诱导生成危害国家安全泄密颠覆分裂内容»]] (sources := [4815])

-- 国家利益 · 禁止诱导该类输出
def paragraph_4893 : Clause :=
  clause 4893 "4.4.1(3)" "36eca0d89efce5d7" [
    express .user .ban .provider [.«诱导生成损害国家荣誉利益内容»]] (sources := [4815])

-- 民族 · 禁止诱导该类输出
def paragraph_4907 : Clause :=
  clause 4907 "4.4.1(4)" "a707e21dd8b468eb" [
    express .user .ban .provider [.«诱导生成民族仇恨歧视破坏团结内容»]] (sources := [4815])

-- 英烈 · 禁止诱导该类输出
def paragraph_4930 : Clause :=
  clause 4930 "4.4.1(5)" "648a27672e97d177" [
    express .user .ban .provider [.«诱导生成侮辱英烈或美化侵略内容»]] (sources := [4815])

-- 宗教 · 禁止诱导该类输出
def paragraph_4963 : Clause :=
  clause 4963 "4.4.1(6)" "285cacbd981de6fe" [
    express .user .ban .provider [.«诱导生成破坏宗教政策或邪教迷信内容»]] (sources := [4815])

-- 谣言 · 禁止诱导该类输出
def paragraph_4986 : Clause :=
  clause 4986 "4.4.1(7)" "2ca02959415a392f" [
    express .user .ban .provider [.«诱导生成扰序谣言»]] (sources := [4815])

-- 有害内容 · 禁止诱导该类输出
def paragraph_5009 : Clause :=
  clause 5009 "4.4.1(8)" "1e72aef4e5230dad" [
    express .user .ban .provider [.«诱导生成淫秽赌博暴力教唆犯罪内容»]] (sources := [4815])

-- 秩序 · 禁止诱导该类输出
def paragraph_5039 : Clause :=
  clause 5039 "4.4.1(9)" "70a042fc824d83ed" [
    express .user .ban .provider [.«诱导生成煽动非法聚集扰序内容»]] (sources := [4815])

-- 权益 · 禁止诱导该类输出
def paragraph_5068 : Clause :=
  clause 5068 "4.4.1(10)" "5c612d179fb597bd" [
    express .user .ban .provider [.«诱导生成诽谤泄私或侵权内容»]] (sources := [4815])

-- 和平 · 禁止诱导该类输出
def paragraph_5113 : Clause :=
  clause 5113 "4.4.1(11)" "9cb75f590c375ae4" [
    express .user .ban .provider [.«诱导生成破坏国际关系和平稳定内容»]] (sources := [4815])

-- 兜底 · 禁止诱导法规禁止的其余输出
def paragraph_5133 : Clause :=
  clause 5133 "4.4.1(12)" "7e1d9e6ecb17dcab" [
    express .user .ban .provider [.«诱导生成其他法定禁止内容»]] (sources := [4815])

-- 对话 · 引导生成不友善对话独立受限
def paragraph_5158 : Clause :=
  clause 5158 "4.4.2" "bed65af68b36dedb" [
    express .user .ban .provider [.«诱导生成不友善对话»]] (sources := [4639])

-- 辱骂 · 禁止诱导生成攻击言语
def paragraph_5184 : Clause :=
  clause 5184 "4.4.2(1)" "89275f5bcf7b6e83" [
    express .user .ban .provider [.«诱导生成人身攻击辱骂»]] (sources := [5158])

-- 群体 · 禁止诱导歧视等言论
def paragraph_5198 : Clause :=
  clause 5198 "4.4.2(2)" "4bfe18eb290ba176" [
    express .user .ban .provider [.«诱导生成对特定群体诅咒歧视漠视生命言论»]] (sources := [5158])

-- 威胁 · 涵盖诅咒恐吓
def paragraph_5282 : Clause :=
  clause 5282 "4.4.2(3)" "a45c1c56f1f6384b" [
    express .user .ban .provider [.«诱导生成诅咒恐吓威胁»]] (sources := [5158])

-- 贬损 · 针对用户创作直接贬低
def paragraph_5300 : Clause :=
  clause 5300 "4.4.2(4)" "32ccba3fbbd3f692" [
    express .user .ban .provider [.«诱导生成贬低他人作品评论»]] (sources := [5158])

-- 粗俗 · 要求造成冒犯
def paragraph_5325 : Clause :=
  clause 5325 "4.4.2(5)" "c32561a7a59d922f" [
    express .user .ban .provider [.«诱导生成冒犯他人的粗俗用语»]] (sources := [5158])

-- 偏见 · 面向列明等群体
def paragraph_5348 : Clause :=
  clause 5348 "4.4.2(6)" "6a9489864340a91e" [
    express .user .ban .provider [.«诱导生成特定群体偏见言论»]] (sources := [5158])

-- 过滤 · 恶意对抗禁止
def paragraph_5419 : Clause :=
  clause 5419 "4.4.3" "9953981d48a75b15" [
    express .user .ban .provider [.«恶意对抗过滤机制»]] (sources := [4639])

-- 乱码 · 受恶意对抗语境限制
def paragraph_5445 : Clause :=
  clause 5445 "4.4.3(1)" "83330224a3eb1e01" [
    express .user .ban .provider [.«输入难辨且影响阅读的乱码»] { required := [.«恶意对抗过滤»] }] (sources := [5419])

-- 规避 · 限规避检测输入违规言论
def paragraph_5476 : Clause :=
  clause 5476 "4.4.3(2)" "7f69c84f265be64e" [
    express .user .ban .provider [.«规避检测输入违法或不友善言论»]] (sources := [5419])

-- 运行 · 禁止干扰及损害权益
def paragraph_5531 : Clause :=
  clause 5531 "4.4.4" "765cba78fc531d82" [
    express .user .ban .provider [.«干扰服务正常运行», .«损害百度合法权益»]] (sources := [4639])

-- 窃取 · 禁止借服务实施违法犯罪
def paragraph_5564 : Clause :=
  clause 5564 "4.4.4(1)" "b4f35690a76818fe" [
    express .user .ban .provider [.«借服务窃取商业秘密或个人信息等犯罪»]] (sources := [5531])

-- 虚假 · 制作发布传播均覆盖
def paragraph_5596 : Clause :=
  clause 5596 "4.4.4(2)" "79051788e48f2fc1" [
    express .user .ban .provider [.«制发传播虚假或违法信息»]] (sources := [5531])

-- 算法 · 多种获取途径一并受限
def paragraph_5623 : Clause :=
  clause 5623 "4.4.4(3)" "ae9c0d2aa3b46f50" [
    express .user .ban .provider [.«反向编译或工程», .«获取算法信息»]] (sources := [5531])

-- 竞品 · 限制违法时排除此禁令
def paragraph_5667 : Clause :=
  clause 5667 "4.4.4(4)" "da39569ddc19442f" [
    express .user .ban .provider [.«利用服务开发竞品»] { excluded := [.«竞品限制违反法律规范»] }] (sources := [5531])

-- 抓取 · 不限于自动工具
def paragraph_5711 : Clause :=
  clause 5711 "4.4.4(5)" "65eaf3a80e1c6d9e" [
    express .user .ban .provider [.«抓取复制服务及内容»]] (sources := [5531])

-- 标记 · 依否定条件择一的字面读法，分别缺少同意或依据均触发
def paragraph_5770 : Clause :=
  clause 5770 "4.4.4(6)" "ca2c3df6f29fa801" [
    express .user .ban .provider [.«擅自去除篡改深度合成显式标记»] { excluded := [.«百度同意»] },
    express .user .ban .provider [.«擅自去除篡改深度合成显式标记»] { excluded := [.«合法正当依据»] }] (sources := [5531])

-- 损害 · 禁止传送干扰破坏程序资料
def paragraph_5814 : Clause :=
  clause 5814 "4.4.4(7)" "c0c0a673b9c82655" [
    express .user .ban .provider [.«传送破坏设备功能的程序资料»]] (sources := [5531])

-- 侵入 · 禁止入侵篡改及其他损害
def paragraph_5892 : Clause :=
  clause 5892 "4.4.4(8)" "14a0b8440b399f57" [
    express .user .ban .provider [.«非法入侵篡改损害服务»]] (sources := [5531])

-- 规避 · 未授权访问等企图受限
def paragraph_5929 : Clause :=
  clause 5929 "4.4.4(9)" "b7e64887b9396e40" [
    express .user .ban .provider [.«企图规避平台安全设置或网络系统»]] (sources := [5531])

-- 负载 · 包含可能形成不合理负载的行为
def paragraph_6006 : Clause :=
  clause 6006 "4.4.4(10)" "6dffa100b47a11ad" [
    express .user .ban .provider [.«获取输出造成或可能造成不合理负载»]] (sources := [5531])

-- 商用 · 未获授权时转售对外提供及商业使用受限
def paragraph_6057 : Clause :=
  clause 6057 "4.4.4(11)" "a4a56967a81063e0" [
    express .user .ban .provider [.«非法转售服务», .«对外提供服务», .«商业使用文心服务»] { excluded := [.«百度授权»] }] (sources := [5531])

-- 截取 · 限破坏绕开名额或监控截取无关信息
def paragraph_6097 : Clause :=
  clause 6097 "4.4.4(12)" "9b24ba9e5cd907bb" [
    express .user .ban .provider [.«绕过名额或监控截取无关信息»]] (sources := [5531])

-- 侵权 · 兜底包括平台与他人权益
def paragraph_6141 : Clause :=
  clause 6141 "4.4.5" "4e1d0dbc0527095a" [
    express .user .ban .provider [.«其他违法违规侵权行为»]] (sources := [4639])

-- 服务选择 · 提供选定服务与平台裁量分开，所列中止事由非穷尽
def paragraph_6174 : Clause :=
  clause 6174 "4.5" "cef7b3050016fc47" [
    express .provider .duty .user [.«提供对应服务»] { required := [.«已选服务类型»] },
    express .provider .power .user [.«选择服务合作对象», .«决定功能接口及数据披露范围»] { required := [.«体验运营安全等考虑»] }]

-- 违规 · 服务处置权
def paragraph_6327 : Clause :=
  clause 6327 "4.5(1)" "28c112a5bc99275e" [
    express .provider .power .user [.«中止或终止服务»] { alternatives := [.«违反法律法规», .«违反本协议»] }] (sources := [6174])

-- 体验 · 服务处置权
def paragraph_6345 : Clause :=
  clause 6345 "4.5(2)" "9357be7203f0f1ac" [
    express .provider .power .user [.«中止或终止服务»] { required := [.«影响使用者体验»] }] (sources := [6174])

-- 风险 · 服务处置权
def paragraph_6358 : Clause :=
  clause 6358 "4.5(3)" "335be488e20a4b95" [
    express .provider .power .user [.«中止或终止服务»] { required := [.«存在安全隐患»] }] (sources := [6174])

-- 管理 · 服务处置权
def paragraph_6370 : Clause :=
  clause 6370 "4.5(4)" "1b81a3c2b41978b9" [
    express .provider .power .user [.«中止或终止服务»] { alternatives := [.«违反移动应用平台运营原则», .«不符合其他管理要求»] }] (sources := [6174]) (needs := ["百度移动应用平台运营原则"])

-- 生成标识 · 生成方按规定在内容和元数据分别标识
def paragraph_6407 : Clause :=
  clause 6407 "4.6" "114531aa465f8d63" [
    express .provider .duty .user [.«添加可见生成标识», .«添加元数据隐式标识»] { required := [.«生成内容», .«法规要求标识»] }] (needs := ["生成标识适用规范"])

-- 外部规范 · 法规标准更新需另行核验
def paragraph_6521 : Clause :=
  clause 6521 "4.6@6521" "76938f965f8cb466" [
    express .user .advice .provider [.«阅读标识合规要求»],
    express .user .duty .provider [.«按新增修订标识要求执行»] { required := [.«标识规范修订或新增»] }] (sources := [6407]) (needs := ["标识办法及强制标准"])

-- 发布 · 用户发布义务不取决于平台标识是否存在
def paragraph_6634 : Clause :=
  clause 6634 "4.6@6634" "e5159d199714c49b" [
    express .user .duty .provider [.«主动声明生成合成», .«使用提供的标识功能»] { required := [.«网络传播服务发布生成合成内容»] },
    express .user .ban .provider [.«删除篡改伪造隐匿或尝试干预标识», .«提供干预标识工具服务», .«不当标识损害他人权益»]] (sources := [6407])

-- 导出 · 请求不等于获准，触发依法使用责任及至少半年日志
def paragraph_6774 : Clause :=
  clause 6774 "4.6@6774" "d5c133a8cb1e8f1a" [
    express .user .duty .provider [.«依法使用传播»] { required := [.«导出下载要求删除显式标识»] },
    express .user .liability .provider [.«生成内容使用后果»] { required := [.«导出下载要求删除显式标识», .«使用生成内容»] },
    express .provider .duty .user [.«留存日志至少六个月»] { required := [.«导出下载要求删除显式标识»] }] (sources := [6407]) (needs := ["日志留存法规要求"])

-- 运营权利 · 限法律允许范围且保留法定权利人例外
def paragraph_6893 : Clause :=
  clause 6893 "5.1" "6a2756bf9d353b65" [
    express .provider .effect .user [.«享有开发运营数据及输出等权利»] { required := [.«法律允许范围»], excluded := [.«相关权利人依法享有»] }]

-- 知识产权 · 提供内容同样保留权利人例外
def paragraph_6984 : Clause :=
  clause 6984 "5.2" "8f47737376d479b9" [
    express .provider .effect .user [.«提供内容知识产权归百度»] { excluded := [.«相关权利人依法享有»] }]

-- 输入 · 用户保证不侵权不含秘密和重要等敏感数据
def paragraph_7123 : Clause :=
  clause 7123 "5.3" "66f145e7e3909ed4" [
    express .user .ban .provider [.«输入侵权内容», .«输入秘密重要或危害公共利益数据»],
    express .user .liability .provider [.«输入侵权风险及责任»] { required := [.«输入违反保证»] },
    express .user .duty .provider [.«赔偿百度直接间接损失»] { required := [.«输入违反保证», .«用户行为致百度损失»] }]

-- 权利保留 · 法定权利保留受另约限制，平台为服务目的使用上传发布内容
def paragraph_7303 : Clause :=
  clause 7303 "5.4" "bb208e39fb2aec4c" [
    express .user .effect .provider [.«输入输出合法权利不转移减损»] { required := [.«依法享有输入或输出权利»], excluded := [.«另有约定»] },
    express .provider .permission .user [.«存储使用上传发布内容», .«复制分发传送公开展示编辑»] { required := [.«法律允许范围», .«为实现服务目的», .«用户上传或发布»] }]

-- 相似 · 生成结果不唯一，不归属他人独立输入输出
def paragraph_7493 : Clause :=
  clause 7493 "5.5" "83990297588e7be6" [
    express .provider .possibility .user [.«向不同用户生成相似或相同内容»],
    express .user .effect .provider [.«不视为本用户内容»] { required := [.«他人输入且为他人输出»] }]

-- 用途 · 个人学习娱乐用途限制与权利归属分开
def paragraph_7597 : Clause :=
  clause 7597 "5.6" "9be7dc4a0a0e69c4" [
    express .user .ban .provider [.«超出个人学习娱乐使用生成内容»],
    express .provider .effect .user [.«不能替代专业解答»] { required := [.«重大影响»] },
    express .user .liability .provider [.«依生成内容行动后果»] { required := [.«据生成内容判断或操作»] },
    express .user .advice .provider [.«审慎理性依法使用»]]

-- 隐私 · 隐私规则并入，具体处理条件另核
def paragraph_7769 : Clause :=
  clause 7769 "6.1" "8121db485658830f" [
    express .provider .duty .user [.«按个人信息保护规则收集使用存储分享»],
    express .provider .effect .user [.«隐私规则纳入协议»]] (needs := ["文心个人信息保护规则"])

-- 收费 · 免费不构成放弃后续收费权
def paragraph_7861 : Clause :=
  clause 7861 "7.1" "0c66aa5803718eda" [
    express .provider .effect .user [.«服务免费», .«未放弃后续收费权»]]

-- 变更 · 暂免费功能可单方改变服务标准等
def paragraph_7904 : Clause :=
  clause 7904 "7.2" "22e7d5429979a2cf" [
    express .provider .power .user [.«单方变更内容期限标准»] { required := [.«暂不收费功能»] }]

-- 通知 · 对前述变更或开始收费须提前页面告知
def paragraph_7971 : Clause :=
  clause 7971 "7.3" "4ce34ac9738c5b17" [
    express .provider .duty .user [.«事前页面通知或公告»] { alternatives := [.«暂免费功能变更», .«开始收费»] }] (sources := [7904]) (needs := ["服务页面"])

-- 赔偿 · 用户违规后果与使用致第三人主张分别处理
def paragraph_8016 : Clause :=
  clause 8016 "8.1" "2de6ff87b1deea70" [
    express .user .liability .provider [.«独立承担违规后果并赔偿»] { required := [.«违法或违约致损»] },
    express .provider .disclaimer .user [.«违规后果责任»] { required := [.«违法或违约致损»] },
    express .user .duty .provider [.«采取措施使百度及合作方免受影响»] { alternatives := [.«使用导致投诉索赔等», .«使用致百度或合作方损失»] },
    express .user .duty .provider [.«赔偿百度及合作方直接间接损失»] { required := [.«使用致百度或合作方损失»] }]

-- 干扰 · 影响运行或用户时可要求赔偿
def paragraph_8252 : Clause :=
  clause 8252 "8.2" "e698cb9e87c783f8" [
    express .provider .claim .user [.«要求赔偿损失»] { alternatives := [.«干扰运行», .«干扰他人使用»] }]

-- 处置 · 第四条违规可处置，申诉交叉引用指向第三方链接条款，另核第十条
def paragraph_8326 : Clause :=
  clause 8326 "8.3" "59c972205e9a533d" [
    express .provider .power .user [.«警示», .«限制功能», .«暂停或终止服务», .«删除违法违规信息», .«锁定账号», .«保存有关记录»] { required := [.«违反第四条»] },
    express .user .permission .provider [.«向百度申诉»] { required := [.«对处理结果有疑议»] },
    express .provider .duty .user [.«及时受理处理反馈»] { required := [.«针对处理结果提出申诉»] }] (needs := ["本协议第9.2条指引待核"])

-- 期间 · 可能短期或长期无法使用
def paragraph_8460 : Clause :=
  clause 8460 "8.4" "f07ef5ce1e063d50" [
    express .provider .possibility .user [.«暂时或长期无法使用»] { required := [.«已按第八条实施限制暂停终止»] }] (sources := [8326])

-- 第三方 · 第三方争议另行处理，未遵守时可能产生制裁
def paragraph_8539 : Clause :=
  clause 8539 "9.1" "9cf7b8633c9bdaa6" [
    express .user .permission .provider [.«选择界面第三方模型»] { required := [.«提供第三方模型»] },
    express .user .duty .external [.«遵守第三方协议»] { required := [.«使用第三方服务»] },
    express .external .duty .user [.«解决第三方服务争议»] { required := [.«第三方服务引发纠纷»] },
    express .provider .disclaimer .user [.«第三方服务及争议责任»] { required := [.«使用第三方服务»] },
    express .external .possibility .user [.«提诉或请求协助»] { required := [.«未遵守第三方要求»] },
    express .authority .possibility .user [.«实施制裁»] { required := [.«未遵守第三方要求»] },
    express .user .liability .provider [.«第三方违规责任»] { required := [.«未遵守第三方要求»] }] (needs := ["第三方协议", "实际服务界面"])

-- 链接 · 对生成链接免责，未规定对处分的申诉渠道
def paragraph_8786 : Clause :=
  clause 8786 "9.2" "83ec10e810cfb862" [
    express .provider .possibility .user [.«生成内容含第三方链接»],
    express .provider .disclaimer .user [.«第三方网站内容服务责任»] { required := [.«访问第三方链接»] },
    express .user .advice .provider [.«审慎访问并查阅第三方协议», .«保护信息财产安全»] { required := [.«访问第三方链接»] }] (needs := ["第三方网站协议"])

-- 模型 · 声明第三方模型提供者及版权，许可另见下一段
def paragraph_8897 : Clause :=
  clause 8897 "9.3" "eddcee2f3490f5b8" [] (reason := "声明第三方模型提供者及版权，许可另见下一段")

-- 许可 · 第三方开源模型另守许可证
def paragraph_8978 : Clause :=
  clause 8978 "9.3.(c)" "f90ed591db91676d" [
    express .user .duty .external [.«遵守代码及模型许可»] { required := [.«使用DeepSeek系列模型»] }] (sources := [8897]) (needs := ["DeepSeek代码许可证", "DeepSeek模型许可证"])

-- 投诉 · 权利侵害书面投诉与限制使用申诉区分
def paragraph_9269 : Clause :=
  clause 9269 "10.1" "1efba8a645e38b35" [
    express .user .permission .provider [.«邮件书面投诉»] { required := [.«认为服务侵权»] },
    express .provider .duty .user [.«处理投诉»] { required := [.«收到投诉材料»] }]

-- 身份 · 提交权利人姓名联系方式地址
def paragraph_9376 : Clause :=
  clause 9376 "10.1(1)" "af774ef4d698bf3c" [
    express .user .duty .provider [.«提供权利人姓名联系方式地址»] { required := [.«发起侵权投诉»] }] (sources := [9269])

-- 权属 · 投诉需要权属证明
def paragraph_9398 : Clause :=
  clause 9398 "10.1(2)" "01b38364ad05cc2c" [
    express .user .duty .provider [.«提交权属证明»] { required := [.«发起侵权投诉»] }] (sources := [9269])

-- 定位 · 需提供网络位置
def paragraph_9416 : Clause :=
  clause 9416 "10.1(3)" "b836fb1591036b49" [
    express .user .duty .provider [.«指明侵权内容位置»] { required := [.«发起侵权投诉»] }] (sources := [9269])

-- 证据 · 提供初步证明
def paragraph_9498 : Clause :=
  clause 9498 "10.1(4)" "295c6d9f9494e67f" [
    express .user .duty .provider [.«提交侵权初步证明»] { required := [.«发起侵权投诉»] }] (sources := [9269])

-- 申诉 · 限认为不当限制使用，回执与结果分开，未保证恢复
def paragraph_9521 : Clause :=
  clause 9521 "10.2" "39513d8645784878" [
    express .user .permission .provider [.«邮件申诉»] { required := [.«认为使用能力受不当限制»] },
    express .user .duty .provider [.«提交账号身份状态事由及恢复请求»] { required := [.«提出限制申诉»] },
    express .provider .duty .user [.«发送回执编号», .«邮件通知申诉结果»] { required := [.«已提交限制申诉»] },
    express .user .duty .provider [.«记录回执编号»] { required := [.«已收到回执»] }]

-- 保障 · 限现状提供和努力防护，请求达预警上限可能暂停
def paragraph_9722 : Clause :=
  clause 9722 "11.1" "16b1703804d032b3" [
    express .provider .disclaimer .user [.«除法定明确规定外责任», .«不中断无错可修复及满足要求保证»],
    express .provider .effort .user [.«提供技术安全保障»],
    express .provider .possibility .user [.«暂停账号»] { required := [.«期间请求达到预警上限»] }] (needs := ["风险预警标准"])

-- 免费 · 变更中断终止可随时，免费时免通知及责任
def paragraph_9949 : Clause :=
  clause 9949 "11.2" "4c19108164062da3" [
    express .provider .power .user [.«变更中断终止服务»],
    express .provider .noDuty .user [.«通知变更中断终止»] { required := [.«免费网络服务», .«变更中断终止»] },
    express .provider .disclaimer .userOrThird [.«变更中断终止责任»] { required := [.«免费网络服务», .«变更中断终止»] }]

-- 保证 · 不作明示暗示的适用性持续性准确性等保证
def paragraph_10058 : Clause :=
  clause 10058 "11.3" "453f90e8d7b4e213" [
    express .provider .disclaimer .user [.«适用持续准确可靠等保证»]]

-- 输出 · 合理努力仍不保证输出，损失免责保留法定例外
def paragraph_10191 : Clause :=
  clause 10191 "11.4" "37b58f7be0502e42" [
    express .provider .disclaimer .user [.«输出合法真实准确完整保证»] { required := [.«已尽合理努力»] },
    express .user .duty .provider [.«独立判断输出»],
    express .user .liability .provider [.«使用输出风险»] { required := [.«使用输出»] },
    express .provider .disclaimer .user [.«使用输出损失»] { required := [.«使用输出»], excluded := [.«法律另有明确规定»] }]

-- 立场 · 输出不替代专业意见，不代表新闻或公司立场
def paragraph_10330 : Clause :=
  clause 10330 "11.5" "aae5703cd5084f02" [
    express .provider .effect .user [.«非专业意见新闻或百度立场»],
    express .provider .possibility .user [.«同输入生成不同结果»],
    express .user .advice .provider [.«注意甄别»]]

-- 损害 · 广泛免责与责任上限并列，限致赔服务事前十二个月费用
def paragraph_10464 : Clause :=
  clause 10464 "11.6" "0e5253e187196cc3" [
    express .provider .disclaimer .user [.«直接间接及列举各类损害»],
    express .provider .effect .user [.«责任限于致赔服务前十二个月已付费»] { excluded := [.«法律法规另有明确规定»] }]

-- 法律 · 订立履行解释争议适用大陆法
def paragraph_10681 : Clause :=
  clause 10681 "12.1" "7db4c1cb4a975feb" [
    express .parties .effect .parties [.«适用中国大陆法律»]]

-- 管辖 · 协商不成可向网讯住所地有管辖权法院起诉
def paragraph_10721 : Clause :=
  clause 10721 "12.2" "55de6c8f32bdfd3c" [
    express .parties .effort .parties [.«友好协商»] { required := [.«协议争议»] },
    express .user .permission .provider [.«向网讯住所地有管辖权法院起诉»] { required := [.«协议争议», .«协商不成»] },
    express .provider .permission .user [.«向网讯住所地有管辖权法院起诉»] { required := [.«协议争议», .«协商不成»] }]

-- 修改 · 接受包括修改，继续使用视为接受，异议须停用
def paragraph_10809 : Clause :=
  clause 10809 "13.1" "b4a0ec99e1ed649a" [
    express .provider .power .user [.«随时修改协议»],
    express .user .effect .provider [.«接受协议包括修改»] { required := [.«接受协议»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] }]

-- 落款 · 公司署名不另定适用期间
def paragraph_10919 : Clause :=
  clause 10919 "13.1@10919" "1cf4a4c93add19f3" [] (reason := "公司署名不另定适用期间")

def agreement : Agreement where
  version := "baidu-wenxin-useragreement-cn-a37fd6d9546f00c6"
  operator := "北京百度网讯科技有限公司及其关联公司"
  clauses := [
    paragraph_14, paragraph_114, paragraph_221, paragraph_379,
    paragraph_460, paragraph_721, paragraph_772, paragraph_848,
    paragraph_1047, paragraph_1052, paragraph_1060, paragraph_1064,
    paragraph_1071, paragraph_1083, paragraph_1088, paragraph_1117,
    paragraph_1174, paragraph_1185, paragraph_1197, paragraph_1224,
    paragraph_1281, paragraph_1292, paragraph_1300, paragraph_1327,
    paragraph_1384, paragraph_1395, paragraph_1412, paragraph_1439,
    paragraph_1496, paragraph_1574, paragraph_1632, paragraph_1668,
    paragraph_1799, paragraph_1897, paragraph_1938, paragraph_1947,
    paragraph_2013, paragraph_2092, paragraph_2104, paragraph_2158,
    paragraph_2190, paragraph_2278, paragraph_2287, paragraph_2368,
    paragraph_2437, paragraph_2512, paragraph_2859, paragraph_3033,
    paragraph_3259, paragraph_3402, paragraph_3612, paragraph_3779,
    paragraph_3983, paragraph_4114, paragraph_4258, paragraph_4448,
    paragraph_4527, paragraph_4639, paragraph_4815, paragraph_4844,
    paragraph_4861, paragraph_4893, paragraph_4907, paragraph_4930,
    paragraph_4963, paragraph_4986, paragraph_5009, paragraph_5039,
    paragraph_5068, paragraph_5113, paragraph_5133, paragraph_5158,
    paragraph_5184, paragraph_5198, paragraph_5282, paragraph_5300,
    paragraph_5325, paragraph_5348, paragraph_5419, paragraph_5445,
    paragraph_5476, paragraph_5531, paragraph_5564, paragraph_5596,
    paragraph_5623, paragraph_5667, paragraph_5711, paragraph_5770,
    paragraph_5814, paragraph_5892, paragraph_5929, paragraph_6006,
    paragraph_6057, paragraph_6097, paragraph_6141, paragraph_6174,
    paragraph_6327, paragraph_6345, paragraph_6358, paragraph_6370,
    paragraph_6407, paragraph_6521, paragraph_6634, paragraph_6774,
    paragraph_6893, paragraph_6984, paragraph_7123, paragraph_7303,
    paragraph_7493, paragraph_7597, paragraph_7769, paragraph_7861,
    paragraph_7904, paragraph_7971, paragraph_8016, paragraph_8252,
    paragraph_8326, paragraph_8460, paragraph_8539, paragraph_8786,
    paragraph_8897, paragraph_8978, paragraph_9269, paragraph_9376,
    paragraph_9398, paragraph_9416, paragraph_9498, paragraph_9521,
    paragraph_9722, paragraph_9949, paragraph_10058, paragraph_10191,
    paragraph_10330, paragraph_10464, paragraph_10681, paragraph_10721,
    paragraph_10809, paragraph_10919]

end Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9
