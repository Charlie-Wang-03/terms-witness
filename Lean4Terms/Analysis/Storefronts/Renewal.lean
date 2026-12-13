import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Storefronts.Renewal

-- Inside the stated windows. Equality at 48 or 336 hours is not resolved here.
def steam (cycleHours : Nat) (played benefitUsed : Bool) :=
  cycleHours < 48 ∧ played = false ∧ benefitUsed = false

def sony (trialHours paidHours : Nat) := trialHours + paidHours < 336

def remaining (trialHours : Nat) := 336 - trialHours

-- Stop future billing versus immediate termination. No concurrent grounds for cutoff.
def stillCovered (stopNow : Bool) (now due : Nat) := stopNow = false ∧ now < due

theorem witness :
    steam 24 false false ∧ ¬ steam 24 false true ∧ sony 168 24 ∧
    ¬ sony 360 24 ∧ sony 168 167 ∧ ¬ sony 168 169 ∧
    stillCovered false 24 720 ∧ ¬ stillCovered true 24 720 ∧
    ¬ stillCovered false 720 720 := by
  unfold steam sony stillCovered
  decide

theorem lostWindow (t h : Nat) :
    (h < 336 ∧ ¬ sony t h) ↔ h < 336 ∧ remaining t ≤ h := by
  unfold sony remaining
  omega

theorem opposite (t h : Nat) (p b : Bool) :
    (sony t h ∧ ¬ steam h p b) ↔
    t + h < 336 ∧ (48 ≤ h ∨ p = true ∨ b = true) := by
  cases p <;> cases b <;> simp [sony, steam]

theorem repair (t h : Nat) : sony t h ↔ h < remaining t := by
  unfold sony remaining
  omega

theorem cutoff (n d : Nat) :
    (stillCovered false n d ∧ ¬ stillCovered true n d) ↔ n < d := by
  simp [stillCovered]

end Lean4Terms.Analysis.Storefronts.Renewal
