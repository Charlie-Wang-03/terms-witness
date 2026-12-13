import Lean4Terms.Domains.Finite

namespace Lean4Terms.Analysis.Finite

open Lean4Terms.Domains.Finite

-- A BFS certificate is a sequence of indices into the original edge table.
-- Each step must extend the reached set. Check closure against ALL enabled edges.
structure Graph where
  edges : List Edge
  possible : Bool := false
  controller : Option String := none

def allows (g : Graph) (e : Edge) :=
  (e.enabled == some true || (g.possible && e.enabled.isNone)) &&
    (g.controller.isNone || g.controller == some e.control)

def closed (g : Graph) (xs : List String) :=
  g.edges.all fun e => !(allows g e && xs.contains e.src) || xs.contains e.dst

def grow (g : Graph) (xs : List String) : List Nat → Option (List String)
  | [] => some xs
  | i :: is => do
    let e ← g.edges[i]?
    if allows g e && xs.contains e.src && !xs.contains e.dst then
      grow g (e.dst :: xs) is
    else none

def verify (g : Graph) (x : String) (tree : List Nat) : Option (List String) := do
  let xs ← grow g [x] tree
  if closed g xs then some xs else none

inductive Reaches (g : Graph) (x : String) : String → Prop
  | start : Reaches g x x
  | step (e : Edge) : e ∈ g.edges → allows g e = true →
      Reaches g x e.src → Reaches g x e.dst

theorem generated (g : Graph) (x : String) (xs ys : List String) (tree : List Nat)
    (init : ∀ z ∈ xs, Reaches g x z) (ok : grow g xs tree = some ys) :
    ∀ z ∈ ys, Reaches g x z := by
  induction tree generalizing xs with
  | nil =>
    simp [grow] at ok
    exact ok ▸ init
  | cons i is ih =>
    cases h : g.edges[i]? with
    | none => simp [grow, h] at ok
    | some e =>
      simp [grow, h] at ok
      obtain ⟨⟨⟨ha, hm⟩, _⟩, rest⟩ := ok
      refine ih _ ?_ rest
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact .step e (List.mem_of_getElem? h) ha (init _ hm)
      · exact init z hz

theorem preserved (g : Graph) (xs ys : List String) (tree : List Nat)
    (ok : grow g xs tree = some ys) : ∀ z ∈ xs, z ∈ ys := by
  induction tree generalizing xs with
  | nil => simp [grow] at ok; simp [ok]
  | cons i is ih =>
    cases h : g.edges[i]? with
    | none => simp [grow, h] at ok
    | some e =>
      simp [grow, h] at ok
      exact fun z hz => ih _ ok.2 z (List.mem_cons_of_mem _ hz)

-- Arbitrary length, inside this graph only. Existence does not imply a strategy.
theorem exactClosure (g : Graph) (x : String) (tree : List Nat) (ys : List String)
    (ok : verify g x tree = some ys) (y : String) :
    y ∈ ys ↔ Reaches g x y := by
  cases h : grow g [x] tree with
  | none => simp [verify, h] at ok
  | some zs =>
    simp [verify, h] at ok
    obtain ⟨hc, rfl⟩ := ok
    constructor
    · exact generated g x [x] zs tree (by simp [Reaches.start]) h y
    · intro r
      induction r with
      | start => exact preserved g [x] zs tree h x (by simp)
      | step e mem a _ ih =>
        have H := List.all_eq_true.mp hc e mem
        simpa [a, ih] using H

def opposition (a b : Position) :=
  ((a.kind == .permit || a.kind == .require) && b.kind == .forbid) ||
  (a.kind == .assure && b.kind == .deny)

def comparePositions (a b : Position) : String :=
  if a.actor != b.actor then "different_actor"
  else if a.action != b.action then "different_action"
  else if a.object != b.object then "different_object"
  else if a.window != b.window then "different_window"
  else match both a.applies b.applies with
    | some true => "overlap"
    | some false => "inactive"
    | none => "unknown"

theorem overlapIff (a b : Position) :
    comparePositions a b = "overlap" ↔
      a.actor = b.actor ∧ a.action = b.action ∧ a.object = b.object ∧
      a.window = b.window ∧ a.applies = some true ∧ b.applies = some true := by
  simp [comparePositions, both]
  grind

theorem authorityIff (d : Demand) (g : Grant) :
    (transfer d g).enabled = some true ↔
      g.scope = d.scope ∧ g.use = some true ∧ g.delegate = some true := by
  simp [transfer, both]
  grind

def plans (domain : List Nat) (ds : List Duty) :=
  domain.filter fun p => ds.all fun d => d.accepts.contains p

theorem planIff (domain : List Nat) (ds : List Duty) (p : Nat) :
    p ∈ plans domain ds ↔ p ∈ domain ∧ ∀ d ∈ ds, p ∈ d.accepts := by
  simp [plans]

abbrev Result := String × List Nat

def joint (s : Sample) : Result :=
  let active := s.duties.filter (·.applies == some true)
  let possible := s.duties.filter (·.applies != some false)
  if possible.length < 2 then ("inactive", [])
  else if active.length ≥ 2 && (plans s.domain active).isEmpty then ("infeasible", [])
  else if active.length < 2 || (plans s.domain possible).isEmpty then ("unknown", [])
  else ("feasible", plans s.domain possible)

-- Each deleted constraint must have a feasible witness for the rest of the core.
def minimal (s : Sample) (pairs : List (Nat × Nat)) : Bool :=
  let indices := pairs.map Prod.fst
  let select := fun ids => s.duties.zipIdx.filterMap fun (d, i) =>
    if List.contains ids i then some d else none
  let ds := select indices
  !ds.isEmpty && ds.length == indices.length && ds.all (·.applies == some true) &&
    (plans s.domain ds).isEmpty &&
    pairs.all fun (i, p) => (plans s.domain (select (indices.erase i))).contains p

-- One checked spanning tree per graph and evidence bound, in query order.
abbrev Trees := List (List Nat)

def classify (gs : List (Graph × String)) (x y fallback : String) (trees : Trees) :
    Option String := do
  guard (trees.length == gs.length)
  let visited ← (gs.zip trees).mapM fun ((g, label), tree) => do
    let vs ← verify g x tree
    return (vs.contains y, label)
  return ((visited.find? (·.1)).map (·.2)).getD fallback

def analyze (s : Sample) (proofs : List Trees) : Option (List Result) := do
  let start ← classify [({edges := s.introSteps}, "active"),
      ({edges := s.introSteps, possible := true}, "unknown")]
    "initial" "trigger" "unreachable" (← proofs[0]?)
  if start != "active" then
    guard (proofs.length == 1)
    return [(start, [])]
  let pairs := s.positions.zipIdx.flatMap fun (a, i) =>
    s.positions.zipIdx.filterMap fun (b, j) =>
      if opposition a b then some (comparePositions a b, [i, j]) else none
  let schedule := if s.duties.isEmpty then [] else [joint s]
  guard (proofs.length == 1 + s.goals.length + s.demands.length)
  let paths ← s.goals.zipIdx.mapM fun (r, i) => do
    let tag ← classify [({edges := s.edges, controller := some r.holder}, "unilateral"),
        ({edges := s.edges}, "cooperative"), ({edges := s.edges, possible := true}, "unknown")]
      "trigger" r.target "blocked" (← proofs[i+1]?)
    return (tag, [i])
  let rights ← s.demands.zipIdx.mapM fun (d, i) => do
    let es := s.grants.map (transfer d)
    let tag ← classify [({edges := es}, "covered"), ({edges := es, possible := true}, "unknown")]
      d.root d.target "gap" (← proofs[i+1+s.goals.length]?)
    return (tag, [i])
  return pairs ++ schedule ++ paths ++ rights

theorem witness :
    let g : Graph := {edges := [⟨"basis", "a", "b", "holder", some true⟩]}
    verify g "a" [0] = some ["b", "a"] ∧ verify g "a" [] = none ∧
    verify g "a" [0,0] = none ∧ joint
      {name := "sample", readings := [], assumptions := "", introSteps := [],
       domain := [0,1], duties := [⟨"a", true, [0]⟩, ⟨"b", true, [1]⟩]} =
       ("infeasible", []) := by decide

end Lean4Terms.Analysis.Finite
