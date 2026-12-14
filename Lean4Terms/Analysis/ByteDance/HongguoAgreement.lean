import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement

namespace Lean4Terms.Analysis.ByteDance.HongguoAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

def priceState := observe [.«资费规则发布», .«不同意资费»] [.«继续使用相关服务»]

theorem separatePriceClock :
    art1_5.scope .provider .effect .«资费发布即生效» priceState = .yes ∧
    art1_5.scope .provider .duty .«服务页通知或公告» priceState = .yes ∧
    art1_5.scope .user .effect .«视为接受资费» priceState = .no ∧
    art1_5.scope .user .permission .«停止使用» priceState = .yes ∧
    art14_1.scope .provider .duty .«生效前适当提醒» priceState = .unknown ∧
    art14_1.scope .provider .duty .«生效前适当提醒» (observe [.«修订»] []) = .yes := by
  decide +kernel

theorem borrowerException :
    let s := observe [.«公司书面同意», .«合理怀疑非本人»] []
    art2_4.scope .user .ban .«授权他人使用账号» s = .no ∧
    art2_4.scope .provider .power .«注销账号» s = .yes ∧
    art2_4.scope .provider .duty .«注销账号» s = .unknown := by decide +kernel

theorem closureScope :
    let s := observe [.«发布», .«公司或关联方运营», .«已注销»] [.«法律规范另定»]
    art2_7.scope .provider .possibility .«以本账号或关联账号自动同步发布» s = .yes ∧
    art2_7.scope .provider .duty .«以本账号或关联账号自动同步发布» s = .unknown ∧
    art2_8.scope .provider .duty .«删除或匿名化等处理» s = .yes ∧
    art2_8.scope .provider .duty .«同步删除操作» s = .unknown := by decide +kernel

/-- Fix receipt and no activity. Missing notice terms give no calendar anniversary. -/
def recallCommitment (elapsed : Nat) (term : Option Nat) : Truth :=
  art2_9.scope .provider .duty .«收回账号» fun f ↦
    if f == .«提示后指定期限届满» then
      match term with
      | none => .unknown
      | some n => if n ≤ elapsed then .yes else .no
    else observe [.«已收提示», .«期间未登录», .«期间未使用»] [] f

theorem recallThreshold (elapsed term : Nat) :
    recallCommitment elapsed (some term) = .yes ↔ term ≤ elapsed := by
  unfold recallCommitment
  by_cases h : term ≤ elapsed <;> simp only [h, ite_true, ite_false] <;>
    decide +kernel

theorem omittedTerm (elapsed : Nat) : recallCommitment elapsed none = .unknown := by
  rfl

theorem noUniformGrace (decideAt : Nat → Truth) (n : Nat) (positive : 0 < n) :
    ∃ term : Nat, 0 < term ∧ decideAt n ≠ recallCommitment n (some term) := by
  by_cases h : decideAt n = .yes
  · refine ⟨n+1, by omega, ?_⟩
    intro bad
    have late := (recallThreshold n (n+1)).mp (bad.symm.trans h)
    omega
  · exact ⟨n, positive, fun eq ↦ h (eq.trans ((recallThreshold n n).mpr (Nat.le_refl n)))⟩

theorem graceExamples :
    recallCommitment 6 none = .unknown ∧ recallCommitment 6 (some 6) = .yes ∧ recallCommitment 6 (some 7) = .no ∧
    art2_9.scope .provider .power .«收回账号»
      (observe [.«已注册», .«连续超过六月未登录使用»] []) = .yes := by decide +kernel

def adBan (view : Reading) (expressly written : Bool) : Truth :=
  art6_3.scope .user .ban .«快进广告» (fun f ↦
    if f == .«协议明确允许» then if expressly then .yes else .no
    else if f == .«书面许可» then if written then .yes else .no
    else observe [.«使用», .«正当经营广告»] [] f) view

theorem licenseDisagreement (expressly written : Bool) :
    (adBan .independentBans expressly written = .yes ∧
      adBan .eitherLicense expressly written = .no) ↔ expressly ≠ written := by
  cases expressly <;> cases written <;> decide +kernel

theorem optOutIsSeparate :
    let s := observe [.«使用», .«正当经营广告», .«关闭程序化广告»] [.«书面许可», .«协议明确允许»]
    art6_3.scope .user .permission .«设置关闭程序化广告» s = .yes ∧
    art6_3.scope .provider .effect .«广告数量不变» s = .yes ∧
    art6_3.scope .user .ban .«快进广告» s .eitherLicense = .yes := by decide +kernel

def presumption (proof confirmation : Truth) : Truth :=
  art11_7_2.scope .provider .effect .«有理由推定消费已同意» fun f ↦
    if f == .«提供未经同意证据» then proof
    else if f == .«平台核实确认» then confirmation
    else if f == .«未成年人消费» then .yes else .unknown

theorem rebuttal (proof confirmation : Truth) :
    presumption proof confirmation = .no ↔ proof = .yes ∧ confirmation = .yes := by
  cases proof <;> cases confirmation <;> decide +kernel

theorem proofAlone :
    presumption .yes .no = .yes ∧ presumption .yes .unknown = .unknown ∧
    presumption .yes .yes = .no ∧
    art8_1.scope .provider .noDuty .«退还已付费用»
      (observe [.«未成年人消费», .«已付款»] []) = .unknown := by decide +kernel

theorem redressSurvives :
    let s := observe [.«业务调整路径变更或终止», .«业务调整致主要权益实质受损»,
      .«用户申请补偿», .«法律范围»] [.«发生第十三条第二款情形»]
    art13_1.scope .provider .disclaimer .«变更终止违约责任» s = .yes ∧
    art13_1.scope .provider .duty .«按核实直接经济损失适当补偿» s = .yes ∧
    art13_1.scope .user .claim .«按核实直接经济损失适当补偿» s = .yes ∧
    art13_3.scope .provider .disclaimer .«其他中断或终止全部责任» s = .no := by
  decide +kernel

theorem dualGrounds :
    let s := observe [.«法律范围», .«运营安全需要», .«紧急安全需要»,
      .«发生第十三条第二款情形», .«业务调整致主要权益实质受损», .«用户申请补偿»]
      [.«法律规范另定»]
    art13_1.scope .provider .power .«终止服务» s = .yes ∧
    art13_2_4.scope .provider .power .«终止服务» s = .yes ∧
    art13_1.scope .provider .duty .«按核实直接经济损失适当补偿» s = .yes ∧
    art13_3.scope .provider .disclaimer .«其他中断或终止全部责任» s = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.HongguoAgreement
