import Lean4Terms.Domains.Context

namespace Lean4Terms.Semantics

structure Use where
  work : Nat
  component : Nat
  platform : Nat
  region : String
  derivative : Bool
  embedded : Bool
  time : Nat
  deriving Repr

/-- One already authenticated certificate. A missing certificate is not a denial. -/
structure Grant where
  issuer : Nat
  holder : Nat
  work : Nat
  component : Nat
  platforms : List Nat
  regions : List String
  adaptations : Bool
  embeddedOnly : Bool
  term : Window
  revoked : Option Nat
  depth : Nat
  deriving Repr

def Grant.matches (g : Grant) (u : Use) : Bool :=
  g.work == u.work && g.component == u.component && g.platforms.contains u.platform &&
  g.regions.contains u.region && (!u.derivative || g.adaptations) &&
  (!g.embeddedOnly || u.embedded) && g.term.contains u.time && g.revoked.all (u.time < ·)

/-- Validate an actual downstream use. Each upstream link must cover all remaining hops.
    The empty path is meaningful only for the owner itself. -/
def route (u : Use) (target : Nat) (owner : Nat) : List Grant → Bool
  | [] => owner == target
  | g :: gs => g.issuer == owner && g.matches u && gs.length ≤ g.depth &&
      route u target g.holder gs

structure Dossier where
  use : Use
  owner : Nat
  creator : Nat
  platformActor : Nat
  paths : List (List Grant)
  complete : Bool

def Dossier.cleared (d : Dossier) : Bool :=
  d.paths.any fun path ↦
    match path with
    | first :: rest => first.holder == d.creator && !rest.isEmpty &&
        route d.use d.platformActor d.owner path
    | [] => false

/-- Negative only relative to an explicitly exhaustive file of proposed routes. -/
def Dossier.evidence (d : Dossier) : Support :=
  if d.cleared then .yes else if d.complete then .no else .absent

end Lean4Terms.Semantics
