import Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Rental

namespace Lean4Terms.Analysis.Apple.Rental

open Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Rental

theorem witness : startOnly 710 734 ∧ ¬ hardStop 710 734 ∧ hardStop 650 690 ∧
    ¬ startOnly 710 759 := by decide

theorem disagreement (s f : Nat) :
    (startOnly s f ∧ ¬ hardStop s f) ↔
      672 < s ∧ s ≤ 720 ∧ 720 < f ∧ f ≤ s + 48 := by
  unfold hardStop startOnly
  omega

theorem fullWindow (s : Nat) (hs : s ≤ 720) :
    startOnly s (s + 48) ∧ (hardStop s (s + 48) ↔ s ≤ 672) := by
  unfold hardStop startOnly
  omega

end Lean4Terms.Analysis.Apple.Rental
