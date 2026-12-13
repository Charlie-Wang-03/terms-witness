import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.CopyRecall

-- Universe of relevant copies at termination. Control means unilateral deletion now.
def feasible (scope control : Nat → Prop) : Prop :=
  ∃ erase : Nat → Prop, (∀ i, erase i → control i) ∧ (∀ i, scope i → erase i)

theorem criterion (s c : Nat → Prop) : feasible s c ↔ ∀ i, s i → c i := by
  constructor
  · rintro ⟨_, allowed, complete⟩ i hi
    exact allowed i (complete i hi)
  · exact fun h => ⟨s, h, fun _ hi => hi⟩

theorem witness :
    ¬ feasible (fun i => i ≤ 1) (fun i => i = 0) ∧
    feasible (fun i => i ≤ 1) (fun i => i ≤ 1) := by
  rw [criterion, criterion]
  exact ⟨fun h => by have := h 1 (by decide); omega, fun _ h => h⟩

-- Request removal of remote copies instead. Even that requires a reachable party.
theorem repair (s c reachable : Nat → Prop) :
    (feasible (fun i => s i ∧ c i) c ∧
      feasible (fun i => s i ∧ ¬ c i) reachable) ↔
    ∀ i, s i → c i ∨ reachable i := by
  rw [criterion, criterion]
  grind

end Lean4Terms.Analysis.ByteDance.CopyRecall
