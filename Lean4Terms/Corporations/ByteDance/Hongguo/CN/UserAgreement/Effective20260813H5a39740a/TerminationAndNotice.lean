import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 13.1 · 业务调整
def art13_1 : Clause :=
  clause 14090 "13.1" "13a3d65afc14374c" [
    express .provider .power .user [.«变更服务», .«限制服务», .«撤销服务», .«中断服务», .«中止服务», .«终止服务»]
      { required := [.«法律范围»],
        alternatives := [.«业务发展», .«运营安全需要»] },
    express .provider .disclaimer .userOrThird [.«变更终止违约责任»]
      { required := [.«业务调整路径变更或终止», .«法律范围»] },
    express .provider .duty .user [.«按核实直接经济损失适当补偿»]
      { required := [.«业务调整致主要权益实质受损», .«用户申请补偿»] },
    express .user .claim .provider [.«按核实直接经济损失适当补偿»]
      { required := [.«业务调整致主要权益实质受损», .«用户申请补偿»] }]

-- 13.2 · 其他中断
def art13_2 : Clause :=
  clause 14266 "13.2" "6b7f15e061a426fc" [
    express .provider .effect .user [.«现状提供»],
    express .provider .effort .user [.«尽力提供服务», .«保持连续», .«保持安全»],
    express .provider .disclaimer .user [.«始终预见防范风险»]]

-- 13.2.1 · 用户要求
def art13_2_1 : Clause :=
  clause 14417 "13.2.1" "997f05eff4bde5c4" [
    express .provider .power .user [.«中断服务», .«终止服务»]
      { required := [.«用户主动要求»] }]
    (sources := [14266])

-- 13.2.2 · 违规或损害
def art13_2_2 : Clause :=
  clause 14434 "13.2.2" "aca336c2670d974e" [
    express .provider .power .user [.«中断服务», .«终止服务»]
      { alternatives := [.«违反法律法规», .«违反监管政策», .«违反协议», .«损害平台声誉或权益»] }]
    (sources := [14266])

-- 13.2.3 · 监管要求
def art13_2_3 : Clause :=
  clause 14481 "13.2.3" "cca318f142e2241b" [
    express .provider .power .user [.«中断服务», .«终止服务»]
      { required := [.«监管要求»] }]
    (sources := [14266])

-- 13.2.4 · 紧急安全
def art13_2_4 : Clause :=
  clause 14499 "13.2.4" "5975fcaccc1ba02c" [
    express .provider .power .user [.«中断服务», .«终止服务»]
      { required := [.«紧急安全需要»] }]
    (sources := [14266])

-- 13.2.5 · 客观事件
def art13_2_5 : Clause :=
  clause 14526 "13.2.5" "12049bbdedae9447" [
    express .provider .power .user [.«中断服务», .«终止服务»]
      { required := [.«客观事件», .«不可预见», .«不可避免», .«不可克服»] }]
    (sources := [14266])

-- 13.3 · 其他路径免责
def art13_3 : Clause :=
  clause 14605 "13.3" "446855a6bb18f40c" [
    express .provider .disclaimer .userOrThird [.«其他中断或终止全部责任»]
      { required := [.«发生第十三条第二款情形»],
        excluded := [.«法律规范另定»] }]
    (sources := [14266])

-- 14.1 · 变更与继续使用
def art14_1 : Clause :=
  clause 14661 "14.1" "30c62506ab5da608" [
    express .provider .possibility .user [.«修订条款»]
      { required := [.«修订需要»] },
    express .provider .effect .user [.«并入修订»]
      { required := [.«修订»] },
    express .provider .duty .user [.«客户端发布更新», .«生效前适当提醒»]
      { required := [.«修订»] },
    express .user .permission .provider [.«查阅新版»]
      { required := [.«修订»] },
    express .user .effect .provider [.«推定接受修订»]
      { required := [.«修订», .«继续使用»] },
    express .user .duty .provider [.«立即停止登录», .«立即停止使用»]
      { required := [.«修订», .«反对修订»] }]

-- 14.2 · 通知渠道及用户查阅
def art14_2 : Clause :=
  clause 14913 "14.2" "80e6670a578f8717" [
    express .provider .possibility .user [.«系统提示», .«弹窗», .«公告», .«站内信», .«电子邮件», .«短信»]
      { required := [.«通知»] },
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变动»] },
    express .user .duty .provider [.«保持可联系», .«及时查阅通知»]]

-- 15.1 · 准据法与可分性
def art15_1 : Clause :=
  clause 15060 "15.1" "2334dca679a0f789" [
    express .provider .effect .user [.«适用中国法»],
    express .provider .effect .user [.«合法近原意解释», .«其他条款继续有效»]
      { required := [.«法律冲突导致无效»] }]

-- 15.2 · 争议管辖
def art15_2 : Clause :=
  clause 15198 "15.2" "2a1ffc4dc909641d" [
    express .provider .effect .user [.«签订地海淀»],
    express .parties .effort .provider [.«友好协商»]
      { required := [.«发生争议»] },
    express .parties .duty .provider [.«海淀法院诉讼»]
      { required := [.«发生争议», .«协商失败»] }]

-- 15.3 · 标题解释限制
def art15_3 : Clause :=
  clause 15287 "15.3" "cfc54db213cf7fdf" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 15.4 · 主体独立与关系排除
def art15_4 : Clause :=
  clause 15329 "15.4" "1189488cc025f1ec" [
    express .provider .effect .user [.«双方独立», .«不构成代理», .«不构成合伙», .«不构成合营», .«不构成雇佣»],
    express .provider .disclaimer .user [.«明示担保», .«默示担保»]]

def terminationAndNotice : List Clause := [
  art13_1,
  art13_2,
  art13_2_1,
  art13_2_2,
  art13_2_3,
  art13_2_4,
  art13_2_5,
  art13_3,
  art14_1,
  art14_2,
  art15_1,
  art15_2,
  art15_3,
  art15_4]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
