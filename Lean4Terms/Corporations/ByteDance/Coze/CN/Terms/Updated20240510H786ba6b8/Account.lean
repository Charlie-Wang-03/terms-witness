import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 4.1 · 统一凭证
def art4_1 : Clause :=
  clause 1690 "4.1" "74ac13c4cf2d4927" [
    express .provider .effect .user [.«关联产品统一凭证»]
      { required := [.«按关联产品协议建号»] }]
    (needs := ["关联产品账号条款"])

-- 4.1@1779 · 信息共享
def paragraph_1779 : Clause :=
  clause 1779 "4.1@1779" "0d690377f0f6a673" [
    express .provider .effect .user [.«统一账号», .«共同收集账号信息», .«共同处理账号信息»]
      { required := [.«关联版本»] },
    express .provider .effect .user [.«扣子账号为通用标识»]
      { alternatives := [.«注册», .«登录»] },
    express .user .permission .provider [.«同步登录», .«使用关联产品», .«访问关联服务»]
      { required := [.«统一账号»] }]
    (sources := [1690])
    (needs := ["统一账号范围"])

-- 4.1@1983 · 协议叠加
def paragraph_1983 : Clause :=
  clause 1983 "4.1@1983" "64342501a8cdea03" [
    express .user .duty .provider [.«遵守本协议及平台规则», .«同时遵守关联版本规则»]
      { required := [.«统一账号», .«登录并使用关联版本»] }]
    (sources := [1690])
    (needs := ["豆包用户协议@B", "关联平台规则"])

-- 4.2 · 注册渠道
def art4_2 : Clause :=
  clause 2044 "4.2" "4ca10b037a55329c" [
    express .provider .duty .user [.«提供注册渠道»],
    express .user .permission .provider [.«手机号注册», .«其他允许方式注册»],
    express .user .permission .provider [.«第三方账号注册», .«第三方账号登录»]
      { required := [.«合法持有账号», .«提供登录功能»],
        excluded := [.«第三方限制», .«第三方禁止»] },
    express .user .duty .provider [.«第三方账号实名», .«确保合法»]
      { required := [.«第三方登录»] },
    express .user .permission .provider [.«设置密码»]
      { required := [.«已注册», .«密码安全»] },
    express .provider .effect .user [.«账号密码验证码为凭证»]
      { required := [.«已注册»] }]
    (needs := ["第三方登录限制"])

-- 4.2@2282 · 游客功能
def paragraph_2282 : Clause :=
  clause 2282 "4.2@2282" "c4972dc8b687750d" [
    express .user .permission .provider [.«游客使用»]
      { excluded := [.«已登录»] },
    express .user .permission .provider [.«游客使用»]
      { excluded := [.«已注册»] },
    express .provider .effect .user [.«游客功能有限»]
      { excluded := [.«已注册»] },
    express .provider .effect .user [.«游客功能有限»]
      { excluded := [.«已登录»] }]
    (sources := [2044])

-- 4.3 · 注销及删除
def art4_3 : Clause :=
  clause 2317 "4.3" "15cfcacc5a2d112f" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«不再使用»] },
    express .provider .duty .user [.«协助注销»]
      { required := [.«申请注销», .«必要验证完成»] },
    express .provider .duty .user [.«删除所有账号信息»]
      { required := [.«申请注销», .«必要验证完成», .«要求删除»],
        excluded := [.«法律另定»] },
    express .user .permission .provider [.«邮件申请», .«设置页面注销»]
      { required := [.«拟注销»] },
    express .provider .duty .user [.«帮助指导注销»]
      { required := [.«邮件申请»] },
    express .user .effect .provider [.«不能重新激活», .«不能找回信息»]
      { required := [.«已注销»] }]

-- 4.3@2559 · 联动注销
def paragraph_2559 : Clause :=
  clause 2559 "4.3@2559" "7829f29560ede747" [
    express .provider .possibility .user [.«同步注销关联账号»]
      { required := [.«申请注销», .«关联版本»] }]
    (sources := [2317])
    (needs := ["统一账号整合公告@CA", "品牌过渡公告@CB"])

-- 4.3@2634 · 注销程序
def paragraph_2634 : Clause :=
  clause 2634 "4.3@2634" "e2599177ca1efedb" [
    express .user .duty .provider [.«确保本人按约创建», .«依注销流程»]
      { required := [.«申请注销»] },
    express .user .duty .provider [.«知悉同意注销须知»]
      { required := [.«终止使用账号服务»] }]
    (sources := [2317])
    (needs := ["注销须知"])

-- 4.4 · 账号信息
def art4_4 : Clause :=
  clause 2737 "4.4" "bc3637a6bdd31de0" [
    express .user .duty .provider [.«资料合法合规», .«遵守平台规范»]
      { required := [.«设置账号资料»] },
    express .user .ban .provider [.«违法不良资料», .«恶意注册»],
    express .user .ban .provider [.«借名开户»]
      { excluded := [.«他人许可»] },
    express .provider .power .user [.«审核资料»]
      { required := [.«提交资料»] },
    express .user .duty .provider [.«遵守法律法规»]
      { alternatives := [.«注册», .«使用账号»] },
    express .user .ban .provider [.«侵害国家利益», .«侵害他人权益», .«损害社会道德»]
      { alternatives := [.«注册», .«使用账号»] }]
    (needs := ["平台账号规则"])

-- 4.5 · 账号让与
def art4_5 : Clause :=
  clause 2972 "4.5" "260e1bdff9a148a1" [
    express .user .duty .provider [.«本人使用账号»],
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«出售账号», .«授权他人使用账号»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停账号服务», .«立即终止账号服务», .«永久禁用账号»]
      { alternatives := [.«发现非初始注册人», .«合理怀疑非本人»] }]

-- 4.6 · 凭证保管
def art4_6 : Clause :=
  clause 3107 "4.6" "8be9f9627d4adad1" [
    express .user .duty .provider [.«保护凭证安全», .«保密»],
    express .user .ban .provider [.«透露账号密码», .«透露验证码»],
    express .user .liability .provider [.«账号名下自身行为责任»]
      { required := [.«以注册账号活动»] },
    express .user .duty .provider [.«立即通知公司»]
      { alternatives := [.«发现未授权使用», .«发现安全漏洞»] }]

-- 4.7 · 账号申诉
def art4_7 : Clause :=
  clause 3284 "4.7" "171e1a1b7fe6f22b" [
    express .user .permission .provider [.«申诉找回»]
      { alternatives := [.«账号丢失», .«遗忘密码», .«验证码泄露»] },
    express .provider .effect .user [.«仅比对验证记录», .«无法识别真正持有人»]
      { required := [.«找回申诉»] },
    express .user .duty .provider [.«妥善保管账号密码», .«保管验证码»],
    express .user .duty .provider [.«安全退出»]
      { required := [.«使用完毕»] },
    express .user .liability .provider [.«自担凭证损失»]
      { required := [.«被盗丢失或泄露»],
        alternatives := [.«用户自身原因», .«不可抗因素»] }]

-- 4.8 · 身份材料
def art4_8 : Clause :=
  clause 3477 "4.8" "4f49e74e55ae8102" [
    express .user .duty .provider [.«确保身份信息真实»]
      { alternatives := [.«注册», .«使用账号», .«管理账号»] },
    express .user .duty .provider [.«真实材料», .«准确材料», .«合法材料», .«有效材料», .«提供必要信息»]
      { alternatives := [.«注册», .«管理账号»] },
    express .user .duty .provider [.«完成实名», .«及时更新资料»]
      { required := [.«需实名功能»] },
    express .provider .power .user [.«拒绝相关功能»]
      { alternatives := [.«资料不准», .«信息失实», .«资料不规范», .«有理由存疑»] },
    express .user .possibility .provider [.«部分功能受限», .«无法使用服务»]
      { alternatives := [.«资料不准», .«信息失实», .«资料不规范», .«有理由存疑»] }]

-- 4.9 · 资料修改
def art4_9 : Clause :=
  clause 3744 "4.9" "1ecd234420dae9e2" [
    express .user .permission .provider [.«浏览身份信息», .«修改身份信息»]
      { required := [.«已注册», .«已登录», .«必要身份验证»] },
    express .provider .possibility .user [.«禁改初始信息», .«禁改验证信息»]
      { required := [.«安全识别需要»] }]

-- 4.10 · 闲置回收
def art4_10 : Clause :=
  clause 3863 "4.10" "d5d7a6cc70643619" [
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

-- 4.10@4053 · 重新注册
def paragraph_4053 : Clause :=
  clause 4053 "4.10@4053" "a13a5ddb621ab1ef" [
    express .user .permission .provider [.«注册新账号后使用»]
      { required := [.«账号被收回»] },
    express .user .effect .provider [.«适用本协议»]
      { required := [.«回收后新账号使用»] }]
    (sources := [3863])

-- 4.11 · 平台处置
def art4_11 : Clause :=
  clause 4112 "4.11" "ae67be0a52c96eff" [
    express .provider .power .user [.«随时禁用账号», .«删除机器人», .«阻止第三方发布分发»]
      { alternatives := [.«平台认为违约», .«平台认为可能损害服务», .«平台认为侵犯第三方», .«平台认为违法»] },
    express .provider .possibility .user [.«协同管理»],
    express .provider .possibility .user [.«影响关联版本»]
      { required := [.«本端因违约受罚»] },
    express .provider .possibility .user [.«影响本端»]
      { required := [.«关联端因违约受罚»] }]
    (needs := ["关联版本规则"])

def account : List Clause := [
  art4_1,
  paragraph_1779,
  paragraph_1983,
  art4_2,
  paragraph_2282,
  art4_3,
  paragraph_2559,
  paragraph_2634,
  art4_4,
  art4_5,
  art4_6,
  art4_7,
  art4_8,
  art4_9,
  art4_10,
  paragraph_4053,
  art4_11]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
