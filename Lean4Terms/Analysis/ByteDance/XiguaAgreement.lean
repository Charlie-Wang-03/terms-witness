import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement

namespace Lean4Terms.Analysis.ByteDance.XiguaAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

def adverse : List Clause :=
  [art4_3_1, art4_3_2, art4_3_3, art4_3_4, art4_3_5, art4_3_6, art4_3_7, art4_3_8,
   art4_3_9, art4_3_10, art4_3_11]

/-- Require both directions, so an unpaired way or a missing duty cannot pass silently. -/
def paired (c : Clause) : Bool :=
  let hits := c.rules.filter (fun r ↦ r.way == .resistSpread || r.way == .erase)
  !hits.isEmpty && hits.all fun r ↦
    c.scope .user .ban r.action (observe [] []) .common .erase == .yes &&
    c.scope .user .duty r.action (observe [] []) .common .resistSpread == .yes

theorem pairedThroughout : adverse.all paired = true := by decide +kernel

/-- Fix a classified item. A feasible response is represented by whether it removes
    the item and whether it counts as active resistance under the selected standard.
    No assumption that removal works, is available, or is the only response. -/
structure Response where
  removes : Bool
  resists : Bool

def compliant (ban duty : Truth) (r : Response) : Prop :=
  (ban = .no ∨ r.removes = false) ∧ (duty = .no ∨ r.resists = true)

def deletionBan := art4_3_1.scope .user .ban .«标题夸张且严重不符»
  (observe [] []) .common .erase

def resistance := art4_3_1.scope .user .duty .«标题夸张且严重不符»
  (observe [] []) .common .resistSpread

/-- Covers arbitrary feasible sets, including nontechnical means of resisting spread. -/
theorem responseCriterion (available : Response → Prop) :
    (∃ r, available r ∧ compliant deletionBan resistance r) ↔
      ∃ r, available r ∧ r.removes = false ∧ r.resists = true := by
  have h : deletionBan = .yes := by decide +kernel
  have d : resistance = .yes := by decide +kernel
  simp [compliant, h, d]

theorem twoFeasibleSets :
    (¬ ∃ r, (r = ⟨true, true⟩ ∨ r = ⟨false, false⟩) ∧ compliant deletionBan resistance r) ∧
    (∃ r, (r = ⟨true, true⟩ ∨ r = ⟨false, true⟩) ∧ compliant deletionBan resistance r) := by
  constructor
  · rw [responseCriterion]
    rintro ⟨r, h | h, hn, hy⟩ <;> subst r <;> contradiction
  · rw [responseCriterion]
    exact ⟨⟨false, true⟩, Or.inr rfl, rfl, rfl⟩

/-- Hypothetical local exception only for an author's own corrective removal.
    A positive preservation finding blocks the exception. Missing evidence stays open. -/
def revisedBan (own corrective preserve : Truth) : Truth :=
  both deletionBan (invert (both (both own corrective) (invert preserve)))

theorem repairBoundary (own corrective preserve : Truth) :
    revisedBan own corrective preserve = .no ↔
      own = .yes ∧ corrective = .yes ∧ preserve = .no := by
  cases own <;> cases corrective <;> cases preserve <;> decide +kernel

theorem repairRestoresOnlyResistance (r : Response) :
    compliant (revisedBan .yes .yes .no) resistance r ↔ r.resists = true := by
  have h : revisedBan .yes .yes .no = .no := by decide +kernel
  have d : resistance = .yes := by decide +kernel
  simp [compliant, h, d]

theorem noImplicitException :
    revisedBan .yes .yes .unknown = .unknown ∧ revisedBan .no .yes .no = .yes ∧
    revisedBan .yes .yes .yes = .yes ∧ revisedBan .yes .no .no = .yes ∧
    art4_3_1.scope .user .permission .«标题夸张且严重不符»
      (observe [] []) .common .erase = .unknown := by decide +kernel

theorem separateActorsAndObjects :
    let s := observe [.«违反协议», .«法律范围»] []
    art7_1.scope .provider .power .«删除内容» s = .yes ∧
    art8_5.scope .user .claim .«依法保护删除权» s = .yes ∧
    art8_5.scope .user .permission .«删除个人信息» s = .yes ∧
    art4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .erase = .yes ∧
    art4_3_1.scope .provider .ban .«标题夸张且严重不符» s .common .erase = .unknown := by
  decide +kernel

theorem namedDestinations :
    let s := observe [.«发布», .«特别说明», .«关联版本», .«提供内容服务»] []
    art3_7.scope .provider .duty .«关联版本同步» s = .no ∧
    art3_9.scope .provider .permission .«自动同步» s = .unknown ∧
    art3_9_1.scope .provider .duty .«向今日头条系列同步全部或部分» s = .yes ∧
    art3_9_2.scope .provider .duty .«向悟空浏览器系列同步全部或部分» s = .yes := by
  decide +kernel

/-- On a nonempty selection reading, one cannot infer the fate of a given post. -/
theorem partialSelection (x y : Nat) (hne : x ≠ y) :
    art3_9_1.scope .provider .duty .«向今日头条系列同步全部或部分»
      (observe [.«发布», .«提供内容服务»] []) = .yes ∧
    ∃ picked : List Nat, picked ≠ [] ∧ (∀ a ∈ picked, a ∈ [x,y]) ∧ x ∉ picked := by
  constructor
  · decide +kernel
  · exact ⟨[y], by simp, by simp, by simp [hne]⟩

theorem reminderWithoutResponse :
    let s := observe [.«闲置处置拟实施», .«已发提示»] [.«按提示操作»]
    art3_11.scope .provider .duty .«冻结或收回» s = .unknown ∧
    art3_11.scope .provider .duty .«冻结或收回»
      (observe [.«闲置处置拟实施», .«已发提示», .«已收提示»] [.«按提示操作»]) = .yes ∧
    art3_11.scope .provider .effect .«记录不可恢复»
      (observe [.«已冻结»] [.«已收回»]) = .no := by decide +kernel

theorem uploadWithoutPost :
    let s := observe [.«上传», .«作品或内含组成部分»] [.«发布»]
    art10_2.scope .user .duty .«具有原创或合法授权» s = .no ∧
    art10_3.scope .provider .permission .«多层再许可» s .posted = .no ∧
    art10_3.scope .provider .permission .«多层再许可» s .uploaded = .yes := by decide +kernel

theorem localException :
    let s := observe [.«损失», .«赔偿责任», .«法律另定»] []
    art14_7.scope .provider .disclaimer .«间接损害» s = .yes ∧
    art14_7.scope .provider .effect .«赔偿以已付费用为限» s = .no := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.XiguaAgreement
