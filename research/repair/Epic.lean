import research.repair.Engine

/-! US adult, ordinary individual Epic Store software purchase. Compare the eligibility
    of one payment, never denial of permission to ask, or a promise of payment. -/
namespace Repair.Epic
open Lean4Terms Lean4Terms.Agreements Scoped

inductive Channel where
  | desktop | mobile
  deriving DecidableEq, Repr

structure Order where
  channel : Channel := .desktop
  ageMinutes : Nat := 60
  playedMinutes : Nat := 30
  includeBoundary : Bool := false
  epicCheckout : Truth := .yes
  marked : Truth := .yes
  eulaCoversPayment : Truth := .yes
  requiredByLaw : Truth := .no
  otherExpressException : Truth := .no
  policyCountsHerein : Truth := .no
  gift : Truth := .no
  bannedOrViolated : Truth := .no
  abuseClear : Truth := .yes
  deriving Repr

/-- E03 and the adjacent mobile paragraph. Runtime is a separate clock. -/
def deadline (c : Channel) : Nat := if c = .desktop then 14 * 24 * 60 else 120

def timely (o : Order) : Truth :=
  if o.ageMinutes < deadline o.channel ∨
      (o.includeBoundary ∧ o.ageMinutes = deadline o.channel) then .yes else .no

def runtime (o : Order) : Truth :=
  if o.channel = .mobile ∨ o.playedMinutes < 120 then .yes else .no

/-- Keep the discretionary abuse branch unknown unless independently settled. -/
def eligible (o : Order) := conjunction [o.epicCheckout, o.marked, timely o, runtime o,
  invert o.gift, invert o.bannedOrViolated, o.abuseClear]

/-- L01, with a separate reading of the word "herein". No invented priority. -/
def excluded (o : Order) := conjunction [o.eulaCoversPayment, invert o.requiredByLaw,
  invert o.otherExpressException, invert (both o.policyCountsHerein (eligible o))]

def guard (o : Order) : Field → Truth
  | .label => o.marked
  | .scope => both o.epicCheckout o.abuseClear
  | .timing => timely o
  | .limits => runtime o
  | .exceptions => both (invert o.bannedOrViolated) (invert o.gift)

def book (o : Order) : Book where
  grant := ⟨"E", "Eligibility", .eligible, eligible o⟩
  restriction := ⟨"L", "9", .ineligible, excluded o⟩
  safeguards := [
    ⟨"E", "Eligibility exclusions", .ineligible, both o.epicCheckout o.bannedOrViolated⟩]
  evidence := guard o
  priority := []

theorem binding (o : Order) : Faithful (book o) := by
  refine ⟨?_, rfl⟩
  change eligible o = .yes ↔ admitWhen (guard o) = .yes
  simp [eligible, admitWhen, fields, guard, allKnown, bothYes, and_assoc, and_comm, and_left_comm]

theorem safe (o : Order) : Safe (book o) (applyEdit (book o) (.exceptWhen fields)) :=
  exactRepair _ (binding o)

theorem noNew (o : Order) : introduced (book o) (applyEdit (book o) (.exceptWhen fields)) = [] :=
  emptyDelta _ _ (safe o)

def regular : Order := {}
def mobile : Order := { channel := .mobile, playedMinutes := 500 }
def blocked : Order := { bannedOrViolated := .yes }
def tests : List Order :=
  [regular, { regular with marked := .no }, { regular with epicCheckout := .no, eulaCoversPayment := .no },
   { regular with ageMinutes := 20161 }, { regular with playedMinutes := 120 }, blocked,
   { regular with gift := .yes }, { regular with abuseClear := .unknown }, mobile,
   { mobile with ageMinutes := 120 }, { mobile with ageMinutes := 120, includeBoundary := true },
   { regular with requiredByLaw := .yes }, { regular with policyCountsHerein := .yes },
   { regular with eulaCoversPayment := .no }]

theorem synthesized : shortlist (tests.map book) = [fields] := by decide +kernel

theorem allRepairs (fs : List Field) (h : fs ∈ branches fields) :
    (∀ o, Safe (book o) (applyEdit (book o) (.exceptWhen fs))) ↔ fs = fields :=
  uniqueGuard book tests binding synthesized fs h

theorem desktopBoundary (age played : Nat) :
    (book { regular with ageMinutes := age, playedMinutes := played }).target = true ↔
      age < 20160 ∧ played < 120 := by
  simp [book, Book.target, collides, opposite, eligible, excluded, timely, runtime, regular,
    allKnown, deadline, invert, both]

theorem mobileBoundary (age played : Nat) :
    (book { mobile with ageMinutes := age, playedMinutes := played }).target = true ↔ age < 120 := by
  simp [book, Book.target, collides, opposite, eligible, excluded, timely, runtime, mobile,
    allKnown, deadline, invert, both]

theorem concrete :
    (book regular).decision = .unresolved ∧
    (book { regular with policyCountsHerein := .unknown }).decision = .unknown ∧
    (book { regular with policyCountsHerein := .yes }).target = false ∧
    (book { regular with eulaCoversPayment := .no }).target = false ∧
    (book { regular with requiredByLaw := .yes }).target = false ∧
    (book { regular with abuseClear := .unknown }).decision = .unknown ∧
    (book { mobile with ageMinutes := 120 }).target = false ∧
    (book { mobile with ageMinutes := 120, includeBoundary := true }).target = true ∧
    (scan (applyEdit (book regular) (.exceptWhen fields)).rows).isEmpty = true := by
  decide +kernel

theorem broadResolves (o : Order) : (applyEdit (book o) .replaceWithGrant).target = false :=
  replaceResolves _ (binding o)

/-- One marked but ineligible purchase, without changing item, actor, or time. -/
theorem displaced :
    scan (book blocked).rows = [] ∧
    introduced (book blocked) (applyEdit (book blocked) .replaceWithGrant) =
      [(⟨"L", "9", .eligible, .yes⟩, ⟨"E", "Eligibility exclusions", .ineligible, .yes⟩)] ∧
    (applyEdit (book blocked) (.exceptWhen [.label])).rows ≠ (book blocked).rows ∧
    (applyEdit (book blocked) (.exceptWhen fields)).rows = (book blocked).rows := by
  decide +kernel

theorem clearScan (o : Order) :
    scan (applyEdit (book o) (.exceptWhen fields)).rows = [] := by
  apply clean _ (binding o)
  · intro a c hit
    rw [scanIff] at hit
    obtain ⟨ha,hc,h⟩ := hit
    simp only [Book.rows, book, List.mem_cons, List.not_mem_nil, or_false] at ha hc
    rcases ha with rfl|rfl|rfl <;> rcases hc with rfl|rfl|rfl <;>
      simp [collides, opposite, bothYes, eligible, allKnown, negYes, book] at h ⊢
    exact absurd h.1.2.2.2.2.2.1 (by simp [h.2.2])
  · simp [book]

end Repair.Epic
