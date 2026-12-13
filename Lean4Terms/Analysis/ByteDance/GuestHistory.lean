import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.GuestHistory

-- AT §1. An event is classified by BOTH logins at creation.
inductive Origin where
  | device | virtualId | bound
  deriving DecidableEq

def lostAtLogin (o : Origin) : Prop := o = .device
def promised (wide : Bool) (o : Origin) : Prop :=
  o = .virtualId ∨ (wide ∧ o = .device)
-- Same records and same recovery channel assumed; no intervening export.
def coherent (wide : Bool) (o : Origin) : Prop :=
  ∃ available : Prop, (lostAtLogin o → ¬ available) ∧ (promised wide o → available)

theorem witness : ¬ coherent true .device ∧ coherent false .virtualId := by
  constructor
  · rintro ⟨_, no, yes⟩
    exact no rfl (yes (.inr ⟨rfl,rfl⟩))
  · exact ⟨True, by simp [lostAtLogin]⟩

theorem overlap (w : Bool) (o : Origin) :
    (lostAtLogin o ∧ promised w o) ↔ w = true ∧ o = .device := by
  cases o <;> simp [lostAtLogin, promised]

theorem repair (w : Bool) : (∀ o, coherent w o) ↔ w = false := by
  constructor
  · intro h
    cases w
    · rfl
    · exact False.elim (witness.1 (h .device))
  · rintro rfl o
    exact ⟨o = .virtualId, by cases o <;> simp [lostAtLogin, promised]⟩

end Lean4Terms.Analysis.ByteDance.GuestHistory
