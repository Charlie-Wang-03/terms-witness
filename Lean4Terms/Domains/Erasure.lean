import Lean4Terms.Domains.Procedure

namespace Lean4Terms.Semantics

inductive Kind where
  | original | derived | memory | training | log | backup | independent
  deriving DecidableEq, Repr

structure Address where
  recipient : Nat
  serial : Nat
  deriving DecidableEq, Repr

structure Copy where
  address : Address
  kind : Kind
  parent : Option Address
  controller : Nat
  present : Bool := true
  useEnabled : Bool := true
  deriving DecidableEq, Repr

/-- An inventory update does not cascade through derived records. -/
def removeAt (a : Address) (xs : List Copy) : List Copy :=
  xs.map fun x ↦ if x.address == a then {x with present := false} else x

def controllable (actor : Nat) (xs : List Copy) : Bool :=
  xs.all fun x ↦ x.controller == actor

inductive Receipt where
  | silent | delivery | completion
  deriving DecidableEq, Repr

structure Recall where
  copy : Copy
  sent : Bool := false
  receipt : Receipt := .silent
  deriving DecidableEq, Repr

inductive RecallEvent where
  | request (target : Address)
  | acknowledge (sender : Nat)
  | erase (actor : Nat)
  | certify (actor : Nat) (target : Address)
  deriving Repr

/-- Ideal authenticated completion for one copy in a fixed snapshot. The model
    allows silence and acknowledgment without performance. No recreation event. -/
def recallStep (s : Recall) : RecallEvent → Option Recall
  | .request target =>
    if target == s.copy.address then some {s with sent := true} else none
  | .acknowledge sender =>
    if s.sent && sender == s.copy.address.recipient then
      some {s with receipt := .delivery} else none
  | .erase actor =>
    if s.sent && actor == s.copy.controller then
      some {s with copy := {s.copy with present := false}} else none
  | .certify actor target =>
    if actor == s.copy.controller && target == s.copy.address && !s.copy.present && s.sent then
      some {s with receipt := .completion} else none

def proofOfRemoval (s : Recall) : Support :=
  if s.receipt == .completion then .yes else .absent

def evidenceAt (target : Address) (s : Recall) : Support :=
  if target == s.copy.address then proofOfRemoval s else .absent

def visible (s : Recall) := (s.copy.address, s.sent, s.receipt)

def reachableFrom (s t : Recall) : Prop := ∃ events, run recallStep s events = some t

end Lean4Terms.Semantics
