import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.RemovalPower

-- Z §3.8. Assume the necessity gate holds. The operator may choose a subset.
def residual (sent removed : Nat → Prop) (i : Nat) : Prop := sent i ∧ ¬ removed i
def permitted (sent action : Nat → Prop) : Prop := ∀ i, action i → sent i

theorem witness :
    let sent := fun i : Nat => i ≤ 1
    let partialAction := fun i : Nat => i = 0
    permitted sent partialAction ∧ residual sent partialAction 1 ∧
    permitted sent sent ∧ ¬ residual sent sent 1 := by
  simp [permitted, residual]

theorem gap (sent : Nat → Prop) :
    (∀ a, permitted sent a → ∀ i, ¬ residual sent a i) ↔ ¬ ∃ i, sent i := by
  constructor
  · rintro h ⟨i,hi⟩
    exact h (fun _ => False) (fun _ f => f.elim) i ⟨hi, id⟩
  · exact fun h _ _ i hr => h ⟨i, hr.1⟩

-- Receipts must attest to actual removal; mere dispatch is insufficient.
theorem repair (s a receipt : Nat → Prop) (sound : ∀ i, receipt i → a i)
    (complete : ∀ i, s i → receipt i) : ∀ i, ¬ residual s a i :=
  fun i h => h.2 (sound i (complete i h.1))

end Lean4Terms.Analysis.ByteDance.RemovalPower
