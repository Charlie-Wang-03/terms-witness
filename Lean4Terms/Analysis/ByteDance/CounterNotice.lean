import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.ByteDance.CounterNotice
open Lean4Terms.Agreements

open Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f in
def first := art5_4
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1 in
def second := art6_2

-- One complainant and one disputed disposition. A new initial complaint is excluded.
def record (processed dissent filed received : Bool) : Evidence := fun x ↦
  let bit (b : Bool) : Truth := if b then .yes else .no
  match x with
  | .«遭投诉且被处理» => bit processed
  | .«不认可处理» => bit dissent
  | .«发起通知» => .no
  | .«发起反通知» => bit filed
  | .«收到反通知» => bit received
  | _ => .unknown

def submission (c : Clause) (f : Force) (s : Evidence) :=
  c.scope .user f .«提交反通知» s

def documents (c : Clause) (s : Evidence) := c.scope .user .duty .«提交权利证据» s

def handling (c : Clause) (s : Evidence) := c.scope .provider .duty .«依法及时处理申诉» s

-- Different contracts, common trigger. No assertion of a joint obligation.
theorem boundary (p d f r : Bool) :
    let s := record p d f r
    (submission first .permission s = .yes ↔ p ∧ d) ∧
    submission first .duty s = .unknown ∧
    (submission second .duty s = .yes ↔ p ∧ d) ∧
    (documents first s = .yes ↔ f = true) ∧
    (documents second s = .yes ↔ p ∧ d) ∧
    (handling first s = .yes ↔ r = true) ∧
    handling first s = handling second s := by
  cases p <;> cases d <;> cases f <;> cases r <;> decide +kernel

-- Each edit conditions one user duty on choosing the appeal procedure.
-- The choice precedes filing. This does not amend the initial notice path.
def burden (editSubmission editEvidence chosen : Bool) (s : Evidence) : Bool × Bool :=
  (submission second .duty s == .yes && (!editSubmission || chosen),
   documents second s == .yes && (!editEvidence || chosen))

theorem minimal (x y : Bool) :
    (burden x y false (record true true false false) = (false, false)) ↔ x ∧ y := by
  cases x <;> cases y <;> decide +kernel

theorem conservative (s : Evidence) :
    burden true true true s = burden false false true s := by
  simp [burden]

theorem lost (p d : Bool) :
    let s := record p d false false
    burden true true false s ≠ burden false false false s ↔ p ∧ d := by
  cases p <;> cases d <;> decide +kernel

-- The observer sees the disposition, filing and receipt, but not private dissent.
def visible (p _d f r : Bool) := (p, f, r)

theorem noClassifier :
    ¬ ∃ predict : Bool × Bool × Bool → Bool, ∀ d : Bool,
      predict (visible true d false false) =
        (documents second (record true d false false) == .yes) := by
  rintro ⟨predict, h⟩
  have yes : predict (true, false, false) = true := h true
  have no : predict (true, false, false) = false := h false
  exact Bool.noConfusion (yes.symm.trans no)

theorem withDissent (d : Bool) :
    (documents second (record true d false false) == .yes) = d := by
  cases d <;> decide +kernel

theorem witness :
    let silent := record true true false false
    let sent := record true true true false
    let delivered := record true true true true
    documents first silent = .no ∧ documents second silent = .yes ∧
    handling second silent = .no ∧ handling second sent = .no ∧
    documents first sent = .yes ∧ handling second delivered = .yes := by
  decide +kernel

end Lean4Terms.Analysis.ByteDance.CounterNotice
