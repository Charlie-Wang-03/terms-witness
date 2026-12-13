import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Agreement

namespace Lean4Terms.Analysis.ByteDance.JianyingMembership
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

-- The exception in 8.3.2 disables that ground only. Hold misuse false.
def cancellation (earlier special : Bool) : Evidence :=
  observe ([.«付费服务中止或终止»] ++ (if earlier then [.«基于退订前指令扣款»] else []) ++
    (if special then [.«协议特别约定»] else []))
    ([.«违法不当开通使用»] ++ (if earlier then [] else [.«基于退订前指令扣款»]) ++
    (if special then [] else [.«协议特别约定»]))

def refusal (s : Evidence) : Truth :=
  either (art6_5.scope .provider .effect .«不予退费» s)
    (either (art8_3_2.scope .provider .effect .«不予退费» s)
      (paragraph_17790.scope .provider .effect .«不予退费» s))

theorem exceptionBoundary (earlier special : Bool) :
    refusal (cancellation earlier special) = .yes ↔ earlier = true ∨ special = false := by
  cases earlier <;> cases special <;> decide +kernel

theorem noAutomaticRefund :
    let s := observe [.«付费服务中止或终止», .«协议特别约定», .«法定情形», .«完成购买并支付»]
      [.«违法不当开通使用»]
    art5_4_8304.scope .user .ban .«要求退费» s = .no ∧
    refusal s = .unknown ∧ art8_3_2.scope .provider .duty .«退费» s = .unknown := by decide +kernel

theorem paidButDissenting :
    let s := observe [.«不同意协议», .«已购», .«使用期限内», .«确认开通»] []
    art1_3.scope .user .ban .«使用付费服务» s = .yes ∧
    art6_3.scope .user .permission .«使用付费服务» s = .yes ∧
    art1_3.scope .user .effect .«接受协议» s = .yes := by decide +kernel

theorem noPurgeIsNotPreservation :
    let s := observe [.«云盘包到期», .«普通账号», .«续购降级», .«超出调整后容量»,
      .«付费服务中止或终止»] [.«有富余容量», .«会员转普通»]
    art4_1_2_5.scope .provider .ban .«自动清理超额数据» s = .no ∧
    art4_2_2_4.scope .provider .ban .«自动清理超额数据» s = .yes ∧
    art4_2_2_4.scope .user .effect .«无法继续上传» s = .yes ∧
    art8_3_3.scope .provider .noDuty .«确保保留用户数据» s = .yes := by decide +kernel

theorem chargeAlreadyMade :
    let s := observe [.«已开自动续费», .«受限渠道», .«最后二十四小时退订», .«按期主动退订»,
      .«扣款成功», .«基于退订前指令扣款»] []
    artAppendix6.scope .user .effect .«当期届满终止» s = .yes ∧
    artAppendix6.scope .user .effect .«延至下期届满» s = .yes ∧
    paragraph_17790.scope .provider .effect .«不予退费» s = .yes := by decide +kernel

-- Paid service only, no statutory exception or material defect. Keep written
-- consent separate from the question whether it counts as a contractual exception.
def transfer (written exception : Bool) : Evidence :=
  observe ([.«完成购买并支付», .«转让权益»] ++
    (if written then [.«公司书面同意»] else []) ++
    (if exception then [.«协议约定情形»] else []))
    ([.«法定情形», .«重大瑕疵等公司违约»] ++
    (if written then [] else [.«公司书面同意»]) ++
    (if exception then [] else [.«协议约定情形»]))

def restriction (s : Evidence) : Truth :=
  either (art5_4_8304.scope .user .ban .«转让付费服务» s)
    (art6_2.scope .user .ban .«转让付费服务» s)

theorem transferBoundary (written exception : Bool) :
    restriction (transfer written exception) = .no ↔ written = true ∧ exception = true := by
  cases written <;> cases exception <;> decide +kernel

-- Bridge only the explicit classification. Neither the company decision nor a
-- legal conclusion is inferred from the availability of this contractual power.
def cancellationPower (s : Evidence) : Truth :=
  let trigger := art6_5_2.scope .user .effect .«违法不当开通使用» s
  art6_5.scope .provider .power .«取消付费权益»
    (fun fact ↦ if fact == .«违法不当开通使用» then trigger else .unknown)

theorem residualPower :
    restriction (transfer true false) = .yes ∧
    restriction (transfer false true) = .yes ∧
    restriction (transfer true true) = .no ∧
    cancellationPower (transfer true true) = .yes ∧
    art6_2.scope .user .permission .«转让付费服务» (transfer true true) = .unknown := by
  decide +kernel

-- Hypothetical alignment of the transfer ground alone. It never suppresses
-- a separate ground and makes no assertion about overriding the contract.
def narrowed (s : Evidence) (other : Truth) : Truth :=
  either other (both (restriction s) (cancellationPower s))

theorem preserveOtherGrounds (written exception : Bool) :
    narrowed (transfer written exception) .yes = .yes ∧
    (narrowed (transfer written exception) .no = .no ↔ written = true ∧ exception = true) := by
  cases written <;> cases exception <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.JianyingMembership
