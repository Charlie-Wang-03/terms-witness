import Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Devices

namespace Lean4Terms.Analysis.Apple.Devices

open Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Devices

theorem witness : valid 5 6 5 ∧ ¬ valid 5 6 6 ∧ valid 5 5 5 := by decide

theorem unboundedSync (n : Nat) : valid 1 n 0 := by
  simp [valid]

theorem allSigned (pc n : Nat) (h : 0 < pc) (lim : pc ≤ 5) :
    valid pc n n ↔ n ≤ 10 - pc := by
  unfold valid
  omega

end Lean4Terms.Analysis.Apple.Devices
