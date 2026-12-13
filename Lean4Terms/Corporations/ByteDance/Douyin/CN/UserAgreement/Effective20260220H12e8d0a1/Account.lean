import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 3.1 · 注册与登录凭证
def art3_1 : Clause :=
  clause 1932 "3.1" "67c87ed436502531" [
    express .provider .duty .user [.«提供注册渠道»],
    express .user .permission .provider [.«手机号注册», .«其他允许方式注册»],
    express .user .permission .provider [.«第三方账号注册», .«第三方账号登录»]
      { required := [.«合法持有账号», .«提供登录功能»],
        excluded := [.«第三方限制», .«第三方禁止»] },
    express .user .duty .provider [.«第三方账号实名», .«确保合法»]
      { required := [.«第三方登录»] },
    express .user .permission .provider [.«设置密码»]
      { required := [.«已注册», .«密码安全»] },
    express .provider .effect .user [.«账号密码为凭证»]
      { required := [.«已注册»] }]
    (needs := ["第三方登录限制"])

-- 3.2 · 游客功能与实名条件
def art3_2 : Clause :=
  clause 2151 "3.2" "13df35a696c6f3f6" [
    express .user .permission .provider [.«游客使用»]
      { excluded := [.«已登录»] },
    express .provider .effect .user [.«游客功能有限»]
      { excluded := [.«已登录»] },
    express .user .duty .provider [.«注册或登录», .«完成实名»]
      { required := [.«需实名功能»] }]

-- 3.3 · 账号资料及身份标识
def art3_3 : Clause :=
  clause 2262 "3.3" "eaa167f1a834352b" [
    express .user .permission .provider [.«自设资料»],
    express .user .ban .provider [.«借名开户», .«仿冒资料»]
      { excluded := [.«他人明示书面许可»] },
    express .user .ban .provider [.«混淆所有人», .«损害他人权益»],
    express .provider .power .user [.«审核资料»]
      { required := [.«提交资料»] },
    express .provider .power .user [.«警示», .«限期改正», .«重置资料», .«限制功能», .«暂停账号», .«关闭账号»,
        .«禁止重注册»]
      { required := [.«资料不合规»] }]

-- 3.4 · 出借与转移账号
def art3_4 : Clause :=
  clause 2533 "3.4" "66a14f5429441c32" [
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«出售账号»,
        .«授权他人使用账号»],
    express .provider .power .user [.«暂停服务», .«终止服务»]
      { required := [.«合理怀疑非本人»] }]

-- 3.5 · 身份资料真实及更新
def art3_5 : Clause :=
  clause 2638 "3.5" "06e6a13ae582acf5" [
    express .user .duty .provider [.«真实材料», .«准确材料», .«合法材料», .«有效材料», .«提供必要信息»]
      { alternatives := [.«注册», .«使用账号»] },
    express .user .duty .provider [.«及时更新资料»]
      { required := [.«资料变化»] },
    express .provider .power .user [.«要求更正», .«要求补充», .«拒绝服务»]
      { alternatives := [.«信息失实», .«信息不合法», .«有理由存疑»] },
    express .provider .possibility .user [.«禁改初始信息», .«禁改实名信息», .«禁改验证信息»]
      { required := [.«安全识别需要»] }]

-- 3.6 · 凭证保管和异常处理
def art3_6 : Clause :=
  clause 2843 "3.6" "1d59bf4f668d2294" [
    express .user .duty .provider [.«保护凭证安全», .«保密»],
    express .user .liability .provider [.«承担账号行为责任»]
      { required := [.«账号行为»] },
    express .user .permission .provider [.«申诉找回»]
      { alternatives := [.«账号丢失», .«忘记密码»] },
    express .provider .effect .user [.«仅比对验证记录», .«无法识别真正持有人»]
      { required := [.«找回申诉»] },
    express .user .liability .provider [.«自担凭证损失»]
      { required := [.«自身原因致丢失»] },
    express .user .duty .provider [.«立即通知», .«保护账号»]
      { alternatives := [.«发现冒用», .«发现安全漏洞»] }]

-- 3.7 · 关联版本同号和同步
def art3_7 : Clause :=
  clause 3119 "3.7" "31e3225cbbda40f1" [
    express .provider .effect .user [.«统一账号», .«账号通用»]
      { required := [.«关联版本»],
        excluded := [.«特别说明»] },
    express .provider .duty .user [.«关联版本同步»]
      { required := [.«发布», .«关联版本»],
        excluded := [.«特别说明»] },
    express .user .duty .provider [.«同时遵守关联版本规则»]
      { required := [.«登录并使用关联版本»] },
    express .provider .priority .user [.«关联规则优先»]
      { required := [.«登录并使用关联版本», .«同一事项冲突»] }
      (takesPriority := ["关联版本协议与规则"])]
    (needs := ["关联版本协议与规则"])

-- 3.8 · 跨产品凭证使用
def art3_8 : Clause :=
  clause 3286 "3.8" "63df12ad596f46c9" [
    express .user .permission .provider [.«跨产品登录»]
      { required := [.«支持抖音登录»] },
    express .user .duty .provider [.«遵守实际提供方条款»]
      { required := [.«跨产品登录且使用»] }]
    (needs := ["其他实际提供方协议"])

-- 3.9 · 跨端同步及公开资料
def art3_9 : Clause :=
  clause 3393 "3.9" "d2e9c6768038eb4e" [
    express .provider .permission .user [.«自动同步»]
      { required := [.«发布», .«平台运营其他产品»] },
    express .provider .possibility .user [.«同步公开资料»]
      { required := [.«自动同步»] }]

-- 3.10 · 协同管理
def art3_10 : Clause :=
  clause 3486 "3.10" "602f74d0b790e56d" [
    express .provider .possibility .user [.«协同管理»],
    express .provider .possibility .user [.«影响关联版本»]
      { required := [.«本端因违约受罚»] },
    express .provider .possibility .user [.«影响本端»]
      { required := [.«关联端因违约受罚»] }]

-- 3.11 · 本人注销与后续处理
def art3_11 : Clause :=
  clause 3595 "3.11" "a00e0b2693a8e177" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«本人账号»] },
    express .user .ban .provider [.«申请注销»]
      { excluded := [.«本人账号»] },
    express .user .duty .provider [.«安全核验»]
      { required := [.«申请注销»] },
    express .provider .duty .user [.«删除或匿名化等处理»]
      { required := [.«已注销»],
        excluded := [.«注销须知另定», .«法律规范另定»] },
    express .provider .effect .user [.«不能再登录», .«不能找回信息»]
      { required := [.«已注销»] },
    express .user .liability .provider [.«承担注销前行为责任»]
      { required := [.«已注销», .«注销前行为»] }]
    (needs := ["注销须知"])

-- 3.12 · 长期未用与账号处置
def art3_12 : Clause :=
  clause 3805 "3.12" "53ff0366a63ed745" [
    express .provider .power .user [.«冻结账号», .«收回账号»]
      { required := [.«已注册», .«超过六个月», .«连续未登录», .«连续未使用»] } (reading := .separateIdle),
    express .provider .power .user [.«冻结账号», .«收回账号»]
      { required := [.«已注册», .«超过六个月», .«未联合登录使用»] } (reading := .jointIdle),
    express .provider .duty .user [.«事前适当提示»]
      { required := [.«闲置处置拟实施»] },
    express .provider .duty .user [.«冻结或收回»]
      { required := [.«闲置处置拟实施», .«已发提示», .«已收提示»],
        excluded := [.«按提示操作»] },
    express .provider .possibility .user [.«无法登录»]
      { alternatives := [.«已冻结», .«已收回»] },
    express .provider .effect .user [.«记录不可恢复»]
      { required := [.«已收回»] }]

def account : List Clause := [
  art3_1, art3_2, art3_3, art3_4, art3_5,
  art3_6, art3_7, art3_8, art3_9, art3_10,
  art3_11, art3_12]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
