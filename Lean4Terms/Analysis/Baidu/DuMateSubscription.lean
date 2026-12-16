import Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28.Agreement

namespace Lean4Terms.Analysis.Baidu.DuMateSubscription
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- Compare observations strictly inside/outside the window. The clock starts
    at actual payment. The caller supplies elapsed hours AND a calendar-day
    count. Do not infer one from the other, or settle equality by fiat. -/
def window (elapsed limit : Nat) : Truth :=
  if elapsed < limit then .yes else if limit < elapsed then .no else .unknown

def purchase (annual : Bool) (hours calendarDays : Nat) (used : Truth) : Evidence
  | .«年付» => if annual then .yes else .no
  | .«月付» => if annual then .no else .yes
  | .«季付» => .no
  | .«实付后24小时内» => window hours 24
  | .«实付后七个自然日内» => window calendarDays 7
  | .«已用订单积分含活动赠分» => used
  | _ => .unknown

theorem applicationWindows :
    let canApply := fun s ↦ paragraph_8676.scope .user .permission .«申请订单退款» s
    canApply (purchase false 23 1 .no) = .yes ∧
    canApply (purchase false 24 1 .no) = .unknown ∧
    canApply (purchase false 25 1 .no) = .no ∧
    canApply (purchase true 25 1 .no) = .yes ∧
    canApply (purchase true 196 8 .no) = .no ∧
    canApply (purchase true 25 1 .unknown) = .unknown := by decide +kernel

theorem giftPoints :
    let s := observe [.«季付», .«实付后24小时内», .«已用订单积分含活动赠分»] []
    let t := observe [.«季付», .«实付后24小时内»] [.«已用订单积分含活动赠分»]
    paragraph_8676.scope .user .permission .«申请订单退款» s = .no ∧
    paragraph_8676.scope .user .permission .«申请订单退款» t = .yes ∧
    paragraph_8676.scope .provider .effect .«停止其他订单权益» t = .unknown ∧
    paragraph_7072.scope .provider .effect .«不支持积分退款或反向换币» t = .unknown := by decide +kernel

theorem adjustment :
    let s := observe [.«发现积分处理错误», .«确认积分处理错误», .«实收积分少于应收»] [.«实收积分多于应收»]
    let t := observe [.«发现积分处理错误», .«实收积分多于应收»] [.«实收积分少于应收»]
    paragraph_7701.scope .provider .duty .«尽快补足差额» s = .yes ∧
    paragraph_7701.scope .provider .power .«直接扣除差额» s = .no ∧
    paragraph_7701.scope .provider .power .«直接扣除差额» t = .yes ∧
    paragraph_7701.scope .provider .duty .«直接扣除差额» t = .unknown := by decide +kernel

theorem instructions (s : Evidence) :
    paragraph_9401.scope .provider .effect .«旧指令继续有效» s =
      paragraph_18442.scope .provider .effect .«旧指令继续有效» s ∧
    paragraph_9401.scope .provider .effect .«已收费不退» s =
      paragraph_18442.scope .provider .effect .«已收费不退» s := ⟨rfl, rfl⟩

theorem cancellation :
    let s := observe [.«支付渠道已退订», .«退订前已授权扣款指令», .«主动退订», .«选择自动续费»] []
    paragraph_9459.scope .provider .effect .«下一周期起不再自动扣费» s = .yes ∧
    paragraph_17440.scope .provider .effect .«不限次数自动续订扣款» s = .no ∧
    paragraph_18442.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_18442.scope .provider .effect .«已收费不退» s = .unknown ∧
    paragraph_17580.scope .provider .effect .«自动延长一期» s = .unknown := by decide +kernel

theorem channelWindow :
    let s := observe [.«部分提前扣费渠道», .«期满前24小时内取消», .«已退订»] [.«未及时退订»]
    let t := observe [.«部分提前扣费渠道», .«期满前24小时内取消», .«已退订», .«续费扣款成功»] [.«未及时退订»]
    paragraph_18105.scope .external .possibility .«已完成下期代扣» s = .yes ∧
    paragraph_18105.scope .provider .effect .«延期至下期届满» s = .unknown ∧
    paragraph_18105.scope .provider .effect .«延期至下期届满» t = .yes ∧
    paragraph_18105.scope .provider .effect .«当期届满终止» t = .yes ∧
    paragraph_16896.scope .provider .effect .«自动延长一期» t = .yes ∧
    paragraph_9339.scope .provider .effect .«暂未开通苹果连续包月» s = .yes := by decide +kernel

theorem appendixConflict :
    let s := observe [.«附录与付费协议冲突»] []
    let ref := "百度搭子付费协议正文"
    let bound := Binding.mk 16690 ref "baidu-dumate-personalsubscription-cn-555abd285aac252b" .yes
    paragraph_16690.preference .«续费附录优先» s bound = .yes ∧
    paragraph_16690.preference .«续费附录优先» (observe [] []) bound = .unknown ∧
    paragraph_16690.preference .«续费附录优先» s { bound with verifiedScope := .unknown } = .unknown := by decide +kernel

theorem optimization :
    let s := observe [.«输入内容», .«使用搭子付费服务», .«安全加密», .«严格去标识化»,
      .«无法重识别个人», .«已关闭优化设置»] []
    paragraph_6786.scope .provider .possibility .«评估分析并训练服务数据与回复» s = .no ∧
    paragraph_13764.scope .provider .permission .«免费全球永久优化模型服务» s = .yes ∧
    paragraph_13764.scope .provider .permission .«品牌宣传推广研究» s = .yes ∧
    paragraph_13764.scope .provider .effect .«评估分析并训练服务数据与回复» s = .unknown := by decide +kernel

theorem paymentAndLogin :
    let s := observe [.«完成购买步骤», .«确认支付成功», .«使用订阅服务»] []
    paragraph_6094.scope .user .effect .«开通个人订阅并取得套餐权益» s = .yes ∧
    paragraph_6315.scope .user .duty .«登录订阅账号» s = .yes ∧
    paragraph_6390.scope .provider .power .«限制登录» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.DuMateSubscription
