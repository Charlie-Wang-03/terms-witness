import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement

namespace Lean4Terms.Analysis.ByteDance.InputRights
open Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f

-- B §9.3 versus U §6.2. Fix one and the same third-party component.
structure Right where
  owns : Bool
  base : Bool
  delegate : Bool

def input (r : Right) : Prop := inputBasis r.owns r.base
def stronger (r : Right) : Prop := r.owns ∨ (r.base ∧ r.delegate)
def reusable (xs : List Right) : Prop := ∀ r ∈ xs, stronger r

theorem witness :
    let own : Right := ⟨true,false,false⟩
    let song : Right := ⟨false,true,false⟩
    input song ∧ ¬ reusable [own,song] ∧ reusable [own,⟨false,true,true⟩] := by
  simp [input, inputBasis, reusable, stronger]

theorem gap (xs : List Right) (valid : ∀ r ∈ xs, input r) :
    ¬ reusable xs ↔ ∃ r ∈ xs, r.owns = false ∧ r.delegate = false := by
  unfold input inputBasis at valid
  unfold reusable stronger
  grind

-- An additional rights check applies only where the same element survives.
theorem repair (xs ys : List Right) :
    reusable (xs ++ ys) ↔ reusable xs ∧ reusable ys := by
  simp only [reusable, List.mem_append]
  grind

end Lean4Terms.Analysis.ByteDance.InputRights
