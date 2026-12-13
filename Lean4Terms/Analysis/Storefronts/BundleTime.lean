import Lean4Terms.Domains.Refunds.Playtime

namespace Lean4Terms.Analysis.Storefronts.BundleTime

open Lean4Terms.Domains.Refunds

-- Two items. Availability of a refund for the bundle is established separately.
def combined (a b : Nat) := belowTwoHours (a + b)
def separate (a b : Nat) := belowTwoHours a ∧ belowTwoHours b
def steam (a b : Nat) (transferred : Bool) := combined a b ∧ transferred = false
def epic (a b : Nat) (marked : Bool) := combined a b ∧ marked = true
def sony (startedA startedB : Bool) := startedA = false ∧ startedB = false

theorem witness :
    separate 70 50 ∧ ¬ combined 70 50 ∧ combined 70 49 ∧
    steam 70 49 false ∧ ¬ steam 70 49 true ∧
    epic 70 49 true ∧ ¬ epic 70 49 false ∧
    steam 0 0 false ∧ epic 0 0 true ∧ ¬ sony false true ∧ sony false false := by
  unfold steam epic sony combined separate belowTwoHours
  decide

theorem gap (a b : Nat) :
    (separate a b ∧ ¬ combined a b) ↔ a < 120 ∧ b < 120 ∧ 120 ≤ a + b := by
  unfold separate combined belowTwoHours
  omega

theorem repair (a b : Nat) (transfer marked : Bool) :
    (steam a b transfer ∧ epic a b marked) ↔
    transfer = false ∧ marked = true ∧ b < 120 - a := by
  unfold steam epic combined belowTwoHours
  grind

end Lean4Terms.Analysis.Storefronts.BundleTime
