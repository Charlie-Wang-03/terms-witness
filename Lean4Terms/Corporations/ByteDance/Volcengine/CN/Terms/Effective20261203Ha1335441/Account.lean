import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- @827 · 欢迎语
def paragraph_827 : Clause :=
  clause 827 "@827" "932a304a6cffbd02" []
    (reason := "欢迎语")

-- @843 · 阅读协议
def paragraph_843 : Clause :=
  clause 843 "@843" "95143be930452066" [
    express .user .duty .provider [.«阅读协议», .«理解条款»]
      { alternatives := [.«注册前», .«使用前»] },
    express .provider .duty .user [.«加粗重要条件»],
    express .user .effect .provider [.«接受协议»]
      { alternatives := [.«使用官网», .«使用服务»] }]

-- 1.1 · 注册开通标题
def art1_1 : Clause :=
  clause 1164 "1.1" "94c949c71fa7c672" []
    (reason := "注册开通标题")

-- 1.1.1 · 注册账号
def art1_1_1 : Clause :=
  clause 1177 "1.1.1" "db20d3ac9ea67873" [
    express .user .duty .provider [.«注册账号»]
      { required := [.«使用服务»] },
    express .user .permission .provider [.«设置账号»]
      { required := [.«字符合法»] },
    express .user .permission .provider [.«设置密码»]
      { required := [.«密码安全»] },
    express .user .effect .provider [.«账号密码作为凭证»]]

-- 1.1.2 · 遵守法律
def art1_1_2 : Clause :=
  clause 1288 "1.1.2" "3c2293fe5a5a72df" [
    express .user .duty .provider [.«遵守法律», .«遵守官网规则»]
      { required := [.«注册中»] },
    express .user .ban .provider [.«不良注册信息», .«恶意注册», .«损害国家利益», .«侵犯他人权益», .«损害公序良俗»]
      { required := [.«注册中»] },
    express .user .ban .provider [.«冒名注册»]
      { excluded := [.«他人许可»] },
    express .provider .power .user [.«审核注册信息»],
    express .provider .power .user [.«不予注册», .«无预警处置», .«冻结账号», .«注销账号», .«收回账号», .«暂停服务», .«终止服务»]
      { alternatives := [.«虚假注册», .«违法不良注册信息», .«其他注册违规»] }]

-- 1.1.3 · 真实身份开通
def art1_1_3 : Clause :=
  clause 1626 "1.1.3" "255432ff9443a68c" [
    express .user .duty .provider [.«真实身份开通», .«提交真实合法有效资料»]
      { required := [.«注册中»] }]

-- 1.1.4 · 完成实名
def art1_1_4 : Clause :=
  clause 1689 "1.1.4" "a51afd7efe94fa90" [
    express .user .duty .provider [.«完成实名», .«及时更新认证资料»]
      { required := [.«需实名功能»] },
    express .provider .effect .user [.«实名决定控制及责任»],
    express .provider .power .user [.«审核认证资料»],
    express .provider .power .user [.«无预警处置», .«冻结账号», .«注销账号», .«不予注册», .«收回账号», .«暂停服务», .«终止服务»]
      { alternatives := [.«认证资料不合规», .«合理怀疑资料不合规»] },
    express .user .liability .provider [.«承担认证损失»]
      { required := [.«认证处置»] }]
    (needs := ["实名协议@VI"])

-- 1.1.5 · 要求追加验证
def art1_1_5 : Clause :=
  clause 1915 "1.1.5" "407e0d610399e315" [
    express .provider .possibility .user [.«要求追加验证»]
      { required := [.«账号交易安全需要»] },
    express .user .effect .provider [.«无访问资格»]
      { required := [.«需追加验证»],
        excluded := [.«验证通过»] },
    express .provider .permission .user [.«自行验证», .«委托验证», .«取得资料»]
      { required := [.«验证身份资格»] }]

-- 1.2 · 使用安全标题
def art1_2 : Clause :=
  clause 2046 "1.2" "60ee833e36885c91" []
    (reason := "使用安全标题")

-- 1.2.1 · 账号唯一标识
def art1_2_1 : Clause :=
  clause 2059 "1.2.1" "712a923edf1b8d22" [
    express .user .effect .provider [.«账号唯一标识»],
    express .user .duty .provider [.«保持凭证安全»],
    express .user .ban .provider [.«泄露账号密码»],
    express .user .liability .provider [.«承担账号活动责任»]
      { required := [.«账号下活动»] },
    express .provider .ban .user [.«主动索要账号»]
      { excluded := [.«用户要求排查»] },
    express .user .duty .provider [.«立即通知»]
      { alternatives := [.«发现冒用», .«发现安全事件»] },
    express .provider .duty .user [.«协助安全设置»]
      { required := [.«收到安全通知»] },
    express .provider .disclaimer .user [.«行动前损失»]]

-- 1.2.2 · 仅限本人账号使用
def art1_2_2 : Clause :=
  clause 2367 "1.2.2" "36efb2bd53fb224c" [
    express .user .duty .provider [.«仅限本人账号使用»],
    express .user .ban .provider [.«赠与账号», .«出借账号», .«出租账号», .«转让账号», .«售卖账号», .«授权他人使用账号»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停服务», .«立即终止服务», .«注销账号»]
      { required := [.«合理认定非注册人»] }]

-- 1.2.3 · 授权操作权限
def art1_2_3 : Clause :=
  clause 2492 "1.2.3" "2b33d19ee49c6ff2" [
    express .user .permission .provider [.«授权操作权限»]
      { required := [.«支持授权管理», .«指定账号»] },
    express .user .effect .provider [.«受托操作视同本人»]
      { required := [.«授权账号操作»] },
    express .user .liability .provider [.«承担受托操作后果», .«承担相关费用»]
      { required := [.«授权账号操作»] }]

-- 1.2.4 · 管控权限
def art1_2_4 : Clause :=
  clause 2681 "1.2.4" "ea24697d4d8f66d9" [
    express .organization .duty .provider [.«管控权限»]
      { required := [.«个人管理企业账号»] },
    express .organization .duty .provider [.«内部交接», .«变更密码»]
      { required := [.«管理员变更»] }]

-- 1.2.5 · 申诉找回
def art1_2_5 : Clause :=
  clause 2762 "1.2.5" "8ef2e882464c9f62" [
    express .user .permission .provider [.«申诉找回»]
      { alternatives := [.«账号丢失», .«忘记密码»] },
    express .user .permission .provider [.«客服找回», .«工单找回», .«热线找回»]
      { required := [.«找回失败»] },
    express .provider .effect .user [.«仅验证材料一致性», .«不验证实际权属»]
      { required := [.«密码找回»] },
    express .user .duty .provider [.«安全退出»]
      { required := [.«使用完毕»] },
    express .provider .disclaimer .user [.«盗号丢失责任»]
      { alternatives := [.«恶意攻击», .«用户保障不当», .«不可抗力»] }]

-- 1.3 · 冻结标题
def art1_3 : Clause :=
  clause 3092 "1.3" "d14aeef7785cf229" []
    (reason := "冻结标题")

-- 1.3@3102 · 冻结全部或部分权限
def art1_3_3102 : Clause :=
  clause 3102 "1.3@3102" "c2d33d7b06710bbc" [
    express .provider .possibility .user [.«冻结全部或部分权限», .«通知冻结»]
      { required := [.«冻结事由»] }]

-- 1.3(1) · 冻结账号
def art1_3_1 : Clause :=
  clause 3178 "1.3(1)" "3619d87556ee43cd" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«运行交易安全需要»] }]
    (sources := [3102])

-- 1.3(2) · 冻结账号
def art1_3_2 : Clause :=
  clause 3201 "1.3(2)" "24585acf004a704d" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«违反协议»] }]
    (sources := [3102])

-- 1.3(3) · 冻结账号
def art1_3_3 : Clause :=
  clause 3228 "1.3(3)" "e8d412f1a0e5b3e7" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«违反法律»] }]
    (sources := [3102])

-- 1.3(4) · 冻结账号
def art1_3_4 : Clause :=
  clause 3247 "1.3(4)" "eba3f8fb33358722" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«被投诉», .«对方举证»],
        excluded := [.«及时适当反证»] }]
    (sources := [3102])

-- 1.3(5) · 冻结账号
def art1_3_5 : Clause :=
  clause 3290 "1.3(5)" "e6242c09993874ca" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«合理判断操作异常»] }]
    (sources := [3102])

-- 1.3(6) · 冻结账号
def art1_3_6 : Clause :=
  clause 3317 "1.3(6)" "849281c1c5ff69b4" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«机关要求»] }]
    (sources := [3102])

-- 1.3(7) · 冻结账号
def art1_3_7 : Clause :=
  clause 3357 "1.3(7)" "80986c20e032c0f5" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«使用权争议»] }]
    (sources := [3102])

-- 1.3(8) · 冻结账号
def art1_3_8 : Clause :=
  clause 3374 "1.3(8)" "4c60983743a006aa" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«合理判断类似风险»] }]
    (sources := [3102])

-- 1.3(9) · 冻结账号
def art1_3_9 : Clause :=
  clause 3419 "1.3(9)" "e3fec244ebe3c59d" [
    express .provider .possibility .user [.«冻结账号»]
      { required := [.«其他冻结情形»] }]
    (sources := [3102])

-- 1.4 · 注销标题
def art1_4 : Clause :=
  clause 3435 "1.4" "5d9bdd5ed29cefac" []
    (reason := "注销标题")

-- 1.4.1 · 依系统注销
def art1_4_1 : Clause :=
  clause 3445 "1.4.1" "4d351205ff12a9df" [
    express .user .permission .provider [.«依系统注销»]
      { required := [.«决定停用», .«本人账号»] }]
    (needs := ["注销指引@VH"])

-- 1.4.1(1) · 申请注销
def art1_4_1_1 : Clause :=
  clause 3525 "1.4.1(1)" "034bd7d5cc8927c5" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«本人账号»] },
    express .user .ban .provider [.«申请注销»]
      { excluded := [.«本人账号»] },
    express .user .duty .provider [.«阅读并接受注销协议», .«依流程注销»]
      { required := [.«申请注销»] }]
    (sources := [3445])
    (needs := ["注销协议@VE"])

-- 1.4.1(2) · 承担注销前行为责任
def art1_4_1_2 : Clause :=
  clause 3578 "1.4.1(2)" "0eb318d318702617" [
    express .user .liability .provider [.«承担注销前行为责任»]
      { required := [.«注销前行为»] }]
    (sources := [3445])

-- 1.4.1(3) · 不能再登录
def art1_4_1_3 : Clause :=
  clause 3611 "1.4.1(3)" "48fe68301c4f0efd" [
    express .user .effect .provider [.«不能再登录», .«记录及功能不可恢复»]
      { required := [.«已注销»] }]
    (sources := [3445])

-- 1.4.2 · 注销账号
def art1_4_2 : Clause :=
  clause 3651 "1.4.2" "8195718a60a1e5a9" [
    express .provider .power .user [.«注销账号», .«清空客户数据»]
      { alternatives := [.«违反法律», .«违反协议»] },
    express .user .liability .provider [.«承担清空损失»]
      { required := [.«违规清空致损»] }]

-- 1.4.3 · 注销账号
def art1_4_3 : Clause :=
  clause 3738 "1.4.3" "afbb8a5c82a61656" [
    express .provider .power .user [.«注销账号»]
      { required := [.«连续十二个月未登录官网»],
        excluded := [.«有可用服务»] }]

-- 1.4.4 · 冻结其他账号
def art1_4_4 : Clause :=
  clause 3796 "1.4.4" "4eb842948f4a76dc" [
    express .provider .power .user [.«冻结其他账号», .«注销其他账号»]
      { required := [.«同一名下», .«违规致账号冻结或注销», .«合理风险判断»] }]

-- 1.5 · 申诉标题
def art1_5 : Clause :=
  clause 3906 "1.5" "43017743bc39efea" []
    (reason := "申诉标题")

-- 1.5.1 · 申诉解除限制
def art1_5_1 : Clause :=
  clause 3915 "1.5.1" "c8e60db992fab271" [
    express .user .permission .provider [.«申诉解除限制»]
      { alternatives := [.«已冻结», .«已注销»] },
    express .user .duty .provider [.«提交申诉材料»]
      { required := [.«申诉解除限制»] },
    express .provider .power .user [.«决定申诉»]
      { required := [.«申诉解除限制»] }]
    (needs := ["申诉规则"])

-- 1.5.2 · 长期冻结
def art1_5_2 : Clause :=
  clause 4088 "1.5.2" "e7fd9a668994f0f1" [
    express .provider .power .user [.«长期冻结», .«长期限制功能»]
      { alternatives := [.«拒绝如实提供材料», .«审核未通过»] }]

-- 1.6 · 第三方账号标题
def art1_6 : Clause :=
  clause 4175 "1.6" "50eec62114a0d867" []
    (reason := "第三方账号标题")

-- 1.6.1 · 第三方账号注册
def art1_6_1 : Clause :=
  clause 4190 "1.6.1" "a6edcf16e449cb78" [
    express .user .permission .provider [.«第三方账号注册», .«第三方登录»]
      { required := [.«合法持有账号», .«提供登录功能», .«已授权读取»] },
    express .user .permission .provider [.«绑定第三方账号»]
      { required := [.«支持绑定»] }]
    (needs := ["场景规则"])

-- 1.6.2 · 确保合法
def art1_6_2 : Clause :=
  clause 4326 "1.6.2" "a47a4ebc6e6af4df" [
    express .user .duty .provider [.«确保合法», .«确保不侵权», .«管理绑定关系»]
      { required := [.«绑定第三方账号»] },
    express .user .duty .provider [.«及时解绑或申请关联处置»]
      { alternatives := [.«任一账号变更», .«任一账号注销»] },
    express .provider .disclaimer .user [.«泄露或资产损失»]
      { required := [.«用户未妥善处理绑定»] }]
    (needs := ["绑定规则"])

-- 1.6.3 · 豆包飞书登录
def art1_6_3 : Clause :=
  clause 4518 "1.6.3" "c97e3671cc83996d" [
    express .user .permission .provider [.«豆包飞书登录»],
    express .provider .permission .user [.«使用展示关联资料»]
      { required := [.«豆包飞书登录»] },
    express .user .permission .provider [.«管理上游资料»]
      { required := [.«豆包飞书登录»] },
    express .provider .disclaimer .user [.«上游账号服务»]]

-- 1.6.3@4687 · 遵守上游须知
def art1_6_3_4687 : Clause :=
  clause 4687 "1.6.3@4687" "3141185fc35989ef" [
    express .user .duty .provider [.«遵守上游须知»]
      { required := [.«豆包飞书登录»] },
    express .user .effect .provider [.«下游全部或部分不可用»]
      { required := [.«豆包飞书登录»],
        alternatives := [.«上游冻结», .«上游封禁», .«上游注销»] }]
    (needs := ["账号须知@VD"])

def account : List Clause := [
    paragraph_827,
    paragraph_843,
    art1_1,
    art1_1_1,
    art1_1_2,
    art1_1_3,
    art1_1_4,
    art1_1_5,
    art1_2,
    art1_2_1,
    art1_2_2,
    art1_2_3,
    art1_2_4,
    art1_2_5,
    art1_3,
    art1_3_3102,
    art1_3_1,
    art1_3_2,
    art1_3_3,
    art1_3_4,
    art1_3_5,
    art1_3_6,
    art1_3_7,
    art1_3_8,
    art1_3_9,
    art1_4,
    art1_4_1,
    art1_4_1_1,
    art1_4_1_2,
    art1_4_1_3,
    art1_4_2,
    art1_4_3,
    art1_4_4,
    art1_5,
    art1_5_1,
    art1_5_2,
    art1_6,
    art1_6_1,
    art1_6_2,
    art1_6_3,
    art1_6_3_4687]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
