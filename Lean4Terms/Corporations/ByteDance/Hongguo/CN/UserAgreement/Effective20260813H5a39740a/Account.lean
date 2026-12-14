import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 2.1 · 注册渠道
def art2_1 : Clause :=
  clause 2191 "2.1" "eadf6d4cdd3ddd9c" [
    express .provider .duty .user [.«提供注册渠道»],
    express .user .permission .provider [.«手机号注册», .«其他允许方式注册»],
    express .user .permission .provider [.«第三方账号注册», .«第三方账号登录»]
      { required := [.«合法持有账号», .«提供登录功能»],
        excluded := [.«第三方限制», .«第三方禁止»] },
    express .user .duty .provider [.«第三方账号实名», .«确保合法»]
      { required := [.«第三方登录»] },
    express .user .effect .provider [.«适用本协议»]
      { required := [.«第三方登录»] },
    express .provider .effect .user [.«注册账号为凭证»]
      { required := [.«已注册»] }]
    (needs := ["第三方登录限制"])

-- 2.2 · 游客与认证
def art2_2 : Clause :=
  clause 2426 "2.2" "5af4402868fda3a4" [
    express .user .permission .provider [.«游客使用»]
      { excluded := [.«已注册»] },
    express .user .possibility .provider [.«部分功能受限»]
      { excluded := [.«已注册»] },
    express .user .duty .provider [.«完成实名», .«登录账号»]
      { alternatives := [.«需实名功能», .«发布», .«评论»] },
    express .provider .power .user [.«拒绝相关功能»]
      { alternatives := [.«资料不规范», .«资料不合要求»] },
    express .user .possibility .provider [.«部分功能受限», .«无法使用服务»]
      { alternatives := [.«资料不规范», .«资料不合要求»] }]

-- 2.3 · 账号资料及身份标识
def art2_3 : Clause :=
  clause 2653 "2.3" "73cc1f99be804623" [
    express .user .permission .provider [.«自设资料»],
    express .user .ban .provider [.«借名开户», .«仿冒资料»]
      { excluded := [.«他人明示书面许可»] },
    express .user .ban .provider [.«混淆所有人», .«损害他人权益»],
    express .provider .power .user [.«审核资料»]
      { required := [.«提交资料»] },
    express .provider .power .user [.«警示», .«限期改正», .«重置资料», .«限制功能», .«暂停账号», .«关闭账号», .«禁止重注册»]
      { required := [.«资料不合规»] },
    express .user .ban .provider [.«违法不良资料», .«侵害国家利益», .«损害社会道德»]]

-- 2.4 · 非本人使用
def art2_4 : Clause :=
  clause 3002 "2.4" "9fc16bd2fd0f4cdb" [
    express .user .duty .provider [.«本人使用账号»],
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«出售账号», .«授权他人使用账号»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停账号服务», .«立即终止账号服务», .«注销账号»]
      { required := [.«合理怀疑非本人»] },
    express .provider .disclaimer .user [.«非本人处置责任»]
      { required := [.«因非本人处置»] },
    express .user .liability .provider [.«数据清空丢失等损失»]
      { required := [.«因非本人处置»] }]

-- 2.5 · 凭证保管和异常处理
def art2_5 : Clause :=
  clause 3187 "2.5" "3ed26cced2d1ca15" [
    express .user .duty .provider [.«保护凭证安全», .«保密»],
    express .user .liability .provider [.«承担账号行为责任»]
      { required := [.«账号行为»] },
    express .user .permission .provider [.«申诉找回»]
      { alternatives := [.«账号丢失»] },
    express .provider .effect .user [.«仅比对验证记录», .«无法识别真正持有人»]
      { required := [.«找回申诉»] },
    express .user .liability .provider [.«自担凭证损失»]
      { required := [.«自身原因致丢失»] },
    express .user .duty .provider [.«立即通知»]
      { alternatives := [.«发现冒用», .«发现安全漏洞»] }]

-- 2.6 · 资料更正
def art2_6 : Clause :=
  clause 3449 "2.6" "ae924b49111f9651" [
    express .user .duty .provider [.«真实材料», .«准确材料», .«合法材料», .«有效材料», .«提供必要信息»]
      { alternatives := [.«注册», .«使用账号», .«管理账号»] },
    express .user .duty .provider [.«填写真实身份»]
      { required := [.«特定功能»] },
    express .user .duty .provider [.«完成实名»]
      { required := [.«实名必要»] },
    express .user .duty .provider [.«及时更新资料»]
      { required := [.«资料变化»] },
    express .provider .power .user [.«拒绝相关功能»]
      { alternatives := [.«信息失实», .«资料不规范», .«资料不合要求», .«资料不准», .«信息不合法», .«有理由存疑»] },
    express .user .possibility .provider [.«部分功能受限»]
      { alternatives := [.«信息失实», .«资料不规范», .«资料不合要求», .«资料不准», .«信息不合法», .«有理由存疑»] },
    express .provider .power .user [.«要求更正», .«要求补充», .«拒绝服务»]
      { alternatives := [.«资料不准», .«信息失实», .«信息不合法», .«有理由存疑»] },
    express .provider .possibility .user [.«禁改初始信息», .«禁改实名信息», .«禁改验证信息»]
      { required := [.«安全识别需要»] }]

-- 2.7 · 关联同步
def art2_7 : Clause :=
  clause 3845 "2.7" "49c7b9a4b4d7f50b" [
    express .provider .possibility .user [.«以本账号或关联账号自动同步发布»]
      { required := [.«发布», .«公司或关联方运营»] },
    express .provider .possibility .user [.«同步公开资料»]
      { required := [.«自动同步»] }]
    (needs := ["红果漫剧与番茄视频创作平台规则"])

-- 2.8 · 注销核验
def art2_8 : Clause :=
  clause 3994 "2.8" "a6ea34b8a15efc14" [
    express .user .permission .provider [.«申请注销»]
      { required := [.«本人账号»] },
    express .user .ban .provider [.«申请注销»]
      { excluded := [.«本人账号»] },
    express .user .duty .provider [.«权属核验»]
      { required := [.«申请注销»] },
    express .provider .duty .user [.«删除或匿名化等处理»]
      { required := [.«已注销»],
        excluded := [.«法律规范另定»] },
    express .provider .effect .user [.«不能再登录», .«不能找回信息»]
      { required := [.«已注销»] },
    express .user .liability .provider [.«承担注销前行为责任»]
      { required := [.«已注销», .«注销前行为»] }]
    (needs := ["注销协议"])

-- 2.8@4207 · 注销路径
def paragraph_4207 : Clause :=
  clause 4207 "2.8@4207" "8e0ba673042023c4" [
    express .user .duty .provider [.«客户端安全设置按提示注销»]
      { required := [.«申请注销»] }]
    (sources := [3994])

-- 2.9 · 收回账号
def art2_9 : Clause :=
  clause 4265 "2.9" "df0c7649b0d27952" [
    express .provider .power .user [.«收回账号»]
      { required := [.«已注册»],
        alternatives := [.«未及时初次登录使用», .«连续超过六月未登录使用», .«其他闲置事由»] },
    express .provider .duty .user [.«事前适当提示»]
      { required := [.«拟收回账号»] },
    express .provider .duty .user [.«收回账号»]
      { required := [.«已收提示», .«提示后指定期限届满», .«期间未登录», .«期间未使用»] },
    express .user .possibility .provider [.«无法登录使用»]
      { required := [.«账号被收回»] },
    express .user .effect .provider [.«设置不可恢复», .«使用记录不可恢复»]
      { required := [.«账号被收回»] }]
    (needs := ["提示给定期限"])

-- 2.9@4465 · 重新注册
def paragraph_4465 : Clause :=
  clause 4465 "2.9@4465" "1d24313a9309e9f3" [
    express .user .permission .provider [.«注册新账号后使用»]
      { required := [.«账号被收回»] },
    express .user .effect .provider [.«适用本协议»]
      { required := [.«回收后新账号使用»] }]
    (sources := [4265])

def account : List Clause := [
  art2_1,
  art2_2,
  art2_3,
  art2_4,
  art2_5,
  art2_6,
  art2_7,
  art2_8,
  paragraph_4207,
  art2_9,
  paragraph_4465]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
