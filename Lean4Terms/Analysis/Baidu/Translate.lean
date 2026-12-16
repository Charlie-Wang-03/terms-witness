import Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.Agreement

namespace Lean4Terms.Analysis.Baidu.Translate
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem temporaryFreeze :
    let s := observe [] [.«翻译权限永久冻结», .«翻译权限注销»]
    paragraph_6844.scope .provider .power .«暂时冻结翻译权限» s = .yes ∧
    paragraph_7123.scope .provider .power .«删除或其他处理账号内容信息» s = .no ∧
    paragraph_7192.scope .provider .permission .«继续保存用户及全部交易信息» s = .unknown := by
  decide +kernel

theorem competingDispositions :
    let s := observe [.«翻译权限永久冻结», .«合同关系终止»] []
    paragraph_7123.scope .provider .power .«删除或其他处理账号内容信息» s = .yes ∧
    paragraph_7192.scope .provider .permission .«继续保存用户及全部交易信息» s = .yes ∧
    paragraph_7123.scope .provider .duty .«删除或其他处理账号内容信息» s = .unknown := by
  decide +kernel

theorem transactions :
    let s := observe [.«服务暂停中断或终止», .«此前已与用户或服务商订约», .«合同部分履行»] [.«合同尚未履行»]
    paragraph_7362.scope .provider .power .«删除合同及物品信息» s = .no ∧
    paragraph_7433.scope .provider .power .«同时通知交易对方» s = .yes ∧
    paragraph_7433.scope .provider .duty .«同时通知交易对方» s = .unknown := by decide +kernel

theorem inputStatus :
    let s := observe [.«用户输入», .«法定保护期限内»] []
    paragraph_1361.scope .provider .effect .«输入不视为隐私资料» s = .yes ∧
    paragraph_5624.scope .provider .permission .«独占发布展示翻译分发转授权» s = .unknown ∧
    paragraph_5624.scope .provider .permission .«独占发布展示翻译分发转授权»
      (observe [.«用户输入», .«法定保护期限内»] [.«使用中形成或提供非个人信息»]) = .no := by decide +kernel

theorem feedbackClocks :
    let s := observe [.«专家增强版», .«对译文有异议», .«收到投诉举报», .«需进一步核查»] []
    paragraph_656.scope .user .duty .«十日内线上退回修改» s = .yes ∧
    paragraph_4876.scope .provider .duty .«及时先行联系» s = .yes ∧
    paragraph_4876.scope .provider .duty .«十五工作日内核查反馈» s = .unknown ∧
    paragraph_4876.scope .provider .duty .«十五工作日内核查反馈»
      (observe [.«收到投诉举报», .«一般情况»] []) = .yes := by decide +kernel

/-- Percentages, seats and actual control are independent alternatives.
    The caller supplies valid totals and whether these facts were established. -/
def controlFacts (votes total seats board : Nat) (control : Truth) : Evidence
  | .«持有超过半数投票权» => if 2 * votes > total then .yes else .no
  | .«有权委派过半管理成员» => if 2 * seats > board then .yes else .no
  | .«实际决定或控制运营» => control
  | _ => .unknown

theorem controlBoundary :
    paragraph_8943.scope .provider .effect .«构成控制» (controlFacts 50 100 2 4 .no) = .no ∧
    paragraph_8943.scope .provider .effect .«构成控制» (controlFacts 50 100 2 4 .unknown) = .unknown ∧
    paragraph_8943.scope .provider .effect .«构成控制» (controlFacts 51 100 2 4 .no) = .yes ∧
    paragraph_8943.scope .provider .effect .«构成控制» (controlFacts 50 100 3 4 .no) = .yes ∧
    paragraph_8943.scope .provider .effect .«构成控制» (controlFacts 50 100 2 4 .yes) = .yes := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Translate
