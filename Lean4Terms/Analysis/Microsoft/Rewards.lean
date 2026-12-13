import Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Rewards

namespace Lean4Terms.Analysis.Microsoft.Rewards

open Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Rewards

theorem witness :
    ¬ oldCap 600000 0 ∧ splitCap 600000 0 0 0 ∧
    ¬ splitCap 0 600000 0 0 ∧ splitCap 0 600000 0 50000 ∧
    splitCap 300000 300000 0 0 ∧ ¬ oldCap 300000 300000 ∧
    splitCap 1550000 550000 0 0 ∧ ¬ splitCap 1550001 0 0 0 := by
  unfold splitCap oldCap
  decide

theorem preserved (o p x y : Nat) (h : oldCap o p) : splitCap o p x y := by
  unfold oldCap at h
  unfold splitCap
  omega

theorem divergence (o p : Nat) :
    (splitCap o p 0 0 ∧ ¬ oldCap o p) ↔
    o ≤ 1550000 ∧ p ≤ 550000 ∧ 550000 < o + p := by
  unfold oldCap splitCap
  omega

-- Proposed per-category display. Truncated subtraction alone hides prior excess.
def display (used request limit : Nat) :=
  used ≤ limit ∧ request ≤ limit - used

theorem repair (o p addO addP x y : Nat) :
    (display o addO (1550000 + x) ∧ display p addP (550000 + y)) ↔
    splitCap (o + addO) (p + addP) x y := by
  unfold display splitCap
  omega

end Lean4Terms.Analysis.Microsoft.Rewards
