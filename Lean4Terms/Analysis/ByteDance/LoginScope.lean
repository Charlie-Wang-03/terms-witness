import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.LoginScope

-- Q §1.4. Only the login rule and exceptions to default non-sync.
def web (inScope sameDevice sameBrowser : Bool) : Prop :=
  inScope ∧ sameDevice ∧ sameBrowser
def separate (consent linkedNeed accountNeed law : Bool) : Prop :=
  consent = false ∧ linkedNeed = false ∧ accountNeed = false ∧ law = false

theorem witness : web true true true ∧ separate false false false false ∧
    ¬ separate false true false false ∧ ¬ web true true false := by
  simp [web, separate]

-- Given a common login, any subset can still have separate data by default.
theorem independent (protectedData : Nat → Bool) :
    ∃ consent : Nat → Bool, ∀ i, web true true true ∧
      (separate (consent i) false false false ↔ protectedData i = true) := by
  exact ⟨fun i => !(protectedData i), fun i => by simp [web, separate]⟩

-- Require a purpose for each exception. Lack of the default is not consent.
theorem repair (c n a l : Bool) :
    ¬ separate c n a l ↔ c = true ∨ n = true ∨ a = true ∨ l = true := by
  unfold separate
  grind

end Lean4Terms.Analysis.ByteDance.LoginScope
