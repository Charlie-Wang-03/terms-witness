import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.DestinationScope

-- X §3.9, H §3.3. Candidate deliveries and covered destinations for ONE work.
def safe (targets covered : Nat → Prop) : Prop := ∀ i, targets i → covered i
def possible (pool chosen : Nat → Prop) : Prop := ∀ i, chosen i → pool i

theorem witness :
    let pool := fun i : Nat => i = 0 ∨ i = 1
    let covered := fun i : Nat => i = 0
    possible pool covered ∧ safe covered covered ∧ ¬ safe pool covered := by
  simp [possible, safe]

theorem robust (p c : Nat → Prop) :
    (∀ s, possible p s → safe s c) ↔ safe p c := by
  constructor
  · exact fun h => h p (fun _ hi => hi)
  · exact fun h s sub i hi => h i (sub i hi)

-- Greatest safe subset under inclusion, even when the pool is infinite.
theorem repair (p c s : Nat → Prop) :
    (possible p s ∧ safe s c) ↔ possible (fun i => p i ∧ c i) s := by
  unfold possible safe
  grind

end Lean4Terms.Analysis.ByteDance.DestinationScope
