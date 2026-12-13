import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.ByteDance.BeforePublish

-- A completed, cancelled or failed submission. A server copy is an observed fact.
inductive Outcome where
  | cancelled | failed | posted
  deriving DecidableEq

def purgeDue (server : Bool) (o : Outcome) : Prop := server ∧ o ≠ .posted
def broad (server countTransfer : Bool) (o : Outcome) : Prop :=
  o = .posted ∨ (server ∧ countTransfer)
def service (paid uploaded necessary : Bool) : Prop := paid ∧ uploaded ∧ necessary

theorem witness :
    purgeDue true .cancelled ∧ broad true true .cancelled ∧
    ¬ broad true false .cancelled ∧ service true true true ∧
    ¬ service true true false ∧ broad true false .posted := by
  simp [purgeDue, broad, service]

theorem difference (s : Bool) (o : Outcome) :
    (broad s true o ∧ ¬ broad s false o) ↔ purgeDue s o := by
  unfold broad purgeDue
  grind

theorem repair (s : Bool) (o : Outcome) (h : purgeDue s o) :
    ¬ broad s false o := by simp [broad, h.2]

end Lean4Terms.Analysis.ByteDance.BeforePublish
