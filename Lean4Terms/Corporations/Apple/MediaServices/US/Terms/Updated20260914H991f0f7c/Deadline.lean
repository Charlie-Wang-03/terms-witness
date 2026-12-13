import Lean4Terms.Foundations.Semantics
namespace Lean4Terms
namespace Trial

def Timely (cancel ending : Int) : Prop :=
  0 ≤ cancel ∧ cancel + 86400 ≤ ending

def Overstrict (cancel ending : Int) : Prop :=
  0 ≤ cancel ∧ cancel + 86400 < ending

instance (c e : Int) : Decidable (Timely c e) := inferInstanceAs (Decidable (_ ∧ _))
instance (c e : Int) : Decidable (Overstrict c e) := inferInstanceAs (Decidable (_ ∧ _))

theorem exact_boundary : Timely 0 86400 := by decide

theorem strict_mutant_rejected : ¬ Overstrict 0 86400 := by decide

theorem one_second_late : ¬ Timely 1 86400 := by decide

theorem earlier_preserves (c₁ c₂ e : Int)
    (h₁ : 0 ≤ c₁) (h₂ : c₁ ≤ c₂) (h : Timely c₂ e) :
    Timely c₁ e := by
  unfold Timely at *
  omega

theorem encoding_mutation_difference :
    ∃ c e : Int, Timely c e ∧ ¬ Overstrict c e := by
  exact ⟨0, 86400, exact_boundary, strict_mutant_rejected⟩

end Trial
end Lean4Terms
