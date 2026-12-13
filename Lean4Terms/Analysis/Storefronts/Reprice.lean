import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Storefronts.Reprice

-- Same item, positive price drop, voluntary refund route, balances below the cap.
-- Face-value units, wholly paid from one source. No mixed tender or cash equivalence.
def usable (face : Nat) (expired extended : Bool) :=
  if expired && !extended then 0 else face

def shortfall (face sale : Nat) (expired extended : Bool) :=
  sale - usable face expired extended

-- A sale alone creates no new route. Rebuy still needs a qualifying refund.
def rebuy (eligible : Bool) (credit price : Nat) :=
  eligible = true ∧ price ≤ credit

theorem witness :
    shortfall 20 15 true false = 15 ∧ shortfall 20 15 true true = 0 ∧
    shortfall 20 15 false false = 0 ∧ ¬ rebuy false 20 15 ∧
    rebuy true 20 15 ∧ ¬ rebuy true (usable 20 true false) 15 := by
  unfold shortfall usable rebuy
  decide

theorem gap (f p : Nat) (e x : Bool) (discount : p < f) :
    0 < shortfall f p e x ↔ 0 < p ∧ e = true ∧ x = false := by
  cases e <;> cases x <;> simp [shortfall, usable] <;> omega

-- Proposed usable-at-credit guarantee, conditional on eligibility and availability.
theorem repair (f p : Nat) (e : Bool) (h : p ≤ f) :
    rebuy true (usable f e e) p := by
  cases e <;> simp [rebuy, usable, h]

end Lean4Terms.Analysis.Storefronts.Reprice
