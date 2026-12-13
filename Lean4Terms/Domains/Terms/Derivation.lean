import Lean4Terms.Domains.GrantChain
import Lean4Terms.Domains.Settlement

namespace Lean4Terms.Agreements.Derivation
open Lean4Terms.Semantics

/-- A partial valuation. Only explicitly chosen exception atoms change polarity. -/
structure World where
  positive : List Fact
  negative : List Fact

def World.atCut (w : World) (cut : List Fact) : Evidence :=
  observe (cut ++ w.positive) (w.negative.filter fun x ↦ !cut.contains x)

def fires (r : Option Rule) (s : Evidence) : Truth :=
  (r.map fun a ↦ a.gate.eval s).getD .unknown

def residual (a b : Option Rule) (w : World) (x : Fact) : Bool :=
  fires a (w.atCut []) == .yes && fires b (w.atCut []) == .yes &&
    fires a (w.atCut [x]) == .no && fires b (w.atCut [x]) == .yes

/-- Derive a fresh classification from the event. Never take the classification
    itself as a positive premise. The bridge maps one action to a factual atom. -/
def reaches (producer consumer : Option Rule) (w : World) (cut : List Fact)
    (event bridge : Fact) (label : Action) : Bool :=
  let s := w.atCut cut
  let linked := fun f ↦ if f == bridge then fires producer s else s f
  match producer, consumer with
  | some p, some c =>
    p.force == .effect && p.action == label && c.gate.required.contains bridge &&
    s bridge == .unknown && s event == .yes && fires producer s == .yes &&
    fires producer (fun f ↦ if f == event then .no else s f) == .no &&
    fires consumer s != .yes && fires consumer linked == .yes
  | _, _ => false

def minimalCut (bans : List (Option Rule)) (w : World) (cut : List Fact) : Bool :=
  !bans.isEmpty && !cut.isEmpty && bans.all (fun r ↦ fires r (w.atCut []) == .yes) &&
  bans.all (fun r ↦ fires r (w.atCut cut) == .no) &&
  cut.all fun x ↦ bans.any fun r ↦ fires r (w.atCut (cut.erase x)) == .yes

/-- Hypothetical repair restricted to this single route. Other independent
    grounds survive even if the route is cut. Unknown facts stay unknown. -/
def aligned (bans : List (Option Rule)) (w : World) (cut : List Fact)
    (producer consumer : Option Rule) (bridge : Fact) (blocked : Bool) : Bool :=
  let s := w.atCut cut
  let restriction := bans.foldl (fun v r ↦ either v (fires r s)) .no
  let trigger := fires consumer (fun f ↦ if f == bridge then fires producer s else s f)
  let repaired := fun other ↦ either other (both restriction trigger)
  trigger == .yes && repaired .yes == .yes &&
    repaired .no == (if blocked then .no else .yes) &&
    repaired .unknown == (if blocked then .unknown else .yes)

/-- Earliest integer tick in a list of half-open intervals. -/
abbrev Span := Nat × Option Nat

def schedule (xs : List Span) : Option Nat :=
  let d := xs.foldl (fun t s ↦ max t s.1) 0
  if xs.all (fun s ↦ s.2.all (d < ·)) then some d else none

def core (xs : List Span) : Bool :=
  (schedule xs).isNone && xs.all fun x ↦ (schedule (xs.erase x)).isSome

/-- Test the existing chain semantics and localize the first failed constraint.
    Zero-based index. A broken candidate alone cannot establish a global denial. -/
def gap (u : Use) (target issuer index : Nat) : List Grant → Option (Nat × String)
  | [] => if target == issuer then none else some (index, "target")
  | g :: rest =>
    if g.issuer != issuer then some (index, "issuer")
    else if g.work != u.work then some (index, "work")
    else if g.component != u.component then some (index, "component")
    else if !g.regions.contains u.region then some (index, "region")
    else if !g.platforms.contains u.platform then some (index, "platform")
    else if u.derivative && !g.adaptations then some (index, "adapt")
    else if g.embeddedOnly && !u.embedded then some (index, "embedded")
    else if !g.term.contains u.time then some (index, "period")
    else if !g.revoked.all (u.time < ·) then some (index, "revoked")
    else if rest.length > g.depth then some (index, "depth")
    else gap u target g.holder (index + 1) rest

def routeCheck (u : Use) (target : Nat) (path : List Grant)
    (first : Option (Nat × String)) : Bool :=
  gap u target 0 0 path == first && route u target 0 path == first.isNone &&
    let d : Dossier := ⟨u, 0, 1, target, [path], false⟩
    d.evidence == (if first.isNone then .yes else .absent) &&
    {d with complete := true}.evidence == (if first.isNone then .yes else .no)

def traceCheck (cash : Nat) (events : List Entry) (expected : Book) (blocked : Bool) : Bool :=
  run postEntry {cash} events == some expected && expected.total == cash &&
    (if blocked then (postEntry expected .debit).isNone else true)

end Lean4Terms.Agreements.Derivation
