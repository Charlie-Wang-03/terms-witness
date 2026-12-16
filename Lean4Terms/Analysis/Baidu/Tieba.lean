import Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.Agreement

namespace Lean4Terms.Analysis.Baidu.Tieba
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem syncWithoutSanction :
    let s := observe [.«贴吧删帖»] [.«贴吧判违规», .«应用判违规»]
    paragraph_559.scope .provider .effect .«跨端同步发删帖» s = .yes ∧
    paragraph_559.scope .provider .power .«百度应用处置» s = .no ∧
    paragraph_559.scope .provider .power .«贴吧处置» s = .no := by decide +kernel

theorem oneFinding :
    let s := observe [.«应用判违规»] [.«贴吧判违规»]
    paragraph_559.scope .provider .power .«贴吧处置» s = .yes ∧
    paragraph_559.scope .provider .power .«百度应用处置» s = .yes ∧
    paragraph_559.scope .provider .duty .«贴吧处置» s = .unknown := by decide +kernel

theorem duplicate :
    let repeated := observe [.«同文多次出现»] []
    let accepted := observe [.«属四二列举文章»] [.«情节严重»]
    paragraph_3634.scope .user .effect .«属四二列举文章» repeated = .yes ∧
    paragraph_3463.scope .provider .power .«免预告直接删文» accepted = .yes ∧
    paragraph_3463.scope .provider .power .«关闭部分权限暂停直至删号» accepted = .no := by decide +kernel

theorem adjacentRules :
    let s := observe [.«含联系方式», .«官方认证», .«用户行为致百度损失»] []
    paragraph_2362.scope .user .ban .«发布医疗美容相关信息» s = .no ∧
    paragraph_2362.scope .user .duty .«赔偿百度损失» s = .yes := by decide +kernel

theorem serviceTiming :
    let s := observe [.«检修维护所致», .«收费服务中断», .«合理时间内», .«服务变更中断或终止»]
      [.«免费网络服务», .«取消服务», .«终止服务»]
    paragraph_6569.scope .provider .disclaimer .«收费服务中断责任» s = .yes ∧
    paragraph_6569.scope .provider .effort .«尽可能预先通告» s = .yes ∧
    paragraph_6469.scope .provider .noDuty .«通知服务变动» s = .no ∧
    paragraph_6672.scope .provider .noDuty .«通知取消或终止» s = .no := by decide +kernel

theorem overlappingClaims :
    let s := observe [.«原创内容», .«发表或上传», .«贴吧上传发布或传输», .«贴吧元素或衍生品»] []
    paragraph_3027.scope .user .effect .«权属用户或原作者» s = .yes ∧
    paragraph_3100.scope .provider .permission .«合理使用贴吧内容» s = .yes ∧
    paragraph_5784.scope .provider .effect .«保留完整所有权及知识产权» s = .yes := by decide +kernel

theorem exceptionDoesNotGrant :
    let s := observe [.«法律法规另有规定»] [.«用户同意»]
    paragraph_4754.scope .provider .ban .«向公司外主体披露个人信息» s = .no ∧
    paragraph_4754.scope .provider .permission .«向公司外主体披露个人信息» s = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Tieba
