import Lean4Terms.Domains.Refunds.Playtime

namespace Lean4Terms.Analysis.Storefronts.BetaTime

open Lean4Terms.Domains.Refunds

-- Pre-release, eligible PC order. No overlap between beta and other early play.
def steam (early _beta : Nat) := belowTwoHours early
def epic (early beta : Nat) := belowTwoHours (early + beta)

-- Alternative reading of "any time": the self-service label alone suffices.
def broad (selfService beforeRelease : Bool) :=
  selfService = true ∧ beforeRelease = true

def clarified (selfService beforeRelease : Bool) (early beta : Nat) :=
  broad selfService beforeRelease ∧ epic early beta

theorem witness :
    steam 0 120 ∧ ¬ epic 0 120 ∧ epic 0 119 ∧ ¬ steam 120 0 ∧
    broad true true ∧ ¬ clarified true true 0 120 ∧ clarified true true 0 119 := by
  unfold steam clarified broad epic belowTwoHours
  decide

theorem gap (e b : Nat) :
    (steam e b ∧ ¬ epic e b) ↔ e < 120 ∧ 120 ≤ e + b := by
  unfold steam epic belowTwoHours
  omega

theorem inclusion (e b : Nat) (h : epic e b) : steam e b := by
  unfold epic belowTwoHours at h
  unfold steam belowTwoHours
  omega

theorem repair (e b : Nat) (s r : Bool) :
    (broad s r ∧ ¬ clarified s r e b) ↔ broad s r ∧ 120 ≤ e + b := by
  unfold clarified epic belowTwoHours
  grind

end Lean4Terms.Analysis.Storefronts.BetaTime
