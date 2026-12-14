import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 3.1 · 注册标题
def art3_1 : Clause :=
  clause 1978 "3.1" "1a04a91c7206c70f" []
    (reason := "具体条件在下段")

-- 3.1@1987 · 注册登录
def paragraph_1987 : Clause :=
  clause 1987 "3.1@1987" "acb56ccd5e795952" [
    express .user .permission .provider [.«手机号注册»],
    express .user .permission .provider [.«第三方账号注册», .«第三方账号登录», .«第三方账号使用服务»]
      { required := [.«合法持有账号», .«提供登录功能»],
        excluded := [.«第三方限制», .«第三方禁止»] },
    express .user .duty .provider [.«第三方账号实名»]
      { required := [.«第三方登录»] },
    express .user .effect .provider [.«适用本协议»]
      { required := [.«第三方登录»] },
    express .user .permission .provider [.«设置密码»]
      { required := [.«已注册», .«密码安全»] },
    express .provider .effect .user [.«账号密码为凭证»]
      { required := [.«已注册»] }]
    (sources := [1978])
    (needs := ["第三方登录限制"])

-- 3.2 · 资料及审核
def art3_2 : Clause :=
  clause 2207 "3.2" "1e39908c5f377168" [
    express .user .permission .provider [.«浏览主页资料», .«修改主页资料»]
      { required := [.«已注册», .«已登录», .«必要身份验证»] },
    express .user .duty .provider [.«资料合法合规», .«遵守平台规范»]
      { required := [.«设置账号资料»] },
    express .user .ban .provider [.«违法不良资料»],
    express .user .ban .provider [.«借名开户»]
      { excluded := [.«他人许可»] },
    express .provider .power .user [.«审核资料»]
      { required := [.«提交资料»] },
    express .user .duty .provider [.«遵守法律法规»]
      { alternatives := [.«注册», .«使用账号»] },
    express .user .ban .provider [.«侵害国家利益», .«侵害他人权益», .«损害社会道德»]
      { alternatives := [.«注册», .«使用账号»] },
    express .provider .power .user [.«警示», .«限期改正», .«重置资料», .«限制功能», .«暂停账号», .«关闭账号», .«禁止重注册»]
      { required := [.«注册使用违规»] }]
    (needs := ["账号信息管理规定", "平台规范"])

-- 3.3 · 本人使用
def art3_3 : Clause :=
  clause 2561 "3.3" "83da934fbb674bb4" [
    express .user .duty .provider [.«本人使用账号»],
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«出售账号», .«授权他人使用账号»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停账号服务», .«立即终止账号服务»]
      { alternatives := [.«发现非初始注册人», .«合理怀疑非本人»] }]

-- 3.4 · 凭证安全
def art3_4 : Clause :=
  clause 2693 "3.4" "7250022d6726fdc9" [
    express .user .duty .provider [.«维护账号安全», .«保密密码»],
    express .user .ban .provider [.«透露账号密码»],
    express .user .liability .provider [.«账号名下自身行为责任»]
      { required := [.«以注册账号活动»] },
    express .user .duty .provider [.«立即通知公司»]
      { alternatives := [.«发现未授权使用», .«发现安全漏洞»] }]

-- 3.5 · 申诉核验
def art3_5 : Clause :=
  clause 2877 "3.5" "bfc40effc98ee90f" [
    express .user .permission .provider [.«依途径及时申诉找回»]
      { alternatives := [.«丢失账号», .«遗忘密码»] },
    express .provider .effect .user [.«仅核对申诉资料一致», .«不能鉴别真实权利人»]
      { required := [.«找回密码»] },
    express .user .duty .provider [.«妥善保管账号密码»],
    express .user .duty .provider [.«安全退出»]
      { required := [.«使用完毕»] },
    express .user .liability .provider [.«被盗或丢失损失»]
      { required := [.«被盗或密码丢失»],
        alternatives := [.«用户自身原因», .«不可抗因素»] }]
    (needs := ["找回申诉流程"])

-- 3.6 · 实名资料
def art3_6 : Clause :=
  clause 3059 "3.6" "2ef8990a4ec3db0c" [
    express .user .duty .provider [.«确保身份信息真实»]
      { alternatives := [.«注册», .«使用账号», .«管理账号»] },
    express .user .duty .provider [.«真实材料», .«准确材料», .«合法材料», .«有效材料», .«提供必要信息»]
      { alternatives := [.«注册», .«管理账号»] },
    express .user .duty .provider [.«完成实名»]
      { required := [.«需实名功能»] },
    express .user .duty .provider [.«及时更新资料»]
      { required := [.«资料变化»] },
    express .user .liability .provider [.«登录受阻责任»]
      { required := [.«无法正常登录»],
        alternatives := [.«用户自身原因», .«不可抗因素»] },
    express .provider .possibility .user [.«禁改初始信息», .«禁改实名信息», .«禁改验证信息»]
      { required := [.«安全识别需要»] },
    express .provider .power .user [.«拒绝相关功能»]
      { alternatives := [.«资料不准», .«信息失实», .«资料不规范», .«有理由存疑»] },
    express .user .possibility .provider [.«部分功能受限», .«无法使用服务»]
      { alternatives := [.«资料不准», .«信息失实», .«资料不规范», .«有理由存疑»] }]
    (needs := ["实名适用规范"])

-- 3.7 · 跨端登录
def art3_7 : Clause :=
  clause 3478 "3.7" "ac0aa915d693fba2" [
    express .user .permission .provider [.«头条账号登录关联服务»],
    express .user .duty .provider [.«遵守实际提供方条款»]
      { required := [.«以头条账号登录使用关联服务»] }]
    (needs := ["实际提供方协议"])

-- 3.8 · 内容同步
def art3_8 : Clause :=
  clause 3602 "3.8" "c417760891ba2ebc" [
    express .provider .permission .user [.«以用户账号自动同步发布»]
      { required := [.«头条或相应账号已发布»] },
    express .provider .power .user [.«同步发布操作», .«同步修改操作», .«同步删除操作»]
      { required := [.«本端相应操作»],
        alternatives := [.«生态维护必要», .«内容安全必要», .«风控管理必要»] },
    express .user .duty .provider [.«遵守目标端协议»]
      { required := [.«注册或登录公司及关联产品»] }]
    (needs := ["目标端协议"])

-- 3.9 · 闲置回收
def art3_9 : Clause :=
  clause 3828 "3.9" "d84c176ab25fbe7c" [
    express .provider .power .user [.«收回账号»]
      { required := [.«已注册»],
        alternatives := [.«未及时初次登录使用», .«连续超过六月未登录使用», .«其他闲置事由»] },
    express .provider .duty .user [.«事前适当提示»]
      { required := [.«拟收回账号»] },
    express .provider .duty .user [.«收回账号»]
      { required := [.«已收提示», .«收提示后六个月届满», .«期间未登录», .«期间未使用»] },
    express .user .possibility .provider [.«无法登录使用»]
      { required := [.«账号被收回»] },
    express .user .effect .provider [.«设置不可恢复», .«使用记录不可恢复»]
      { required := [.«账号被收回»] }]

-- 3.9@4030 · 重新注册
def paragraph_4030 : Clause :=
  clause 4030 "3.9@4030" "9d340279001ef5c3" [
    express .user .permission .provider [.«注册新账号后使用»]
      { required := [.«账号被收回»] },
    express .user .effect .provider [.«适用本协议»]
      { required := [.«回收后新账号使用»] }]
    (sources := [3828])

-- 3.10 · 注销标题
def art3_10 : Clause :=
  clause 4099 "3.10" "2b15face7d2ce649" []
    (reason := "下文规定申请及后果")

-- 3.10@4109 · 注销申请
def paragraph_4109 : Clause :=
  clause 4109 "3.10@4109" "317a818fae938a86" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«本人账号», .«依注销流程»] }]
    (sources := [4099])
    (needs := ["账号注销删除须知"])

-- 3.10(1) · 注销范围
def art3_10_1 : Clause :=
  clause 4160 "3.10(1)" "e6670d90f1b663dd" [
    express .user .ban .provider [.«申请注销»]
      { excluded := [.«本人账号»] },
    express .user .duty .provider [.«依注销流程»]
      { required := [.«申请注销»] }]
    (sources := [4109])

-- 3.10(2) · 注销前责任
def art3_10_2 : Clause :=
  clause 4195 "3.10(2)" "8c277f764db38a3c" [
    express .user .liability .provider [.«既往行为责任»]
      { required := [.«注销前使用期间行为»] }]
    (sources := [4109])

-- 3.10(3) · 注销后效果
def art3_10_3 : Clause :=
  clause 4233 "3.10(3)" "24a70e28939f219a" [
    express .user .effect .provider [.«使用记录不可恢复», .«功能不可恢复或提供»]
      { required := [.«已注销»] }]
    (sources := [4109])

-- 3.10(4) · 协助与数据处理
def art3_10_4 : Clause :=
  clause 4260 "3.10(4)" "00f169a7eda23d73" [
    express .provider .duty .user [.«协助注销»]
      { required := [.«申请注销», .«必要验证完成»] },
    express .provider .duty .user [.«删除或匿名化等处理»]
      { required := [.«已注销»],
        excluded := [.«法律规范另定»] }]
    (sources := [4109])
    (needs := ["信息保存与处理规范"])

-- 3.10@4368 · 注销路径
def paragraph_4368 : Clause :=
  clause 4368 "3.10@4368" "ed0e9b874e087640" [
    express .user .duty .provider [.«客户端安全设置按提示注销»]
      { required := [.«申请注销»] }]
    (sources := [4109])
    (needs := ["账号注销流程"])

-- 4.1 · 信息保护
def art4_1 : Clause :=
  clause 4442 "4.1" "2643aa6555546997" [
    express .user .possibility .provider [.«提供个人信息»]
      { required := [.«使用»] },
    express .provider .duty .user [.«保护浏览权», .«保护修改权», .«保护删除权», .«保护撤回授权权», .«相应技术与安全防护»]]
    (needs := ["隐私政策@ZP"])

-- 4.2 · 个性推荐
def art4_2 : Clause :=
  clause 4662 "4.2" "bbb7619ac13beb37" [
    express .provider .possibility .user [.«算法推荐»],
    express .provider .effort .user [.«优化推荐系统»],
    express .provider .duty .user [.«保障推荐自主选择», .«保障推荐控制权»]]

def account : List Clause := [
  art3_1,
  paragraph_1987,
  art3_2,
  art3_3,
  art3_4,
  art3_5,
  art3_6,
  art3_7,
  art3_8,
  art3_9,
  paragraph_4030,
  art3_10,
  paragraph_4109,
  art3_10_1,
  art3_10_2,
  art3_10_3,
  art3_10_4,
  paragraph_4368,
  art4_1,
  art4_2]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
