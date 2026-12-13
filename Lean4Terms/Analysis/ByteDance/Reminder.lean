import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Reminder

namespace Lean4Terms.Analysis.ByteDance.Reminder

open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Reminder

theorem witness : procedural 8 6 true ∧ ¬ commitment 8 6 true false false ∧
    ¬ procedural 6 6 true ∧ commitment 8 6 true true false ∧
    ¬ revised 8 6 8 1 true true false ∧ revised 9 6 8 1 true true false := by decide

theorem safe (n a r w : Nat) (p seen acted : Bool)
    (h : revised n a r w p seen acted) :
    procedural n a p ∧ seen = true ∧ acted = false ∧ r < n := by
  obtain ⟨⟨hp, hs, ha⟩, hw, ht⟩ := h
  exact ⟨hp, hs, ha, by omega⟩

end Lean4Terms.Analysis.ByteDance.Reminder
