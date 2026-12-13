import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.MemoryLag

-- One previously retained item; deletion time is zero, no new learning.
def available (onSwitch : Bool) (delay elapsed : Nat) : Prop :=
  onSwitch ∧ elapsed < delay

theorem witness : available true 3 1 ∧ ¬ available false 3 1 ∧
    ¬ available true 3 3 := by unfold available; decide

theorem noUniformBound (n : Nat) : ∃ lag, available true lag n ∧
    ∀ m, lag ≤ m → ¬ available true lag m := by
  refine ⟨n+1, ?_⟩
  simp [available]

-- A proposed completion receipt at t must cover every retained item.
theorem repair (lag : Nat → Nat) (t : Nat) :
    (∀ i m, t ≤ m → ¬ available true (lag i) m) ↔ ∀ i, lag i ≤ t := by
  simp [available]
  constructor
  · exact fun h i => h i t (by omega)
  · exact fun h i _ hm => Nat.le_trans (h i) hm

end Lean4Terms.Analysis.ByteDance.MemoryLag
