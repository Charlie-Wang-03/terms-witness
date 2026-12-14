import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Agreement

namespace Lean4Terms.Analysis.ByteDance.CozeAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

def purchase := observe [.«购买Token», .«申请退款»] []

theorem purchaseDiscretion :
    paragraph_8941.scope .provider .power .«决定Token退款» purchase = .yes ∧
    paragraph_8941.scope .provider .duty .«决定Token退款» purchase = .unknown ∧
    paragraph_8941.scope .user .effect .«无服务金额退款权» purchase = .unknown ∧
    paragraph_9478.scope .user .effect .«Token不可退款» purchase = .yes := by decide +kernel

/-- Compare two readings of `8 for a paid Token. Does it also forbid a voluntary
    refund by the provider? No actual approval or payment is presumed. -/
def refundConsistent (barsVoluntary approved : Bool) : Prop :=
  (approved = true → paragraph_8941.scope .provider .power .«决定Token退款» purchase = .yes) ∧
  (paragraph_9478.scope .user .effect .«Token不可退款» purchase = .yes →
    barsVoluntary = true → approved = false)

theorem exactRefundTension (barsVoluntary approved : Bool) :
    refundConsistent barsVoluntary approved ↔ barsVoluntary = false ∨ approved = false := by
  cases barsVoluntary <;> cases approved <;> unfold refundConsistent <;> decide +kernel

theorem preservingBothDecisions :
    ∀ b : Bool, (∀ approved : Bool, refundConsistent b approved) ↔ b = false := by
  intro b
  constructor
  · intro h
    exact ((exactRefundTension b true).mp (h true)).resolve_right (by decide)
  · intro h a
    exact (exactRefundTension b a).mpr (.inl h)

theorem usableBalanceNotGuaranteed :
    let s := observe [.«未消耗Token», .«怀疑违法违规取得或使用服务或Token», .«调查未完成»]
      [.«购买时另有说明», .«认定欺诈获取使用», .«认定违法违规获取使用»]
    paragraph_9478.scope .user .effect .«自购买或发行起一年内有效» s = .yes ∧
    paragraph_9770.scope .provider .power .«限制账号内全部Token» s = .yes ∧
    paragraph_9770.scope .provider .power .«撤销废除Token» s = .no ∧
    paragraph_9478.scope .user .effect .«自购买或发行起一年内有效»
      (observe [.«未消耗Token»] []) = .unknown := by decide +kernel

def request (separate : Truth) : Evidence := fun f ↦
  if f == .«管理插件请求信息的单独协议» then separate else observe [.«插件请求»] [] f

theorem localOverride (separate : Truth) :
    art6_2.scope .provider .priority .«单独协议优先» (request separate) = separate ∧
    art6_2_2.scope .user .duty .«必要范围回应执行» (request separate) = invert separate ∧
    art5_2_19.scope .user .ban .«处理敏感数据» (request separate) = .yes := by
  cases separate <;> decide +kernel

theorem overrideNeedsVerifiedText :
    art6_2.preference .«单独协议优先» (request .yes)
      ⟨8284, "插件请求信息处理协议", "", .yes⟩ = .unknown ∧
    art6_2.preference .«单独协议优先» (request .yes)
      ⟨8284, "插件请求信息处理协议", "hypothetical", .yes⟩ = .yes := by decide +kernel

theorem reviewAndRemoval :
    let s := observe [] [.«违反协议»]
    art6_1.scope .provider .noDuty .«审核插件» s = .yes ∧
    art6_1_1.scope .provider .power .«审核插件» s = .yes ∧
    art6_1_2.scope .provider .power .«移除或拒绝显示插件内容» s = .no ∧
    art6_1_2.scope .provider .power .«随时删除插件» s = .yes := by decide +kernel

theorem adviceIsNotClearance :
    let s := observe [.«使用输出», .«对最终用户重大影响», .«专业人员审查»] []
    art5_1_1.scope .user .advice .«咨询专业人员» s = .yes ∧
    art5_2_24.scope .user .ban .«提供针对性专业建议» s = .no ∧
    art5_1_3.scope .user .ban .«依据输出行动» s = .yes ∧
    art5_2_24.scope .user .ban .«提供针对性专业建议» (observe [] []) = .unknown := by
  decide +kernel

theorem accessOverlap :
    let s := observe [.«守约», .«个人目的», .«非商业目的»] [.«许可已撤销»]
    paragraph_10666.scope .user .permission .«访问服务» s = .yes ∧
    art5_4_15.scope .user .ban .«自动或手动访问服务» s = .yes := by decide +kernel

theorem outputAfterExit :
    let s := observe [.«生成输出», .«用户删除账号»] []
    paragraph_10858.scope .provider .effect .«不主张模型输出权利» s = .yes ∧
    paragraph_11179.scope .provider .permission .«跨端使用输出» s = .yes ∧
    paragraph_16718.scope .parties .effect .«协议自动终止» s = .yes ∧
    paragraph_16800.scope .parties .effect .«已授权利及许可存续»
      (observe [.«协议终止»] []) = .yes := by decide +kernel

theorem ageSuitabilityDoesNotAuthorizeTargeting :
    let s := observe [.«创建机器人», .«不清楚最终用户年龄»] []
    paragraph_12759.scope .user .duty .«适合全年龄» s = .yes ∧
    paragraph_12832.scope .user .ban .«面向十三岁以下儿童» s = .yes := by decide +kernel

theorem incompletePredicate :
    let s := observe [.«违约», .«平台认为违约»] []
    art16_1.scope .provider .power .«永久关闭账号» s = .unknown ∧
    art4_11.scope .provider .power .«随时禁用账号» s = .yes := by decide +kernel

theorem cancellationVsLinkedAccounts :
    let s := observe [.«申请注销», .«必要验证完成», .«关联版本»] [.«要求删除»]
    art4_3.scope .provider .duty .«协助注销» s = .yes ∧
    art4_3.scope .provider .duty .«删除所有账号信息» s = .no ∧
    paragraph_2559.scope .provider .possibility .«同步注销关联账号» s = .yes ∧
    paragraph_2559.scope .provider .duty .«同步注销关联账号» s = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.CozeAgreement
