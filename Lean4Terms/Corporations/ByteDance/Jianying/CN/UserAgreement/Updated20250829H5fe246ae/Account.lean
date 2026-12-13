import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 3.1 · 第三方账号注册
def art3_1 : Clause :=
  clause 2047 "3.1" "6cc2c6dc039542a5" [
    express .user .permission .provider [.«第三方账号注册», .«第三方登录»]
      { required := [.«合法持有账号»],
        excluded := [.«第三方限制或禁止»] },
    express .user .duty .provider [.«保证上游实名合规»]
      { required := [.«第三方登录»] }]

-- 3.2 · 使用部分功能
def art3_2 : Clause :=
  clause 2186 "3.2" "9240c9b5fa7f563c" [
    express .user .permission .provider [.«使用部分功能»]
      { required := [.«未登录»] },
    express .user .duty .provider [.«注册或登录», .«完成实名»]
      { required := [.«使用特定功能前»] }]

-- 3.3 · 设置账号信息
def art3_3 : Clause :=
  clause 2287 "3.3" "003f17ed4c1799c0" [
    express .user .permission .provider [.«设置账号信息»],
    express .user .ban .provider [.«冒名注册», .«仿冒账号信息»]
      { excluded := [.«他人明示书面许可»] },
    express .user .ban .provider [.«混淆账号归属», .«侵犯他人权益»],
    express .provider .power .user [.«审核账号信息»],
    express .provider .power .user [.«警示», .«限期改正», .«重置账号信息», .«限制账号功能», .«暂停使用», .«关闭账号», .«禁止重新注册»]
      { required := [.«账号信息违规»] }]

-- 3.4 · 仅限本人账号使用
def art3_4 : Clause :=
  clause 2558 "3.4" "e1b65e825857b643" [
    express .user .duty .provider [.«仅限本人账号使用»],
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«售卖账号», .«授权他人使用账号»],
    express .provider .effect .user [.«限制登录设备数», .«限制同时在线数»],
    express .provider .power .user [.«限制登录», .«限制使用», .«中断账号服务», .«终止账号服务»]
      { alternatives := [.«超出设备限制», .«合理认定非注册人»] }]

-- 3.5 · 提供真实合法有效资料
def art3_5 : Clause :=
  clause 2721 "3.5" "3024c4ccd0aeaf30" [
    express .user .duty .provider [.«提供真实合法有效资料»]
      { alternatives := [.«注册中», .«使用账号»] },
    express .user .duty .provider [.«及时更新注册信息»]
      { required := [.«注册信息变更»] },
    express .provider .power .user [.«要求更正补充», .«拒绝服务»]
      { alternatives := [.«资料不合规», .«合理怀疑资料不合规»] },
    express .user .possibility .provider [.«无法修改初始资料»]]

-- 3.6 · 保持凭证安全
def art3_6 : Clause :=
  clause 2912 "3.6" "0ef052f897d990fe" [
    express .user .duty .provider [.«保持凭证安全»],
    express .user .liability .provider [.«承担账号活动责任»]
      { required := [.«账号下活动»] },
    express .user .permission .provider [.«申诉找回»]
      { required := [.«账号丢失»] },
    express .provider .effect .user [.«仅验证材料一致性», .«不验证实际权属»]
      { required := [.«申诉找回»] },
    express .user .liability .provider [.«承担盗号损失»]
      { required := [.«自身原因致盗用»] },
    express .user .duty .provider [.«立即通知», .«保护账号»]
      { alternatives := [.«发现冒用», .«发现安全事件»] }]

-- 3.7 · 统一账号引导
def art3_7 : Clause :=
  clause 3172 "3.7" "6b59f094f43ee082" []
    (reason := "统一账号引导")

-- 3.7.1 · 账号通用
def art3_7_1 : Clause :=
  clause 3183 "3.7.1" "a06e8b1a0f414659" [
    express .provider .effect .user [.«账号通用», .«关联版本同步发布内容»]
      { excluded := [.«另有说明»] },
    express .user .duty .provider [.«遵守关联版本协议及规则»]
      { required := [.«登录并使用关联版本»] },
    express .provider .priority .user [.«关联版本优先»]
      { required := [.«登录并使用关联版本», .«规则不一致»] }
      (takesPriority := ["关联版本协议及规则"])]
    (needs := ["关联版本协议及规则"])

-- 3.7.2 · 剪映账号登录即梦
def art3_7_2 : Clause :=
  clause 3352 "3.7.2" "f1454f9a8072a61a" [
    express .user .permission .provider [.«剪映账号登录即梦»],
    express .provider .duty .user [.«同步账号资料»]
      { required := [.«登录并使用即梦»] },
    express .provider .duty .user [.«同步其他信息»]
      { required := [.«登录并使用即梦», .«用户授权»] },
    express .user .possibility .provider [.«无法发布内容», .«无法使用生成式功能»]
      { required := [.«拒绝提供手机号»] }]

-- 3.8 · 账号自动同步至其他产品
def art3_8 : Clause :=
  clause 3725 "3.8" "7b93ea36d029258a" [
    express .provider .permission .user [.«账号自动同步至其他产品»]
      { required := [.«发布内容»] },
    express .provider .possibility .user [.«同步公开资料»]
      { required := [.«发布内容»] }]

-- 3.9 · 跨版本协同处罚
def art3_9 : Clause :=
  clause 3818 "3.9" "f2267c79bd237b43" [
    express .provider .possibility .user [.«跨版本协同处罚»]
      { alternatives := [.«本版本受处罚», .«关联版本受处罚»] }]

-- 3.10 · 申请注销
def art3_10 : Clause :=
  clause 3926 "3.10" "9713d5b31c28bf06" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«本人账号»] },
    express .user .ban .provider [.«申请注销»]
      { excluded := [.«本人账号»] },
    express .user .duty .provider [.«核验账号权属»]
      { required := [.«申请注销»] },
    express .provider .duty .user [.«删除或匿名化等处理»]
      { required := [.«已注销»],
        excluded := [.«另有保存处理规定»] },
    express .user .effect .provider [.«不能再登录», .«不能恢复账号内容», .«即梦及关联版本不可登录»]
      { required := [.«已注销»] },
    express .user .liability .provider [.«承担注销前行为责任»]
      { required := [.«已注销», .«注销前行为»] }]
    (needs := ["账号注销删除协议"])

-- 3.11 · 冻结账号
def art3_11 : Clause :=
  clause 4181 "3.11" "6f1dd00323989b97" [
    express .provider .power .user [.«冻结账号», .«收回账号»]
      { required := [.«已注册», .«超过六个月», .«连续未登录», .«连续未使用»] } (reading := .separateIdle),
    express .provider .power .user [.«冻结账号», .«收回账号»]
      { required := [.«已注册», .«超过六个月», .«未联合登录使用»] } (reading := .jointIdle),
    express .user .possibility .provider [.«无法登录»]
      { alternatives := [.«已冻结», .«已收回»] },
    express .user .effect .provider [.«记录不可恢复»]
      { required := [.«已收回»] },
    express .provider .duty .user [.«事前适当提示»]
      { required := [.«闲置处置拟实施»] },
    express .provider .duty .user [.«冻结或收回»]
      { required := [.«闲置处置拟实施», .«已发提示», .«已收提示»],
        excluded := [.«按提示操作»] }]

def account : List Clause := [
    art3_1,
    art3_2,
    art3_3,
    art3_4,
    art3_5,
    art3_6,
    art3_7,
    art3_7_1,
    art3_7_2,
    art3_8,
    art3_9,
    art3_10,
    art3_11]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
