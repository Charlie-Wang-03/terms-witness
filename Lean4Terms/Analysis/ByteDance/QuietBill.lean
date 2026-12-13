import Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill

namespace Lean4Terms.Analysis.ByteDance.QuietBill

open Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill

theorem witness : tick 44 false = .quiet ∧ tick 45 false = .closed ∧
    tick 12 true = .failed ∧ run false false 2 = .filed ∧ run true false 2 = .failed := by
  decide

theorem stuck (n : Nat) : run true false n = .failed := by
  induction n with
  | zero => rfl
  | succ n ih => simp [run, ih, step]

-- Fixed lock, no external intervention. Reachability, not an eventual guarantee.
theorem repair (l a : Bool) :
    (∃ n, run l a n = .filed) ↔ l = false ∨ a = true := by
  constructor
  · rintro ⟨n,h⟩
    cases l <;> cases a <;> simp_all [stuck]
  · intro h
    exact ⟨2, by cases l <;> cases a <;> simp_all [run, step]⟩

-- VD: only Doubao login for this linked account. A separate failed bill
-- recovery may be needed even after the cloud-side lock has lifted.
theorem dependency (cloudLogin identityLive alternative : Bool) :
    (∃ n, run (!(cloudLogin && identityLive)) alternative n = .filed) ↔
    (cloudLogin = true ∧ identityLive = true) ∨ alternative = true := by
  rw [repair]
  simp

theorem lostIdentity : ¬ (∃ n, run (!(true && false)) false n = .filed) ∧
    (∃ n, run (!(true && false)) true n = .filed) := by
  simp [repair]

end Lean4Terms.Analysis.ByteDance.QuietBill
