import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Rental

-- A06–08. Hours elapsed since rental. One device. The first start is immutable.
abbrev startOnly (start finish : Nat) :=
  start ≤ 720 ∧ start ≤ finish ∧ finish ≤ start + 48
abbrev hardStop (start finish : Nat) := startOnly start finish ∧ finish ≤ 720

end Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Rental
