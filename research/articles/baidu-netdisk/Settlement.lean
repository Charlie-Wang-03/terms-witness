import Lean4Terms.Analysis.Baidu.Priority
import Lean4Terms.Analysis.Baidu.Renewal

namespace BaiduSettlement

-- Elapsed hours on one time line, with no change of civil offset. A confirmed
-- choice is effective in these examples. A display refresh is a distinct event.
structure Cycle where
  due : Nat
  instructed : Nat
  cancel : Nat
  displayed : Nat
  debit : Nat
  order : instructed ≤ debit
  refresh : cancel ≤ displayed
  lead : debit + 24 = due

def timely (c : Cycle) := c.cancel + 24 ≤ c.due
def entrusted (c : Cycle) := c.instructed < c.cancel
def executed (c : Cycle) := c.debit < c.cancel
def overlap (c : Cycle) := timely c ∧ entrusted c

theorem boundary (c : Cycle) : overlap c ↔
    c.instructed < c.cancel ∧ c.cancel ≤ c.debit := by
  have := c.lead
  unfold overlap timely entrusted
  omega

def early (n : Nat) : Cycle :=
  ⟨n+26, n, n+1, n+3, n+2, by omega, by omega, rfl⟩

def lateOrder (n : Nat) : Cycle :=
  ⟨n+26, n+2, n+1, n+3, n+2, by omega, by omega, rfl⟩

theorem family (n : Nat) :
    overlap (early n) ∧ ¬ overlap (lateOrder n) ∧
    (early n).cancel < (early n).debit ∧ (early n).displayed > (early n).debit := by
  simp only [overlap, timely, entrusted, early, lateOrder]
  omega

/-- Even knowing the actual cancellation time in addition to its display does
    not identify a previously issued per-cycle instruction. -/
def receipt (c : Cycle) := (c.due, c.cancel, c.displayed, c.debit)

theorem receiptInsufficient :
    ¬ ∃ f : (Nat × Nat × Nat × Nat) → Prop, ∀ c : Cycle, f (receipt c) ↔ overlap c := by
  rintro ⟨f,h⟩
  have ha := (h (early 0)).mpr (family 0).1
  exact (family 0).2.1 ((h (lateOrder 0)).mp ha)

theorem sufficientBit :
    ∀ c : Cycle, overlap c ↔ timely c ∧ decide (c.instructed < c.cancel) = true := by
  intro c
  simp [overlap, entrusted]

-- A separate countermodel for the narrower reading: instruction issued
-- atomically with debit, including the equality boundary.
theorem atomicRemovesOverlap (c : Cycle) (h : c.instructed = c.debit) :
    ¬ overlap c := by
  rw [boundary]
  omega

theorem completedOnly (c : Cycle) :
    (timely c → ¬ executed c) ∧
    (¬ timely c → (executed c ∧ entrusted c)) := by
  have := c.lead
  have := c.order
  unfold timely executed entrusted
  omega

theorem cutoffTie :
    let c : Cycle := ⟨48, 23, 24, 24, 24, by decide, by decide, rfl⟩
    timely c ∧ entrusted c ∧ ¬ executed c := by
  simp [timely, entrusted, executed]

-- Paid extension is a counterfactual settlement decision, not a prediction.
-- 'paid' means the attempt succeeds, and 'next' means the unit is attributed
-- to the next (rather than an already current) period.
def disagree (preserve : Cycle → Prop) (c : Cycle) (paid next : Prop) :=
  timely c ∧ preserve c ∧ paid ∧ next

theorem repairScope (c : Cycle) (paid next : Prop) :
    ¬ disagree executed c paid next ∧
    (disagree entrusted c paid next ↔
      c.instructed < c.cancel ∧ c.cancel ≤ c.debit ∧ paid ∧ next) := by
  refine ⟨fun ⟨ht, he, _⟩ => (completedOnly c).1 ht he, ?_⟩
  have := c.lead
  unfold disagree timely entrusted
  grind

theorem oneFactControls (n : Nat) :
    disagree entrusted (early n) True True ∧
    ¬ disagree entrusted (early n) False True ∧
    ¬ disagree entrusted (early n) True False := by
  exact ⟨⟨(family n).1.1,(family n).1.2,trivial,trivial⟩,
    fun h => h.2.2.1, fun h => h.2.2.2⟩

/-- D = expiry instant. Being on that civil day is not sufficient for
    scheduling precisely D-24. Both rules still have a common implementation. -/
def authorizedDay (due debit : Nat) :=
  debit / 24 = due / 24 ∨ debit / 24 + 1 = due / 24

theorem scheduleImpliesDay (due debit : Nat) (h : debit + 24 = due) :
    authorizedDay due debit := by
  unfold authorizedDay
  omega

theorem reverseFails (n : Nat) :
    authorizedDay (24*n+36) (24*n+30) ∧ (24*n+30)+24 ≠ 24*n+36 := by
  unfold authorizedDay
  omega

-- Five days is parametrized as 120 hours for this comparison only.
theorem noticeBudget (notice debit due : Nat) (h : debit + 24 = due) :
    (notice + 120 = due → notice + 96 = debit) ∧
    (notice + 120 = debit → notice + 144 = due) := by omega

/-- Other routes remain unknown in the source. A proposed fallback accepts an
    authenticated mandate identifier even if the product login has disappeared. -/
def route (login other : Bool) := login || other
def amendedRoute (login other verified : Bool) := route login other || verified

theorem accountOnlyFails :
    ¬ ∃ f : Bool → Bool, ∀ login other : Bool, f login = route login other := by
  rintro ⟨f,h⟩
  have a : f false = true := h false true
  have b : f false = false := h false false
  simp [a] at b

theorem safeFallback (login other verified : Bool) :
    (amendedRoute login other verified = true ∧ route login other = false ↔
      login = false ∧ other = false ∧ verified = true) ∧
    (route login other = true → amendedRoute login other verified = true) := by
  cases login <;> cases other <;> cases verified <;> decide

-- Two survival clauses can be read cumulatively. Restricting just one
-- leaves the earlier broad ground. Neither reading predicts execution.
def cumulative (c : Cycle) := entrusted c ∨ executed c

theorem oneEditInsufficient (c : Cycle) : cumulative c ↔ entrusted c := by
  have h := c.order
  unfold cumulative entrusted executed
  omega

theorem twoEditsWork (c : Cycle) :
    (timely c → ¬ (executed c ∨ executed c)) ∧
    (executed c → cumulative c ∧ executed c) := by
  have h := (completedOnly c).1
  unfold cumulative
  grind

/-- If a generic reference in the membership agreement binds the renewal
    terms, the second edge is available. A missing edge is not a reverse one. -/
def yiyanCycle (conflict genericBinding : Lean4Terms.Truth) :=
  Lean4Terms.Agreements.both conflict genericBinding

theorem bindingMatters :
    yiyanCycle .yes .unknown = .unknown ∧ yiyanCycle .yes .yes = .yes ∧
    yiyanCycle .no .unknown = .no := by decide

-- The same record can arise with no per-cycle order at all. This
-- counterexample does not need an instruction issued after cancellation.
def older : Option Nat → Nat → Prop
  | none, _ => False
  | some issued, cancel => issued < cancel

theorem noFutureOrderNeeded (n : Nat) :
    let c := early n
    older (some n) c.cancel ∧ ¬ older none c.cancel ∧
    ∀ i : Option Nat, (∀ t, i = some t → t ≤ n) →
      (older i c.cancel ↔ i ≠ none) := by
  simp only [early, older]
  refine ⟨by omega, by simp, ?_⟩
  rintro (_|t) h
  · simp
  · have ht := h t rfl
    simp
    omega

-- The difference in modality is conditional on each agreement's applicability.
def onNotice (required sent : Bool) := !required || sent

theorem noticeComparison :
    onNotice true false = false ∧ onNotice false false = true ∧
    onNotice true true = onNotice false true := by decide

end BaiduSettlement
