import Lean.Data.Json
import Std

namespace Lean4Terms.Domains.Finite

-- One sample fixes a version combination, identity, clock and interpretation.
-- none = evidence missing. A disabled edge is different from an uncertain one.
structure Edge where
  norm : String
  src : String
  dst : String
  control : String
  enabled : Option Bool
  deriving Lean.ToJson

inductive Kind where
  | permit | require | forbid | assure | deny
  deriving BEq, Lean.ToJson

structure Position where
  norm : String
  kind : Kind
  actor : String
  action : String
  object : String
  window : String
  applies : Option Bool
  deriving Lean.ToJson

-- One shared plan variable per sample. Each rule lists its accepted values.
structure Duty where
  norm : String
  applies : Option Bool
  accepts : List Nat
  deriving Lean.ToJson

structure Grant where
  norm : String
  issuer : String
  recipient : String
  scope : String
  use : Option Bool
  delegate : Option Bool
  deriving Lean.ToJson

-- For onward use, target is the proposed grantor, not the final licensee.
structure Demand where
  norm : String
  root : String
  target : String
  recipient : String
  scope : String
  deriving Lean.ToJson

structure Goal where
  norm : String
  target : String
  holder : String
  deriving Lean.ToJson

structure Sample where
  name : String
  readings : List String
  assumptions : String
  controlOnly : Bool := false
  introSteps : List Edge
  program : List (String × String) := [] -- optional (event, primary norm) expansion
  positions : List Position := []
  domain : List Nat := []
  duties : List Duty := []
  edges : List Edge := []
  goals : List Goal := []
  grants : List Grant := []
  demands : List Demand := []
  deriving Lean.ToJson

def both (a b : Option Bool) : Option Bool :=
  if a == some false || b == some false then some false
  else if a == some true && b == some true then some true else none

def transfer (d : Demand) (g : Grant) : Edge :=
  ⟨g.norm, g.issuer, g.recipient, g.scope,
   if g.scope == d.scope then both g.use g.delegate else some false⟩

end Lean4Terms.Domains.Finite
