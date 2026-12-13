import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Audience

namespace Lean4Terms.Analysis.ByteDance.Audience

open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Audience

theorem witness : sync true true false false false ∧ ¬ sync true false false true false ∧
    sync true false false true true ∧ ¬ sync true true true false false ∧
    destinationOnly (sync true true false false false) true ∧
    ¬ proposed (sync true true false false false) false true false ∧
    proposed (sync true true false false false) true true false := by decide

theorem blocked (copied : Prop) (s d o : Bool) :
    (destinationOnly copied d ∧ ¬ proposed copied s d o) ↔
      copied ∧ d = true ∧ s = false ∧ o = false := by
  unfold destinationOnly proposed
  grind

theorem noExpansion (copied : Prop) (s d : Bool) :
    proposed copied s d false ↔ copied ∧ d = true ∧ s = true := by
  simp [proposed]

theorem consentLimit (copied : Prop) (s d : Bool) :
    proposed copied s d true ↔ copied ∧ d = true := by simp [proposed]

end Lean4Terms.Analysis.ByteDance.Audience
