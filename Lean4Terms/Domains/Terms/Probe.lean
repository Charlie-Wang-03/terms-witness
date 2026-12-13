import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Agreements.Probe

def omitException (r : Rule) (x : Fact) : Rule :=
  {r with gate := {r.gate with excluded := r.gate.excluded.erase x}}

structure Slice where
  atoms : List Fact
  laws : List (Fact × Fact)
  rules : List (Option Rule)

def value (s : Slice) (mask : Nat) (x : Fact) : Truth :=
  if s.atoms.contains x then
    if mask.testBit (s.atoms.idxOf x) then .yes else .no
  else .unknown

def valid (s : Slice) (mask : Nat) : Bool :=
  s.laws.all fun (a,b) ↦ value s mask a == .no || value s mask b == .yes

def enabled (s : Slice) (r : Rule) : List Nat :=
  (List.range (2 ^ s.atoms.length)).filter fun m ↦
    valid s m && r.gate.eval (value s m) == .yes

/-- Refuse missing rules, unbound facts, or a false account of the excluded worlds. -/
def verify (s : Slice) (invalid : List Nat) (hits : List (List Nat)) : Bool :=
  let masks := List.range (2 ^ s.atoms.length)
  s.rules.length == hits.length && !s.rules.isEmpty &&
    masks.filter (fun m ↦ !valid s m) == invalid &&
    (s.rules.zip hits).all fun (entry, expected) ↦
      match entry with
      | none => false
      | some r =>
        (r.gate.required ++ r.gate.excluded ++ r.gate.alternatives).all s.atoms.contains &&
          enabled s r == expected

def supports (hits : List (List Nat)) (indices : List Nat) (mask : Nat) : Bool :=
  indices.any fun i ↦ (hits[i]?.getD []).contains mask

/-- A single hidden bit is sufficient to exhibit two observationally equal inputs. -/
def pivot (s : Slice) (hits : List (List Nat)) (indices : List Nat) (bit a b : Nat) : Bool :=
  bit < s.atoms.length && a < 2 ^ s.atoms.length && b < 2 ^ s.atoms.length &&
    a ^^^ b == 2 ^ bit && valid s a && valid s b &&
    supports hits indices a && !supports hits indices b

def overlap (hits : List (List Nat)) (expected : List Nat) : Bool :=
  match hits with
  | [a, b] => a.filter b.contains == expected
  | _ => false

def repair (hits : List (List Nat)) (ban : Nat) (lost kept : List Nat) : Bool :=
  let b := hits[ban]?.getD []
  let p := hits[1 - ban]?.getD []
  ban < 2 && hits.length == 2 && !lost.isEmpty &&
    b.filter p.contains == lost && b.filter (fun m ↦ !p.contains m) == kept &&
    kept.all (fun m ↦ !p.contains m)

def change (s : Slice) (hits : List (List Nat)) (left right lost gained kept : List Nat) :
    Bool :=
  let masks := List.range (2 ^ s.atoms.length)
  let old := supports hits left
  let proposed := supports hits right
  masks.filter (fun m ↦ old m && !proposed m) == lost &&
    masks.filter (fun m ↦ !old m && proposed m) == gained &&
    masks.filter (fun m ↦ old m && proposed m) == kept

end Lean4Terms.Agreements.Probe
