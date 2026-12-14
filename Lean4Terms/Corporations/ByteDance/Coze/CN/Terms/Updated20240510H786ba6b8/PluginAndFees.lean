import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 6.1 · 插件审核
def art6_1 : Clause :=
  clause 8133 "6.1" "22e0f971e59dc005" [
    express .provider .noDuty .user [.«审核插件», .«审核插件内容»]]

-- 6.1(1) · 测试审核
def art6_1_1 : Clause :=
  clause 8169 "6.1(1)" "3d94e62da17b9d2c" [
    express .provider .power .user [.«审核插件», .«测试插件»]]
    (sources := [8133])

-- 6.1(2) · 插件移除
def art6_1_2 : Clause :=
  clause 8194 "6.1(2)" "556e03bf5e4ebb79" [
    express .provider .power .user [.«移除或拒绝显示插件内容»]
      { required := [.«违反协议»] },
    express .provider .power .user [.«随时排除插件», .«随时删除插件»],
    express .user .duty .provider [.«信息准确及时完整»]
      { required := [.«提供信息»] }]
    (sources := [8133])

-- 6.2 · 请求处理
def art6_2 : Clause :=
  clause 8284 "6.2" "18e8b2bd0f494be6" [
    express .provider .possibility .user [.«传输含用户信息的插件请求»]
      { required := [.«接口交互»] },
    express .provider .priority .user [.«单独协议优先»]
      { required := [.«管理插件请求信息的单独协议»] } (takesPriority := ["插件请求信息处理协议"])]
    (needs := ["插件请求信息处理协议"])

-- 6.2(1) · 法律合规
def art6_2_1 : Clause :=
  clause 8406 "6.2(1)" "bfab80fe585fd109" [
    express .user .duty .provider [.«遵守法律法规»]
      { required := [.«插件请求»],
        excluded := [.«管理插件请求信息的单独协议»] }]
    (sources := [8284])

-- 6.2(2) · 必要范围
def art6_2_2 : Clause :=
  clause 8421 "6.2(2)" "fea89717c1e49cfc" [
    express .user .duty .provider [.«必要范围回应执行»]
      { required := [.«插件请求»],
        excluded := [.«管理插件请求信息的单独协议»] },
    express .provider .disclaimer .user [.«接口收到的内容信息»]
      { required := [.«用户或其他插件发送至接口»] }]
    (sources := [8284])

-- @8490 · 费用变化
def paragraph_8490 : Clause :=
  clause 8490 "@8490" "56d4ad38105bad78" [
    express .provider .power .user [.«随时变更费用及可用性»],
    express .provider .noDuty .user [.«另行通知调价»],
    express .provider .possibility .user [.«按地区访问方式差异定价»],
    express .provider .effect .user [.«标价不含税费»]
      { excluded := [.«另有说明»] },
    express .provider .duty .user [.«计入税费», .«确认订单前显示税费»]
      { required := [.«适用税费»] },
    express .user .duty .provider [.«支付税费»]
      { required := [.«适用税费»] }]
    (needs := ["结账页面"])

-- @8653 · 支付渠道
def paragraph_8653 : Clause :=
  clause 8653 "@8653" "a7c0aa861b35cfc1" [
    express .user .duty .provider [.«使用支持的付款方式»]
      { required := [.«购买服务»] },
    express .provider .power .user [.«随时更改支付方式»],
    express .provider .possibility .user [.«支付方式依地区渠道变化»],
    express .provider .effect .user [.«依赖第三方支付»],
    express .user .duty .external [.«遵守支付方条款»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议"])

-- @8795 · 付款承诺
def paragraph_8795 : Clause :=
  clause 8795 "@8795" "39a8630c10359db4" []
    (reason := "以下各项以提供支付方式为前提")

-- @8812 · 支付授权
def paragraph_8812 : Clause :=
  clause 8812 "@8812" "348c4494c228ceed" [
    express .user .duty .provider [.«保证支付方式获授权», .«保证订单信息准确»]
      { required := [.«提供支付方式»] }]
    (sources := [8795])

-- @8849 · 支付信息
def paragraph_8849 : Clause :=
  clause 8849 "@8849" "e6456326123cf0b9" [
    express .provider .permission .user [.«与支付方共享用户订单付款信息»]
      { required := [.«提供支付方式», .«支付目的»] }]
    (sources := [8795])

-- @8898 · 收费授权
def paragraph_8898 : Clause :=
  clause 8898 "@8898" "378d59434cf36a3c" [
    express .provider .permission .user [.«使用付款方式收取购买费用»]
      { required := [.«提供支付方式»] }]
    (sources := [8795])

-- @8941 · 退款与中止
def paragraph_8941 : Clause :=
  clause 8941 "@8941" "41d4e943cbe3663e" [
    express .provider .power .user [.«拒绝提供订单服务», .«暂停订单访问»]
      { alternatives := [.«无法处理付款», .«撤销付款»] },
    express .user .effect .provider [.«无服务金额退款权»]
      { required := [.«付款后立即提供服务»] },
    express .user .duty .provider [.«放弃服务退款权»]
      { required := [.«付款后立即提供服务», .«法律允许»] },
    express .provider .power .user [.«决定Token退款»]
      { required := [.«购买Token»] },
    express .provider .power .user [.«逐项评估退款»]
      { required := [.«申请退款»] },
    express .provider .duty .user [.«考虑购买与守约情况»]
      { required := [.«评估退款»] },
    express .user .duty .provider [.«联系支持团队», .«提供购买详情»]
      { required := [.«申请退款»] },
    express .provider .effect .user [.«最终决定»]
      { required := [.«退款决定»] }]
    (needs := ["购买订单与退款说明"])

-- @9202 · 修改支付条款
def paragraph_9202 : Clause :=
  clause 9202 "@9202" "d37bebb4d4e2103c" [
    express .provider .power .user [.«修改支付条款及费用»]
      { required := [.«法律允许»] }]

def pluginAndFees : List Clause := [
  art6_1,
  art6_1_1,
  art6_1_2,
  art6_2,
  art6_2_1,
  art6_2_2,
  paragraph_8490,
  paragraph_8653,
  paragraph_8795,
  paragraph_8812,
  paragraph_8849,
  paragraph_8898,
  paragraph_8941,
  paragraph_9202]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
