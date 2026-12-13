import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.CloudSpace

-- F §§4.1.2(5),4.2.2(4). Remaining occupied space after a confirmed release.
def spare (used cap freed : Nat) : Prop := used - freed < cap
def needed (used cap : Nat) : Nat := used + 1 - cap

theorem witness : ¬ spare 12 10 2 ∧ spare 12 10 3 ∧ ¬ spare 12 0 12 := by
  unfold spare
  decide

theorem threshold (u c n : Nat) (valid : n ≤ u) :
    spare u c n ↔ 0 < c ∧ needed u c ≤ n := by
  unfold spare needed
  omega

-- Require room for the whole incoming object, with no overhead.
theorem repair (u c n size : Nat) (valid : n ≤ u) (positive : 0 < size) :
    (spare u c n ∧ u - n + size ≤ c) ↔ size ≤ c ∧ u + size - c ≤ n := by
  unfold spare
  omega

theorem fileWitness : spare 12 10 3 ∧ ¬ (12 - 3 + 2 ≤ (10 : Nat)) ∧
    12 - 4 + 2 ≤ (10 : Nat) := by unfold spare; decide

-- Keep the old excess on downgrade. An unrelated later loss remains possible.
-- One compatible history disproves the inference to guaranteed permanence.
theorem retention : ∃ kept : Nat → Prop, kept 0 ∧ ¬ (∀ t, kept t) := by
  refine ⟨fun t => t = 0, rfl, ?_⟩
  intro h
  exact Nat.one_ne_zero (h 1)

end Lean4Terms.Analysis.ByteDance.CloudSpace
