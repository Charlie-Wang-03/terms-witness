import research.reasoning.Search

/-! Pointwise exclusivity and precedence. Contexts are local to one instrument and reading. -/
namespace Scoped
open Lean4Terms Lean4Terms.Agreements

inductive Mode where
  | shared | exclusive | unknown
  deriving BEq, Repr

inductive Layer where
  | title | license
  deriving BEq, Repr

/-- A potential collision is tested on a single right in one territory, at one instant. -/
structure Slice where
  issuer : Option Nat
  work : Option Nat
  right : Option Nat
  territory : Option Nat
  purpose : Option Nat
  active : Truth

def overlap (a b : Slice) : Truth :=
  [a.active, b.active, same a.issuer b.issuer, same a.work b.work, same a.right b.right,
    same a.territory b.territory, same a.purpose b.purpose].foldl both .yes

def during (start stop tick : Nat) : Truth :=
  if start ≤ tick ∧ tick < stop then .yes else .no

structure License where
  slice : Slice
  group : List Nat
  mode : Mode
  ownerReserved : Truth
  mayDelegate : Truth

/-- Incompatible descriptions of the *same* grant require coextensive modifiers. -/
def descriptionConflict (a b : Mode) (x y : Layer) (common : Truth) : Truth :=
  if x != y then .no else
    both common (if a == .unknown || b == .unknown then .unknown
                 else if a == b then .no else .yes)

inductive Route where
  | direct | ownerUse | sublicense
  deriving BEq, Repr

/-- A conflict with exclusivity is distinct from proving a sublicense valid.
    A downstream grant needs separate evidence that it stays within its parent's terms. -/
def excludes (g : License) (recipient : Nat) (route : Route) (withinParent : Truth) : Truth :=
  if g.group.contains recipient then .no else
  match route with
  | .direct => .yes
  | .ownerUse => invert g.ownerReserved
  | .sublicense => invert (both g.mayDelegate withinParent)

def collision (g : License) (other : Slice) (recipient : Nat) (route : Route)
    (withinParent : Truth) : Truth :=
  let restricted := match g.mode with
    | .shared => Truth.no
    | .exclusive => .yes
    | .unknown => .unknown
  both (both restricted (excludes g recipient route withinParent)) (overlap g.slice other)

theorem jointRecipients (g : License) (s : Slice) (r : Nat) (h : g.group.contains r = true)
    (route : Route) (p : Truth) : collision g s r route p = .no := by
  unfold collision
  simp only [excludes, h, ite_true]
  cases g.mode <;> rfl

theorem withinLicense (g : License) (s : Slice) (r : Nat) (h : g.mayDelegate = .yes) :
    collision g s r .sublicense .yes = .no := by
  unfold collision
  cases g.mode <;> simp [excludes, h, both, invert]

theorem separateLayers (a b : Mode) (t : Truth) :
    descriptionConflict a b .title .license t = .no := by rfl

theorem expiry (a b t : Nat) (h : b ≤ t) : during a b t = .no := by
  unfold during
  split <;> first | rfl | omega

inductive Basis where
  | named (preferred other : Nat)
  | publication | serial | equal
  deriving BEq, Repr

structure Provision where
  family : Nat
  applies : Truth
  component : Bool := false
  published : Option Nat := none
  number : Option Nat := none

/-- A basis is instantiated only from an identified priority clause.
    Its proof of applicability is specific to this disputed part, not the whole document. -/
structure Direction where
  basis : Basis
  applies : Truth

def newer (a b : Option Nat) : Truth :=
  match a, b with
  | some x, some y => if x > y then .yes else .no
  | _, _ => .unknown

def outranks (a b : Provision) (rule : Direction) : Truth :=
  let vote := match rule.basis with
    | .equal => Truth.no
    | .named win lose =>
      if a.family = win ∧ b.family = lose ∧ win ≠ lose then .yes else .no
    | .publication =>
      if a.component && b.component then newer a.published b.published else .no
    | .serial =>
      if a.component && b.component then
        both (same a.published b.published) (newer a.number b.number)
      else .no
  both rule.applies vote

def dominates (a b : Provision) (rules : List Direction) : Truth :=
  rules.foldl (fun v r ↦ either v (outranks a b r)) .no

inductive Decision where
  | coexist | left | right | unresolved | competing | unknown
  deriving BEq, Repr, DecidableEq

def settle (a b : Provision) (conflict : Truth) (rules : List Direction) : Decision :=
  match both conflict (both a.applies b.applies) with
  | .no => .coexist
  | .unknown => .unknown
  | .yes =>
    match dominates a b rules, dominates b a rules with
    | .yes, .no => .left
    | .no, .yes => .right
    | .yes, .yes => .competing
    | .no, .no => .unresolved
    | _, _ => .unknown

/-- No transitive leap. Every pair in this subproblem must concern the same disputed part.
    Return only a direct winner over *all* other active entries. A cycle has no winner. -/
def winners (items : List Provision) (rules : List Direction) : List Nat :=
  items.zipIdx.filterMap fun (a, i) ↦
    if a.applies == .yes && items.zipIdx.all (fun (b, j) ↦
        i == j || b.applies == .no || settle a b .yes rules == .left)
    then some i else none

theorem noImplicitPriority (a b : Provision) (ha : a.applies = .yes) (hb : b.applies = .yes) :
    settle a b .yes [] = .unresolved := by simp [settle, ha, hb, both, dominates]

theorem onlyWithinConflict (a b : Provision) (rules : List Direction) :
    settle a b .no rules = .coexist := by rfl

theorem tieBreakRequiresTie (a b : Provision) (h : same a.published b.published = .no) :
    outranks a b ⟨.serial, .yes⟩ = .no := by
  simp [outranks, h, both]

theorem dateWins (a b : Provision) (ha : a.component = true) (hb : b.component = true)
    (x y : Nat) (hx : a.published = some x) (hy : b.published = some y) :
    outranks a b ⟨.publication, .yes⟩ = .yes ↔ x > y := by
  simp [outranks, ha, hb, hx, hy, newer]
  split <;> simp_all [both]

/-- Only the conflicting portion is ranked. No preference follows from exclusivity alone. -/
def resolveGrant (g : License) (s : Slice) (r : Nat) (route : Route) (withinParent : Truth)
    (a b : Provision) (rules : List Direction) : Decision :=
  settle a b (collision g s r route withinParent) rules

def live : Provision := ⟨0, .yes, false, none, none⟩

theorem unresolvedGrant (g : License) (s : Slice) (r : Nat)
    (h : collision g s r .direct .unknown = .yes) :
    resolveGrant g s r .direct .unknown live live [] = .unresolved := by
  simp [resolveGrant, h, settle, live, both, dominates]

theorem absentPreference (a b : Provision) (rules : List Direction)
    (ha : a.applies = .yes) (hb : b.applies = .yes)
    (h : dominates a b rules = .no) : settle a b .yes rules ≠ .left := by
  simp [settle, ha, hb, both, h]
  cases dominates b a rules <;> decide

def primary (n : Nat) : Provision := { family := n, applies := .yes }

theorem cyclicRules :
    winners [primary 0, primary 1, primary 2]
      [⟨.named 0 1, .yes⟩, ⟨.named 1 2, .yes⟩, ⟨.named 2 0, .yes⟩] = [] := by
  decide +kernel

theorem noInferredEdge :
    settle (primary 0) (primary 2) .yes
      [⟨.named 0 1, .yes⟩, ⟨.named 1 2, .yes⟩] = .unresolved := by
  decide +kernel

end Scoped
