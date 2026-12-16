import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement

namespace Lean4Terms.Analysis.Baidu.Membership
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

def remedy (s : Evidence) :=
  (paragraph_4070.scope .user .permission .«提出退款申诉» s,
   paragraph_4070.scope .provider .power .«办理退款» s)

theorem filingBeforeConfirmation :
    remedy (observe [.«产品技术原因», .«购买时重复扣款»] []) = (.yes, .unknown) ∧
    remedy (observe [.«产品技术原因», .«无法享受所购服务»] [.«核实属实»]) = (.yes, .no) ∧
    remedy (observe [.«购买时重复扣款»] [.«产品技术原因»]) = (.no, .no) := by decide +kernel

theorem reviewDoesNotGuaranteeRefund :
    let s := observe [.«产品技术原因», .«购买时重复扣款», .«提供信息并配合», .«核实属实»] []
    remedy s = (.yes, .yes) ∧
    paragraph_4070.scope .provider .duty .«办理退款» s = .unknown := by decide +kernel

theorem distinctExceptionGrounds :
    let s := observe [.«重大瑕疵致完全不能使用»] [.«产品技术原因»]
    paragraph_3452.scope .provider .effect .«进入退费例外» s = .yes ∧
    remedy s = (.no, .no) := by decide +kernel

theorem interruptionAloneIsInsufficient :
    let s := observe [.«会员已中止或终止», .«费用已收»] []
    paragraph_6708.scope .provider .effect .«已收费不退» s = .unknown ∧
    paragraph_6741.scope .provider .power .«决定退费» s = .unknown := by decide +kernel

theorem noEraseByNonpayment :
    let s := observe [.«到期未续费»] [.«自行清空»]
    paragraph_6438.scope .provider .effect .«主动结束情形» s = .yes ∧
    paragraph_2886.scope .provider .duty .«同步删除在线数据» s = .no := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Membership
