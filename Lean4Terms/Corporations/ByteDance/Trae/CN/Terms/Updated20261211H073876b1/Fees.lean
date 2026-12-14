import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- @8618 · 收费与变更
def paragraph_8618 : Clause :=
  clause 8618 "@8618" "88c3cad3ea149d07" [
    express .user .duty .provider [.«支付服务费»]
      { required := [.«使用收费功能»] },
    express .provider .power .user [.«调整可用性», .«修改支付条款及费用»]
      { required := [.«法律允许»] }]

-- @8683 · 含税
def paragraph_8683 : Clause :=
  clause 8683 "@8683" "bf6c43b2dc2ce6c8" [
    express .provider .effect .user [.«标价含增值税»]
      { excluded := [.«另有说明»] }]

-- @8707 · 支付渠道
def paragraph_8707 : Clause :=
  clause 8707 "@8707" "29a26174f6233ad7" [
    express .user .duty .provider [.«使用支持的付款方式»]
      { required := [.«购买服务»] },
    express .provider .power .user [.«随时更改支付方式»],
    express .provider .effect .user [.«通过支付方处理全部付款»],
    express .user .duty .external [.«遵守支付方条款», .«遵守相关法律协议»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议"])

-- @8817 · 支付确认
def paragraph_8817 : Clause :=
  clause 8817 "@8817" "2209f7f7eb43f6e6" [
    express .user .effect .provider [.«视为确认及授权»]
      { required := [.«提供支付方式»] }]

-- @8845 · 支付保证
def paragraph_8845 : Clause :=
  clause 8845 "@8845" "24844a4d559ace7a" [
    express .user .duty .provider [.«保证支付方式获授权», .«保证订单信息真实准确有效»]
      { required := [.«提供支付方式»] }]
    (sources := [8817])

-- @8885 · 信息共享
def paragraph_8885 : Clause :=
  clause 8885 "@8885" "aa4e471e0b067828" [
    express .provider .permission .user [.«与支付方共享用户订单付款信息»]
      { required := [.«提供支付方式», .«支付目的», .«最小必要»] },
    express .provider .duty .user [.«遵守法律法规», .«遵守隐私政策»]
      { required := [.«处理支付信息»] }]
    (sources := [8817])
    (needs := ["隐私政策"])

-- @8967 · 代扣
def paragraph_8967 : Clause :=
  clause 8967 "@8967" "311fd976c9525798" [
    express .provider .permission .user [.«代扣服务费用»]
      { required := [.«提供支付方式»] }]
    (sources := [8817])

-- @9004 · 付款异常
def paragraph_9004 : Clause :=
  clause 9004 "@9004" "ae3bb7e0a16c9799" [
    express .provider .power .user [.«拒绝提供订单服务», .«限制部分或全部访问»]
      { alternatives := [.«无法处理付款», .«撤销付款», .«付款退回»] }]

-- @9076 · 退款
def paragraph_9076 : Clause :=
  clause 9076 "@9076" "b5413033c4e4daad" [
    express .user .effect .provider [.«视为已享用»]
      { alternatives := [.«购买服务», .«使用»] },
    express .user .effect .provider [.«已付费用不退», .«放弃服务退款权»]
      { required := [.«已付费», .«法律允许»],
        excluded := [.«强制法律另定»] },
    express .provider .duty .user [.«依法退款»]
      { required := [.«法律明确要求退款»] },
    express .user .permission .provider [.«联系客服申请退款»]
      { required := [.«认为符合退款条件»] }]
    (needs := ["适用法律退款要求"])

-- @9223 · 发票
def paragraph_9223 : Clause :=
  clause 9223 "@9223" "5415e93d338a3972" [
    express .user .effect .provider [.«支付金额为订单含税价»],
    express .user .permission .provider [.«申请增值税普通发票»]
      { required := [.«支付成功», .«订单符合条件»] }]
    (needs := ["开票指引"])

def fees : List Clause := [
  paragraph_8618,
  paragraph_8683,
  paragraph_8707,
  paragraph_8817,
  paragraph_8845,
  paragraph_8885,
  paragraph_8967,
  paragraph_9004,
  paragraph_9076,
  paragraph_9223]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
