import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Agreement

namespace Lean4Terms.Analysis.ByteDance.VolcengineTerms
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

-- The owner delegates a permission on a designated account. No credential transfer follows.
theorem operationsWithoutLending :
    let s := observe [.«支持授权管理», .«指定账号», .«授权账号操作»] [.«公司书面同意»]
    art1_2_3.scope .user .permission .«授权操作权限» s = .yes ∧
    art1_2_2.scope .user .ban .«授权他人使用账号» s = .yes ∧
    art1_2_3.scope .user .effect .«受托操作视同本人» s = .yes ∧
    art1_2_3.scope .user .liability .«承担相关费用» s = .yes := by decide +kernel

theorem noImplicitPurge :
    let s := observe [.«连续十二个月未登录官网», .«已注销»]
      [.«有可用服务», .«违反法律», .«违反协议»]
    art1_4_3.scope .provider .power .«注销账号» s = .yes ∧
    art1_4_2.scope .provider .power .«清空客户数据» s = .no ∧
    art1_5_1.scope .user .permission .«申诉解除限制» s = .yes := by decide +kernel

theorem purposeBoundary :
    let s := observe [.«已接受委托»] []
    art2_6.scope .provider .permission .«修改业务数据» s = .unknown ∧
    art2_6.scope .provider .ban .«超出服务目的处理» s = .yes ∧
    art2_6.scope .provider .permission .«修改业务数据»
      (observe [.«已接受委托», .«服务目的内»] []) = .yes := by decide +kernel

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

end Lean4Terms.Analysis.ByteDance.VolcengineTerms
