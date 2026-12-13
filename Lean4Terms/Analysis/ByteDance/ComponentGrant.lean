import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.ByteDance.ComponentGrant
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1

-- For each component, test authority for the exact proposed onward use.
-- H §5(1) supplies no onward grant. Independent authority must be checked separately.
structure Part where
  own : Bool
  baseUse : Bool
  independentOnward : Bool
  embeddedOnly : Bool

def authorized (p : Part) : Prop := componentBasis p.own p.baseUse
def onward (p : Part) : Prop := p.own ∨ (p.baseUse ∧ p.independentOnward)
def covers (workOnly : Bool) (p : Part) : Prop :=
  authorized p ∧ (onward p ∨ (workOnly ∧ p.embeddedOnly))
def publish (parts : List Part) (workOnly : Bool) : Prop :=
  ∀ p ∈ parts, covers workOnly p
-- U §6.2, where the input includes each component as an object of the warranty.
def aiInput (parts : List Part) : Prop := ∀ p ∈ parts, onward p

theorem witness :
    let music : Part := ⟨false,true,false,true⟩
    publish [music] true ∧ ¬ publish [music] false ∧ ¬ aiInput [music] ∧
    aiInput [⟨false,true,true,true⟩] := by
  simp [publish, covers, authorized, componentBasis, onward, aiInput]

theorem strict (xs : List Part) : publish xs false ↔ aiInput xs := by
  unfold publish covers aiInput authorized componentBasis onward
  grind

theorem missing (xs : List Part) (h : publish xs true) :
    ¬ publish xs false ↔ ∃ p ∈ xs, p.embeddedOnly = true ∧ ¬ onward p := by
  rw [strict]
  unfold aiInput
  unfold publish covers at h
  grind

-- Proposed carve-out. Require base use and exclude every uncleared part from
-- onward grants. Reject the project if the exclusion cannot be honored.
def carveOut (xs : List Part) (exclude : Part → Prop) : Prop :=
  ∀ p ∈ xs, authorized p ∧ (exclude p → p.embeddedOnly) ∧ (¬ exclude p → onward p)

theorem repair (xs : List Part) :
    (∃ exclude, carveOut xs exclude) ↔ publish xs true := by
  constructor
  · rintro ⟨exclude, h⟩ p hp
    obtain ⟨a, e, n⟩ := h p hp
    exact ⟨a, by by_cases he : exclude p
                 · exact Or.inr ⟨rfl, e he⟩
                 · exact Or.inl (n he)⟩
  · refine fun h => ⟨fun p => ¬ onward p, ?_⟩
    intro p hp
    have hh := h p hp
    unfold covers at hh
    grind

end Lean4Terms.Analysis.ByteDance.ComponentGrant
