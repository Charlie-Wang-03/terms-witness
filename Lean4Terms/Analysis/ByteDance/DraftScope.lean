import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.DraftScope

-- H §§3.2–3.6. Fix one listed mainland commercial use and one destination.
structure Asset where
  marked : Bool
  destination : Bool
  stopSeen : Bool -- change or withdrawal seen at publication of a qualifying draft

def fits (a : Asset) : Prop := a.marked ∧ a.destination ∧ a.stopSeen = false
def scope (xs : List Asset) : Prop := ∀ a ∈ xs, fits a
-- F §§2.3,10.1–2. Company-owned resource, assuming the paid rule applies.
def paid (xs : List Asset) (written markCounts : Bool) : Prop :=
  scope xs ∧ (written ∨ markCounts)

theorem intersection (xs ys : List Asset) :
    scope (xs ++ ys) ↔ scope xs ∧ scope ys := by
  simp only [scope, List.mem_append]
  grind

theorem witness :
    paid [⟨true,true,false⟩] false true ∧
    ¬ paid [⟨true,true,false⟩] false false ∧
    ¬ scope [⟨true,true,false⟩,⟨false,true,false⟩] ∧
    ¬ scope [⟨true,true,true⟩] := by
  simp [paid, scope, fits]

theorem divergence (xs : List Asset) (written : Bool) :
    (paid xs written true ∧ ¬ paid xs written false) ↔
    scope xs ∧ written = false := by simp [paid]; grind

-- A proposed destination-specific receipt supplies the writing for the listed use.
theorem repair (xs : List Asset) (reading : Bool) :
    paid xs true reading ↔ scope xs := by simp [paid]

end Lean4Terms.Analysis.ByteDance.DraftScope
