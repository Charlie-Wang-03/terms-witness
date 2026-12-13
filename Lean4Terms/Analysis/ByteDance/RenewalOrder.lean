import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder

namespace Lean4Terms.Analysis.ByteDance.RenewalOrder

open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder

theorem witness :
    survives true 0 110 100 ∧ ¬ survives false 0 110 100 ∧
    survives false 0 90 100 ∧ 100 + 24 < (144 : Nat) := by
  unfold survives
  decide

theorem split (m o c : Nat) :
    (survives true m o c ∧ ¬ survives false m o c) ↔ m < c ∧ c ≤ o := by
  unfold survives
  grind

-- An individualized instruction must already have been issued. Later settlement
-- is different from a fresh retry. This tie rule is proposed, not observed.
theorem repair (m o c settle : Nat) (h : survives false m o c)
    (later : c ≤ settle) : o < settle ∧ ¬ survives false m settle c := by
  unfold survives at *
  grind

-- Join the price clock to the surviving order. We require that cancellation at
-- ANY instant in the closed window prevents this instruction from surviving.
def protectedWindow (m o p width : Nat) : Prop :=
  ∀ c, p ≤ c → c ≤ p + width → ¬ survives false m o c

theorem delayedDebit :
    PriceNotice.timely 119 239 ∧ PriceNotice.informed 119 239 120 ∧
    survives false 0 120 121 ∧ ¬ protectedWindow 0 120 119 120 ∧
    protectedWindow 0 239 119 120 := by
  unfold PriceNotice.timely PriceNotice.informed protectedWindow survives
  constructor
  · decide
  refine ⟨by decide, by decide, fun h => h 121 (by decide) (by decide) (by decide), ?_⟩
  intro c _ last old
  exact (old.2.elim (by decide) (Nat.not_lt.mpr last))

theorem orderCutoff (m p o w : Nat) (active : m < p) :
    protectedWindow m o p w ↔ p + w ≤ o := by
  unfold protectedWindow survives
  constructor
  · intro h
    have := h (p + w) (by omega) (by omega)
    omega
  · intro h c _ last old
    exact (old.2.elim (by decide) (Nat.not_lt.mpr (Nat.le_trans last h)))

end Lean4Terms.Analysis.ByteDance.RenewalOrder
