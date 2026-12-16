import Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.Agreement

namespace Lean4Terms.Analysis.Baidu.CloudService
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- Count distinct accounts with either listed behavior at the same time.
    Count identity once even if an account meets both descriptions. -/
def related (offending : Nat) : Evidence
  | .«同一或关联主体多个云账号» | .«多个云账号同一实名» => .yes
  | .«同时至少两账号恶意欠费或违规» => if 2 ≤ offending then .yes else .no
  | _ => .unknown

theorem sharedIdentity :
    paragraph_2665.scope .provider .power .«统一处理多个云账号» (related 1) = .no ∧
    paragraph_2665.scope .provider .power .«统一处理多个云账号» (related 2) = .yes ∧
    paragraph_2571.scope .provider .power .«统一处理多个云账号» (related 1) = .unknown ∧
    paragraph_2794.scope .provider .power .«统一处理多个云账号» (related 1) = .unknown := by decide +kernel

theorem credentials :
    let s := observe [.«智能云个人账号», .«要求进一步验证»] [.«通过所需认证验证»]
    paragraph_1191.scope .user .effect .«属百度通用账号» s = .yes ∧
    paragraph_2298.scope .user .effect .«尚不具相关产品使用资格» s = .yes ∧
    paragraph_2446.scope .user .permission .«每个账号独立活动» s = .yes := by decide +kernel

theorem siteEffect :
    let s := observe [.«使用云欺诈»] [.«已发生免责三所述云注销»]
    paragraph_7047.scope .provider .power .«百度网站内披露» s = .yes ∧
    paragraph_7047.scope .provider .possibility .«注销智能云账号» s = .yes ∧
    paragraph_7047.scope .provider .effect .«所有网站服务同时终止» s = .no ∧
    paragraph_7047.scope .provider .effect .«所有网站服务同时终止»
      (observe [.«使用云欺诈», .«已发生免责三所述云注销»] []) = .yes := by decide +kernel

theorem powerAndDetection :
    let s := observe [.«滥用系统资源»] [.«发现资源滥用»]
    paragraph_6505.scope .provider .power .«主机强制停机» s = .yes ∧
    paragraph_5094.scope .provider .effect .«主机强制停机» s = .no ∧
    paragraph_5094.scope .provider .effect .«账号立即冻结»
      (observe [.«滥用系统资源», .«发现资源滥用»] []) = .yes := by decide +kernel

theorem threat :
    let s := observe [.«业务致频繁受攻击», .«因此威胁平台或用户», .«已发现该情形», .«未按要求消除影响»]
      [.«未及时更正行为»]
    paragraph_6150.scope .provider .effect .«账号立即冻结» s = .yes ∧
    paragraph_6150.scope .provider .effect .«主机强制停机»
      (observe [.«业务致频繁受攻击», .«因此威胁平台或用户», .«已发现该情形»]
        [.«未按要求消除影响», .«未及时更正行为»]) = .no := by decide +kernel

def overdue (days : Nat) (limit : Option Nat) : Evidence
  | .«欠费超过产品规定天数» =>
    match limit with
    | none => .unknown
    | some d => if d < days then .yes else .no
  | _ => .unknown

theorem strictThreshold (d : Nat) :
    paragraph_6541.scope .provider .power .«彻底销毁资源» (overdue d none) = .unknown ∧
    paragraph_6541.scope .provider .power .«彻底销毁资源» (overdue d (some d)) = .no ∧
    paragraph_6541.scope .provider .power .«彻底销毁资源» (overdue (d + 1) (some d)) = .yes ∧
    paragraph_6541.scope .provider .effect .«资源不可恢复» (overdue (d + 1) (some d)) = .unknown := by
  have h : ¬ d < d := Nat.lt_irrefl d
  have h' : d < d + 1 := Nat.lt_succ_self d
  unfold overdue
  simp only [h, h', ite_false, ite_true]
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem deemedReceipt :
    let s := observe [.«通知已发送»] []
    paragraph_9231.scope .provider .effect .«当日视为送达» s = .yes ∧
    paragraph_7361.scope .provider .disclaimer .«收到或及时收到通知保证» s = .yes ∧
    paragraph_7550.scope .user .liability .«联系错误或邮箱问题后果» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.CloudService
