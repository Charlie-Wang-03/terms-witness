import Lean4Terms.Foundations.Support
import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Semantics
open Agreements

abbrev Record := Fact → Support

def signed (pos neg : List Fact) : Record := fun f ↦ ⟨pos.contains f, neg.contains f⟩

def condition (g : Gate) (s : Record) : Support :=
  let a := g.required.foldl (fun v f ↦ v.meet (s f)) Support.yes
  let b := g.excluded.foldl (fun v f ↦ v.meet (s f).negate) Support.yes
  let c := if g.alternatives.isEmpty then Support.yes else
    g.alternatives.foldl (fun v f ↦ v.join (s f)) Support.no
  (a.meet b).meet c

inductive Role where
  | individual | operator | payer | admin | processor | thirdParty
  deriving DecidableEq, Repr

structure AccountKey where
  issuer : Nat
  serial : Nat
  deriving DecidableEq, Repr

structure Session where
  principal : Nat
  phone : Nat
  account : AccountKey
  roles : List Role
  credential : Support
  deriving Repr

structure Mandate where
  owner : Nat
  agent : Nat
  account : AccountKey
  action : Action
  status : Support

/-- Lack of evidence of agency does not establish lack of authority. -/
def authority (s : Session) (owner : Nat) (account : AccountKey) (a : Action)
    (grants : List Mandate) : Support :=
  if s.account != account then .no
  else if s.principal == owner then s.credential
  else s.credential.meet <| grants.foldl (fun v g ↦
    if g.agent == s.principal && g.owner == owner && g.account == account && g.action == a
    then v.collect g.status else v) Support.absent

structure Window where
  first : Nat
  last : Option Nat
  includeFirst : Bool := true
  includeLast : Bool := false
  deriving Repr

/-- None means an expressly open end. An unknown term is a missing scope premise. -/
def Window.contains (w : Window) (atTime : Nat) : Bool :=
  (w.first < atTime || (w.includeFirst && w.first == atTime)) &&
  w.last.all (fun last ↦ atTime < last || (w.includeLast && atTime == last))

structure Application where
  region : String
  version : String
  audience : Support
  incorporated : Support
  notice : Support
  assent : Support
  validity : Support
  period : Window
  retroactive : Support := .no

/-- The need for notice and assent depends on the chosen reading. -/
def applicable (doc : Agreement) (region : String) (app : Application) (event : Nat)
    (noticeRequired assentRequired : Bool) : Support :=
  let identity := Support.ofBool (app.region == region && app.version == doc.version)
  let during := if event < app.period.first then app.retroactive
                else Support.ofBool (app.period.contains event)
  ((((identity.meet during).meet app.audience).meet app.incorporated).meet app.validity).meet
    ((if noticeRequired then app.notice else Support.yes).meet
      (if assentRequired then app.assent else Support.yes))

structure Issue where
  actor : Party
  toward : Party
  act : Action
  way : Way := .direct
  reading : Reading := .common

structure Finding where
  source : Nat
  force : Force
  actor : Party
  toward : Party
  gate : Support
  domain : Support
  deriving Repr

def Finding.active (x : Finding) := x.gate.meet x.domain

/-- A claim places the corresponding performance on the other party. -/
def Finding.performance (x : Finding) : Option (Party × Party) :=
  match x.force with
  | .claim => some (x.toward, x.actor)
  | .duty => some (x.actor, x.toward)
  | _ => none

def findings (clauses : List Clause) (q : Issue) (s : Record) (domain : Support) : List Finding :=
  clauses.flatMap fun c ↦
    c.rules.filterMap fun r ↦
      if r.actor == q.actor && r.counterpart == q.toward && r.action == q.act &&
         r.way == q.way && (r.reading == .common || r.reading == q.reading) then
        some ⟨c.start, r.force, r.actor, r.counterpart, condition r.gate s, domain⟩
      else none

/-- Preserves each source separately. Opposite norms are not a factual contradiction. -/
def supportFor (rows : List Finding) (force : Force) : Support :=
  let hits := rows.filter (·.force == force)
  if hits.isEmpty then .absent else
    hits.foldl (fun v x ↦ v.join x.active) Support.no

inductive Decision where
  | outside | unresolved | disputedEvidence | conflict | permitted | prohibited | required
  deriving Repr, DecidableEq

def decision (rows : List Finding) : Decision :=
  let permit := supportFor rows .permission
  let ban := supportFor rows .ban
  let duty := supportFor rows .duty
  if rows.isEmpty then .unresolved
  else if rows.all (fun x ↦ x.active == .no) then .outside
  else if rows.any (fun x ↦ x.active == .disputed) then .disputedEvidence
  else if ban.pro && (permit.pro || duty.pro) then .conflict
  else if rows.any (fun x ↦ x.active == .absent &&
      ((ban.pro && (x.force == .permission || x.force == .duty)) ||
       ((permit.pro || duty.pro) && x.force == .ban))) then .unresolved
  else if ban.pro then .prohibited
  else if duty.pro then .required
  else if permit.pro then .permitted
  else .unresolved

structure Override where
  binding : Binding
  item : Nat
  subject : Nat
  target : Action
  covered : Support
  conflict : Support

/-- Priority is local to a competing rule, not the date of the linked document. -/
def displaces (basis : Clause) (priority : Action) (item subject : Nat) (target : Action)
    (s : Record) (other : Override) : Support :=
  let linked := basis.rules.filter fun r ↦
    r.force == .priority && r.action == priority && r.takesPriority.contains other.binding.reference
  if other.item != item || other.subject != subject || other.target != target then .no
  else if other.binding.start != basis.start || other.binding.version.isEmpty ||
      !basis.needs.contains other.binding.reference || linked.isEmpty then .absent
  else
    let gates := linked.foldl (fun v r ↦ v.join (condition r.gate s)) Support.no
    ((gates.meet other.covered).meet other.conflict).meet (.embed other.binding.verifiedScope)

end Lean4Terms.Semantics
