import Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.Agreement

namespace Lean4Terms.Analysis.Baidu.YiyanRenewal
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem instructionGap :
    let s := observe [.«选择终止前已委托指令», .«成功取消续费»]
      [.«终止选择前已执行完毕», .«该指令已扣款»]
    paragraph_2673.scope .provider .effect .«到期后不续费» s = .yes ∧
    paragraph_2718.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_2951.scope .provider .effect .«旧指令继续有效» s = .no ∧
    paragraph_2718.scope .provider .effect .«已收费不退» s = .no := by decide +kernel

theorem executionRefinesMandate (s : Evidence) :
    paragraph_2951.scope .provider .effect .«旧指令继续有效» s = .yes ↔
      paragraph_2718.scope .provider .effect .«旧指令继续有效» s = .yes ∧
        s .«终止选择前已执行完毕» = .yes := by
  let applies := fun t ↦ either .no (both (both t .yes) .yes)
  change applies (both (both .yes (s .«选择终止前已委托指令»)) (s .«终止选择前已执行完毕»)) = .yes ↔
    applies (both .yes (s .«选择终止前已委托指令»)) = .yes ∧ s .«终止选择前已执行完毕» = .yes
  cases s .«选择终止前已委托指令» <;> cases s .«终止选择前已执行完毕» <;> decide

theorem completedInstruction :
    let s := observe [.«选择终止前已委托指令», .«终止选择前已执行完毕», .«该指令已扣款»] []
    paragraph_2951.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_2951.scope .provider .effect .«已收费不退» s = .yes := by decide +kernel

theorem noticeAndDebit :
    let s := observe [.«拟接受或续费», .«安排自动续费», .«选择不取消»] []
    paragraph_2213.scope .provider .duty .«接受前或到期前五日显著提示» s = .yes ∧
    paragraph_1751.scope .provider .permission .«扣款前通知» s = .yes ∧
    paragraph_1751.scope .user .effect .«视为同意尝试扣款» s = .yes ∧
    paragraph_1751.scope .provider .duty .«开通下一周期会员» s = .unknown := by decide +kernel

theorem retryNeedsChannel :
    let s := observe [.«余额不足致失败», .«余额恢复充足»] [.«主动取消续费»]
    let t := observe [.«余额不足致失败», .«余额恢复充足», .«渠道支持续扣»] [.«主动取消续费»]
    paragraph_692.scope .provider .possibility .«继续自动续费» s = .unknown ∧
    paragraph_692.scope .provider .possibility .«继续自动续费» t = .yes ∧
    paragraph_692.scope .provider .duty .«恢复会员及续费服务» t = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.YiyanRenewal
