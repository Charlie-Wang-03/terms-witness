import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
open Lean4Terms.Agreements

-- 10.1 · 平台产品的权利基础
def art10_1 : Clause :=
  clause 8329 "10.1" "18fccfa6a865341f" [
    express .provider .effect .user [.«产品知识产权归平台», .«底层软件持权或获许可»]]

-- 10.2 · 用户内容的上游授权
def art10_2 : Clause :=
  clause 8458 "10.2" "e4e56cf538d1acf9" [
    express .user .duty .provider [.«具有原创或合法授权»]
      { required := [.«发布», .«作品或内含组成部分»] },
    express .user .effect .provider [.«上传作品归用户或原作者»]
      { alternatives := [.«上传», .«发布»] }]

-- 10.3 · 上传发布和多层再授权
def art10_3 : Clause :=
  clause 8593 "10.3" "003a5c6afc110a31" [
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«发布», .«作品或内含组成部分»] } (reading := .posted),
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«作品或内含组成部分»],
        alternatives := [.«上传», .«发布»] } (reading := .uploaded),
    express .provider .permission .user [.«宣传使用», .«推广使用», .«广告使用», .«营销使用», .«研究使用», .«授权第三方使用»]
      { required := [.«已上传发布», .«与内容或平台相关»] },
    express .provider .permission .user [.«使用内含标记», .«复制内含标记», .«展示内含标记»]
      { required := [.«已上传发布», .«已植入素材», .«持有或获许使用素材»] }]

-- 10.4 · 维权代理和决策
def art10_4 : Clause :=
  clause 8984 "10.4" "249ae95f7332ecbd" [
    express .provider .power .user [.«自行维权», .«委托维权», .«监测侵权», .«发送维权函», .«诉讼», .«仲裁», .«调解», .«和解», .«维权决策»]
      { required := [.«已上传发布», .«用户有知识产权», .«前款授权»] }]

-- 10.5 · 技术支持与运营数据
def art10_5 : Clause :=
  clause 9104 "10.5" "fe908f1153bf6a95" [
    express .provider .duty .user [.«技术支持»],
    express .provider .effect .user [.«运营数据权»]
      { required := [.«法律范围»] }]

-- 10.6 · 品牌标识使用
def art10_6 : Clause :=
  clause 9177 "10.6" "f35c854343ad7843" [
    express .user .ban .provider [.«擅用标识»],
    express .user .ban .provider [.«展示标识», .«使用标识», .«注册商标», .«注册域名», .«声称有权处理标识»]
      { excluded := [.«事先书面同意»] },
    express .user .liability .provider [.«承担标识损害»]
      { required := [.«违规使用标识», .«造成损失»] }]

-- @9396 · 收益与纳税配合
def paragraph_9396 : Clause :=
  clause 9396 "@9396" "4ea8841acceec349" [
    express .user .possibility .provider [.«缴税», .«申报»]
      { required := [.«取得收入»] },
    express .provider .possibility .user [.«收集涉税资料», .«使用涉税资料»]
      { required := [.«税务机关要求», .«代扣或代报»] },
    express .user .duty .provider [.«配合纳税»]
      { required := [.«税务机关要求», .«代扣或代报»] }]

-- 12.1 · 增减板块和服务
def art12_1 : Clause :=
  clause 9543 "12.1" "541ec30f71cc58c5" [
    express .provider .power .user [.«增加板块», .«减少板块», .«修改板块»]]

-- 12.2 · 子服务签约与期限
def art12_2 : Clause :=
  clause 9650 "12.2" "9a495fdfecf1cd70" [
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

-- 12.3 · 第三方条款
def art12_3 : Clause :=
  clause 9909 "12.3" "4e787cb2da0bcb08" [
    express .user .duty .provider [.«遵守本协议及平台规则»]
      { required := [.«使用第三方服务»] },
    express .user .possibility .external [.«阅读第三方条款», .«接受第三方条款», .«遵守第三方协议»]
      { required := [.«使用第三方服务»] },
    express .user .duty .external [.«按第三方协议解决»]
      { required := [.«第三方争议或损失»] }]
    (needs := ["第三方服务协议", "第三方隐私政策"])

-- 12.4 · 支付关系
def art12_4 : Clause :=
  clause 10035 "12.4" "cc179ab518f6f8dd" [
    express .user .permission .provider [.«第三方支付», .«绑定银行卡支付»],
    express .provider .effect .user [.«支付由合格第三方提供»]
      { required := [.«支付服务»] },
    express .user .duty .external [.«遵守支付方条款», .«遵守金融机构条款»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议", "金融机构规则"])

def rightsAndServices : List Clause := [
  art10_1,
  art10_2,
  art10_3,
  art10_4,
  art10_5,
  art10_6,
  paragraph_9396,
  art12_1,
  art12_2,
  art12_3,
  art12_4]

end Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
