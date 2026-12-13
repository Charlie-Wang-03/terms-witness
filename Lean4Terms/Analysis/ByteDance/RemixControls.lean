import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.RemixControls

-- H §5(12),(14). Model only actual paths to material, holding all others closed.
def exposure (download remix separable reusable : Bool) : Prop :=
  (download ∧ separable) ∨ (remix ∧ reusable)

theorem witness : exposure false true false true ∧
    ¬ exposure true true false false ∧ exposure true false true false := by
  simp [exposure]

theorem residual (r s u : Bool) :
    exposure false r s u ↔ r = true ∧ u = true := by simp [exposure]

-- Preserve harmless paths, disable only the two paths that expose the asset.
theorem repair (d r s u : Bool) :
    ¬ exposure (d && !s) (r && !u) s u := by
  simp [exposure]

end Lean4Terms.Analysis.ByteDance.RemixControls
