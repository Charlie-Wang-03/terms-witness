import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 6.1 · 提供生成及合成功能
def art6_1 : Clause :=
  clause 6787 "6.1" "5b7ea6c4a942b6d4" [
    express .provider .effect .user [.«提供生成及合成功能»]]

-- 6.2 · 提交输入
def art6_2 : Clause :=
  clause 6864 "6.2" "1561651626201896" [
    express .user .permission .provider [.«提交输入»]
      { required := [.«使用AI功能»] },
    express .user .duty .provider [.«自有或获含转授权许可», .«确保合法», .«确保不侵权», .«遵守公序良俗»]
      { required := [.«提交输入»] },
    express .user .effect .provider [.«输出财产权益归用户»]
      { required := [.«法律允许», .«存在输出权益»],
        excluded := [.«平台原有权益»] },
    express .provider .effect .user [.«保留原有权益»]
      { required := [.«平台原有权益»],
        alternatives := [.«输入含平台内容», .«输出含平台内容»] }]
    (needs := ["功能展示"])

-- 6.3 · 尊重隐私道德
def art6_3 : Clause :=
  clause 7232 "6.3" "368e0543ceb8ca6d" [
    express .user .duty .provider [.«尊重隐私道德», .«保护数据安全», .«确保合法», .«具有原权或合法授权»]
      { required := [.«使用AI功能»] },
    express .user .ban .provider [.«输入未授权信息», .«分享未授权信息», .«侵犯他人权益», .«假冒侵权», .«生成制作发布传播违法信息»]
      { required := [.«使用AI功能»] }]

-- 6.4 · 添加提示标识
def art6_4 : Clause :=
  clause 7506 "6.4" "699f4eda4059e53d" [
    express .provider .power .user [.«添加提示标识»]
      { required := [.«生成制作发布传播易混淆内容»] },
    express .user .duty .provider [.«阅读标识要求»]
      { required := [.«生成制作发布传播易混淆内容»] },
    express .user .ban .provider [.«遮挡标识», .«涂抹标识», .«修改标识», .«删除标识»]
      { required := [.«平台添加标识»] },
    express .user .liability .provider [.«承担混淆责任»]
      { required := [.«缺显式标识致混淆»] }]
    (needs := ["标识办法", "强制标准"])

-- 6.5 · 功能局限引导
def art6_5 : Clause :=
  clause 7793 "6.5" "d575aeb0e84e689f" []
    (reason := "功能局限引导")

-- 6.5@7809 · 知悉并同意局限
def art6_5_7809 : Clause :=
  clause 7809 "6.5@7809" "d9e9ea7b20ac1802" [
    express .user .duty .provider [.«知悉并同意局限»]
      { required := [.«继续使用AI»] }]

-- 6.5.1 · 保证输出真实准确可靠
def art6_5_1 : Clause :=
  clause 7897 "6.5.1" "9c1416d4a8c10d2b" [
    express .provider .disclaimer .user [.«保证输出真实准确可靠»],
    express .user .duty .provider [.«评估验证输出准确性»]
      { required := [.«使用输出»] },
    express .user .advice .provider [.«咨询专业人士»]
      { required := [.«重大事项»] },
    express .user .liability .provider [.«承担输出使用风险及责任»]
      { required := [.«使用输出»] }]

-- 6.5.2 · 过滤不当输出
def art6_5_2 : Clause :=
  clause 8190 "6.5.2" "5cedc42061d7ca6f" [
    express .provider .effort .user [.«过滤不当输出»],
    express .user .advice .provider [.«及时反馈»]
      { required := [.«遇到不当输出»] },
    express .provider .duty .user [.«持续优化»]
      { required := [.«收到反馈»] }]

-- 6.5.3 · 遵守法律
def art6_5_3 : Clause :=
  clause 8308 "6.5.3" "eecd06cd534d15cb" [
    express .user .duty .provider [.«遵守法律», .«遵守平台规则»]
      { required := [.«使用AI功能»] },
    express .user .liability .provider [.«承担违法责任»]
      { required := [.«自身违法»] },
    express .user .liability .provider [.«承担输出判断风险»]
      { required := [.«使用输出»] }]
    (needs := ["平台规则"])

-- 6.5.4 · 按现状提供AI
def art6_5_4 : Clause :=
  clause 8559 "6.5.4" "af97f2fa004e5f71" [
    express .provider .effect .user [.«按现状提供AI»],
    express .provider .disclaimer .user [.«直接间接等损失»]
      { required := [.«使用AI功能»] },
    express .provider .effect .user [.«责任限于AI期间支付费用»]
      { required := [.«使用AI功能»],
        excluded := [.«法律另有规定»] }]

-- 6.5.5 · 输出不代表平台立场
def art6_5_5 : Clause :=
  clause 8805 "6.5.5" "0770a95cb74ade6e" [
    express .provider .effect .user [.«输出不代表平台立场»],
    express .user .permission .provider [.«反馈», .«邮件联系»]
      { alternatives := [.«疑问意见建议», .«需要帮助»] }]

def generation : List Clause := [
    art6_1,
    art6_2,
    art6_3,
    art6_4,
    art6_5,
    art6_5_7809,
    art6_5_1,
    art6_5_2,
    art6_5_3,
    art6_5_4,
    art6_5_5]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
