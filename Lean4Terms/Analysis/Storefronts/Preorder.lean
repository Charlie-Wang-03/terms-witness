import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Storefronts.Preorder

-- Post-release request. Both clocks use whole elapsed hours for this sensitivity test.
-- lead = payment to release. age = release to request. Main product only, no fault.
def within (inclusive : Bool) (hours : Nat) :=
  hours < 336 ∨ (inclusive = true ∧ hours = 336)

def releaseClock (inclusive : Bool) (age : Nat) := within inclusive age
def paymentClock (inclusive : Bool) (lead age : Nat) (started : Bool) :=
  lead ≤ 336 ∧ within inclusive (lead + age) ∧ started = false

def preview (inclusive : Bool) (lead age : Nat) (started : Bool) :=
  started = false ∧ lead ≤ 336 ∧
    (age < 336 - lead ∨ (inclusive = true ∧ age = 336 - lead))

theorem witness :
    releaseClock false 48 ∧ ¬ paymentClock true 312 48 false ∧
    paymentClock false 312 12 false ∧ ¬ paymentClock true 312 12 true ∧
    paymentClock true 336 0 false ∧ ¬ paymentClock false 336 0 false ∧
    ¬ paymentClock true 337 0 false := by
  unfold releaseClock paymentClock within
  decide

theorem gap (l a : Nat) :
    (releaseClock false a ∧ ¬ paymentClock true l a false) ↔
    a < 336 ∧ 336 < l + a := by
  simp [releaseClock, paymentClock, within]
  omega

theorem preload (l a : Nat) (i : Bool) :
    (paymentClock i l a false ∧ ¬ paymentClock i l a true) ↔
    l ≤ 336 ∧ within i (l + a) := by
  simp [paymentClock]

theorem repair (l a : Nat) (s i : Bool) :
    preview i l a s ↔ paymentClock i l a s := by
  unfold preview paymentClock within
  cases i <;> cases s <;> simp <;> omega

end Lean4Terms.Analysis.Storefronts.Preorder
