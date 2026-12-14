import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Agreement

namespace Lean4Terms.Analysis.ByteDance.VolcengineProductsAndServices
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

def bill (balance amount : Nat) : Evidence :=
  if balance < amount then
    observe [.«后付费», .«已出账», .«余额不足»] []
  else observe [.«后付费», .«已出账»] [.«余额不足», .«余额为负»]

-- One positive posted bill, no credit, initial balance nonnegative.
theorem shortfall (balance amount : Nat) :
    art3_4_2.scope .provider .power .«暂停服务» (bill balance amount) = .yes ↔
      0 < amount - balance := by
  unfold bill
  split
  · exact iff_of_true (by decide +kernel) (by omega)
  · exact iff_of_false (by decide +kernel) (by omega)

theorem postingAndSurvival :
    let s := observe [.«后付费», .«已出账», .«已使用产生费用», .«到期终止», .«终止前责任»] []
    art3_4_2.scope .provider .duty .«按账单扣余额» s = .yes ∧
    art3_4_2.scope .provider .power .«暂停服务» (bill 1 2) = .yes ∧
    art3_4_2.scope .provider .power .«暂停服务» (bill 2 2) = .no ∧
    art3_8.scope .user .duty .«足额支付» s = .yes ∧
    art12_4.scope .provider .power .«追缴欠费» s = .yes := by decide +kernel

theorem specialRetention :
    let s := observe [.«部分或全部服务终止», .«另定保留期限», .«服务提供后»] []
    art12_7.scope .provider .duty .«保留十五日» s = .no ∧
    art12_7.scope .provider .duty .«自动清除客户数据» s = .unknown ∧
    art6_6.scope .provider .duty .«合理期限内删除或匿名化» s = .yes ∧
    art12_7.scope .provider .duty .«清除备份» (observe [.«保留期届满»] []) = .yes := by
  decide +kernel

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

end Lean4Terms.Analysis.ByteDance.VolcengineProductsAndServices
