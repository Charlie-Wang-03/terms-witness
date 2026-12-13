import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.PartnerRoute

-- Undated handbook 4,7,11,13,14. Already enrolled. No earnings guaranteed.
inductive Entry where
  | xigua | jianyingViaXigua | mini | douyinApp | studioDouyin | toutiao
  deriving DecidableEq

def route (e : Entry) (version : Nat) (syncX : Bool) : Prop :=
  e = .xigua ∨ e = .jianyingViaXigua ∨ e = .mini ∨
    (e = .douyinApp ∧ 1880 ≤ version ∧ syncX)

def base (e : Entry) (v : Nat) (x landscape original : Bool) (seconds : Nat) : Prop :=
  route e v x ∧ landscape ∧ original ∧ 60 ≤ seconds

def dy (eligible : Prop) (sync visible : Bool) : Prop := eligible ∧ sync ∧ visible

theorem witness : base .jianyingViaXigua 0 false true true 60 ∧
    ¬ base .toutiao 1880 true true true 60 ∧
    ¬ base .douyinApp 1880 false true true 60 ∧
    base .douyinApp 1880 true true true 60 ∧
    ¬ base .douyinApp 1879 true true true 60 ∧
    ¬ base .xigua 0 false true true 59 := by
  simp [base, route]

theorem boundary (v s : Nat) (x l o : Bool) :
    base .douyinApp v x l o s ↔
    1880 ≤ v ∧ x = true ∧ l = true ∧ o = true ∧ 60 ≤ s := by
  simp [base, route, and_assoc]

theorem repair (ok : Prop) (sync visible : Bool) :
    (ok ∧ ¬ dy ok sync visible) ↔ ok ∧ (sync = false ∨ visible = false) := by
  unfold dy
  grind

theorem optOut : ∃ ok : Prop, ok ∧ ¬ dy ok false true ∧ ¬ dy ok true false :=
  ⟨True, by simp [dy]⟩

end Lean4Terms.Analysis.ByteDance.PartnerRoute
