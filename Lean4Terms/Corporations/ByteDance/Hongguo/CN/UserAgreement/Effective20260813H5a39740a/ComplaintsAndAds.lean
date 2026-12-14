import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 5.1 · 举报受理
def art5_1 : Clause :=
  clause 7949 "5.1" "44770fa7f294ea84" [
    express .provider .duty .user [.«提供举报渠道»],
    express .user .permission .provider [.«投诉», .«举报»]
      { required := [.«按公示制度», .«发现违规»] },
    express .provider .duty .user [.«及时受理», .«及时处理»]
      { required := [.«收到举报»] }]
    (needs := ["投诉举报制度"])

-- 5.2 · 侵权申诉
def art5_2 : Clause :=
  clause 8046 "5.2" "d9feb869171f4a86" [
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«发现侵权»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起通知»] },
    express .provider .duty .user [.«依法及时处理侵权投诉»]
      { required := [.«收到侵权通知»] },
    express .user .permission .provider [.«端内或邮件提交权利证明申诉»]
      { required := [.«遭投诉且被处理», .«不认可处理»] },
    express .provider .duty .user [.«依法及时处理申诉»]
      { required := [.«收到申诉»] }]
    (needs := ["侵权投诉指引"])

-- 6.1 · 商业信息展示
def art6_1 : Clause :=
  clause 8295 "6.1" "6c89281be89d97d2" [
    express .provider .possibility .user [.«推送信息», .«发布广告»]
      { required := [.«使用»] },
    express .provider .permission .user [.«任意页面展示广告», .«展示商品推广», .«展示其他商业信息»]]

-- 6.2 · 广告责任
def art6_2 : Clause :=
  clause 8426 "6.2" "486e425485df4b2b" [
    express .provider .duty .user [.«依法履行广告义务»]
      { required := [.«广告»] },
    express .user .duty .provider [.«自行判断广告真实可靠»],
    express .user .advice .provider [.«审查广告保证»]
      { required := [.«广告»] },
    express .user .liability .provider [.«广告判断责任»]
      { required := [.«作出广告判断»] },
    express .user .liability .provider [.«承担广告交易后果»]
      { required := [.«依广告交易或受损»],
        excluded := [.«法律另定»] },
    express .provider .permission .user [.«提供必要消费维权协助»]
      { required := [.«消费维权需要»] }]

-- 6.3 · 广告控制
def art6_3 : Clause :=
  clause 8611 "6.3" "f2c0a040f16aa84b" [
    express .provider .effect .user [.«偏好广告推送»]
      { required := [.«使用»],
        excluded := [.«关闭程序化广告»] },
    express .user .ban .provider [.«屏蔽广告», .«过滤广告», .«拦截广告», .«覆盖广告», .«快进广告»]
      { required := [.«使用», .«正当经营广告»],
        excluded := [.«协议明确允许»] } (reading := .independentBans),
    express .user .ban .provider [.«屏蔽广告», .«过滤广告», .«拦截广告», .«覆盖广告», .«快进广告»]
      { required := [.«使用», .«正当经营广告»],
        excluded := [.«书面许可»] } (reading := .independentBans),
    express .user .ban .provider [.«屏蔽广告», .«过滤广告», .«拦截广告», .«覆盖广告», .«快进广告»]
      { required := [.«使用», .«正当经营广告»],
        excluded := [.«协议明确允许», .«书面许可»] } (reading := .eitherLicense),
    express .user .permission .provider [.«设置关闭程序化广告»],
    express .provider .effect .user [.«广告数量不变», .«相关性降低»]
      { required := [.«关闭程序化广告»] }]

def complaintsAndAds : List Clause := [
  art5_1,
  art5_2,
  art6_1,
  art6_2,
  art6_3]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
