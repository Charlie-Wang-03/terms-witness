import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- @452 · 欢迎语
def paragraph_452 : Clause :=
  clause 452 "@452" "7f3c5e78ccb84fe2" []
    (reason := "问候")

-- @469 · 服务主体
def paragraph_469 : Clause :=
  clause 469 "@469" "ecf2594c97ede52f" [
    express .user .permission .provider [.«创建智能体», .«创建应用或软件», .«使用官方智能体模板工作流»],
    express .provider .effect .user [.«网页应用及接口», .«创新形态接入»],
    express .external .effect .user [.«火山引擎提供云存储»]
      { required := [.«云存储服务»] }]

-- @799 · 个人订阅
def paragraph_799 : Clause :=
  clause 799 "@799" "e6fb1288ba231e9e" [
    express .provider .effect .user [.«订阅由公司或火山或飞书提供»]
      { required := [.«订阅版»] },
    express .provider .effect .user [.«由公司提供»]
      { required := [.«使用个人订阅版»] },
    express .user .duty .provider [.«阅读同意个人订阅协议»]
      { required := [.«使用个人订阅版»] }]
    (needs := ["个人订阅版专用协议@LP"])

-- @1016 · 团队订阅
def paragraph_1016 : Clause :=
  clause 1016 "@1016" "dfa4b961a6629b5d" [
    express .provider .effect .user [.«由公司提供»]
      { required := [.«通过公司购买团队版»] },
    express .user .duty .provider [.«阅读同意团队协议»]
      { required := [.«通过公司购买团队版»] },
    express .external .effect .user [.«飞书提供并收费»]
      { required := [.«通过飞书购买飞书订阅»] },
    express .user .duty .external [.«与飞书签约付款»]
      { required := [.«通过飞书购买飞书订阅»] }]
    (sources := [799])
    (needs := ["团队订阅版专用协议", "飞书协议"])

-- @1253 · 企业订阅
def paragraph_1253 : Clause :=
  clause 1253 "@1253" "613d55d054354cf0" [
    express .external .effect .user [.«火山引擎提供并收费»]
      { required := [.«指定火山订阅»] },
    express .user .duty .external [.«阅读同意火山专用条款»]
      { required := [.«指定火山订阅»] }]
    (sources := [799])
    (needs := ["火山引擎轻量版订阅版专用条款"])

-- @1368 · 账号关联
def paragraph_1368 : Clause :=
  clause 1368 "@1368" "38e1be338e83b6be" [
    express .user .permission .provider [.«查看关联状态», .«发起关联»]
      { required := [.«双端注册», .«同一豆包飞书账号»] },
    express .user .effect .provider [.«关联不可撤销», .«视为已阅读同意TRAE用户协议», .«视为已阅读同意自动续费规则»]
      { required := [.«完成关联»] }]
    (needs := ["TRAE用户协议@TRC", "自动续费服务规则"])

-- @1545 · 争议分流
def paragraph_1545 : Clause :=
  clause 1545 "@1545" "331ae35134aa1fd0" [
    express .parties .effect .user [.«适用火山专用及相关协议»]
      { required := [.«火山订阅争议»] },
    express .parties .effect .user [.«适用飞书相关协议»]
      { required := [.«飞书订阅争议»] },
    express .user .duty .external [.«与火山引擎沟通解决»]
      { required := [.«火山订阅争议»] },
    express .user .duty .external [.«与飞书沟通解决»]
      { required := [.«飞书订阅争议»] },
    express .user .effect .provider [.«放弃向公司索赔请求»]
      { alternatives := [.«火山订阅争议», .«飞书订阅争议»] }]
    (sources := [1016, 1253])
    (needs := ["火山引擎订阅版及其他条款", "飞书协议"])

-- @1837 · 访问约束
def paragraph_1837 : Clause :=
  clause 1837 "@1837" "a6961dfd1bcd5f93" [
    express .parties .effect .user [.«注册登录属于使用», .«涵盖模型工具文档等服务»]]

-- @1955 · 重要提示
def paragraph_1955 : Clause :=
  clause 1955 "@1955" "ac006706d68a06a2" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .duty .user [.«重点免责加粗提示»]]

-- @2069 · 同意及拒绝
def paragraph_2069 : Clause :=
  clause 2069 "@2069" "15c1d4a0ebfed8e8" [
    express .provider .effect .user [.«不能提供完整服务»]
      { required := [.«不同意»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«不同意»] },
    express .user .effect .provider [.«视为已理解», .«接受主协议及其他规则»]
      { alternatives := [.«自主同意», .«使用»] },
    express .provider .possibility .user [.«发布指南政策程序»],
    express .provider .effect .user [.«平台规则并入»]
      { required := [.«规范正式发布»] },
    express .user .ban .provider [.«访问服务», .«使用服务»]
      { required := [.«不同意本协议及相关规则»] }]
    (needs := ["隐私政策", "数据处理协议", "使用须知", "账号服务须知", "其他操作规则"])

-- @2288 · 反馈
def paragraph_2288 : Clause :=
  clause 2288 "@2288" "49832852c3318f09" [
    express .user .permission .provider [.«端内反馈投诉»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- @2327 · 服务升级
def paragraph_2327 : Clause :=
  clause 2327 "@2327" "00251355cc98a07b" [
    express .provider .duty .user [.«不定期提供更新或变更»]
      { alternatives := [.«体验需要», .«安全需要»] },
    express .provider .duty .user [.«适当提示更新»]
      { required := [.«更新或变更», .«提示可行»] }]

-- @2424 · 停用与限制
def paragraph_2424 : Clause :=
  clause 2424 "@2424" "ecd1cb2f140a4d93" [
    express .user .permission .provider [.«随时停用»],
    express .provider .possibility .user [.«随时停供», .«新增限制»]]

-- @2482 · 终端接入
def paragraph_2482 : Clause :=
  clause 2482 "@2482" "3a4e1b6b89ea1b97" [
    express .user .duty .provider [.«准备终端», .«承担必要费用»]
      { required := [.«使用»] },
    express .user .effect .provider [.«视为使用»]
      { required := [.«终端访问»] },
    express .user .possibility .provider [.«需要联网»]
      { required := [.«完整功能»] }]

-- @2604 · 缔约确认
def paragraph_2604 : Clause :=
  clause 2604 "@2604" "da6555f25ec92280" [
    express .user .effect .provider [.«确认有缔约权», .«表示同意遵守»]
      { alternatives := [.«访问», .«使用»] }]

-- @2664 · 代表实体
def paragraph_2664 : Clause :=
  clause 2664 "@2664" "f685e0849aed7923" []
    (reason := "下列三项均须代表企业或实体同意或使用")

-- 二(1) · 主体扩大
def art2_1 : Clause :=
  clause 2694 "二(1)" "9779f78f2ec491a6" [
    express .organization .effect .provider [.«用户包括代表及实体»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [2664])

-- 二(2) · 代表声明
def art2_2 : Clause :=
  clause 2712 "二(2)" "7b456690e0583e68" [
    express .user .duty .provider [.«保证获得授权», .«代表实体同意»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [2664])

-- 二(3) · 法律财务责任
def art2_3 : Clause :=
  clause 2768 "二(3)" "56f5953a5c9e6081" [
    express .organization .liability .provider [.«代表接受使用的法律财务责任»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] },
    express .organization .liability .provider [.«关联人员账号访问使用责任»]
      { required := [.«代表实体», .«实体关联人员访问使用账号»] },
    express .user .permission .provider [.«接受协议»]
      { alternatives := [.«自主同意», .«使用»] },
    express .provider .effect .user [.«视为接受约束»]
      { required := [.«接受后»],
        alternatives := [.«访问», .«使用»] }]
    (sources := [2664])

-- @2921 · 条款更新
def paragraph_2921 : Clause :=
  clause 2921 "@2921" "76d852fddb1c9b8d" [
    express .provider .power .user [.«随时自行修改条款»]
      { alternatives := [.«提升服务需要», .«法规政策变化», .«技术功能变化等»] },
    express .provider .effort .user [.«商业合理通知»]
      { required := [.«重大变更»] },
    express .user .duty .provider [.«定期查看条款»],
    express .provider .duty .user [.«更新顶部日期反映生效日»]
      { required := [.«协议更新»] },
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«新版生效后»],
        alternatives := [.«继续访问», .«继续使用»] },
    express .user .duty .provider [.«停止访问», .«停止使用»]
      { required := [.«不同意新条款»] },
    express .user .permission .provider [.«查阅新版»]]

-- 4.1 · 统一账号
def art4_1 : Clause :=
  clause 3162 "4.1" "cad0ab8350e2265b" [
    express .provider .effect .user [.«通过豆包飞书账号提供»],
    express .user .duty .provider [.«提供手机号»]
      { required := [.«使用账号功能»] },
    express .user .duty .provider [.«登录豆包飞书账号»]
      { required := [.«登录使用轻量版»] },
    express .user .duty .provider [.«同意遵守账号须知»]
      { required := [.«登录豆包飞书账号»] },
    express .user .effect .provider [.«不影响无关功能»]
      { excluded := [.«已登录»] },
    express .provider .duty .user [.«注册豆包飞书账号»]
      { required := [.«手机号登录», .«验证成功», .«同意本协议», .«同意隐私政策», .«同意账号须知»],
        excluded := [.«已有豆包飞书账号»] },
    express .provider .effect .user [.«自动登录豆包飞书账号»]
      { required := [.«手机号登录», .«验证成功», .«已有豆包飞书账号»] }]
    (needs := ["账号服务须知", "隐私政策", "账号融合公告@CU"])

-- 4.2 · 账号规则
def art4_2 : Clause :=
  clause 3489 "4.2" "fbd1943497b8065d" [
    express .user .advice .provider [.«阅读账号协议»],
    express .parties .effect .user [.«账号协议并入且同等效力»]]
    (sources := [3162])
    (needs := ["账号服务须知"])

-- 4.3 · 移动端备用凭证
def art4_3 : Clause :=
  clause 3616 "4.3" "826811ece379f673" [
    express .user .possibility .provider [.«无法注册或登录豆包飞书账号»]
      { required := [.«部分个人用户»] },
    express .user .permission .provider [.«网站设置账号密码»]
      { required := [.«无法注册或登录豆包飞书账号»] },
    express .user .permission .provider [.«账号密码登录移动端»]
      { required := [.«已设置备用凭证»] },
    express .user .duty .provider [.«保管新账号密码»]
      { required := [.«已设置备用凭证»] },
    express .provider .effect .user [.«账号密码为移动端凭证»]
      { required := [.«已设置备用凭证»] }]
    (sources := [3162])

def formation : List Clause := [
  paragraph_452,
  paragraph_469,
  paragraph_799,
  paragraph_1016,
  paragraph_1253,
  paragraph_1368,
  paragraph_1545,
  paragraph_1837,
  paragraph_1955,
  paragraph_2069,
  paragraph_2288,
  paragraph_2327,
  paragraph_2424,
  paragraph_2482,
  paragraph_2604,
  paragraph_2664,
  art2_1,
  art2_2,
  art2_3,
  paragraph_2921,
  art4_1,
  art4_2,
  art4_3]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
