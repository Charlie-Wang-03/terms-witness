import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- @15649 · 续费附录标题
def paragraph_15649 : Clause :=
  clause 15649 "@15649" "95a428f66deb1e93" []
    (reason := "续费附录标题")

-- @15660 · 续费规则优先
def paragraph_15660 : Clause :=
  clause 15660 "@15660" "880d1c077493e419" [
    express .provider .priority .user [.«续费规则优先»]
      { required := [.«续费规则与正文冲突»] }
      (takesPriority := ["会员协议正文"]),
    express .user .effect .provider [.«接受续费规则»]
      { required := [.«选择连续订阅»],
        alternatives := [.«确认开通», .«使用付费服务»] }]
    (needs := ["会员协议正文"])

-- @15896 · 续费共识引导
def paragraph_15896 : Clause :=
  clause 15896 "@15896" "a9da241e71987ed3" []
    (reason := "续费共识引导")

-- 附录1 · 委托代扣下期费用
def artAppendix1 : Clause :=
  clause 15904 "附录1" "2dacee2c469fa337" [
    express .provider .permission .user [.«委托代扣下期费用»]
      { required := [.«已开自动续费», .«周期即将到期»] },
    express .external .effect .provider [.«按实际扣费时间»]
      { required := [.«渠道自行定期»] },
    express .provider .duty .user [.«自动延长服务»]
      { required := [.«扣款成功»] }]
    (needs := ["支付渠道规则"])

-- 附录2 · 选择续费周期
def artAppendix2 : Clause :=
  clause 16188 "附录2" "76ede0379bc137ce" [
    express .user .permission .provider [.«选择续费周期»],
    express .provider .possibility .user [.«调整续费类型»]
      { required := [.«业务需求变化»] }]
    (needs := ["购买界面"])

-- 附录3(1) · 免验证代扣下期费用
def artAppendix3_1 : Clause :=
  clause 16376 "附录3(1)" "451906d1373535a2" [
    express .external .permission .user [.«免验证代扣下期费用»]
      { required := [.«已开自动续费»] }]

-- 附录3(2) · 不限次数续订扣款
def artAppendix3_2 : Clause :=
  clause 16452 "附录3(2)" "becd95d05623e4be" [
    express .provider .effect .user [.«不限次数续订扣款»]
      { required := [.«已开自动续费»],
        excluded := [.«主动退订», .«公司取消续费»] }]

-- 附录3(3) · 到期后尝试扣款
def artAppendix3_3 : Clause :=
  clause 16507 "附录3(3)" "811d7206521782bb" [
    express .provider .permission .user [.«到期后尝试扣款»]
      { required := [.«已开自动续费», .«到期后渠道规则期限内»],
        excluded := [.«主动退订»] }]
    (needs := ["支付渠道规则"])

-- 附录3(4) · 按选定周期延长服务
def artAppendix3_4 : Clause :=
  clause 16592 "附录3(4)" "c6c5cd7a537320de" [
    express .provider .duty .user [.«按选定周期延长服务»]
      { required := [.«扣款成功»] },
    express .provider .effect .user [.«顺延扣款直至成功»]
      { required := [.«到期前扣费期不可抗力致失败»] }]

-- @16715 · 关注账户余额
def paragraph_16715 : Clause :=
  clause 16715 "@16715" "2914c4838bc297a9" [
    express .user .duty .provider [.«关注账户余额»],
    express .user .liability .provider [.«承担续费失败损失»]
      { alternatives := [.«支付账户问题致失败», .«余额不足致失败»] }]

-- 附录4 · 扣费日前五日提示
def artAppendix4 : Clause :=
  clause 16770 "附录4" "5affec934c0ac006" [
    express .provider .duty .user [.«扣费日前五日提示»]
      { required := [.«已开自动续费»] },
    express .external .possibility .user [.«提示续费»]
      { required := [.«已开自动续费»] }]
    (needs := ["支付渠道规则"])

-- 附录5 · 调整续费价格
def artAppendix5 : Clause :=
  clause 16875 "附录5" "256f128a2f24d809" [
    express .provider .power .user [.«调整续费价格»],
    express .provider .duty .user [.«通知调价»]
      { required := [.«已开自动续费», .«套餐调价»] },
    express .provider .effect .user [.«调整时或通知生效日生效»]
      { required := [.«套餐调价»] },
    express .user .permission .provider [.«退订自动续费»]
      { required := [.«不同意调价»] },
    express .user .effect .provider [.«当期届满终止»]
      { required := [.«因不同意调价退订»] },
    express .provider .effect .user [.«代扣不可撤销»]
      { required := [.«已开自动续费»],
        excluded := [.«按期主动退订»] }]

-- 附录6 · 继续自动续费
def artAppendix6 : Clause :=
  clause 17100 "附录6" "29473a9ee49d303a" [
    express .user .permission .provider [.«继续自动续费», .«退订自动续费»],
    express .user .duty .provider [.«届满前退订»]
      { required := [.«选择退订»] },
    express .user .effect .provider [.«当期届满终止»]
      { required := [.«按期主动退订»] },
    express .external .effect .user [.«继续代扣»]
      { required := [.«已开自动续费»],
        excluded := [.«按期主动退订»] },
    express .user .effect .provider [.«延至下期届满»]
      { required := [.«已开自动续费»],
        excluded := [.«按期主动退订»] },
    express .external .possibility .user [.«已完成代扣»]
      { required := [.«受限渠道», .«最后二十四小时退订»] },
    express .user .effect .provider [.«延至下期届满»]
      { required := [.«受限渠道», .«最后二十四小时退订», .«扣款成功»] }]
    (needs := ["支付渠道规则"])

-- 附录7(1) · 苹果订阅页退订
def artAppendix7_1 : Clause :=
  clause 17387 "附录7(1)" "775f0a55ba0312aa" [
    express .user .permission .provider [.«苹果订阅页退订»]
      { required := [.«苹果渠道»] }]

-- 附录7(2) · 平台退订分项引导
def artAppendix7_2 : Clause :=
  clause 17485 "附录7(2)" "c6b258f254987eb4" []
    (reason := "平台退订分项引导")

-- 附录7(2).i · 支付宝解约
def artAppendix7_2_i : Clause :=
  clause 17501 "附录7(2).i" "76922c807b07a04c" [
    express .user .permission .provider [.«支付宝解约»]
      { required := [.«安卓或鸿蒙», .«支付宝渠道»] }]
    (sources := [17485])

-- 附录7(2).ii · 微信解约
def artAppendix7_2_ii : Clause :=
  clause 17582 "附录7(2).ii" "17733167b9b9dbe6" [
    express .user .permission .provider [.«微信解约»]
      { required := [.«安卓或鸿蒙», .«微信渠道»] }]
    (sources := [17485])

-- 附录7(2).iii · 抖音解约
def artAppendix7_2_iii : Clause :=
  clause 17664 "附录7(2).iii" "a68a3a60251d6a9d" [
    express .user .permission .provider [.«抖音解约»]
      { required := [.«安卓或鸿蒙», .«抖音渠道»] }]
    (sources := [17485])

-- @17747 · 续费管理退订
def paragraph_17747 : Clause :=
  clause 17747 "@17747" "03c226acb5ce68cb" [
    express .user .permission .provider [.«续费管理退订»]]

-- @17790 · 退订前授权指令仍有效
def paragraph_17790 : Clause :=
  clause 17790 "@17790" "fe0b9ce274418ec4" [
    express .provider .effect .user [.«退订前授权指令仍有效»]
      { required := [.«退订前已授权»] },
    express .provider .effect .user [.«不予退费»]
      { required := [.«基于退订前指令扣款»] }]

-- 附录8 · 停止自动续费
def artAppendix8 : Clause :=
  clause 17851 "附录8" "8cb5e8a7a2f494e7" [
    express .provider .power .user [.«停止自动续费»]
      { required := [.«运营策略需要»] },
    express .provider .duty .user [.«停止前通知»]
      { required := [.«拟停止自动续费»] },
    express .user .effect .provider [.«当期届满终止»]
      { required := [.«公司停止续费»] }]

def renewal : List Clause := [
    paragraph_15649,
    paragraph_15660,
    paragraph_15896,
    artAppendix1,
    artAppendix2,
    artAppendix3_1,
    artAppendix3_2,
    artAppendix3_3,
    artAppendix3_4,
    paragraph_16715,
    artAppendix4,
    artAppendix5,
    artAppendix6,
    artAppendix7_1,
    artAppendix7_2,
    artAppendix7_2_i,
    artAppendix7_2_ii,
    artAppendix7_2_iii,
    paragraph_17747,
    paragraph_17790,
    artAppendix8]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
