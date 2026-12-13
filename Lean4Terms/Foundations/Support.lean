import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Semantics

/-- Evidence for and against one proposition, never a proof of an inconsistency in Lean. -/
structure Support where
  pro : Bool
  con : Bool
  deriving DecidableEq, Repr

namespace Support

def absent : Support := ⟨false, false⟩
def yes : Support := ⟨true, false⟩
def no : Support := ⟨false, true⟩
def disputed : Support := ⟨true, true⟩

def ofBool (b : Bool) : Support := ⟨b, !b⟩
def negate (a : Support) : Support := ⟨a.con, a.pro⟩
def meet (a b : Support) : Support := ⟨a.pro && b.pro, a.con || b.con⟩
def join (a b : Support) : Support := ⟨a.pro || b.pro, a.con && b.con⟩
def collect (a b : Support) : Support := ⟨a.pro || b.pro, a.con || b.con⟩

def embed : Truth → Support
  | .yes => yes
  | .no => no
  | .unknown => absent

def forget (a : Support) : Truth :=
  match a.pro, a.con with
  | true, false => .yes
  | false, true => .no
  | _, _ => .unknown

end Support

inductive AgreementAcross where
  | unanimousYes | unanimousNo | split | missing | contradictory
  deriving DecidableEq, Repr

/-- An empty comparison or an unsupported branch cannot count as consensus. -/
def compareViews (xs : List Support) : AgreementAcross :=
  if xs.contains .disputed then .contradictory
  else if xs.isEmpty || xs.contains .absent then .missing
  else if xs.all (·.pro) then .unanimousYes
  else if xs.all (·.con) then .unanimousNo
  else .split

/-- Quantification over consistent observations. A separate existence requirement
    excludes vacuous certainty if the supplied history is impossible. -/
def Knows {W O : Type} (possible : W → Prop) (see : W → O) (obs : O) (p : W → Prop) :=
  (∃ w, possible w ∧ see w = obs) ∧ ∀ w, possible w → see w = obs → p w

def classifies {W O : Type} (possible : W → Prop) (see : W → O) (p : W → Bool)
    (decideFrom : O → Bool) : Prop :=
  ∀ w, possible w → decideFrom (see w) = p w

end Lean4Terms.Semantics
