import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement

namespace Lean4Terms.Analysis.Baidu.Renewal
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- The precise scheduling convention is tested in the combined analysis. -/
theorem schedulingAndAuthorization :
    let s := observe [.«列明渠道开通», .«约定扣款账户», .«到期当天»] []
    paragraph_1607.scope .provider .permission .«渠道代扣下期费用» s = .yes ∧
    paragraph_985.scope .provider .duty .«提前二十四小时划扣» s = .unknown := by decide +kernel

theorem unsuccessfulDebit :
    let s := observe [.«已开自动续费», .«余额不足致失败», .«未按时取消»] [.«续费扣款成功»]
    paragraph_1421.scope .user .effect .«视为同意尝试扣款» s = .yes ∧
    paragraph_1421.scope .provider .duty .«开通下一周期会员» s = .no ∧
    paragraph_1761.scope .provider .effect .«当期届满权益结束» s = .yes := by decide +kernel

theorem oldInstructionAgreement (s : Evidence) :
    paragraph_2494.scope .provider .effect .«旧指令继续有效» s =
      paragraph_2659.scope .provider .effect .«旧指令继续有效» s ∧
    paragraph_2494.scope .provider .effect .«已收费不退» s =
      paragraph_2659.scope .provider .effect .«已收费不退» s := ⟨rfl, rfl⟩

theorem choiceDoesNotSettleInstruction :
    let s := observe [.«选择取消», .«成功取消续费», .«选择终止前已委托指令»] []
    paragraph_2449.scope .provider .effect .«到期后不续费» s = .yes ∧
    paragraph_2494.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_2494.scope .provider .effect .«已收费不退» s = .unknown := by decide +kernel

theorem cooperationNotErased :
    let s := observe [.«续费委托默认方式支付», .«扣费差错»] []
    paragraph_2255.scope .provider .effect .«已收费不退» s = .yes ∧
    paragraph_1146.scope .provider .duty .«配合查因» s = .yes ∧
    paragraph_1146.scope .user .duty .«配合查因» s = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Renewal
