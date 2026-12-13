import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.MixedReply

-- MT §§4–6. Personal, authenticated, post-switch reply, no extra exclusions.
def blocked (strict : Bool) (sources : List Nat) (off : Nat → Prop) : Prop :=
  if strict then ∃ k ∈ sources, off k else ∀ k ∈ sources, off k

theorem witness :
    blocked true [0,1] (· = 1) ∧ ¬ blocked false [0,1] (· = 1) ∧
    blocked false [1] (· = 1) := by simp [blocked]

theorem split (xs : List Nat) (off : Nat → Prop) :
    (blocked true xs off ∧ ¬ blocked false xs off) ↔
    (∃ k ∈ xs, off k) ∧ (∃ j ∈ xs, ¬ off j) := by simp [blocked]

-- Proposed component-level filter removes all disabled sources unless a
-- specific feedback item is in scope. Never include logged-out data.
def keep (logged related : Bool) (xs : List Nat) (off : Nat → Prop) : Prop :=
  logged ∧ (related ∨ ¬ blocked true xs off)

theorem repair (xs ys : List Nat) (off : Nat → Prop) :
    keep true false (xs ++ ys) off ↔ keep true false xs off ∧ keep true false ys off := by
  simp [keep, blocked]
  grind

theorem exception : keep true true [1] (· = 1) ∧ ¬ keep false true [1] (· = 1) ∧
    ¬ keep true false [1] (· = 1) := by simp [keep, blocked]

end Lean4Terms.Analysis.ByteDance.MixedReply
