import Std

/-! One buyer, account, sale and performance. A unit can be a ticket or a whole order.
The clock and order checks are external. A negative answer only closes this channel. -/
namespace Ticket

structure Ledger where
  issued : Nat
  cutoff : Option Nat
  paid : List Nat
  deriving DecidableEq

def empty : Ledger := ⟨0, none, []⟩

def buy (s : Ledger) (n : Nat) : Ledger := { s with issued := s.issued + n }

def limit (s : Ledger) := s.cutoff.getD s.issued

def eligible (s : Ledger) (i : Nat) (gate : Bool) :=
  gate && decide (i < s.issued) && !(s.paid.contains i)

def once (s : Ledger) (i : Nat) (gate : Bool) :=
  eligible s i gate && s.paid.isEmpty

def cohort (s : Ledger) (i : Nat) (gate : Bool) :=
  eligible s i gate && decide (i < limit s)

def settle (s : Ledger) (i : Nat) : Ledger :=
  ⟨s.issued, some (limit s), i :: s.paid⟩

def request (s : Ledger) (i : Nat) (gate : Bool) :=
  if cohort s i gate then settle s i else s

def together := request (buy empty 2) 0 true
def later := buy (request (buy empty 1) 0 true) 1

theorem twoPaths :
    together.paid = [0] ∧ later.paid = [0] ∧
    once together 1 true = false ∧ cohort together 1 true = true ∧
    cohort later 1 true = false ∧ cohort together 0 true = false := by decide

/-- Even the complete list of paid identifiers and issue count can lose the distinction. -/
theorem missingOrder (f : Nat → List Nat → Nat → Bool) :
    ¬ (f together.issued together.paid 1 = cohort together 1 true ∧
       f later.issued later.paid 1 = cohort later 1 true) := by
  change ¬ (f 2 [0] 1 = true ∧ f 2 [0] 1 = false)
  simp

def channel (inTime wholeOnly complete : Bool) := inTime && (!wholeOnly || complete)

theorem controls :
    request (buy empty 1) 0 (channel true true false) = buy empty 1 ∧
    cohort together 1 (channel true true false) = false ∧
    cohort (buy empty 1) 0 (channel true true true) = true ∧
    cohort together 1 (channel false false true) = false ∧
    request empty 0 true = empty ∧ request (buy empty 2) 0 false = buy empty 2 := by decide

theorem denial (s : Ledger) (i : Nat) (g : Bool) (h : eligible s i g = false) :
    request s i g = s := by simp [request, cohort, h]

/-- Reachable ledgers, including failed requests and empty batches. -/
inductive Reach : Ledger → Prop where
  | start : Reach empty
  | issue {s} (h : Reach s) (n : Nat) : Reach (buy s n)
  | ask {s} (h : Reach s) (i : Nat) (g : Bool) : Reach (request s i g)

theorem witnesses : Reach together ∧ Reach later :=
  ⟨.ask (.issue .start 2) 0 true, .issue (.ask (.issue .start 1) 0 true) 1⟩

theorem sound {s : Ledger} (h : Reach s) :
    limit s ≤ s.issued ∧ s.paid.Nodup ∧ (∀ i ∈ s.paid, i < limit s) := by
  induction h with
  | start => simp [empty, limit]
  | @issue s _ n ih =>
    have inc : limit s ≤ limit (buy s n) ∧ limit (buy s n) ≤ (buy s n).issued := by
      have b := ih.1
      unfold limit at *
      cases e : s.cutoff <;> simp [buy, e] at * <;> omega
    exact ⟨inc.2, ih.2.1, fun i hi ↦ Nat.lt_of_lt_of_le (ih.2.2 i hi) inc.1⟩
  | @ask s _ i g ih =>
    unfold request
    split
    · rename_i ok
      simp [cohort, eligible] at ok
      have bound : limit (settle s i) = limit s := rfl
      rw [bound]
      exact ⟨ih.1, List.nodup_cons.mpr ⟨ok.1.2, ih.2.1⟩, by
        simpa [settle] using And.intro ok.2 ih.2.2⟩
    · exact ih

inductive Event where
  | issue (count : Nat)
  | ask (id : Nat) (gate : Bool)

def step (s : Ledger) : Event → Ledger
  | .issue n => buy s n
  | .ask i g => request s i g

/-- Any intervening purchases and decisions leave the first boundary unchanged. -/
theorem frozen (events : List Event) (s : Ledger) (k : Nat) (h : s.cutoff = some k) :
    (events.foldl step s).cutoff = some k := by
  induction events generalizing s with
  | nil => exact h
  | cons e es ih =>
    apply ih
    cases e with
    | issue => exact h
    | ask i g =>
      simp only [step, request]
      split <;> simp [settle, limit, h]

theorem boundary (s : Ledger) (i : Nat) (g : Bool) (ok : cohort s i g = true)
    (events : List Event) (j : Nat) (gate : Bool) :
    let t := events.foldl step (request s i g)
    cohort t j gate = true ↔ eligible t j gate = true ∧ j < limit s := by
  have h : (request s i g).cutoff = some (limit s) := by simp [request, ok, settle]
  simp [cohort, limit, frozen events _ _ h]

/-- A different successful refund cannot change a live unit's decision at the same gate. -/
theorem independent (s : Ledger) (i j : Nat) (g b : Bool) (ne : i ≠ j) :
    cohort (request s i g) j b = cohort s j b := by
  unfold request
  split
  · have keep : (settle s i).paid.contains j = s.paid.contains j := by
      apply Bool.eq_iff_iff.mpr
      simp [settle, Ne.symm ne]
    unfold cohort eligible
    rw [keep]
    rfl
  · rfl

theorem first (s : Ledger) (i : Nat) (g : Bool)
    (fresh : s.cutoff = none) (unpaid : s.paid = []) :
    once s i g = cohort s i g := by
  simp [once, cohort, eligible, limit, fresh, unpaid]

/-- A rolling cutoff (resetting at each successful refund) reopens a later purchase. -/
theorem rollingLeak :
    let t := buy together 1
    let u := request t 1 true
    cohort t 1 true = true ∧ cohort u 2 true = false ∧
      cohort { u with cutoff := some t.issued } 2 true = true := by decide

end Ticket
