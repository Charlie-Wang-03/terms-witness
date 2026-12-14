import Lean4Terms.Domains.Settlement
import Lean4Terms.Analysis.ByteDance.Volcengine.Inspection

namespace CutoffReceipt
open Lean4Terms.Semantics

/- One account and one postpaid item. No service use after the observation cut.
   A usage event is measured in abstract charge units in this ledger. -/
def path (n : Nat) : List Entry :=
  [.authorize, .consume 1, .post] ++
  (if n = 0 then [] else [.consume n]) ++ [.instruct, .debit, .settle]

def paid (n : Nat) : Book := { cash := 0, metered := n, paid := 1, authorized := true }

theorem reachable (n : Nat) : run postEntry {cash := 1} (path n) = some (paid n) := by
  cases n <;> simp [run, path, paid, postEntry]

def figures (b : Book) := (b.cash, b.invoiced)
def redacted (b : Book) := { b with metered := 0 }

theorem blind (n : Nat) :
    figures (paid n) = (0,0) ∧ redacted (paid n) = paid 0 ∧ (paid n).metered = n :=
  ⟨rfl, rfl, rfl⟩

theorem noDecision (f : Nat → Nat → Bool) :
    ¬ ∀ n, (run postEntry {cash := 1} (path n)).map
      (fun b ↦ f b.cash b.invoiced) = some (decide (n = 0)) := by
  intro all
  have a := all 0
  have b := all 1
  rw [reachable] at a b
  cases f 0 0 <;> simp_all [paid]

theorem mustDefer (f : Book → Option Bool)
    (correct : ∀ n answer, f (redacted (paid n)) = some answer → (answer = true ↔ n = 0)) :
    f (paid 0) = none := by
  cases h : f (paid 0) with
  | none => rfl
  | some b =>
    have yes := (correct 0 b h).mpr rfl
    have no := (correct 1 b h).mp yes
    contradiction

/-- A decision can exist on a restricted set of admissible histories exactly when
    the target is constant on equal observations. This is an existence claim. -/
theorem separates {α β : Type} (domain : α → Prop) (view : α → β) (clear : α → Prop) :
    (∃ f : β → Bool, ∀ x, domain x → (f (view x) = true ↔ clear x)) ↔
      ∀ x y, domain x → domain y → view x = view y → (clear x ↔ clear y) := by
  classical
  constructor
  · rintro ⟨f, ok⟩ x y dx dy same
    rw [← ok x dx, ← ok y dy, same]
  · intro eq
    refine ⟨fun v ↦ decide (∃ x, domain x ∧ view x = v ∧ clear x), ?_⟩
    intro x hx
    rw [decide_eq_true_eq]
    constructor
    · rintro ⟨y, hy, same, cy⟩
      exact (eq y x hy hx same).mp cy
    · exact fun cx ↦ ⟨x, hx, rfl, cx⟩

theorem extraField {α : Type} (signal : Book → α) :
    (∃ f : (Nat × Nat) × α → Bool, ∀ n : Nat,
      f (figures (paid n), signal (paid n)) = true ↔ n = 0) ↔
      ∀ n : Nat, 0 < n → signal (paid n) ≠ signal (paid 0) := by
  constructor
  · rintro ⟨f, h⟩ n pos same
    have ok := (h 0).mpr rfl
    apply Nat.ne_of_gt pos
    apply (h n).mp
    rw [same]
    exact ok
  · intro diff
    classical
    refine ⟨fun v ↦ decide (v.2 = signal (paid 0)), ?_⟩
    intro n
    simp only [decide_eq_true_eq]
    constructor
    · intro h
      by_cases z : n = 0
      · exact z
      exact (diff n (by omega) h).elim
    · rintro rfl
      rfl

theorem postedLater (n : Nat) :
    postEntry (paid n) .post = some {paid 0 with invoiced := n} ∧
    (run postEntry (paid n) [.post,.instruct,.debit]) = none := by
  cases n <;> simp [run, paid, postEntry]

/- One row per positive service unit. A fixed account, order and cut. The complete history
   includes later arrivals. The issuer observes only the prefix available at review. -/
structure UnitRecord where
  used : Nat
  measured : Nat
  posted : Nat
  causal : used ≤ measured
  order : measured ≤ posted

abbrev History := List UnitRecord

def InScope (cut : Nat) (xs : History) := ∀ e ∈ xs, e.used ≤ cut

def Collected (now : Nat) (xs : History) := ∀ e ∈ xs, e.measured ≤ now

def Done (now : Nat) (xs : History) := ∀ e ∈ xs, e.posted ≤ now

def Queued (now : Nat) (xs : History) :=
  ∃ e ∈ xs, e.measured ≤ now ∧ now < e.posted

theorem closingLaw (now : Nat) (xs : History) :
    Done now xs ↔ Collected now xs ∧ ¬ Queued now xs := by
  constructor
  · intro h
    refine ⟨fun e he ↦ Nat.le_trans e.order (h e he), ?_⟩
    rintro ⟨e, he, _, late⟩
    exact Nat.not_lt_of_ge (h e he) late
  · rintro ⟨all, absent⟩ e he
    by_cases h : e.posted ≤ now
    · exact h
    exact (absent ⟨e, he, all e he, by omega⟩).elim

/-- true on the second field is an assurance, false merely withholds it. -/
structure Evidence where
  queued : Bool
  certified : Bool
  deriving DecidableEq, Repr

def Compatible (cut now : Nat) (v : Evidence) (xs : History) :=
  InScope cut xs ∧ (v.queued = true ↔ Queued now xs) ∧
    (v.certified = true → Collected now xs)

inductive Answer where
  | complete | pending | unknown
  deriving DecidableEq, Repr

def issue (v : Evidence) : Answer :=
  if v.queued then .pending else if v.certified then .complete else .unknown

theorem truthful (cut now : Nat) (v : Evidence) (xs : History)
    (ok : Compatible cut now v xs) :
    (issue v = .complete → Done now xs) ∧ (issue v = .pending → ¬ Done now xs) := by
  rw [closingLaw]
  unfold issue
  grind [Compatible]

def lateRow (cut now : Nat) (h : cut ≤ now) : UnitRecord :=
  ⟨cut,now+1,now+2,by omega,by omega⟩

def openRow (cut now : Nat) (h : cut ≤ now) : UnitRecord :=
  ⟨cut,now,now+1,h,by omega⟩

theorem unknownPair (cut now : Nat) (h : cut ≤ now) :
    Compatible cut now ⟨false,false⟩ [] ∧ Done now [] ∧
    Compatible cut now ⟨false,false⟩ [lateRow cut now h] ∧
    ¬ Done now [lateRow cut now h] := by
  simp [Compatible, InScope, Done, Queued, lateRow]

theorem possible (cut now : Nat) (h : cut ≤ now) (v : Evidence) :
    ∃ xs, Compatible cut now v xs := by
  obtain ⟨q,c⟩ := v
  cases q with
  | false => exact ⟨[], by simp [Compatible, InScope, Collected, Queued]⟩
  | true =>
    refine ⟨[openRow cut now h], ?_⟩
    simp [Compatible, InScope, Collected, Queued, openRow]

/-- This receipt makes every conclusive statement justified by this evidence alone. -/
theorem maximal (cut now : Nat) (h : cut ≤ now) (v : Evidence) :
    (issue v = .complete ↔ ∀ xs, Compatible cut now v xs → Done now xs) ∧
    (issue v = .pending ↔ ∀ xs, Compatible cut now v xs → ¬ Done now xs) := by
  obtain ⟨xs, ok⟩ := possible cut now h v
  obtain ⟨a, b, c, d⟩ := unknownPair cut now h
  refine ⟨⟨fun eq ys ho ↦ (truthful _ _ _ _ ho).1 eq, ?_⟩,
    ⟨fun eq ys ho ↦ (truthful _ _ _ _ ho).2 eq, ?_⟩⟩
  · intro all
    have no : issue v ≠ .pending := fun eq ↦ (truthful _ _ _ _ ok).2 eq (all xs ok)
    have neq : v ≠ ⟨false,false⟩ := by
      rintro rfl
      exact d (all _ c)
    cases v with | mk q w => cases q <;> cases w <;> simp_all [issue]
  · intro all
    have no : issue v ≠ .complete := fun eq ↦ all xs ok ((truthful _ _ _ _ ok).1 eq)
    have neq : v ≠ ⟨false,false⟩ := by
      rintro rfl
      exact all _ a b
    cases v with | mk q w => cases q <;> cases w <;> simp_all [issue]

theorem stable (cut now later : Nat) (v : Evidence) (xs : History)
    (ok : Compatible cut now v xs) (yes : issue v = .complete) (h : now ≤ later) :
    Done later xs :=
  fun e he ↦ Nat.le_trans ((truthful _ _ _ _ ok).1 yes e he) h

/-- Even a continuous read of the complete measured history cannot observe a late row. -/
def prefixAt (t : Nat) (xs : History) := xs.filter fun e ↦ e.measured ≤ t

theorem hiddenExtension (cut now : Nat) (h : cut ≤ now) (xs : History)
    (old : InScope cut xs) :
    ∃ ys, InScope cut ys ∧ (∀ t, t ≤ now → prefixAt t ys = prefixAt t xs) ∧
      ¬ Collected now ys ∧ ¬ Done now ys := by
  let e := lateRow cut now h
  refine ⟨xs ++ [e], ?_, ?_, ?_, ?_⟩
  · intro r hr
    simp only [List.mem_append, List.mem_singleton] at hr
    rcases hr with p | rfl
    · exact old _ p
    · exact Nat.le_refl _
  · intro t le
    have future : ¬ e.measured ≤ t := by simp [e, lateRow]; omega
    simp [prefixAt, List.filter_append, future]
  · intro all
    have := all e (by simp)
    simp [e, lateRow] at this
    omega
  · intro all
    have := all e (by simp)
    simp [e, lateRow] at this
    omega

def Bounded (m p : Nat) (xs : History) :=
  ∀ e ∈ xs, e.measured ≤ e.used + m ∧ e.posted ≤ e.measured + p

def lastRow (cut m p : Nat) : UnitRecord :=
  ⟨cut,cut+m,cut+m+p,by omega,by omega⟩

theorem tight (cut m p : Nat) :
    InScope cut [lastRow cut m p] ∧ Bounded m p [lastRow cut m p] := by
  simp [InScope, Bounded, lastRow]

/-- Conditional bounds, never inferred from a published quiet period. -/
theorem collectionDeadline (cut now m p : Nat) :
    (∀ xs, InScope cut xs → Bounded m p xs → Collected now xs) ↔ cut+m ≤ now := by
  constructor
  · intro all
    have ok := tight cut m p
    exact all _ ok.1 ok.2 _ (by simp : lastRow cut m p ∈ [lastRow cut m p])
  · intro bound xs before delays e he
    have := before e he
    have := (delays e he).1
    omega

theorem postingDeadline (cut now m p : Nat) :
    (∀ xs, InScope cut xs → Bounded m p xs → Done now xs) ↔ cut+m+p ≤ now := by
  constructor
  · intro all
    have ok := tight cut m p
    exact all _ ok.1 ok.2 _ (by simp : lastRow cut m p ∈ [lastRow cut m p])
  · intro bound xs before delays e he
    have := before e he
    obtain ⟨_, _⟩ := delays e he
    omega

/-- Once issuance has a sound upper bound for collection, an empty queue becomes decisive. -/
theorem queueDeadline (cut now m p : Nat) :
    (∀ xs, InScope cut xs → Bounded m p xs → ¬ Queued now xs → Done now xs) ↔
      cut+m ≤ now := by
  constructor
  · intro all
    by_cases b : cut+m ≤ now
    · exact b
    let e := lastRow cut m p
    have bad : ¬ Queued now [e] := by simp [Queued, e, lastRow, b]
    have late : Done now [e] := all _ (tight cut m p).1 (tight cut m p).2 bad
    have := late e (by simp)
    simp only [e, lastRow] at this
    omega
  · intro bound xs old limits empty
    exact (closingLaw now xs).mpr
      ⟨(collectionDeadline cut now m p).mpr bound xs old limits, empty⟩

/-- A check only speaks for the covered interval. Actual usage stops at freeze. -/
def through (cut : Nat) (xs : History) := xs.filter fun e ↦ e.used ≤ cut

theorem coverage (cut freeze now : Nat) (stopped : freeze ≤ now) :
    (∀ xs, InScope freeze xs → Done now (through cut xs) → Done now xs) ↔ freeze ≤ cut := by
  constructor
  · intro all
    by_cases h : freeze ≤ cut
    · exact h
    let e : UnitRecord := ⟨freeze,freeze,now+1,by omega,by omega⟩
    have old : InScope freeze [e] := by simp [InScope, e]
    have gap : Done now (through cut [e]) := by simp [through, e, h, Done]
    have := all [e] old gap e (by simp)
    simp only [e] at this
    omega
  · intro h xs scope done e he
    exact done e (List.mem_filter.mpr ⟨he, decide_eq_true (Nat.le_trans (scope e he) h)⟩)

/-- Count positive one-unit entries in the measured queue. -/
def countOpen (now : Nat) (xs : History) : Nat :=
  (xs.filter fun e ↦ decide (e.measured ≤ now ∧ now < e.posted)).length

theorem queueCount (now : Nat) (xs : History) :
    countOpen now xs = 0 ↔ ¬ Queued now xs := by
  simp [countOpen, Queued, List.filter_eq_nil_iff]

/-- Explicit pairing with the two paid ledgers. Times index order, not calendar days. -/
def billed : UnitRecord := ⟨0,0,1,by decide,by decide⟩
def extra : UnitRecord := ⟨2,2,4,by decide,by decide⟩

theorem paired :
    Compatible 2 3 ⟨false,true⟩ [billed] ∧ Compatible 2 3 ⟨true,true⟩ [billed,extra] ∧
    countOpen 3 [billed] = (paid 0).metered ∧ countOpen 3 [billed,extra] = (paid 1).metered ∧
    Done 3 [billed] ∧ ¬ Done 3 [billed,extra] ∧ Done 4 [billed,extra] := by
  simp [Compatible, InScope, Collected, Queued, countOpen, billed, extra, paid, Done]

theorem emptyNotPaid :
    Done 4 [billed,extra] ∧
    (postEntry (paid 1) .post).map Book.invoiced = some 1 ∧
    (postEntry (paid 0) .post).map Book.invoiced = some 0 := by
  exact ⟨by simp [Done, billed, extra], rfl, rfl⟩

section Cloud
open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Inspection
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices
open Effective20261203He3912308.Billing (unposted)

/-- A bridge, only for matched old usage and an exact coverage signal. -/
def alignPending (s : Account) (now : Nat) (xs : History) :=
  unposted s = true ↔ ¬ Done now xs

theorem bridge (p : Policy) (s : Account) (cut now : Nat) (xs : History) (v : Evidence)
    (ok : Compatible cut now v xs) (matchScope : alignPending s now xs) :
    (ordinaryChecks p s = true ∧ issue v = .complete → passes (amended p) s = true) ∧
    (issue v = .pending → passes (amended p) s = false) ∧
    (v.certified = true → (passes (amended p) s = true ↔
      ordinaryChecks p s = true ∧ issue v = .complete)) := by
  have truth := truthful cut now v xs ok
  unfold alignPending at matchScope
  have rule : passes (amended p) s = (ordinaryChecks p s && !unposted s) := by rfl
  rw [rule]
  grind [issue]

theorem cloudInputs :
    alignPending (pending false) 3 [billed] ∧ alignPending (pending true) 3 [billed,extra] ∧
    passes (amended normal) (pending false) = true ∧
    passes (amended normal) (pending true) = false := by
  refine ⟨?_, ?_, by decide, by decide⟩ <;>
    simp [alignPending, pending, unposted, blocked, Done, billed, extra]

/-- Two possible continuations after the same clean review. No right to force completion. -/
theorem sameCleanStart :
    let p := {amended normal with complaint := true}
    let start := enrolled .ordinary ++ filing
    completed p start = some (.quiet,false,0,1) ∧
    completed p (start ++ [.interrupt]) = some (.active,false,0,1) ∧
    completed p (start ++ finish) = some (.closed,false,0,1) := by decide

end Cloud

/-- The critical distinction can persist even when a receipt for an earlier cut is accurate.
    At the same review time only units up to cut are certified, while use may continue. -/
theorem stale (cut freeze now : Nat) (gap : cut < freeze) (stop : freeze ≤ now) :
    ∃ xs, InScope freeze xs ∧
      Compatible cut now ⟨false,true⟩ (through cut xs) ∧
      Compatible freeze now ⟨true,true⟩ xs := by
  let e : UnitRecord := ⟨freeze,freeze,now+1,Nat.le_refl _,by omega⟩
  refine ⟨[e], ?_⟩
  have neq : ¬ freeze ≤ cut := by omega
  simp [InScope, Compatible, through, Queued, Collected, e, neq, stop]

/-- With individually true assurances, extending the receipt to actual shutdown
    certifies every old item. It still says nothing about payment. -/
theorem scopedSound (cut freeze now : Nat) (xs : History) (v : Evidence)
    (halt : InScope freeze xs) (stop : freeze ≤ now) (covers : freeze ≤ cut)
    (ok : Compatible cut now v (through cut xs)) (yes : issue v = .complete) :
    Done now xs :=
  (coverage cut freeze now stop).mpr covers xs halt ((truthful _ _ _ _ ok).1 yes)

/-- At a fixed time with no announced lag bound, two identical measured prefixes
    need not support the same completion claim. -/
theorem noPrefixDecision (cut now : Nat) (h : cut ≤ now)
    (f : (Nat → History) → Bool) :
    ¬ ∀ xs, InScope cut xs →
      (f (fun t ↦ prefixAt (min t now) xs) = true ↔ Done now xs) := by
  intro ok
  have old : InScope cut [] := by simp [InScope]
  obtain ⟨ys, before, eq, _, late⟩ := hiddenExtension cut now h [] old
  have same : (fun t ↦ prefixAt (min t now) ys) = fun t ↦ prefixAt (min t now) [] :=
    funext fun t ↦ eq _ (Nat.min_le_right _ _)
  apply late
  apply (ok ys before).mp
  rw [same]
  exact (ok [] old).mpr (by simp [Done])

theorem stages :
    let xs := [billed,lateRow 2 3 (by decide)]
    Compatible 2 3 ⟨false,false⟩ xs ∧
    Compatible 2 4 ⟨true,true⟩ xs ∧ Compatible 2 5 ⟨false,true⟩ xs ∧
    issue ⟨false,false⟩ = .unknown ∧ issue ⟨true,true⟩ = .pending ∧
    issue ⟨false,true⟩ = .complete := by
  simp [Compatible, InScope, Collected, Queued, lateRow, billed, issue]

end CutoffReceipt
