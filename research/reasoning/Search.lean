import research.inference.Evidence

/-! Evidence.lean is included by the runner before this file, without changing frozen sources. -/
namespace Scoped
open Lean4Terms Lean4Terms.Agreements Lean4Terms.Agreements.Derivation Transfer

/-- A coordinate identifies a party (or tuple of parties), object, occasion and purpose. -/
structure Context where
  party : Option Nat
  item : Option Nat
  occasion : Option Nat
  purpose : Option Nat

def same (x y : Option Nat) : Truth :=
  match x, y with
  | some a, some b => if a = b then .yes else .no
  | _, _ => .unknown

def matchesContext (a b : Context) : Truth :=
  [same a.party b.party, same a.item b.item, same a.occasion b.occasion,
    same a.purpose b.purpose].foldl both .yes

/-- Matching labels alone confer no authority. A ground identifies an actual event branch. -/
def enables (a b : Context) (ground : Option Nat) (observed : Option Nat)
    (performed : Truth) : Truth :=
  both (matchesContext a b) (both performed (if ground.isSome then same ground observed else .yes))

theorem missingGround (a b : Context) (n : Nat) (p : Truth) :
    enables a b (some n) none p ≠ .yes := by
  unfold enables
  cases matchesContext a b <;> cases p <;> simp [same, both]

theorem noPerformance (a b : Context) (g e : Option Nat) :
    enables a b g e .no ≠ .yes := by
  unfold enables
  cases matchesContext a b <;> simp [both]

theorem differentObject (a b : Context) (g e : Option Nat) (p : Truth)
    (h : same a.item b.item = .no) : enables a b g e p = .no := by
  simp [enables, matchesContext, h]
  cases same a.party b.party <;> rfl

/-- All subsets, including joint reasons, in increasing binary order. -/
def branches {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let rest := branches xs; rest ++ rest.map (x :: ·)

theorem withinBranches {α : Type} (xs ys : List α) :
    ys ∈ branches xs ↔ ys.Sublist xs := by
  induction xs generalizing ys with
  | nil => simp [branches]
  | cons x xs ih =>
    simp only [branches, List.mem_append, List.mem_map, ih]
    constructor
    · rintro (h | ⟨zs, h, rfl⟩)
      · exact h.cons x
      · exact h.cons_cons x
    · intro h
      cases h with
      | cons _ h => exact .inl h
      | cons_cons _ h => exact .inr ⟨_, h, rfl⟩

structure Edge where
  action : Action
  token : Fact
  ground : Option Nat
  guard : Option Rule
  origin : Context
  destination : Context
  observed : Option Nat

structure Query where
  nodes : List (Option Rule)
  edges : List Edge
  cut : Option Fact
  performed : Bool

structure Laws where
  imp : List Arc
  apart : List Arc

def Laws.consistent (l : Laws) (yes no : List Fact) : Bool :=
  !yes.any no.contains && !(l.apart.any fun e ↦ yes.contains e.1 && yes.contains e.2)

def Query.gates (q : Query) : List Gate :=
  ((q.nodes ++ q.edges.map (·.guard)).filterMap id).map (·.gate)

def Query.tokens (q : Query) := q.edges.map (·.token)

def Query.base (q : Query) :=
  (q.gates.flatMap (·.required)).eraseDups.filter fun x ↦ !q.tokens.contains x

def Query.choices (q : Query) :=
  (q.gates.flatMap (·.alternatives)).eraseDups.filter fun x ↦
    !q.tokens.contains x && !q.base.contains x

def Query.off (q : Query) := (q.gates.flatMap (·.excluded)).eraseDups

def checkTransition (e : Edge) (fromRule toRule : Option Rule) (first : Bool)
    (before after no : List Fact) (c d : Context) (observed : Option Nat) : Bool :=
  let performed := if first || fromRule.any (·.force == .effect) then Truth.yes else .unknown
  enables c d e.ground observed performed == .yes &&
    (e.guard.isNone || atGate e.guard before no .yes) &&
    step fromRule toRule e.action e.token before after no first

def queryAt (q : Query) (l : Laws) (facts negatives : List Fact) : Bool :=
  let atStep := fun i ↦ saturate l.imp (facts ++ q.tokens.take i)
  !q.edges.isEmpty && q.nodes.length == q.edges.length + 1 &&
    l.consistent (atStep 0) negatives && q.edges.zipIdx.all fun (e, i) ↦
    let after := atStep (i+1)
    l.consistent after negatives &&
      checkTransition e q.nodes[i]?.join q.nodes[i+1]?.join (i == 0 && q.performed)
        (atStep i) after negatives e.origin e.destination e.observed

def Query.valid (q : Query) (laws : Laws) (chosen : List Fact) : Bool :=
  let seed := q.base ++ chosen
  let no := q.off
  let yes := saturate laws.imp seed
  if !laws.consistent yes no then false
  else if q.edges.isEmpty then
    q.nodes.all (fun r ↦ atGate r yes no .yes) &&
      match q.cut with
      | none => true
      | some x =>
        let later := saturate laws.imp (x :: seed)
        let neg := no.erase x
        no.contains x && laws.consistent later neg &&
          atGate q.nodes[0]?.join later neg .no && atGate q.nodes[1]?.join later neg .yes
  else
    queryAt q laws seed no

def answers (q : Query) (l : Laws) : List (List Fact) :=
  (branches q.choices).filter (q.valid l)

theorem answerIff (q : Query) (l : Laws) (xs : List Fact) :
    xs ∈ answers q l ↔ xs.Sublist q.choices ∧ q.valid l xs = true := by
  simp [answers, withinBranches]

def withoutGround (q : Query) : Query :=
  { q with edges := q.edges.map fun e ↦ { e with observed := none } }

def shifted (q : Query) : Query :=
  { q with edges := q.edges.map fun e ↦
      { e with destination := { e.destination with occasion := some 1 } } }

end Scoped
