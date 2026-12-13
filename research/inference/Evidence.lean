import Lean
import Lean4Terms.Domains.Terms.Derivation

namespace Transfer
open Lean4Terms.Agreements Lean4Terms.Agreements.Derivation

abbrev Arc := Fact × Fact

def saturate (rules : List Arc) (xs : List Fact) :=
  (List.range rules.length).foldl (fun acc _ ↦ rules.foldl (fun s r ↦
    if s.contains r.1 && !s.contains r.2 then r.2 :: s else s) acc) xs

def checkWorld (imp apart : List Arc) (seed no yes : List Fact) (valid : Bool) : Bool :=
  let reach := saturate imp seed
  let consistent := !(reach.any no.contains ||
    apart.any fun e ↦ reach.contains e.1 && reach.contains e.2)
  reach.all yes.contains && yes.all reach.contains && consistent == valid &&
    imp.all fun e ↦ !yes.contains e.1 || yes.contains e.2

def atGate (r : Option Rule) (yes no : List Fact) (expected : Lean4Terms.Truth) : Bool :=
  fires r (observe yes no) == expected

def step (source target : Option Rule) (a : Action) (b : Fact)
    (before after no : List Fact) (assumePerformed : Bool) : Bool :=
  match source, target with
  | some s, some t =>
    s.action == a && (s.force == .effect || assumePerformed) &&
    (t.gate.required.contains b || t.gate.alternatives.contains b) &&
    !before.contains b && after.contains b && s.gate.eval (observe before no) == .yes &&
    t.gate.eval (observe before no) != .yes && t.gate.eval (observe after no) == .yes
  | _, _ => false

structure Link where
  issuer : Nat
  recipient : Nat
  component : Nat
  purposes : List Nat
  depth : Option Nat

def checkChain (xs : List Link) (required gaps missing purposes : List Nat) : Bool :=
  let positions := xs.zipIdx
  let needs := positions.map fun (_, i) ↦ xs.length - (i+1)
  let broken := positions.filterMap fun (x, i) ↦
    if x.depth.any (· < xs.length - (i+1)) then some i else none
  let absent := positions.filterMap fun (x, i) ↦
    if x.depth.isNone && i+1 < xs.length then some i else none
  let common := xs.flatMap (·.purposes) |>.filter fun p ↦ xs.all (·.purposes.contains p)
  xs.length ≥ 2 && (xs.zip xs.tail).all (fun (a, b) ↦
    a.recipient == b.issuer && a.component == b.component) &&
    needs == required && broken == gaps && absent == missing &&
    common.all purposes.contains && purposes.all common.contains

end Transfer
