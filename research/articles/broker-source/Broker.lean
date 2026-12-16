import Std

namespace Broker

/-- One effective confirmation and one identified property. A reviewer verifies
the six-calendar-month condition, without approximating it by a day count. -/
structure Record where
  inWindow : Bool
  coveredBuyer : Bool
  closedElsewhere : Bool
  multipleListings : Bool
  earlierOtherVisit : Bool
  price : Nat

def scope (r : Record) : Bool :=
  r.inWindow && r.coveredBuyer && r.closedElsewhere

/-- Actual contribution to the deal, independent of the visit record. -/
structure Use where
  information : Bool
  opportunity : Bool

inductive Reading where
  | informationOnly
  | inclusive

def trigger (r : Record) (k : Reading) (u : Use) : Bool :=
  scope r && (u.information || (match k with
    | .informationOnly => false
    | .inclusive => u.opportunity))

def shanghai : Record := ⟨true, true, true, true, true, 1380000⟩
def independent : Use := ⟨false, false⟩
def relied : Use := ⟨true, false⟩
def mixed : Use := ⟨false, true⟩

theorem historicalControl :
    scope shanghai = true ∧ trigger shanghai .inclusive independent = false ∧
    trigger shanghai .inclusive relied = true ∧
    shanghai.price * 1 = 13800 * 100 ∧ shanghai.price * 1 ≠ 16500 * 100 := by
  decide

theorem observationLimit (r : Record) (hs : scope r = true)
    (k : Reading) (classify : Record → Bool) :
    ∃ u : Use, classify r ≠ trigger r k u := by
  cases h : classify r
  · exact ⟨relied, by simp [trigger, hs, relied]⟩
  · exact ⟨independent, by cases k <;> simp [trigger, hs, independent]⟩

theorem readingBoundary (r : Record) (u : Use) :
    trigger r .informationOnly u ≠ trigger r .inclusive u ↔
      scope r = true ∧ u.information = false ∧ u.opportunity = true := by
  unfold trigger
  cases scope r <;> cases u <;> decide +revert

/-- Lack of reliable evidence (including an unresolved conflict) is none. -/
structure Evidence where
  information : Option Bool
  opportunity : Option Bool

def fits (observation : Option Bool) (fact : Bool) : Prop :=
  observation = none ∨ observation = some fact

def compatible (e : Evidence) (u : Use) : Prop :=
  fits e.information u.information ∧ fits e.opportunity u.opportunity

def review (r : Record) (k : Reading) (e : Evidence) : Option Bool :=
  let other := match k with
    | .informationOnly => some false
    | .inclusive => e.opportunity
  if !scope r then some false
  else if e.information = some true ∨ other = some true then some true
  else if e.information = some false ∧ other = some false then some false
  else none

theorem evidenceWitness (e : Evidence) : ∃ u, compatible e u := by
  refine ⟨⟨e.information.getD false, e.opportunity.getD false⟩, ?_⟩
  simp only [compatible, fits]
  cases e.information <;> cases e.opportunity <;> simp

theorem soundReview (r : Record) (k : Reading) (e : Evidence) (u : Use)
    (h : compatible e u) (b : Bool) (hb : review r k e = some b) :
    trigger r k u = b := by
  simp only [compatible, fits] at h
  unfold review at hb
  unfold trigger
  cases k <;> grind

/-- When the result is open we can realize both answers with the same evidence. -/
theorem necessaryDeferral (r : Record) (k : Reading) (e : Evidence)
    (h : review r k e = none) (b : Bool) :
    ∃ u, compatible e u ∧ trigger r k u = b := by
  refine ⟨⟨e.information.getD b, e.opportunity.getD b⟩, ?_⟩
  simp only [compatible, fits, trigger]
  unfold review at h
  cases k <;> cases hs : scope r <;> cases hi : e.information <;>
    cases ho : e.opportunity <;> simp [hs, hi, ho] at h ⊢ <;> grind

theorem completedReview (r : Record) (k : Reading) (u : Use) :
    review r k ⟨some u.information, some u.opportunity⟩ = some (trigger r k u) := by
  cases k <;> unfold review trigger <;> cases scope r <;> cases u <;> decide +revert

theorem reviewControls :
    review shanghai .inclusive ⟨none, none⟩ = none ∧
    review shanghai .inclusive ⟨some false, some false⟩ = some false ∧
    review shanghai .inclusive ⟨none, some true⟩ = some true ∧
    review shanghai .inclusive ⟨some false, none⟩ = none ∧
    review shanghai .informationOnly ⟨some false, none⟩ = some false ∧
    trigger shanghai .informationOnly mixed ≠ trigger shanghai .inclusive mixed := by
  decide

end Broker
