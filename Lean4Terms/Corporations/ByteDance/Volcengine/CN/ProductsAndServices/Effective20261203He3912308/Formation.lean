import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- @817 · 签订地海淀
def paragraph_817 : Clause :=
  clause 817 "@817" "648a3b04baf01259" [
    express .parties .effect .provider [.«签订地海淀»],
    express .provider .possibility .user [.«关联公司销售交付运维»]
      { required := [.«交易安排»] },
    express .provider .effect .user [.«依订单确定履约主体»]]
    (needs := ["适用订单", "产品规则"])

-- @1063 · 阅读协议
def paragraph_1063 : Clause :=
  clause 1063 "@1063" "7dccef8ab3a77d7b" [
    express .user .duty .provider [.«阅读协议», .«理解条款»]
      { required := [.«签约前»] },
    express .provider .duty .user [.«醒目提示限责»]]

-- @1147 · 持续具备业务资质
def paragraph_1147 : Clause :=
  clause 1147 "@1147" "d51c0d2021ad2f6a" [
    express .parties .duty .provider [.«持续具备业务资质», .«遵守国家及经营地规定»]
      { required := [.«经营活动»] }]

-- 1.1 · 覆盖线上及定制交付
def art1_1 : Clause :=
  clause 1258 "1.1" "66242a131c6e99ac" [
    express .provider .effect .user [.«覆盖线上及定制交付»],
    express .provider .effect .user [.«第三方适用专有协议»]
      { required := [.«第三方服务»] }]
    (needs := ["第三方协议"])

-- 1.2 · 按约定文件确定服务规则
def art1_2 : Clause :=
  clause 1444 "1.2" "feb3717aae331cf5" [
    express .parties .effect .provider [.«按约定文件确定服务规则»]]
    (needs := ["专用条款", "订单", "官网规则", "专门文件"])

-- 1.3 · 中立技术服务
def art1_3 : Clause :=
  clause 1533 "1.3" "7f193c09d5dc94cc" [
    express .provider .effect .user [.«中立技术服务»],
    express .user .duty .provider [.«自行运营客户产品»]
      { required := [.«提供客户产品»] },
    express .user .liability .provider [.«承担客户产品责任»]
      { required := [.«提供客户产品»] }]

-- 1.4 · 限制使用范围
def art1_4 : Clause :=
  clause 1635 "1.4" "d151a5a14bad35ef" [
    express .provider .possibility .user [.«限制使用范围»]
      { required := [.«依账号或服务规格»] },
    express .user .duty .provider [.«阅读使用限制», .«遵守使用限制»]
      { required := [.«订购»] },
    express .provider .power .user [.«限制服务», .«暂停服务»]
      { required := [.«超出规格», .«合理商业判断»] }]
    (needs := ["专用条款", "订单", "服务规则"])

-- 2.1 · 点击确认
def art2_1 : Clause :=
  clause 1839 "2.1" "2c42a13c024252dd" [
    express .user .permission .provider [.«点击确认»]
      { required := [.«官网选购»] },
    express .parties .permission .provider [.«纸质签章»]
      { alternatives := [.«不支持在线订购», .«希望纸质签约»] }]

-- 2.2 · 有效纸质协议优先
def art2_2 : Clause :=
  clause 1945 "2.2" "93e765716c40026d" [
    express .provider .priority .user [.«有效纸质协议优先»]
      { required := [.«纸质已签章», .«纸质有效», .«线上线下冲突»] }
      (takesPriority := ["纸质协议"])]
    (needs := ["纸质协议"])

-- 2.3 · 视同签署
def art2_3 : Clause :=
  clause 2021 "2.3" "4b9225adfd8fdd93" [
    express .parties .effect .provider [.«视同签署»]
      { required := [.«已开通», .«使用»],
        excluded := [.«已签署»] }]

-- 2.4 · 可独立作为主协议
def art2_4 : Clause :=
  clause 2085 "2.4" "457f1da93e7d66db" [
    express .parties .effect .provider [.«可独立作为主协议», .«取代先前及现有说明»],
    express .provider .priority .user [.«补充订单工作说明专用服务等级主协议规则依序»]
      { required := [.«同一事项冲突»],
        excluded := [.«另有约定»] }
      (takesPriority := ["补充协议", "订单", "工作说明书", "专用条款", "服务等级协议", "服务规则"])]
    (needs := ["补充协议", "订单", "工作说明书", "专用条款", "服务等级协议", "服务规则"])

-- 2.5 · 遵守网站及产品条款
def art2_5 : Clause :=
  clause 2330 "2.5" "0cee5f6cfc9c2f94" [
    express .user .duty .provider [.«遵守网站及产品条款»]
      { required := [.«使用服务»] }]
    (needs := ["服务条款@VT", "隐私政策@VY", "对应产品规则"])

-- 2.6 · 合规接入
def art2_6 : Clause :=
  clause 2405 "2.6" "b266bd29377aef18" [
    express .user .duty .provider [.«合规接入», .«披露SDK»]
      { required := [.«集成SDK»] }]
    (needs := ["SDK隐私政策", "SDK合规规范"])

-- 2.7 · 暂停服务
def art2_7 : Clause :=
  clause 2522 "2.7" "e80155b99820e7d1" [
    express .provider .power .user [.«暂停服务», .«要求限期改正»]
      { alternatives := [.«资质不足», .«未办手续», .«资质丧失»] },
    express .provider .power .user [.«终止协议»]
      { required := [.«资质手续缺陷», .«逾期未改»] },
    express .provider .disclaimer .user [.«终止责任»]
      { required := [.«资质手续缺陷», .«逾期未改»] }]

def formation : List Clause := [
    paragraph_817,
    paragraph_1063,
    paragraph_1147,
    art1_1,
    art1_2,
    art1_3,
    art1_4,
    art2_1,
    art2_2,
    art2_3,
    art2_4,
    art2_5,
    art2_6,
    art2_7]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
