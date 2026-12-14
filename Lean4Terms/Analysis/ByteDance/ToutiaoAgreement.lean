import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement

namespace Lean4Terms.Analysis.ByteDance.ToutiaoAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

/-- Both deadlines are supplied as calendar anniversaries. The ordinary route excludes
    late first use and other independent grounds. The post-receipt window is closed
    only after all sessions in that window have been accounted for. -/
def ordinary (now idleEnd : Nat) : Truth :=
  art3_9.scope .provider .power .«收回账号»
    (observe (if idleEnd < now then [.«已注册», .«连续超过六月未登录使用»] else [.«已注册»])
      (if idleEnd < now then [.«未及时初次登录使用», .«其他闲置事由»] else
        [.«未及时初次登录使用», .«其他闲置事由», .«连续超过六月未登录使用»]))

def afterReceipt (now receiptEnd : Nat) (receipt login used : Truth) : Truth :=
  art3_9.scope .provider .duty .«收回账号» fun f ↦
    if f == .«已收提示» then receipt
    else if f == .«收提示后六个月届满» then if receiptEnd ≤ now then .yes else .no
    else if f == .«期间未登录» then invert login
    else if f == .«期间未使用» then invert used
    else .unknown

theorem twoWindows (now idleEnd receiptEnd : Nat) :
    (ordinary now idleEnd = .yes ∧ afterReceipt now receiptEnd .yes .no .no = .no) ↔
      idleEnd < now ∧ now < receiptEnd := by
  unfold ordinary afterReceipt
  have rev : now < receiptEnd ↔ ¬ receiptEnd ≤ now := by omega
  rw [rev]
  by_cases h : idleEnd < now <;> by_cases t : receiptEnd ≤ now <;>
    simp only [h, t, ite_true, ite_false] <;> decide +kernel

theorem receiptCriterion (now deadline : Nat) (receipt login used : Truth) :
    afterReceipt now deadline receipt login used = .yes ↔
      deadline ≤ now ∧ receipt = .yes ∧ login = .no ∧ used = .no := by
  unfold afterReceipt
  by_cases h : deadline ≤ now <;> simp only [h, ite_true, ite_false] <;>
    cases receipt <;> cases login <;> cases used <;> decide +kernel

theorem receiptWitness :
    ordinary 6 6 = .no ∧ ordinary 7 6 = .yes ∧
    afterReceipt 7 13 .yes .no .no = .no ∧
    afterReceipt 13 13 .unknown .no .no = .unknown ∧
    afterReceipt 13 13 .yes .yes .no = .no ∧
    afterReceipt 13 13 .yes .no .no = .yes ∧
    art3_9.scope .provider .duty .«事前适当提示» (observe [.«拟收回账号»] []) = .yes := by
  decide +kernel

/-- A sender's log alone cannot settle both complete histories. -/
theorem noSendOnlyDecision (judge : Bool → Truth) (now deadline : Nat)
    (due : deadline ≤ now) :
    ¬ (judge true = afterReceipt now deadline .yes .no .no ∧
       judge true = afterReceipt now deadline .no .no .no) := by
  rintro ⟨h, h'⟩
  have y := (receiptCriterion now deadline .yes .no .no).mpr ⟨due, rfl, rfl, rfl⟩
  have bad := ((receiptCriterion now deadline .no .no .no).mp (h'.symm.trans (h.trans y))).2.1
  cases bad

theorem consentDoesNotShield :
    let s := observe [.«公司书面同意», .«发现非初始注册人»] []
    art3_3.scope .user .ban .«授权他人使用账号» s = .no ∧
    art3_3.scope .provider .power .«立即暂停账号服务» s = .yes ∧
    art3_3.scope .provider .duty .«立即暂停账号服务» s = .unknown := by decide +kernel

theorem syncAsymmetry :
    let s := observe [.«头条或相应账号已发布», .«本端相应操作»]
      [.«生态维护必要», .«内容安全必要», .«风控管理必要»]
    art3_8.scope .provider .permission .«以用户账号自动同步发布» s = .yes ∧
    art3_8.scope .provider .power .«同步删除操作» s = .no ∧
    art3_8.scope .provider .duty .«同步删除操作» s = .unknown ∧
    art3_8.scope .provider .power .«同步删除操作»
      (observe [.«本端相应操作», .«风控管理必要»] []) = .yes := by decide +kernel

theorem applicationIsNotErasure :
    let s := observe [.«本人账号», .«依注销流程», .«申请注销», .«必要验证完成»] []
    paragraph_4109.scope .user .permission .«申请注销» s = .yes ∧
    art3_10_4.scope .provider .duty .«协助注销» s = .yes ∧
    art3_10_4.scope .provider .duty .«删除或匿名化等处理» s = .unknown ∧
    art3_10_4.scope .provider .duty .«删除或匿名化等处理»
      (observe [.«已注销», .«法律规范另定»] []) = .no ∧
    art3_10_4.scope .provider .duty .«删除或匿名化等处理»
      (observe [.«已注销»] [.«法律规范另定»]) = .yes := by decide +kernel

theorem inheritedException :
    art5_1_2_9.scope .user .ban .«编译软件» (observe [.«使用»] []) = .unknown ∧
    art5_1_2_9.scope .user .ban .«编译软件» (observe [.«使用», .«法律允许»] []) = .no ∧
    art5_1_2_9.scope .user .ban .«编译软件»
      (observe [.«使用»] [.«事先书面许可», .«法律允许»]) = .yes := by decide +kernel

theorem specificResponseSurvives :
    let s := observe [.«收到侵权投诉», .«依法依约依规»] []
    art11_4.scope .provider .noDuty .«一般处置承诺» s = .yes ∧
    paragraph_6558.scope .provider .duty .«依法及时处理投诉» s = .yes ∧
    paragraph_6558.scope .provider .duty .«依法及时处理申诉» s = .unknown := by decide +kernel

def supply (view : Reading) (consent beyond : Bool) : Truth :=
  let s : Evidence := fun f ↦
    if f == .«事先书面同意» then if consent then .yes else .no
    else if f == .«超出许可用途» then if beyond then .yes else .no
    else observe [.«公司书面许可», .«分享转发等», .«已获取相关统计数据»] [] f
  either (art6_3_1.scope .userOrThird .ban .«向第三人提供数据» s)
    (art6_3_4.scope .userOrThird .ban .«向第三人提供数据» s view)

theorem disclosureDifference (consent beyond : Bool) :
    (supply .independentBans consent beyond = .yes ∧
      supply .purposeLimited consent beyond = .no) ↔ consent ∧ ¬ beyond := by
  cases consent <;> cases beyond <;> decide +kernel

theorem adultPublisher :
    let s := observe [.«发布含未成年人信息», .«发布未成年人素材»] [.«未成年»]
    art13_2.scope .user .duty .«取得监护人同意» s = .yes ∧
    art13_5.scope .user .effect .«视为获得权利人展示同意» s = .yes ∧
    art13_5.scope .user .effect .«取得监护人同意» s = .unknown := by decide +kernel

theorem objectionDoesNotStopAcceptance :
    let s := observe [.«协议更新», .«继续登录», .«对修订有异议», .«继续使用»] []
    art14_3.scope .user .effect .«视为接受修订» s = .yes ∧
    paragraph_13307.scope .user .effect .«视为接受修订» s = .yes ∧
    paragraph_13307.scope .user .duty .«立即停止登录» s = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.ToutiaoAgreement
