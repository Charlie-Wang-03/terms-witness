import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.OrderSync

-- Orders otherwise eligible for display. Map each order to its provider.
def localHide (deny : Nat → Prop) (provider : Nat → Nat) (i : Nat) : Prop :=
  deny (provider i)
def globalHide (deny : Nat → Prop) : Prop := ∃ p, deny p

theorem witness :
    globalHide (fun p => p = 1) ∧ ¬ localHide (fun p => p = 1) id 2 ∧
    localHide (fun p => p = 1) id 1 := by simp [globalHide, localHide]

theorem disagreement (d : Nat → Prop) (f : Nat → Nat) :
    (∃ i, globalHide d ∧ ¬ localHide d f i) ↔
    (∃ p, d p) ∧ (∃ i, ¬ d (f i)) := by
  unfold globalHide localHide
  grind

-- Removing a single additional provider cannot newly suppress unrelated orders.
theorem repair (d : Nat → Prop) (f : Nat → Nat) (i p : Nat) :
    (localHide (fun x => d x ∨ x = p) f i ∧ ¬ localHide d f i) ↔
    f i = p ∧ ¬ d p := by
  unfold localHide
  grind

end Lean4Terms.Analysis.ByteDance.OrderSync
