import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Devices

-- A03–05. Computers signed in and authorized. Synced noncomputers form a separate set.
abbrev valid (pc synced signedSynced : Nat) :=
  pc ≤ 5 ∧ signedSynced ≤ synced ∧ pc + signedSynced ≤ 10 ∧ (0 < synced → 0 < pc)

end Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Devices
