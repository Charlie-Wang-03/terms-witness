import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Domains.Cloud

inductive Owner where
  | ordinary | linked
  deriving DecidableEq, Repr

inductive Actor where
  | holder | child | otherRoot | provider | identity | clock
  deriving DecidableEq, Repr

inductive Phase where
  | fresh | active | preparing | reviewing | quiet | failed | closed
  deriving DecidableEq, Repr

inductive Review where
  | clear | blocked | pending
  deriving DecidableEq, Repr

inductive Plan where
  | none | metered | prepaid
  deriving DecidableEq, Repr

-- One target account, one metered unit and an independent peer.
-- A positive cash unit can cover the charge. Posted debt and unbilled usage differ.
structure Account where
  phase : Phase := .fresh
  kind : Owner := .ordinary
  verified : Bool := false
  verifying : Bool := false
  child : Bool := false
  peer : Bool := false
  session : Bool := false
  cloud : Review := .clear
  upstream : Review := .clear
  plan : Plan := .none
  used : Option Nat := none
  posted : Option Nat := none
  debt : Bool := false
  cash : Nat := 0
  refundDue : Bool := false
  coupon : Bool := false
  prepared : Bool := false
  now : Nat := 0
  stopped : Option Nat := none
  since : Nat := 0
  attempts : Nat := 0
  notified : Bool := false
  deriving DecidableEq, Repr

inductive Event where
  | register (kind : Owner) | addPeer | addChild
  | identify | verify (ok : Bool)
  | fund | activate (plan : Plan) | consume | release | post | withdraw
  | refund | gift | waive
  | prepare | request | cancel | submit | inspect
  | wait (days : Nat) | fail | finish | interrupt
  | freeze | appeal | resolve (ok : Bool)
  | ban | petition | decideAppeal (ok : Bool)
  | login | settle | externalPay | restore
  deriving DecidableEq, Repr

def actor : Event → Actor
  | .verify _ | .post | .inspect | .fail | .finish | .interrupt | .freeze | .resolve _
  | .restore | .refund | .gift => .provider
  | .ban | .decideAppeal _ => .identity
  | .wait _ => .clock
  | _ => .holder

-- Commands submitted by the wrong principal have no transition.
def grant (b : Bool) (s : Account) : Option Account := if b then some s else none

def execute (step : Account → Event → Option Account) : Account → List Event → Option Account
  | s, [] => some s
  | s, e :: es => (step s e).bind fun t ↦ execute step t es

end Lean4Terms.Domains.Cloud
