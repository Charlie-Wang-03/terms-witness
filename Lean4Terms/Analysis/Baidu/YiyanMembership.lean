import Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33.Agreement

namespace Lean4Terms.Analysis.Baidu.YiyanMembership
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem activationGap :
    let s := observe [.«联合会员支付成功», .«百度产品且一号多百度账号»] [.«合作权益已激活»]
    paragraph_4143.scope .user .effect .«可开通文心一言权益» s = .yes ∧
    paragraph_4143.scope .provider .effect .«仅向购买时登录百度账号发放» s = .yes ∧
    paragraph_4143.scope .external .duty .«立即开通合作权益» s = .no ∧
    paragraph_4143.scope .external .duty .«立即开通合作权益»
      (observe [.«联合会员支付成功», .«百度产品且一号多百度账号», .«合作权益已激活»] []) = .yes := by
  decide +kernel

theorem overlapWithoutTransfer :
    let s := observe [.«已开会员», .«另开百度旗下会员», .«权益内容重合», .«同主体多账号会员登录»] []
    paragraph_3576.scope .user .permission .«叠加享受重合权益» s = .yes ∧
    paragraph_2731.scope .provider .effect .«独立识别百度账号» s = .yes ∧
    paragraph_2781.scope .user .ban .«跨账号转移会员权益» s = .yes ∧
    paragraph_3576.scope .user .permission .«叠加享受重合权益»
      (observe [.«已开会员», .«另开百度旗下会员», .«同主体多账号会员登录»] []) = .unknown := by
  decide +kernel

theorem reportBeforeDecision :
    let s := observe [.«收到违约举报»] []
    paragraph_7316.scope .provider .power .«独立判断会员违约» s = .yes ∧
    paragraph_7404.scope .provider .power .«中止或终止会员服务» s = .unknown ∧
    paragraph_7404.scope .provider .power .«中止或终止会员服务»
      (observe [.«收到违约举报», .«判断会员违约»] []) = .yes ∧
    paragraph_7737.scope .provider .effect .«会员中止终止情形»
      (observe [.«收到违约举报», .«判断会员违约»] []) = .unknown := by decide +kernel

theorem technicalAppeal :
    let s := observe [.«产品技术原因», .«购买时重复扣款», .«提供信息并配合»] []
    paragraph_5085.scope .user .permission .«提出退款申诉» s = .yes ∧
    paragraph_5085.scope .provider .power .«办理退款» s = .unknown ∧
    paragraph_5085.scope .provider .power .«办理退款»
      (observe [.«产品技术原因», .«购买时重复扣款», .«提供信息并配合», .«核实属实»] []) = .yes ∧
    paragraph_5085.scope .provider .duty .«办理退款» s = .unknown := by decide +kernel

theorem exceptionAndTransaction :
    let s := observe [.«会员已中止或终止», .«费用已收», .«协议另有退费约定»] []
    paragraph_7964.scope .provider .effect .«已收费不退» s = .no ∧
    paragraph_7997.scope .provider .power .«决定退费» s = .unknown ∧
    paragraph_7997.scope .provider .power .«决定退费»
      (observe [.«会员已中止或终止», .«费用已收», .«协议另有退费约定», .«平台交易仍在进行»] []) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.YiyanMembership
