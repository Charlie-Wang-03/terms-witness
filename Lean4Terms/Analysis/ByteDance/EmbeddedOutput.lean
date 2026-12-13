import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.EmbeddedOutput

-- AT §2 overrides general conditions. This test detects explicit blockers only.
def obstacle (embedded commercial published visible kept : Bool) : Prop :=
  (embedded ∧ commercial) ∨ (published ∧ visible = false) ∨ kept = false

theorem witness : obstacle true true true true true ∧
    ¬ obstacle false true true true true ∧ obstacle false false true false true ∧
    obstacle false false true true false := by simp [obstacle]

theorem originGap (c p v k : Bool) :
    (obstacle true c p v k ∧ ¬ obstacle false c p v k) ↔
    c = true ∧ (p = true → v = true) ∧ k = true := by
  unfold obstacle
  grind

-- A proposal for uncertain provenance, not a new contractual prohibition.
theorem repair (c p v k : Bool) :
    (∀ e, ¬ obstacle e c p v k) ↔ c = false ∧ (p = true → v = true) ∧ k = true := by
  simp [Bool.forall_bool, obstacle]

end Lean4Terms.Analysis.ByteDance.EmbeddedOutput
