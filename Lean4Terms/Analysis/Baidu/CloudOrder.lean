import Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396.Agreement

namespace Lean4Terms.Analysis.Baidu.CloudOrder
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

def correction (businessDays : Nat) (corrected : Truth) : Evidence
  | .«发现订购违约» | .«接到改正通知» => .yes
  | .«已过三工作日» => if 3 < businessDays then .yes else .no
  | .«已经改正» => corrected
  | _ => .unknown

theorem correctionWindow :
    paragraph_3552.scope .provider .power .«直接暂停终止使用权或服务» (correction 1 .no) = .yes ∧
    paragraph_3552.scope .provider .power .«逾期停止提供产品服务» (correction 1 .no) = .no ∧
    paragraph_3552.scope .provider .power .«逾期停止提供产品服务» (correction 3 .no) = .no ∧
    paragraph_3552.scope .provider .power .«逾期停止提供产品服务» (correction 4 .no) = .yes ∧
    paragraph_3552.scope .provider .power .«逾期停止提供产品服务» (correction 4 .yes) = .no ∧
    paragraph_3552.scope .provider .power .«逾期停止提供产品服务» (correction 4 .unknown) = .unknown := by
  decide +kernel

theorem repairExceptions :
    let s := observe [.«订购期限内», .«已联系智能云», .«非人为操作故障», .«非云控制范围事项»] []
    paragraph_1657.scope .provider .duty .«全天候提供在线工单系统解答问题» s = .yes ∧
    paragraph_1698.scope .provider .duty .«联系后二十四小时内排障并恢复» s = .no ∧
    paragraph_1698.scope .provider .duty .«联系后二十四小时内排障并恢复»
      (observe [.«订购期限内», .«已联系智能云», .«非人为操作故障»] [.«用户原因», .«不可抗力», .«非云控制范围事项»]) = .yes := by decide +kernel

theorem noGeneralAccess :
    let s := observe [.«为用户要求的服务», .«云向第三方分享用户数据», .«合理必要范围»]
      [.«为技术协助排障», .«为技术协助解决问题»]
    paragraph_5138.scope .parties .effect .«符合保密条款排除事项» s = .yes ∧
    paragraph_5204.scope .provider .ban .«访问用户数据» s = .yes ∧
    paragraph_5204.scope .provider .permission .«访问用户数据» s = .unknown := by decide +kernel

theorem consentScope :
    let s := observe [.«披露方书面同意披露», .«合作中获知对方保密资料», .«符合保密条款排除事项»] []
    paragraph_5072.scope .parties .effect .«符合保密条款排除事项» s = .yes ∧
    paragraph_4523.scope .parties .ban .«向第三方透露对方保密资料» s = .no ∧
    paragraph_5953.scope .user .duty .«按规则保密折扣优惠» s = .unknown := by decide +kernel

theorem noticeOfTermination :
    let s := observe [.«严重违反订购协议», .«已决定提前终止»] [.«提前终止通知已送达»]
    paragraph_5734.scope .provider .power .«提前终止订购协议» s = .yes ∧
    paragraph_5734.scope .provider .effect .«提前终止生效» s = .no ∧
    paragraph_5734.scope .provider .effect .«提前终止生效»
      (observe [.«严重违反订购协议», .«已决定提前终止», .«提前终止通知已送达»] []) = .yes := by
  decide +kernel

theorem cap :
    let status := paragraph_6711.scope .provider .effect .«违约赔偿总额不超过相应服务费总额»
      (observe [.«云承担订购违约赔偿责任»] [])
    withinCap status (some 60) (some 60) = .yes ∧
    withinCap status (some 60) (some 61) = .no ∧
    withinCap status none (some 61) = .unknown ∧
    paragraph_6062.scope .provider .duty .«按服务赔偿标准赔偿» (observe [] []) = .unknown := by
  decide +kernel

theorem prepayment :
    let s := observe [.«预付费», .«下单后七天届满», .«余额不足»] [.«及时支付», .«已付清», .«后付费»]
    paragraph_3964.scope .provider .effect .«订单自动失效» s = .yes ∧
    paragraph_4056.scope .provider .power .«拒绝服务» s = .yes ∧
    paragraph_4268.scope .provider .duty .«提供余额不足提醒» s = .no := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.CloudOrder
