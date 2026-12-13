import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.PriceNotice

namespace Lean4Terms.Analysis.ByteDance.PriceNotice

open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.PriceNotice

theorem witness : timely 0 120 ∧ informed 119 120 1 ∧
    ¬ informed 119 120 120 ∧ 120 + 24 = (144 : Nat) := by
  unfold timely informed
  decide

theorem deficit (r p t : Nat) (h : timely r t) :
    ¬ informed p t 120 ↔ r < p := by unfold timely at h; unfold informed; omega

-- First charge respecting both original schedule and five days after the final price.
theorem repair (p t x : Nat) :
    max t (p + 120) ≤ x ↔ t ≤ x ∧ informed p x 120 := by
  unfold informed
  omega

end Lean4Terms.Analysis.ByteDance.PriceNotice
