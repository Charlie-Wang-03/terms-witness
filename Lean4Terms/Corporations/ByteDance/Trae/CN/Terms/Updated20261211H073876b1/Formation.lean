import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- @600 · 服务主体
def paragraph_600 : Clause :=
  clause 600 "@600" "9df4a51b9db09851" [
    express .provider .effect .user [.«网页插件应用及接口», .«创新形态接入»]]

-- @752 · 火山引擎
def paragraph_752 : Clause :=
  clause 752 "@752" "175ab50b61d3ba7c" [
    express .provider .possibility .user [.«与火山引擎共同提供»],
    express .external .effect .user [.«火山引擎提供并收费»]
      { required := [.«火山引擎服务»] },
    express .user .duty .external [.«事前阅读并同意企业版服务条款»]
      { required := [.«拟使用火山引擎服务»] },
    express .parties .effect .user [.«适用企业版及火山引擎相关协议»]
      { required := [.«经火山引擎付费», .«使用», .«使用TRAE引发问题或争议»] },
    express .user .duty .external [.«与火山引擎沟通解决»]
      { required := [.«火山引擎服务引发问题或争议»] },
    express .user .ban .provider [.«向公司索赔请求»]
      { required := [.«火山引擎服务引发问题或争议»] }]
    (needs := ["TRAE企业版服务条款", "火山引擎其他协议"])

-- @1051 · 豆包额度
def paragraph_1051 : Clause :=
  clause 1051 "@1051" "6f8b4327cf3f499b" [
    express .user .permission .provider [.«消耗豆包剩余额度»]
      { required := [.«已注册», .«同一豆包飞书账号», .«有效豆包付费订阅», .«完成关联», .«指定场景»] },
    express .parties .effect .user [.«适用豆包付费及相关协议»]
      { required := [.«通过豆包付费», .«在TRAE使用豆包权益引发问题或争议»] },
    express .user .duty .external [.«与豆包沟通解决»]
      { required := [.«通过豆包付费», .«在TRAE使用豆包权益引发问题或争议»] },
    express .user .ban .provider [.«向公司索赔请求»]
      { required := [.«通过豆包付费», .«在TRAE使用豆包权益引发问题或争议»] }]
    (needs := ["豆包付费服务协议@BQ", "豆包其他规则", "额度关联须知@TL"])

-- @1361 · 范围
def paragraph_1361 : Clause :=
  clause 1361 "@1361" "60d8bf4d64bea553" [
    express .parties .effect .user [.«注册登录属于使用», .«涵盖第三方服务软件工具内容文档»]]

-- @1470 · 用途
def paragraph_1470 : Clause :=
  clause 1470 "@1470" "b0f0befdf1732daa" [
    express .user .permission .provider [.«编写程序脚本及代码产品»]]

-- @1502 · 重要提示
def paragraph_1502 : Clause :=
  clause 1502 "@1502" "ac006706d68a06a2" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .duty .user [.«重点免责加粗提示»]]

-- @1616 · 同意及拒绝
def paragraph_1616 : Clause :=
  clause 1616 "@1616" "eacdff16d2a1e3dc" [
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
    (needs := ["隐私政策", "关于豆包大模型算法", "账号服务须知", "自动续费服务规则", "额度关联须知@TL", "其他操作规则"])

-- @1871 · 联系
def paragraph_1871 : Clause :=
  clause 1871 "@1871" "ba7e1404b38bf6bb" [
    express .user .permission .provider [.«联系公司»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- @1897 · 服务升级
def paragraph_1897 : Clause :=
  clause 1897 "@1897" "3fe20e5e49374bb7" [
    express .provider .duty .user [.«不定期提供更新或变更»]
      { alternatives := [.«体验需要», .«安全需要»] },
    express .provider .possibility .user [.«适当提示更新»]
      { required := [.«更新或变更», .«提示可行»] }]

-- @1996 · 停用与限制
def paragraph_1996 : Clause :=
  clause 1996 "@1996" "ecd1cb2f140a4d93" [
    express .user .permission .provider [.«随时停用»],
    express .provider .possibility .user [.«随时停供», .«新增限制»]]

-- @2054 · 终端接入
def paragraph_2054 : Clause :=
  clause 2054 "@2054" "22bd8dc9ff7e8651" [
    express .user .duty .provider [.«准备终端», .«承担必要费用»]
      { required := [.«使用»] },
    express .user .effect .provider [.«视为使用»]
      { required := [.«终端访问»] },
    express .user .possibility .provider [.«需要联网»]
      { required := [.«完整功能»] }]

-- @2164 · 缔约确认
def paragraph_2164 : Clause :=
  clause 2164 "@2164" "a9f3bb8713fe2f66" [
    express .user .effect .provider [.«确认有缔约权», .«表示同意遵守»]
      { alternatives := [.«访问», .«使用»] }]

-- @2214 · 代表实体
def paragraph_2214 : Clause :=
  clause 2214 "@2214" "f685e0849aed7923" []
    (reason := "下列三项均须代表企业或实体同意或使用")

-- 二(1) · 主体扩大
def art2_1 : Clause :=
  clause 2244 "二(1)" "9779f78f2ec491a6" [
    express .organization .effect .provider [.«用户包括代表及实体»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [2214])

-- 二(2) · 代表声明
def art2_2 : Clause :=
  clause 2262 "二(2)" "7b456690e0583e68" [
    express .user .duty .provider [.«保证获得授权», .«代表实体同意»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [2214])

-- 二(3) · 法律财务责任
def art2_3 : Clause :=
  clause 2318 "二(3)" "946a401126da9233" [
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
    (sources := [2214])

-- @2466 · 条款更新
def paragraph_2466 : Clause :=
  clause 2466 "@2466" "7d39ba64d42ccdec" [
    express .provider .power .user [.«随时自行修改条款»],
    express .provider .possibility .user [.«通知重大变更»]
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
  clause 2660 "4.1" "41993ad60812a4dc" [
    express .provider .effect .user [.«通过豆包飞书账号提供»],
    express .user .duty .provider [.«提供手机号»]
      { required := [.«使用账号功能»] },
    express .user .duty .provider [.«登录豆包飞书账号»]
      { required := [.«登录使用TRAE»] },
    express .user .duty .provider [.«同意遵守账号须知»]
      { required := [.«登录豆包飞书账号»] },
    express .user .effect .provider [.«不影响无关功能»]
      { excluded := [.«已登录»] },
    express .provider .duty .user [.«注册豆包飞书账号»]
      { required := [.«手机号登录», .«验证成功», .«同意本协议», .«同意隐私政策», .«同意账号须知»],
        excluded := [.«已有豆包飞书账号»] },
    express .provider .effect .user [.«自动登录豆包飞书账号»]
      { required := [.«手机号登录», .«验证成功», .«已有豆包飞书账号»] }]
    (needs := ["账号服务须知", "隐私政策", "账号融合公告@TU"])

-- 4.2 · 账号规则
def art4_2 : Clause :=
  clause 2967 "4.2" "4b7031884af88cc9" [
    express .user .advice .provider [.«阅读账号协议»],
    express .parties .effect .user [.«账号协议并入且同等效力»]]
    (sources := [2660])
    (needs := ["账号服务须知"])

def formation : List Clause := [
  paragraph_600,
  paragraph_752,
  paragraph_1051,
  paragraph_1361,
  paragraph_1470,
  paragraph_1502,
  paragraph_1616,
  paragraph_1871,
  paragraph_1897,
  paragraph_1996,
  paragraph_2054,
  paragraph_2164,
  paragraph_2214,
  art2_1,
  art2_2,
  art2_3,
  paragraph_2466,
  art4_1,
  art4_2]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
