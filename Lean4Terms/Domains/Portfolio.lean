import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Domains.Portfolio


-- One adult, one region and one concrete edition of each product at a time.
inductive Login where
  | shared | separate | legacy | unresolved
  deriving DecidableEq, Repr

inductive Origin where
  | cloudRegistration | laterCloudUse | external | localPhone
  deriving DecidableEq, Repr

def usedCloud (o : Origin) := o == .cloudRegistration || o == .laterCloudUse

structure Profile where
  phone : Bool
  migrated : Bool
  samePrincipal : Bool
  rollout : Bool
  businessHistory : Bool
  deriving DecidableEq, Repr

structure Resources where
  workspace : Bool
  projects : Bool
  published : Bool
  listings : Bool
  roles : Bool
  deriving DecidableEq

-- Unknown if the subject or account correspondence has not been established.
def forPrincipal (identity : Login) (impact : Bool) : Option Bool :=
  match identity with
  | .shared => some impact
  | .separate | .legacy => some false
  | .unresolved => none

end Lean4Terms.Domains.Portfolio
