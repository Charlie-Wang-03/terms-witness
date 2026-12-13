import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.Agreement

namespace Lean4Terms.Analysis.ByteDance.ServiceBoundaries
open Lean4Terms.Agreements
open Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae (art11_3)
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308 (art12_7 art3_4_2 art3_8 art5_1)
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630 (paragraph_1571 paragraph_1610 paragraph_2322 paragraph_2386)

set_option maxHeartbeats 8000000

-- Same component, distinct grantors. The second grant does not establish authority
-- under the first contract. Either ownership or a separate grant would need evidence.
theorem assetAndWork :
    let s := observe [.«使用素材», .«发布», .«作品或内含组成部分»] []
    Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.art5_1.scope .user .ban .«再许可» s = .yes ∧
    art11_3.scope .provider .permission .«多层再许可» s .posted = .yes := by decide +kernel

-- A conditional test of the same service, assuming no intervening new order.
-- "in scope" is read narrowly as an active service project. Pending requests
-- are not assumed to enter the quiet period. No specific review outcome is asserted.
def ordinaryExit (negotiated : Bool) : Evidence :=
  if negotiated then observe [.«申请注销前», .«另行协商一致»] []
  else observe [.«申请注销前»] [.«另行协商一致»]

def service (active : Bool) : Evidence :=
  if active then observe [.«双方约定范围»] [] else observe [] [.«双方约定范围»]

def simultaneous (active negotiated : Bool) : Prop :=
  (paragraph_1571.scope .user .duty .«结束服务项目» (ordinaryExit negotiated) = .yes →
    active = false) ∧
  art5_1.scope .user .permission .«使用服务» (service active) = .yes ∧
  paragraph_2322.scope .user .ban .«使用服务» (observe [.«静默期»] []) = .yes

theorem silenceBoundary (active negotiated : Bool) :
    simultaneous active negotiated ↔ active = true ∧ negotiated = true := by
  unfold simultaneous
  cases active <;> cases negotiated <;> decide +kernel

theorem silenceCases :
    ¬ simultaneous true false ∧ simultaneous true true ∧
    art5_1.scope .user .permission .«使用服务» (service false) = .no ∧
    paragraph_2322.scope .user .ban .«使用服务» (observe [.«静默期»] []) = .yes := by
  rw [silenceBoundary, silenceBoundary]
  decide +kernel

-- Before closure, one posted usage bill and no credit, voucher, additional
-- withdrawal, top-up or other settlement. All amounts use the same unit.
def settled (balance bill : Nat) : Prop :=
  art3_4_2.scope .provider .duty .«按账单扣余额» (observe [.«后付费», .«已出账»] []) = .yes ∧
  art3_8.scope .user .duty .«足额支付» (observe [.«已使用产生费用»] []) = .yes ∧
  (paragraph_1610.scope .user .duty .«清偿欠款» (ordinaryExit false) = .yes →
    bill - balance = 0) ∧
  (paragraph_1610.scope .user .duty .«清空余额» (ordinaryExit false) = .yes →
    balance - bill = 0)

theorem settlementBalance (balance bill : Nat) :
    settled balance bill ↔ balance = bill := by
  have paid : art3_8.scope .user .duty .«足额支付»
      (observe [.«已使用产生费用»] []) = .yes := by decide +kernel
  have debit : art3_4_2.scope .provider .duty .«按账单扣余额»
      (observe [.«后付费», .«已出账»] []) = .yes := by decide +kernel
  have debt : paragraph_1610.scope .user .duty .«清偿欠款»
      (ordinaryExit false) = .yes := by decide +kernel
  have empty : paragraph_1610.scope .user .duty .«清空余额»
      (ordinaryExit false) = .yes := by decide +kernel
  simp only [settled, paid, debit, debt, empty, true_implies, true_and]
  omega

theorem balanceCases : ¬ settled 4 5 ∧ settled 5 5 ∧ ¬ settled 6 5 := by
  simp only [settlementBalance]
  decide

-- Days are offsets. Delete on a day in [start, stop) after retaining the same
-- intact copy throughout [0,15). Separate contractual purge on expiry is not
-- identified with this act. A special term requires its own calculation.
def canSchedule (start stop : Nat) : Prop :=
  art12_7.scope .provider .duty .«保留十五日»
    (observe [.«部分或全部服务终止»] [.«另定保留期限»]) = .yes ∧
  paragraph_2386.scope .provider .duty .«删除内容»
    (observe [.«静默期»] [.«协议另定», .«法律规范另定», .«机关要求»]) = .yes ∧
  ∃ day : Nat, start ≤ day ∧ day < stop ∧ 15 ≤ day

theorem erasureWindow (start stop : Nat) :
    canSchedule start stop ↔ max start 15 < stop := by
  constructor
  · rintro ⟨_, _, d, a, b, c⟩
    omega
  · intro h
    exact ⟨by decide +kernel, by decide +kernel, max start 15, by omega, h, by omega⟩

theorem deletionCases : ¬ canSchedule 0 15 ∧ canSchedule 0 16 ∧ canSchedule 20 21 := by
  simp only [erasureWindow]
  decide

-- Stricter reading: the very same purge occurs on the first day after retention.
def singlePurge (start stop : Nat) : Prop :=
  canSchedule start stop ∧
  art12_7.scope .provider .duty .«自动清除客户内容»
    (observe [.«保留期届满»] []) = .yes ∧ start ≤ 15 ∧ 15 < stop

theorem samePurge (start stop : Nat) :
    singlePurge start stop ↔ start ≤ 15 ∧ 15 < stop := by
  unfold singlePurge
  rw [erasureWindow]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨by omega, by decide +kernel, h⟩⟩

theorem lateWindow : singlePurge 0 16 ∧ canSchedule 20 21 ∧ ¬ singlePurge 20 21 := by
  simp only [samePurge, erasureWindow]
  decide

end Lean4Terms.Analysis.ByteDance.ServiceBoundaries
