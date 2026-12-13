import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 5.1 · 定价引导
def art5_1 : Clause :=
  clause 6766 "5.1" "b1ad74304250c7bd" []
    (reason := "定价引导")

-- 5.1.1 · 适用购买界面标价
def art5_1_1 : Clause :=
  clause 6775 "5.1.1" "51da5d4ff2794ef0" [
    express .user .effect .provider [.«适用购买界面标价»]]
    (needs := ["购买界面"])

-- 5.1.2 · 自主定价
def art5_1_2 : Clause :=
  clause 6825 "5.1.2" "9e8635354d836557" [
    express .provider .power .user [.«自主定价»]]

-- 5.1.3 · 调整价格
def art5_1_3 : Clause :=
  clause 6874 "5.1.3" "c3659a465afeb3c8" [
    express .provider .possibility .user [.«调整价格»]
      { required := [.«经营或权益变化»] },
    express .provider .effect .user [.«公布即生效»]
      { required := [.«调整价格»] },
    express .user .effect .provider [.«已购权益不受影响»]
      { required := [.«调价前已购»] },
    express .user .effect .provider [.«适用新价格»]
      { required := [.«调价生效»],
        alternatives := [.«到期续费», .«另行购买»] },
    express .provider .duty .user [.«通知调价»]
      { required := [.«已开自动续费», .«虚拟权益调价»] },
    express .provider .effort .user [.«保障用户权益»]
      { required := [.«已开自动续费», .«虚拟权益调价»] }]

-- 5.1.4 · 适用价格解释
def art5_1_4 : Clause :=
  clause 7091 "5.1.4" "0168a6e5300796ea" [
    express .parties .effect .provider [.«适用价格解释»]
      { excluded := [.«页面另有说明»] }]
    (needs := ["购买及权益页面"])

-- @7156 · 划线价仅供参考
def paragraph_7156 : Clause :=
  clause 7156 "@7156" "f02aae3ac14cc998" [
    express .user .effect .provider [.«划线价仅供参考»]
      { excluded := [.«页面另有说明»] }]
    (sources := [7091])

-- @7264 · 未划线价为展示价
def paragraph_7264 : Clause :=
  clause 7264 "@7264" "a613d2a315e54119" [
    express .user .effect .provider [.«未划线价为展示价», .«以结算价为准»]
      { excluded := [.«页面另有说明»] }]
    (sources := [7091])
    (needs := ["订单结算页"])

-- @7371 · 促销价基于参考价
def paragraph_7371 : Clause :=
  clause 7371 "@7371" "9304cbdb2229721f" [
    express .user .effect .provider [.«促销价基于参考价»]
      { excluded := [.«页面另有说明», .«另有说明»] },
    express .user .permission .provider [.«咨询客服»]
      { required := [.«购买前», .«有疑问»] }]
    (sources := [7091])

-- @7443 · 会员价为专享优惠
def paragraph_7443 : Clause :=
  clause 7443 "@7443" "c4ef50cf9b40a51c" [
    express .user .effect .provider [.«会员价为专享优惠»]
      { excluded := [.«页面另有说明», .«另有说明»] },
    express .user .permission .provider [.«咨询客服»]
      { required := [.«购买前», .«有疑问»] }]
    (sources := [7091])

-- @7506 · 以结算价为准
def paragraph_7506 : Clause :=
  clause 7506 "@7506" "0b23a726670309fd" [
    express .user .effect .provider [.«以结算价为准»]
      { required := [.«价格异常»],
        excluded := [.«页面另有说明»] },
    express .user .duty .provider [.«立即联系补正»]
      { required := [.«发现价格异常»] }]
    (sources := [7091])
    (needs := ["订单结算页"])

-- 5.2 · 购买支付引导
def art5_2 : Clause :=
  clause 7616 "5.2" "1d4f1728cf5211d5" []
    (reason := "购买支付引导")

-- 5.2.1 · 登录账号
def art5_2_1 : Clause :=
  clause 7626 "5.2.1" "635b1f8149452335" [
    express .user .duty .provider [.«登录账号»]
      { required := [.«购买付费服务»],
        excluded := [.«协议另有约定»] },
    express .user .effect .provider [.«以游客模式体验部分功能»]
      { required := [.«未登录»] }]

-- 5.2.2 · 抖音登录
def art5_2_2 : Clause :=
  clause 7716 "5.2.2" "8064d9cf9b3e8918" [
    express .user .permission .provider [.«抖音登录», .«苹果登录»],
    express .user .duty .provider [.«以抖音登录或苹果登录后绑定抖音»]
      { required := [.«跨端使用»] }]

-- 5.2.3 · 按页面使用指定渠道支付
def art5_2_3 : Clause :=
  clause 7846 "5.2.3" "594a1e831c7db42f" [
    express .user .duty .provider [.«按页面使用指定渠道支付»]
      { required := [.«购买付费服务»] }]
    (needs := ["支付页面"])

-- 5.2.4 · 审核开票信息
def art5_2_4 : Clause :=
  clause 7927 "5.2.4" "5e5e6b38faaa99db" [
    express .provider .power .user [.«审核开票信息»]
      { required := [.«申请开票»] }]

-- 5.3 · 游客模式引导
def art5_3 : Clause :=
  clause 7973 "5.3" "5ad22ca12e1ee040" []
    (reason := "游客模式引导")

-- 5.3.1 · 购买会员
def art5_3_1 : Clause :=
  clause 7982 "5.3.1" "f5409206b265e4da" [
    express .user .permission .provider [.«购买会员»]
      { required := [.«苹果应用商店», .«游客模式», .«未注册»] },
    express .user .effect .provider [.«权益限购买设备»]
      { required := [.«游客购买会员»] },
    express .user .possibility .provider [.«部分权益不完整»]
      { required := [.«游客购买会员»] },
    express .user .effect .provider [.«无法使用绑定权益»]
      { required := [.«游客购买会员», .«设备丢失损坏或系统变更»] },
    express .user .liability .provider [.«承担设备损失»]
      { required := [.«游客购买会员», .«设备丢失损坏或系统变更»] }]

-- 5.3.2 · 绑定用户账号
def art5_3_2 : Clause :=
  clause 8197 "5.3.2" "783242f3b977cfac" [
    express .user .advice .provider [.«绑定用户账号»]
      { required := [.«购买前»] }]

-- 5.4 · 退款引导
def art5_4 : Clause :=
  clause 8295 "5.4" "3100addac1091232" []
    (reason := "退款引导")

-- 5.4@8304 · 转让付费服务
def art5_4_8304 : Clause :=
  clause 8304 "5.4@8304" "6085174343e36468" [
    express .user .ban .provider [.«转让付费服务», .«要求退费»]
      { required := [.«完成购买并支付»],
        excluded := [.«法定情形», .«协议约定情形», .«重大瑕疵等公司违约»] },
    express .user .duty .provider [.«核实账号», .«查阅使用规则»]
      { required := [.«购买前»] }]

def payment : List Clause := [
    art5_1,
    art5_1_1,
    art5_1_2,
    art5_1_3,
    art5_1_4,
    paragraph_7156,
    paragraph_7264,
    paragraph_7371,
    paragraph_7443,
    paragraph_7506,
    art5_2,
    art5_2_1,
    art5_2_2,
    art5_2_3,
    art5_2_4,
    art5_3,
    art5_3_1,
    art5_3_2,
    art5_4,
    art5_4_8304]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
