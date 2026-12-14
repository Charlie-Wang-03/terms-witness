import Lean4Terms.Analysis.Microsoft.Quota
import Lean4Terms.Analysis.ByteDance.Reminder
import Lean4Terms.Analysis.Alibaba.Inbox

namespace NoticeOpportunity

/- A slot starts at t and ends at t+1. Decision follows completion at the same boundary.
   One specified non-resumable action, all its prerequisites included. -/
def Room (first stop d : Nat) (lost : List Nat) : Prop :=
  ∃ s, first ≤ s ∧ s + d ≤ stop ∧ ∀ t ∈ lost, t < s ∨ s + d ≤ t

theorem enough (first stop d k : Nat) (lost : List Nat) (budget : lost.length ≤ k)
    (span : first + (k + 1) * d ≤ stop) : Room first stop d lost := by
  induction k generalizing first lost with
  | zero =>
    have e : lost = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp only [Nat.zero_add, Nat.one_mul] at span
    exact ⟨first, Nat.le_refl _, span, by simp [e]⟩
  | succ k ih =>
    rw [Nat.succ_mul] at span
    by_cases h : ∃ t ∈ lost, first ≤ t ∧ t < first + d
    · obtain ⟨t, ht, _, high⟩ := h
      have size := List.length_erase_of_mem ht
      obtain ⟨s, hs, endAt, openSlot⟩ :=
        ih (first + d) (lost.erase t) (by omega) (by omega)
      refine ⟨s, by omega, endAt, ?_⟩
      intro x hx
      by_cases eq : x = t
      · left; omega
      exact openSlot x ((List.mem_erase_of_ne eq).mpr hx)
    · refine ⟨first, Nat.le_refl _, by omega, ?_⟩
      intro x hx
      by_cases small : x < first
      · exact Or.inl small
      apply Or.inr
      apply Classical.byContradiction
      intro b
      exact h ⟨x, hx, by omega, by omega⟩

/-- Put a lost slot at each block end. Trim to the actual decision time below. -/
def breaks (first d : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => (first + d - 1) :: breaks (first + d) d k

theorem breakCount (first d k : Nat) : (breaks first d k).length = k := by
  induction k generalizing first with
  | zero => rfl
  | succ k ih => simp [breaks, ih]

theorem tooShort (first stop d k : Nat) (pos : 0 < d)
    (short : stop < first + (k + 1) * d) : ¬ Room first stop d (breaks first d k) := by
  induction k generalizing first with
  | zero =>
    simp only [Nat.zero_add, Nat.one_mul] at short
    rintro ⟨s, _, _, _⟩
    omega
  | succ k ih =>
    rw [Nat.succ_mul] at short
    rintro ⟨s, hs, endAt, ok⟩
    have boundary := ok (first + d - 1) (by simp [breaks])
    apply ih (first + d) (by omega)
    exact ⟨s, by omega, endAt, fun t ht ↦ ok t (by simp [breaks, ht])⟩

def Robust (first stop d k : Nat) : Prop :=
  ∀ lost : List Nat, lost.length ≤ k → (∀ t ∈ lost, first ≤ t ∧ t < stop) →
    Room first stop d lost

theorem threshold (first stop d k : Nat) (pos : 0 < d) :
    Robust first stop d k ↔ first + (k + 1) * d ≤ stop := by
  constructor
  · intro guarantee
    apply Classical.byContradiction
    intro short
    let keep := fun t : Nat ↦ decide (first ≤ t ∧ t < stop)
    have size := List.length_filter_le keep (breaks first d k)
    rw [breakCount] at size
    obtain ⟨s, low, high, free⟩ := guarantee _ size (by
      intro t ht
      exact of_decide_eq_true (List.mem_filter.mp ht).2)
    apply tooShort first stop d k pos (by omega)
    refine ⟨s, low, high, ?_⟩
    intro t ht
    by_cases inside : first ≤ t ∧ t < stop
    · exact free t (List.mem_filter.mpr ⟨ht, decide_eq_true inside⟩)
    omega
  · exact fun h lost size _ ↦ enough first stop d k lost size h

theorem sameTotals :
    Room 0 3 2 [0] ∧ ¬ Room 0 3 2 [1] ∧ Room 0 3 2 [2] ∧ Robust 0 4 2 1 := by
  refine ⟨⟨1, by decide, by decide, by simp⟩, ?_, ⟨0, Nat.le_refl _, by decide, by simp⟩,
    (threshold 0 4 2 1 (by decide)).mpr (by decide)⟩
  rintro ⟨s, _, _, free⟩
  have := free 1 (by simp)
  omega

/-- What if the company starts the clock on dispatch? The latest receipt is possible. -/
theorem fromDispatch (sent stop delay d k : Nat) (pos : 0 < d) :
    (∀ r, sent ≤ r → r ≤ sent + delay → Robust r stop d k) ↔
      sent + delay + (k + 1) * d ≤ stop := by
  constructor
  · intro h
    exact (threshold _ _ _ _ pos).mp (h (sent + delay) (by omega) (by omega))
  · intro h r _ hr
    exact (threshold _ _ _ _ pos).mpr (by omega)

theorem unboundedDelay (sent stop d : Nat) (pos : 0 < d) (later : sent < stop) :
    ∃ r, sent ≤ r ∧ r ≤ stop ∧ ¬ Room r stop d [] := by
  refine ⟨stop, by omega, Nat.le_refl _, ?_⟩
  rintro ⟨s, _, _, _⟩
  omega

/-- Only non-response branches. The enterprise-specific receipt test may be a proxy. -/
structure Record where
  basis : Prop
  issued : Prop
  receipt : Prop
  silent : Prop

def Sent (x : Record) := x.basis ∧ x.issued ∧ x.silent
def Received (x : Record) := Sent x ∧ x.receipt

/-- Additional audit evidence. Absent operational information is not a closed channel. -/
structure Clock where
  dispatch : Nat
  readable : Nat
  seen : Nat
  stop : Nat
  need : Nat
  positive : 0 < need
  confirmed : Bool

def Ordered (c : Clock) :=
  c.dispatch ≤ c.readable ∧ c.readable ≤ c.seen ∧ c.seen ≤ c.stop

def Opportunity (c : Clock) (lost : List Nat) :=
  c.confirmed = true ∧ Ordered c ∧ Room c.seen c.stop c.need lost

/-- Proposed extra restriction retains the original ground including non-response. -/
def Hold (x : Record) (c : Clock) (k : Nat) :=
  Received x ∧ c.confirmed = true ∧ Ordered c ∧ c.seen + (k + 1) * c.need ≤ c.stop

theorem policyIff (x : Record) (c : Clock) (k : Nat) :
    Hold x c k ↔ Received x ∧ (∀ lost : List Nat, lost.length ≤ k →
      (∀ t ∈ lost, c.seen ≤ t ∧ t < c.stop) → Opportunity c lost) := by
  constructor
  · rintro ⟨ground, seen, order, time⟩
    exact ⟨ground, fun lost budget _ ↦ ⟨seen, order, enough _ _ _ _ _ budget time⟩⟩
  · rintro ⟨ground, all⟩
    obtain ⟨seen, order, _⟩ := all [] (by simp) (by simp)
    exact ⟨ground, seen, order, (threshold _ _ _ _ c.positive).mp
      (fun lost budget inside ↦ (all lost budget inside).2.2)⟩

theorem protects (x : Record) (c : Clock) (k : Nat) (h : Hold x c k) :
    x.basis ∧ x.issued ∧ x.silent ∧ x.receipt ∧ c.seen < c.stop := by
  obtain ⟨⟨⟨base, issued, silent⟩, receipt⟩, _, _, span⟩ := h
  rw [Nat.succ_mul] at span
  have := c.positive
  exact ⟨base, issued, silent, receipt, by omega⟩

def clock : Clock := ⟨7, 7, 8, 11, 2, by decide, true⟩

theorem alignedPair : Opportunity clock [8] ∧ ¬ Opportunity clock [9] ∧
    ¬ Opportunity {clock with confirmed := false} [8] := by
  refine ⟨⟨rfl, ?_, ⟨9, by decide, by decide, by simp [clock]⟩⟩, ?_, ?_⟩
  · simp [Ordered, clock]
  · rintro ⟨_, _, s, hs, endAt, h⟩
    have ht := h 9 (by simp)
    simp only [clock] at hs endAt ht
    omega
  · rintro ⟨h, _⟩
    contradiction

/-- No binary rule seeing only the unchanged record, clock and downtime total is exact. -/
theorem indistinguishable (x : Record) :
    ¬ ∃ judge : Record → Clock → Nat → Bool, ∀ lost : List Nat,
      judge x clock lost.length = true ↔ Opportunity clock lost := by
  rintro ⟨judge, accurate⟩
  exact alignedPair.2.1 ((accurate [9]).mp ((accurate [8]).mpr alignedPair.1))

theorem conservative (x : Record) : ¬ Hold x clock 1 ∧
    (Received x → Hold x { clock with stop := 12 } 1) := by
  constructor
  · intro h
    have ht := h.2.2.2
    simp [clock] at ht
  · intro h
    exact ⟨h, rfl, by simp [Ordered, clock], by decide⟩

/-- If exact outages are recorded, grant credit for every uninterrupted opportunity.
    If several valid routes exist, do not force the user onto one specific route. -/
def Exact (x : Record) (c : Clock) (lost : List Nat) := Received x ∧ Opportunity c lost

def Routes (x : Record) (paths : List (Clock × List Nat)) :=
  ∃ p ∈ paths, Exact x p.1 p.2

theorem boundImpliesExact (x : Record) (c : Clock) (k : Nat)
    (h : Hold x c k) (lost : List Nat) (budget : lost.length ≤ k) : Exact x c lost := by
  obtain ⟨ground, seen, order, span⟩ := h
  exact ⟨ground, seen, order, enough _ _ _ _ _ budget span⟩

theorem pathChoice (x : Record) (h : Received x) :
    ¬ Hold x clock 1 ∧ ¬ Routes x [(clock, [9])] ∧
      Routes x [(clock, [9]), (clock, [8])] := by
  refine ⟨(conservative x).1, ?_, ⟨(clock, [8]), by simp, h, alignedPair.1⟩⟩
  rintro ⟨p, hp, good⟩
  obtain rfl := List.mem_singleton.mp hp
  exact alignedPair.2.1 good.2

theorem lateReceipt (sent stop d : Nat) (long : 2 ≤ d) (earlier : sent < stop) :
    ∃ r, sent ≤ r ∧ r < stop ∧ ¬ Room r stop d [] := by
  refine ⟨stop - 1, by omega, by omega, ?_⟩
  rintro ⟨s, _, _, _⟩
  omega

/-- Alternative policy: each successful slot contributes one durable unit, no restart cost. -/
def units (first n : Nat) (lost : List Nat) : Nat :=
  match n with
  | 0 => 0
  | m+1 => (if first ∈ lost then 0 else 1) + units (first+1) m lost

theorem unitsErase (first n t : Nat) (lost : List Nat) (past : t < first) :
    units first n (lost.erase t) = units first n lost := by
  induction n generalizing first with
  | zero => rfl
  | succ n ih =>
    simp only [units, List.mem_erase_of_ne (show first ≠ t by omega), ih (first+1) (by omega)]

theorem unitsBound (first n : Nat) (lost : List Nat) :
    n ≤ units first n lost + lost.length := by
  induction n generalizing first lost with
  | zero => omega
  | succ n ih =>
    rw [units]
    split
    · rename_i mem
      have nz : 0 < lost.length := List.length_pos_of_mem mem
      have prev := ih (first+1) (lost.erase first)
      rw [unitsErase _ _ _ _ (by omega), List.length_erase_of_mem mem] at prev
      omega
    · have := ih (first+1) lost
      omega

theorem unitsCap (first n : Nat) (lost : List Nat) : units first n lost ≤ n := by
  induction n generalizing first with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    rw [units]
    have := ih (first+1)
    split <;> omega

theorem frontLoss (first n k : Nat) (lost : List Nat)
    (down : ∀ t, first ≤ t → t < first + k → t ∈ lost) :
    units first n lost ≤ n - k := by
  induction n generalizing first k with
  | zero => simp [units]
  | succ n ih =>
    cases k with
    | zero => simpa using unitsCap first (n+1) lost
    | succ k =>
      have next := ih (first+1) k (fun t low high ↦ down t (by omega) (by omega))
      rw [units, ite_eq_left (down first (by omega) (by omega))]
      omega

theorem resumableThreshold (first n d k : Nat) (pos : 0 < d) :
    (∀ lost : List Nat, lost.length ≤ k → (∀ t ∈ lost, first ≤ t ∧ t < first+n) →
      d ≤ units first n lost) ↔ d+k ≤ n := by
  constructor
  · intro all
    let lost := List.range' first (min k n)
    have hx (t : Nat) : t ∈ lost ↔ first ≤ t ∧ t < first + min k n := by
      simp [lost, List.mem_range']
      constructor
      · rintro ⟨i, _, _⟩; omega
      · intro h; exact ⟨t - first, by omega, by omega⟩
    have lower := all lost (by simp [lost]; omega)
      (fun t h ↦ by have := (hx t).mp h; omega)
    have upper := frontLoss first n (min k n) lost (fun t a b ↦ (hx t).mpr ⟨a,b⟩)
    omega
  · intro h lost budget _
    have := unitsBound first n lost
    omega

theorem restartCost (d k : Nat) (pos : 0 < d) :
    (k+1)*d = (d+k) + k*(d-1) := by
  rw [Nat.succ_mul, show k*d = k*(d-1) + k from by
    have h := Nat.mul_succ k (d-1)
    rw [show (d-1).succ = d by omega] at h
    exact h]
  omega

theorem contrast : units 8 3 [9] = 2 ∧ ¬ Room 8 11 2 [9] := by
  refine ⟨by decide, fun room ↦ alignedPair.2.1 ⟨rfl, by simp [Ordered, clock], room⟩⟩

section Microsoft
open Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Quota

def drive (t : Event) : Record :=
  ⟨t.driveOver = true ∧ t.fixed = false, issued t, received t, t.responded = false⟩

theorem driveMap (t : Event) :
    (Sent (drive t) ↔ broadDrive t) ∧ (Received (drive t) ↔ strictDrive t) := by
  simp only [Received, Sent, drive, strictDrive, broadDrive]
  grind

theorem driveGap (t : Event) :
    Sent (drive t) ∧ ¬ Received (drive t) ↔
    t.driveOver = true ∧ t.sentToOutlook = true ∧ suspended t ∧ t.earlier = false ∧
      t.otherReceived = false ∧ t.responded = false ∧ t.fixed = false := by
  rw [(driveMap t).1, (driveMap t).2]
  exact Lean4Terms.Analysis.Microsoft.Quota.gap t

theorem alternate (t : Event) (off : suspended t) :
    Received (drive t) ↔ Sent (drive t) ∧ (t.earlier = true ∨ t.otherReceived = true) := by
  rw [(driveMap t).1, (driveMap t).2]
  exact Lean4Terms.Analysis.Microsoft.Quota.repair t off

theorem mailContrast (t : Event) (off : suspended t) :
    mailAction t ↔ (t.earlier = true ∨ t.otherReceived = true) ∧ t.fixed = false := by
  simp [mailAction, received, off]

/-- Only where the same notice and correction apply to both storage branches. -/
theorem twoGrounds (t : Event) (off : suspended t) :
    Received (drive t) ↔ t.driveOver = true ∧ mailAction t ∧ t.responded = false := by
  rw [alternate t off, mailContrast t off]
  simp only [Sent, drive, issued]
  grind

theorem answerOnly :
    mailAction {blocked with earlier := true, responded := true} ∧
    ¬ Received (drive {blocked with earlier := true, responded := true}) := by
  simp [Received, Sent, drive, mailAction, received, suspended, blocked]

theorem proxyOnly :
    Received (drive {blocked with storageOver := false}) ∧
    ¬ Opportunity {clock with confirmed := false} [8] := by
  exact ⟨by simp [Received, Sent, drive, issued, received, suspended, blocked], alignedPair.2.2⟩

def backup := { blocked with otherReceived := true }

theorem driveExamples :
    Sent (drive blocked) ∧ ¬ Received (drive blocked) ∧ ¬ mailAction blocked ∧
    Received (drive backup) ∧ mailAction {blocked with earlier := true} ∧
    ¬ Received (drive {backup with responded := true}) ∧
    ¬ Hold (drive {backup with fixed := true}) {clock with stop := 12} 1 := by
  simp [Hold, Received, Sent, drive, issued, received, mailAction, suspended, backup, blocked]

end Microsoft

section Douyin
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Reminder

def idle (now anniversary : Nat) (p receipt acted : Bool) : Record :=
  ⟨pastAnniversary now anniversary, p = true, receipt = true, acted = false⟩

theorem idleMap (n a : Nat) (p r done : Bool) :
    (Sent (idle n a p r done) ↔ procedural n a p ∧ done = false) ∧
    (Received (idle n a p r done) ↔ commitment n a p r done) := by
  simp only [Received, Sent, idle, procedural, commitment]
  grind

theorem waitMap (c : Clock) (a wait : Nat) (p r done : Bool) :
    revised c.stop a c.seen wait p r done ↔
      Received (idle c.stop a p r done) ∧ 0 < wait ∧ c.seen + wait ≤ c.stop := by
  rw [(idleMap _ _ _ _ _).2]

theorem waitAlone :
    revised clock.stop 6 clock.seen 3 true true false ∧ ¬ Opportunity clock [9] ∧
    ¬ commitment 6 6 true true false ∧ ¬ commitment 11 6 true false false ∧
    ¬ commitment 11 6 true true true := by
  exact ⟨by decide, alignedPair.2.1, by decide, by decide, by decide⟩

theorem idleGuard (c : Clock) (a k : Nat) (p r done : Bool)
    (h : Hold (idle c.stop a p r done) c k) :
    revised c.stop a c.seen ((k+1)*c.need) p r done := by
  apply (waitMap _ _ _ _ _ _).mpr
  refine ⟨h.1, ?_, h.2.2.2⟩
  rw [Nat.succ_mul]
  have := c.positive
  omega

end Douyin

theorem sharedFailure :
    Received (drive backup) ∧ Received (idle clock.stop 6 true true false) ∧
    Opportunity clock [8] ∧ ¬ Opportunity clock [9] := by
  exact ⟨driveExamples.2.2.2.1, (idleMap _ _ _ _ _).2.mpr waitAlone.1.1,
    alignedPair.1, alignedPair.2.1⟩

theorem sharedRepair :
    Hold (drive backup) {clock with stop := 12} 1 ∧
    Hold (idle 12 6 true true false) {clock with stop := 12} 1 := by
  exact ⟨(conservative _).2 sharedFailure.1, (conservative _).2
    ((idleMap _ _ _ _ _).2.mpr (by decide))⟩

section Taobao
open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Inbox

/-- Only the channel layer is shared. Never count this as a non-response decision. -/
theorem recoveredGap (t : Trace) (after : t.recovered = true) :
    deemed t ∧ ¬ reachable t ↔ (t.sentOK = true ∨ t.outsideDelivered = true) ∧
      (t.sentOK = false ∨ t.alternateRead = false) ∧
      (t.outsideDelivered = false ∨ t.outsideReadable = false) := by
  unfold deemed reachable
  grind

theorem channelPolicy (t : Trace) :
    (revised t → deemed t ∧ reachable t) ∧
    (reachable t ∧ ¬ revised t ↔ t.sentOK = true ∧ t.recovered = true ∧
      t.alternateRead = true ∧ ¬ (t.outsideDelivered = true ∧ t.outsideReadable = true)) := by
  refine ⟨Lean4Terms.Analysis.Alibaba.Inbox.repaired t, ?_⟩
  unfold reachable revised
  grind

theorem channelExamples :
    possible lost ∧ deemed lost ∧ ¬ reachable lost ∧
    ¬ reachable { lost with outsideDelivered := true } ∧
    revised { lost with outsideDelivered := true, outsideReadable := true } ∧
    reachable { lost with alternateRead := true } ∧ ¬ revised { lost with alternateRead := true } :=
  by decide

end Taobao

end NoticeOpportunity
