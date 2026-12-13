import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Microsoft.Expiry

-- M04–05, P07–08. Months indexed by anniversaries, after expiry, no other exception.
-- 24 denotes the first missed deadline. The comparison is made after that instant.
abbrev rolling (now login : Nat) := login + 24 ≤ now
abbrev resetClock (now login expiry : Nat) := max login expiry + 24 ≤ now

theorem witness : rolling 37 0 ∧ ¬ resetClock 37 0 36 ∧ resetClock 60 0 36 ∧
    ¬ resetClock 60 50 36 := by decide

theorem difference (n l e : Nat) :
    (rolling n l ∧ ¬ resetClock n l e) ↔ l + 24 ≤ n ∧ n < e + 24 := by
  unfold rolling resetClock
  omega

theorem subsequentLogin (n l e : Nat) (h : e ≤ l) :
    rolling n l ↔ resetClock n l e := by
  unfold rolling resetClock
  omega

theorem grace (n l e : Nat) (h : n < e + 24) : ¬ resetClock n l e := by
  unfold resetClock
  omega

-- Natural subtraction clips time already elapsed at expiry to zero.
abbrev remaining (deadline expiry : Nat) := deadline - expiry

theorem deadlineAndWindow (login expiry : Nat) :
    (max login expiry + 24) - (login + 24) = expiry - login ∧
    remaining (max login expiry + 24) expiry - remaining (login + 24) expiry =
      min (expiry - login) 24 := by
  unfold remaining
  omega

theorem windowExamples :
    remaining 36 12 - remaining 24 12 = 12 ∧
    remaining 48 24 - remaining 24 24 = 24 ∧
    60 - 24 = 36 ∧ remaining 60 36 - remaining 24 36 = 24 := by decide

end Lean4Terms.Analysis.Microsoft.Expiry
