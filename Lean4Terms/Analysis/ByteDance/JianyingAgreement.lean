import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement

namespace Lean4Terms.Analysis.ByteDance.JianyingAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

-- Compare two readings on the same component, holding all other facts fixed.
def uploadedOnly : Evidence := observe [.«上传», .«作品或内含组成部分»] [.«发布»]

theorem uploadBoundary :
    art11_3.scope .provider .permission .«多层再许可» uploadedOnly .uploaded = .yes ∧
    art11_3.scope .provider .permission .«多层再许可» uploadedOnly .posted = .no ∧
    art11_2.scope .user .duty .«具有原创或合法授权» uploadedOnly = .no ∧
    art11_2.scope .user .effect .«上传作品归用户或原作者» uploadedOnly = .yes := by
  decide +kernel

-- An AI input and a component in a publication need not have the same rights chain.
theorem distinctUpstream :
    let s := observe [.«发布», .«作品或内含组成部分»] [.«使用AI功能», .«提交输入»]
    art11_3.scope .provider .permission .«多层再许可» s .posted = .yes ∧
    art11_2.scope .user .duty .«具有原创或合法授权» s = .yes ∧
    art6_2.scope .user .duty .«自有或获含转授权许可» s = .no ∧
    art6_3.scope .user .duty .«具有原权或合法授权» s = .no := by decide +kernel

theorem closureAndCopies :
    let s := observe [.«发布内容», .«已注销»] [.«另有保存处理规定»]
    art3_8.scope .provider .permission .«账号自动同步至其他产品» s = .yes ∧
    art3_10.scope .provider .duty .«删除或匿名化等处理» s = .yes ∧
    art3_10.scope .provider .duty .«删除内容» s = .unknown := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.JianyingAgreement
