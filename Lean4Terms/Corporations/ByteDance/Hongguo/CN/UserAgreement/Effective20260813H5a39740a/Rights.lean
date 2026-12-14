import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 7.1 · 平台产品的权利基础
def art7_1 : Clause :=
  clause 8850 "7.1" "b2f51493f55092ea" [
    express .provider .effect .user [.«产品知识产权归平台», .«底层软件持权或获许可»]]

-- 7.2 · 用户内容的上游授权
def art7_2 : Clause :=
  clause 8981 "7.2" "bb6cce542c217d44" [
    express .user .duty .provider [.«具有原创或合法授权»]
      { required := [.«发布», .«作品或内含组成部分»] },
    express .user .effect .provider [.«上传作品归用户或原作者»]
      { alternatives := [.«上传», .«发布»] },
    express .user .liability .provider [.«侵权全部责任»]
      { required := [.«上传或发布侵权内容», .«导致他人损失»] }]

-- 7.3 · 上传发布和多层再授权
def art7_3 : Clause :=
  clause 9169 "7.3" "688515f2e7195470" [
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«发布», .«作品或内含组成部分»] } (reading := .posted),
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«作品或内含组成部分»],
        alternatives := [.«上传», .«发布»] } (reading := .uploaded),
    express .provider .permission .user [.«宣传使用», .«推广使用», .«广告使用», .«营销使用», .«研究使用», .«授权第三方使用»]
      { required := [.«已上传发布», .«与内容或平台相关»] },
    express .provider .permission .user [.«使用内含标记», .«复制内含标记», .«展示内含标记»]
      { required := [.«已上传发布», .«已植入素材», .«持有或获许使用素材»] }]

-- 7.4 · 维权代理和决策
def art7_4 : Clause :=
  clause 9562 "7.4" "9da0e206cc56113a" [
    express .provider .power .user [.«自行维权», .«委托维权», .«监测侵权», .«发送维权函», .«诉讼», .«仲裁», .«调解», .«和解», .«维权决策»]
      { required := [.«已上传发布», .«用户有知识产权», .«前款授权»] }]

-- 7.5 · 技术支持与运营数据
def art7_5 : Clause :=
  clause 9680 "7.5" "e14023cc879a8eb1" [
    express .provider .duty .user [.«技术支持»],
    express .provider .effect .user [.«运营数据权»]
      { required := [.«法律范围»] },
    express .provider .effect .user [.«仅提供存储空间»]
      { required := [.«用户发布内容»] }]

-- 7.6 · 品牌标识使用
def art7_6 : Clause :=
  clause 9779 "7.6" "a11db7e306904d64" [
    express .user .ban .provider [.«擅用标识»],
    express .user .ban .provider [.«展示标识», .«使用标识», .«注册商标», .«注册域名», .«声称有权处理标识»]
      { excluded := [.«事先书面同意»] },
    express .user .liability .provider [.«承担标识损害»]
      { required := [.«违规使用标识», .«造成损失»] }]

def rights : List Clause := [
  art7_1,
  art7_2,
  art7_3,
  art7_4,
  art7_5,
  art7_6]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
