import Lean4Terms.Analysis.ByteDance.Volcengine.Inspection

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Settlement

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Inspection
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing

-- One supported prepaid purchase; unloaded resource pack, fresh annual slot,
-- no campaign exception, no binding or invoice issue. Not a rule for every product.
def eligiblePack (supported unused unchanged slot live whole : Bool) (elapsed : Nat)
    (inclusive : Bool) :=
  supported && unused && unchanged && slot && live && whole &&
    (elapsed < 7 || (inclusive && elapsed == 7))

def prepaid : List Event :=
  enrolled .ordinary ++ [.fund, .activate .prepaid, .release]

def pack (cash : Bool) : Policy :=
  { confirmedRefund := eligiblePack true true true true true true 1 false, refundToCash := cash }

theorem witness :
    run normal prepaid = none ∧
    completed (pack true) (prepaid ++ filing) = some (.active, false, 0, 1) ∧
    completed (pack true) (prepaid ++ [.refund] ++ filing) = some (.active, false, 1, 1) ∧
    completed (pack false) (prepaid ++ [.refund] ++ filing ++ finish) =
      some (.closed, false, 0, 1) ∧
    completed (pack true) (prepaid ++ [.refund, .withdraw] ++ filing ++ finish) =
      some (.closed, false, 0, 1) := by decide

theorem refundSensitivity (days : Nat) :
    (eligiblePack true true true true true true days true ≠
      eligiblePack true true true true true true days false) ↔ days = 7 := by
  simp [eligiblePack]
  grind

theorem orderAndScope :
    rank .order < rank .agreement ∧ rank .agreement < rank .rule ∧
    ¬ dormantPower 12 true ∧ dormantPower 12 false ∧ ¬ dormantPower 11 false ∧
    ¬ (eligiblePack true false true true true true 1 true = true) := by
  simp [rank, dormantPower, eligiblePack]

def beginWithCoupon : List Event :=
  enrolled .ordinary ++ [.gift, .prepare, .request]

def early : Policy := { advanceWaiver := true }

-- A revocable request need not undo the economic effect if initiation is read early.
theorem waiverTiming :
    ExitBalance.forfeited true true ∧ ¬ ExitBalance.eligible true false false ∧
    (run early (beginWithCoupon ++ [.cancel])).map Account.coupon = some false ∧
    (run normal (beginWithCoupon ++ [.cancel])).map Account.coupon = some true ∧
    (run normal (beginWithCoupon ++ [.submit, .inspect])).map Account.notified = some true ∧
    completed normal (beginWithCoupon ++ [.waive, .submit, .inspect] ++ finish) =
      some (.closed, false, 0, 1) ∧
    completed { normal with agreed := true }
      (beginWithCoupon ++ [.submit, .inspect] ++ finish) = some (.closed, false, 0, 1) := by
  exact ⟨by simp [ExitBalance.forfeited], by simp [ExitBalance.eligible],
    rfl, rfl, rfl, rfl, rfl⟩

-- Move waiver to an explicit choice. Do not create a right to discharge debt.
theorem repair (s : Account) (t : Account)
    (h : step normal s .request = some t) : t.coupon = s.coupon := by
  unfold step at h
  split at h
  · simp [failedStep, grant] at h; grind
  · split at h
    · contradiction
    · split at h
      · contradiction
      · simp [grant, normal] at h; grind

theorem noDebtWaiver (p : Policy) (s t : Account)
    (h : step p s .waive = some t) : t.debt = s.debt ∧ t.cash = s.cash := by
  unfold step at h
  split at h
  · simp [failedStep] at h
  · split at h
    · contradiction
    · split at h
      · contradiction
      · simp [grant] at h; grind

theorem authentication :
    run normal [.register .ordinary, .identify, .verify false, .activate .metered] = none ∧
    (run normal [.register .linked, .identify, .verify false, .identify, .verify true,
      .activate .metered]).map Account.plan = some .metered ∧
    run normal [.register .ordinary, .identify, .verify true, .activate .prepaid] = none := by
  decide

end Lean4Terms.Analysis.ByteDance.Volcengine.Settlement
