import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement

namespace Lean4Terms.Analysis.ByteDance.DoubaoAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f

set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

/-- Every recorded row has a gate witness and the appropriate event / non-event pair. -/
theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

theorem personalLicense :
    art2_11.scope .user .permission .«使用软件»
      (observe [.«个人用途», .«合法使用»] [.«商业用途», .«许可已撤销»]) = .yes ∧
    art2_11.scope .user .permission .«使用软件»
      (observe [.«个人用途», .«合法使用», .«商业用途»] []) = .no ∧
    art2_11.scope .user .permission .«使用软件»
      (observe [.«个人用途», .«合法使用»] [.«商业用途»]) = .unknown := by decide +kernel

/-- The same subject matter can carry a non-ownership statement and a use restriction. -/
theorem ownershipAndUse :
    let s := observe [.«生成输出», .«个人版», .«法律范围», .«用户内容», .«上传»] []
    art9_1.scope .provider .effect .«不主张输出所有权» s = .yes ∧
    art2_2.scope .user .ban .«商用输出» s = .yes ∧
    art9_2.scope .provider .permission .«模型服务优化» s = .yes ∧
    art9_2.scope .user .permission .«商用输出» s = .unknown := by decide +kernel

/-- Instruction authority alone cannot settle whether a manual check has been triggered. -/
theorem taskStages :
    let initial := observe [.«发送任务»] []
    let prompted := observe [.«发送任务», .«触发确认», .«需人工操作»] []
    taskAuthorization initial = .yes ∧ mustCheck initial = .unknown ∧
    taskAuthorization prompted = .yes ∧ mustCheck prompted = .yes := by decide +kernel

theorem sharingAfterPermission :
    let s := observe [.«书面许可», .«分享或转发», .«商业用途»] []
    art6_1_1.scope .userOrThird .ban .«复制内容» s = .no ∧
    art6_3_4.scope .userOrThird .ban .«商用数据» s .independentBans = .yes ∧
    art6_3_1.scope .userOrThird .ban .«泄露数据» s = .unknown := by decide +kernel

theorem inheritedException :
    art5_1_2_1.scope .user .ban .«非法侵入» (observe [.«法律允许»] []) = .no ∧
    art5_1_2_1.scope .user .ban .«非法侵入»
      (observe [] [.«法律允许», .«事先书面许可»]) = .yes := by decide +kernel

theorem priorityNeedsEvidence :
    let s := observe [.«涉及许可组件», .«明示覆盖»] []
    let b : Binding := ⟨12856, "桌面开源声明", "example", .yes⟩
    paragraph_12856.preference .«组件许可优先» s b = .yes ∧
    paragraph_12856.preference .«组件许可优先» s { b with version := "" } = .unknown ∧
    paragraph_12856.preference .«组件许可优先» s { b with start := 0 } = .unknown ∧
    paragraph_12856.preference .«组件许可优先»
      (observe [.«涉及许可组件»] [.«明示覆盖»]) b = .no := by decide +kernel

theorem componentInput (own licensed : Bool) :
    (inputCompliance own licensed == .fulfilled) = true ↔ inputBasis own licensed := by
  unfold inputBasis
  cases own <;> cases licensed <;> decide +kernel

theorem feeBound (paid award : Nat) :
    cap (observe [.«赔偿责任»] [.«法律另定»]) (some paid) (some award) = .yes ↔
      award ≤ paid := by
  change (if award ≤ paid then Truth.yes else .no) = .yes ↔ _
  split <;> simp_all

theorem feeException :
    cap (observe [.«赔偿责任», .«法律另定»] []) (some 0) (some 1) = .unknown ∧
    cap (observe [.«赔偿责任»] [.«法律另定»]) none (some 1) = .unknown ∧
    cap (observe [.«赔偿责任»] [.«法律另定»]) (some 0) (some 1) = .no := by decide +kernel

theorem adultPublisher :
    art12_5.scope .user .effect .«推定已获展示同意»
      (observe [.«含未成年人素材», .«发布»] [.«未成年»]) = .yes := by decide +kernel

theorem privacyIsNotAnOrganizationalOverride :
    let s := observe [.«企业版», .«存在组织另约», .«同一事项冲突»] []
    let b : Binding := ⟨8514, "组织另约", "example", .yes⟩
    art7_2.preference .«组织另约优先» s b = .yes ∧
    art7_2.preference .«组织另约优先» s { b with reference := "企业场景隐私政策" } = .unknown := by
  decide +kernel

theorem disclosureDifference (consent beyond : Bool) :
    (disclosureBan .independentBans consent beyond = .yes ∧
      disclosureBan .purposeLimited consent beyond = .no) ↔
      consent = true ∧ beyond = false := by
  cases consent <;> cases beyond <;> decide +kernel

theorem disclosureWitness :
    disclosureBan .independentBans true false = .yes ∧
    disclosureBan .purposeLimited true false = .no ∧
    disclosureBan .purposeLimited false false = .yes ∧
    art6_3_4.scope .userOrThird .permission .«向第三人提供数据»
      (disclosureFacts true false) .purposeLimited = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.DoubaoAgreement
