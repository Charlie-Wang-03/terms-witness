import Lean4Terms.Foundations.Semantics
namespace Lean4Terms
namespace Activity

structure Facts where
  pastTwoYears : Bool
  activeSubscription : Bool
  otherException : Bool
  deriving DecidableEq, Repr

def NaiveTrigger (s : Facts) : Prop := s.pastTwoYears = true

def InactivityTrigger (s : Facts) : Prop :=
  s.pastTwoYears = true ∧
  s.activeSubscription = false ∧ s.otherException = false

instance (s : Facts) : Decidable (NaiveTrigger s) :=
  inferInstanceAs (Decidable (_ = _))
instance (s : Facts) : Decidable (InactivityTrigger s) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def witness : Facts := ⟨true, true, false⟩

theorem naive_misclassification : NaiveTrigger witness := by decide

theorem exception_blocks : ¬ InactivityTrigger witness := by decide

theorem subscription_protection (s : Facts)
    (h : s.activeSubscription = true) : ¬ InactivityTrigger s := by
  simp [InactivityTrigger, h]

theorem ordinary_trigger : InactivityTrigger ⟨true, false, false⟩ := by decide

theorem naive_counterexample :
    ∃ s : Facts, NaiveTrigger s ∧ ¬ InactivityTrigger s := by
  exact ⟨witness, naive_misclassification, exception_blocks⟩

end Activity
end Lean4Terms
