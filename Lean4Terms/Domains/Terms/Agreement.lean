import Lean4Terms.Domains.Terms.Vocabulary

namespace Lean4Terms.Agreements

inductive Party where
  | user | provider | organization | external | minor | guardian | otherUser
  | group | authority | userOrThird | anyone | parties
  deriving BEq, Repr

inductive Force where
  | permission | duty | ban | power | advice | effect | priority | disclaimer
  | possibility | liability | effort | noDuty | claim
  deriving BEq, Repr

inductive Way where
  | direct | allow | authorize | assist | make | copy | publish | distribute | resistSpread | erase
  deriving BEq, Repr

inductive Reading where
  | common | separateIdle | jointIdle | posted | uploaded | independentBans | purposeLimited
  | eitherLicense
  | reviewFirstOnly | reviewAppliesToBoth
  deriving BEq, Repr

/-- A valuation describes one transaction and object, not all users or all works. -/
abbrev Evidence := Fact → Truth

def both : Truth → Truth → Truth
  | .no, _ | _, .no => .no
  | .yes, .yes => .yes
  | _, _ => .unknown

def either : Truth → Truth → Truth
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

def invert : Truth → Truth
  | .yes => .no
  | .no => .yes
  | .unknown => .unknown

structure Gate where
  required : List Fact := []
  excluded : List Fact := []
  alternatives : List Fact := []

def Gate.eval (g : Gate) (s : Evidence) : Truth :=
  let a := g.required.foldl (fun v f ↦ both v (s f)) .yes
  let b := g.excluded.foldl (fun v f ↦ both v (invert (s f))) .yes
  let c := if g.alternatives.isEmpty then .yes else
    g.alternatives.foldl (fun v f ↦ either v (s f)) .no
  both (both a b) c

def observe (positive negative : List Fact) : Evidence := fun f ↦
  match positive.contains f, negative.contains f with
  | true, false => .yes
  | false, true => .no
  | _, _ => .unknown

/-- Try one admissible disjunct. Re-evaluation detects incompatible assumptions. -/
def Gate.exampleState (g : Gate) : Evidence :=
  let choice := (g.alternatives.filter fun f ↦ !g.excluded.contains f).take 1
  observe (g.required ++ choice) g.excluded

/-- Each occurrence carries its polarity. An exception blocks applicability. -/
def Gate.inputs (g : Gate) : List (Fact × Bool) :=
  (g.required ++ g.alternatives).map (·, true) ++ g.excluded.map (·, false)

/-- Hold all other observations fixed. When testing one disjunct, explicitly
    rule out the others. This is a local sensitivity test, not a claim that
    every valuation can arise in a particular product or under applicable law. -/
def Gate.isolate (g : Gate) (key : Fact) (value : Truth) : Evidence := fun f ↦
  if f == key then value
  else if g.alternatives.contains key && g.alternatives.contains f then .no
  else g.exampleState f

def Gate.response (g : Gate) (input : Fact × Bool) (value : Truth) : Prop :=
  g.eval (g.isolate input.1 value) = if input.2 then value else invert value

instance (g : Gate) (input : Fact × Bool) (value : Truth) :
    Decidable (g.response input value) := by unfold Gate.response; infer_instance

def Gate.sensitive (g : Gate) : Bool :=
  g.inputs.all fun i ↦ [Truth.yes, .no, .unknown].all fun v ↦ decide (g.response i v)

structure Rule where
  actor : Party
  force : Force
  counterpart : Party
  action : Action
  gate : Gate
  way : Way
  reading : Reading
  takesPriority : List String

inductive Result where
  | unknown | outside | fulfilled | breached | applicable
  deriving BEq, Repr

/-- The event is the actor's performance, or the debtor's performance for a claim.
    An applicable power or disclaimer never asserts an event or excuses a separate duty. -/
def Rule.assess (r : Rule) (s : Evidence) (event : Truth) : Result :=
  match r.gate.eval s with
  | .unknown => .unknown
  | .no => .outside
  | .yes =>
    match r.force with
    | .duty | .claim | .ban =>
      match (if r.force == .ban then invert event else event) with
      | .yes => .fulfilled
      | .no => .breached
      | .unknown => .unknown
    | _ => .applicable

def Rule.checked (r : Rule) : Bool :=
  let s := r.gate.exampleState
  let pair := (r.assess s .yes, r.assess s .no)
  match r.force with
  | .duty | .claim => pair == (.fulfilled, .breached)
  | .ban => pair == (.breached, .fulfilled)
  | _ => pair == (.applicable, .applicable)

def express (actor : Party) (force : Force) (toward : Party) (actions : List Action)
    (gate : Gate := {}) (ways : List Way := [.direct]) (reading : Reading := .common)
    (takesPriority : List String := []) :
    List Rule :=
  actions.flatMap fun action ↦
    ways.map fun way ↦ ⟨actor, force, toward, action, gate, way, reading, takesPriority⟩

structure Clause where
  start : Nat
  locator : String
  fingerprint : String
  sources : List Nat
  needs : List String
  rules : List Rule
  reason : String

def clause (start : Nat) (locator fingerprint : String) (groups : List (List Rule))
    (sources : List Nat := []) (needs : List String := []) (reason : String := "") : Clause :=
  ⟨start, locator, fingerprint, sources, needs, groups.flatten, reason⟩

structure Agreement where
  version : String
  operator : String
  clauses : List Clause

def Agreement.rules (a : Agreement) : List Rule := a.clauses.flatMap (·.rules)

def Agreement.matches (a : Agreement) (act : Action) (view : Reading) : List (Nat × Rule) :=
  a.clauses.flatMap fun c ↦
    (c.rules.filter fun r ↦ r.action == act && (r.reading == .common || r.reading == view)).map
      fun r ↦ (c.start, r)

def Agreement.parties (a : Agreement) : List Party :=
  (a.rules.flatMap fun r ↦ [r.actor, r.counterpart]).eraseDups

def Agreement.openTerms (a : Agreement) : List (Nat × String) :=
  a.clauses.flatMap fun c ↦ c.needs.map fun n ↦ (c.start, n)

def Agreement.priorities (a : Agreement) : List (Nat × Rule) :=
  a.clauses.flatMap fun c ↦
    (c.rules.filter fun r ↦ r.force == .priority).map fun r ↦ (c.start, r)

def Agreement.checked (a : Agreement) : Bool :=
  !a.clauses.isEmpty && a.clauses.all fun c ↦
    if c.rules.isEmpty then !c.reason.isEmpty else c.reason.isEmpty && c.rules.all Rule.checked

/-- Multiple independent grounds for the same directed action form a disjunction.
    A missing rule gives no answer, even when every other rule was inspected. -/
def Clause.scope (c : Clause) (actor : Party) (force : Force) (act : Action)
    (s : Evidence) (view : Reading := .common) (way : Way := .direct) : Truth :=
  let rs := c.rules.filter fun r ↦
    r.actor == actor && r.force == force && r.action == act && r.way == way &&
      (r.reading == .common || r.reading == view)
  if rs.isEmpty then .unknown else
    rs.foldl (fun v r ↦ either v (r.gate.eval s)) .no

/-- A fee cap is a bound, not a promise to pay the cap. No sum is inferred from silence. -/
def withinCap (scope : Truth) (paid award : Option Nat) : Truth :=
  match scope, paid, award with
  | .yes, some p, some a => if a ≤ p then .yes else .no
  | _, _, _ => .unknown

/-- An override requires evidence of scope AND a supplied, identified competing rule.
    The caller supplies the specific conflict, never just a newer publication date. -/
structure Binding where
  start : Nat
  reference : String
  version : String
  verifiedScope : Truth

def Agreement.unresolved (a : Agreement) (bindings : List Binding) : List (Nat × String) :=
  a.openTerms.filter fun (start, key) ↦
    !bindings.any fun b ↦
      b.start == start && b.reference == key && !b.version.isEmpty && b.verifiedScope == .yes

def Clause.preference (c : Clause) (act : Action) (s : Evidence) (binding : Binding) : Truth :=
  let localScope := c.scope .provider .priority act s
  let linked := c.rules.any fun r ↦
    r.force == .priority && r.action == act && r.takesPriority.contains binding.reference
  if localScope == .no then .no
  else if !linked || binding.start != c.start || !c.needs.contains binding.reference ||
      binding.version.isEmpty || binding.verifiedScope != .yes then .unknown
  else localScope

end Lean4Terms.Agreements
