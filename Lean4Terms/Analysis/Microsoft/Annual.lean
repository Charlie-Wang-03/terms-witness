import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Microsoft.Annual

-- M04–07, P07. Compare exposure to closure of a particular service.
-- A visit implies an account login within the longer period, not the converse.
abbrev accountOK (recent paid : Bool) := recent = true ∨ paid = true
abbrev separate (here : Bool) := here = false
abbrev coupled (here other : Bool) := here = false ∨ other = false

theorem witness : accountOK true true ∧ ¬ separate true ∧ coupled true false ∧
    separate false ∧ accountOK false true ∧ coupled false false := by decide

theorem difference (a b : Bool) :
    (coupled a b ∧ ¬ separate a) ↔ a = true ∧ b = false := by
  cases a <;> cases b <;> decide

theorem sameWhenAligned (a : Bool) : coupled a a ↔ separate a := by
  simp [coupled, separate]

end Lean4Terms.Analysis.Microsoft.Annual
