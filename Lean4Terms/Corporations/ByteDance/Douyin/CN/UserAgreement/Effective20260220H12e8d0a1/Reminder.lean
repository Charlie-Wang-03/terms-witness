import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Reminder

-- D13–16, D18, D27. Idle duration is compared to the actual six-month anniversary.
-- No login or use in the interval. Prompt precedes any decision. Separate violation ground.
abbrev procedural (now anniversary : Nat) (prompt : Bool) :=
  pastAnniversary now anniversary ∧ prompt = true
abbrev commitment (now anniversary : Nat) (p receipt responded : Bool) :=
  procedural now anniversary p ∧ receipt = true ∧ responded = false
abbrev revised (now anniversary received wait : Nat) (p receipt responded : Bool) :=
  commitment now anniversary p receipt responded ∧ 0 < wait ∧ received + wait ≤ now

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Reminder
