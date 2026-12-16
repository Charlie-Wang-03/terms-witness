import Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.Agreement

namespace Lean4Terms.Analysis.Baidu.Storage
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- Measured against a single time slice for the same set of files. -/
def readGates (s : Evidence) :=
  (paragraph_4112.scope .provider .permission .«读取文件名及位置» s,
   paragraph_4112.scope .provider .permission .«读取文件内容» s)

theorem independentAuthorizations :
    readGates (observe [.«开启记忆», .«主动推荐», .«智能服务»] [.«关闭记忆», .«允许读取内容»]) =
      (.yes, .no) ∧
    readGates (observe [.«关闭记忆», .«智能服务», .«允许读取内容»] []) = (.no, .yes) ∧
    readGates (observe [.«关闭记忆»] []) = (.no, .unknown) := by decide +kernel

theorem noPositiveGrantFromException :
    let s := observe [.«非公开存储内容», .«用户同意»] []
    paragraph_6080.scope .provider .ban .«向第三方提供存储内容» s = .no ∧
    paragraph_6080.scope .provider .permission .«向第三方提供存储内容» s = .unknown := by
  decide +kernel

theorem suspensionIsNotTermination :
    let s := observe [.«中止服务»] [.«终止服务», .«取消服务»]
    paragraph_6451.scope .provider .effort .«事后通知» s = .yes ∧
    paragraph_6451.scope .provider .effect .«使用权立即终止» s = .no ∧
    paragraph_6451.scope .provider .possibility .«存储信息不可恢复» s = .no := by decide +kernel

theorem noNoticeDutyVersusEffort :
    let s := observe [.«免费服务», .«变更中断终止», .«终止服务»] []
    paragraph_6234.scope .provider .noDuty .«通知变更中断终止» s = .yes ∧
    paragraph_6451.scope .provider .effort .«事后通知» s = .yes := by decide +kernel

theorem externalGroundDoesNotProveLocalBreach :
    let s := observe [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致»] []
    paragraph_1223.scope .provider .effect .«网盘使用中断» s = .yes ∧
    paragraph_3739.scope .provider .power .«取消会员资格» s = .unknown ∧
    paragraph_1223.scope .provider .power .«拒退剩余权益费用» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Storage
