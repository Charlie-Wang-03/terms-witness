import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.FriendPaths

-- ZP §1.4.2. The second input below is an actual independent match, not
-- an assertion that the platform must use a contact book or profile.
def viaList (login me peer : Bool) : Prop := login ∧ me ∧ peer
def result (login me peer other : Bool) : Prop := viaList login me peer ∨ other

theorem witness : result true false true true ∧ ¬ result true false true false ∧
    result true true true false := by simp [result, viaList]

theorem identifiable (l m p : Bool) :
    (∀ a, result l m p a → a = true) ↔ ¬ viaList l m p := by
  simp [Bool.forall_bool, result]

theorem repair (l m p a : Bool) :
    ¬ result l m p a ↔ (l = false ∨ m = false ∨ p = false) ∧ a = false := by
  unfold result viaList
  grind

end Lean4Terms.Analysis.ByteDance.FriendPaths
