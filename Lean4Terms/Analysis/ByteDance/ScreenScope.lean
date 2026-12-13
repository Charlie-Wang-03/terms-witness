import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.ScreenScope

-- PE and MT. Assume the frame falls within both settings for comparison.
def localTest (captured ready device : Bool) : Prop := captured ∧ ready ∧ device
def both (captured ready device account : Bool) : Prop :=
  localTest captured ready device ∧ account

theorem witness : localTest true true true ∧ ¬ both true true true false ∧
    ¬ localTest false true true ∧ both true true true true := by
  simp [both, localTest]

theorem gap (c r d a : Bool) :
    (localTest c r d ∧ ¬ both c r d a) ↔ c = true ∧ r = true ∧ d = true ∧ a = false := by
  unfold both localTest
  grind

-- Separate an old frame from the capture of the next one.
theorem repair (ready device account : Bool) :
    ¬ both false ready device account ∧
    (both true ready device account ↔ ready = true ∧ device = true ∧ account = true) := by
  simp [both, localTest, and_assoc]

end Lean4Terms.Analysis.ByteDance.ScreenScope
