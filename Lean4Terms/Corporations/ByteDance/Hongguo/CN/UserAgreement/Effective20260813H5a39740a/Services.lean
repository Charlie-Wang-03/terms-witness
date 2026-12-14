import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- @10798 · 收益与纳税配合
def paragraph_10798 : Clause :=
  clause 10798 "@10798" "6b97f5ba380089a5" [
    express .user .possibility .provider [.«缴税», .«申报»]
      { required := [.«取得收入»] },
    express .provider .possibility .user [.«收集涉税资料», .«使用涉税资料»]
      { required := [.«税务机关要求», .«代扣或代报»] },
    express .user .duty .provider [.«配合纳税»]
      { required := [.«税务机关要求», .«代扣或代报»] }]

-- 10.1 · 增减板块和服务
def art10_1 : Clause :=
  clause 10946 "10.1" "7a1975e7002eb79c" [
    express .provider .power .user [.«增加板块», .«减少板块», .«修改板块»],
    express .provider .effect .user [.«包含合法内容链接及关联单项服务»]]

-- 10.2 · 子服务签约与期限
def art10_2 : Clause :=
  clause 11058 "10.2" "e5459901caedf660" [
    express .user .permission .provider [.«开启单项服务», .«使用单项服务»],
    express .user .possibility .provider [.«另签单项条款»]
      { required := [.«使用专项»] },
    express .user .permission .provider [.«查明履约主体»]
      { required := [.«使用专项»] },
    express .provider .duty .user [.«提供规则查阅»]
      { required := [.«必要时»] },
    express .user .effect .provider [.«推定接受单项规则»]
      { required := [.«开始使用专项»] },
    express .user .effect .provider [.«期限止于停止提供»]
      { required := [.«开始使用专项»],
        alternatives := [.«未标期限», .«标永久», .«标无限期», .«标无限制»] }]
    (needs := ["所选单项服务协议"])

-- 10.3 · 第三方产品
def art10_3 : Clause :=
  clause 11322 "10.3" "f1bf66b10bfcd9a9" [
    express .user .duty .provider [.«遵守本协议及平台规则»]
      { required := [.«使用第三方服务»] },
    express .user .possibility .external [.«接受第三方条款», .«遵守第三方协议»]
      { required := [.«使用第三方服务»] },
    express .user .duty .external [.«按第三方协议解决»]
      { required := [.«第三方争议或损失»] },
    express .provider .disclaimer .userOrThird [.«第三方服务争议损害»]
      { required := [.«第三方争议或损失»] }]
    (needs := ["第三方服务协议"])

-- 10.4 · 第三方支付
def art10_4 : Clause :=
  clause 11463 "10.4" "9c3ed89099585448" [
    express .user .permission .provider [.«第三方支付», .«绑定银行卡支付»],
    express .provider .effect .user [.«支付由合格第三方提供»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«遵守支付方条款», .«遵守金融机构条款»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«阅读抖音支付条款», .«遵守抖音支付条款»]
      { required := [.«抖音支付»] },
    express .user .effect .external [.«与支付方确定条件»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议", "金融机构规则", "抖音支付协议"])

-- 10.5 · 具体服务的附加协议
def art10_5 : Clause :=
  clause 11685 "10.5" "0cfd5ffb75f9835d" [
    express .user .duty .provider [.«了解金融服务», .«阅读金融协议», .«同意金融协议»]
      { required := [.«使用金融服务»] }]
    (needs := ["金融协议"])

def services : List Clause := [
  paragraph_10798,
  art10_1,
  art10_2,
  art10_3,
  art10_4,
  art10_5]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
