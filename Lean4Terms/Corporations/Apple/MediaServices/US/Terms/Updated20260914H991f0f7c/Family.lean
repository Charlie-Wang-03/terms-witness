import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Family

-- A20–24. Adult member, eligible purchase, successful payment, no other payment source.
-- Loss is a possible outcome on departure, not an automatic revocation.
abbrev organizerCharge (price credit : Nat) := price - credit
abbrev billCopy (price credit : Nat) := 0 < organizerCharge price credit
abbrev lossScenario (left independentAccess loss : Bool) :=
  loss = true → left = true ∧ independentAccess = false

end Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Family
