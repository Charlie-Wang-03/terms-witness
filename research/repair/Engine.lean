import research.reasoning.Rights

/-! One book describes one aligned person, act or entitlement, item, region and instant.
    Only explicitly connected versions enter a book. No cross-customer or cross-product joins. -/
namespace Repair
open Lean4Terms Lean4Terms.Agreements Scoped

inductive Kind where
  | permission | duty | ban | eligible | ineligible | power
  deriving DecidableEq, BEq, Repr

structure Norm where
  document : String
  locator : String
  kind : Kind
  state : Truth
  deriving DecidableEq, Repr

def opposite (a b : Kind) : Bool :=
  match a, b with
  | .permission, .ban | .duty, .ban | .eligible, .ineligible => true
  | _, _ => false

def collides (a b : Norm) : Bool :=
  a.state == .yes && b.state == .yes && opposite a.kind b.kind

/-- Record actual pairs, not the difference between two totals. -/
def scan (rows : List Norm) : List (Norm × Norm) :=
  rows.flatMap fun a ↦ (rows.filter (collides a)).map fun b ↦ (a,b)

theorem scanIff (xs : List Norm) (a b : Norm) :
    (a,b) ∈ scan xs ↔ a ∈ xs ∧ b ∈ xs ∧ collides a b = true := by
  simp [scan, and_assoc, and_left_comm, and_comm]

/-- Five groups of facts. Each can itself contain many independent conditions. -/
inductive Field where
  | label | scope | timing | limits | exceptions
  deriving DecidableEq, BEq, Repr

def fields : List Field := [.label, .scope, .timing, .limits, .exceptions]

structure Book where
  grant : Norm
  restriction : Norm
  safeguards : List Norm
  evidence : Field → Truth
  priority : List Direction

def Book.rows (b : Book) := b.grant :: b.restriction :: b.safeguards
def Book.target (b : Book) := collides b.grant b.restriction

/-- Compare only within the contested portion. The roles 0 and 1 refer to the two sources. -/
def Book.decision (b : Book) : Decision :=
  settle { family := 0, applies := b.grant.state } { family := 1, applies := b.restriction.state }
    (if opposite b.grant.kind b.restriction.kind then .yes else .no) b.priority

def qualifies (ev : Field → Truth) (fs : List Field) : Bool :=
  fs.all fun f ↦ ev f == .yes

/-- No obligation to refund is inferred from eligibility. A missing condition stays unknown. -/
def conjunction (xs : List Truth) := xs.foldl both .yes

theorem allKnown (xs : List Truth) :
    conjunction xs = .yes ↔ xs.all (fun t ↦ t == .yes) = true := by
  have general (v : Truth) (ys : List Truth) :
      ys.foldl both v = .yes ↔ v = .yes ∧ ys.all (fun t ↦ t == .yes) = true := by
    induction ys generalizing v with
    | nil => simp
    | cons y ys ih =>
      rw [List.foldl_cons, ih]
      cases v <;> cases y <;> simp [both]
  simp [conjunction, general]

def admitWhen (ev : Field → Truth) := conjunction (fields.map ev)

theorem qualifiesIff (ev : Field → Truth) :
    qualifies ev fields = true ↔ admitWhen ev = .yes := by
  simp [admitWhen, allKnown, qualifies, Function.comp_def]

inductive Edit where
  | original
  | exceptWhen (conditions : List Field)
  | replaceWithGrant
  | silenceGrant
  deriving Repr

/-- Only the selected clause changes. Never resolve missing evidence by default. -/
def applyEdit (old : Book) (edit : Edit) : Book :=
  match edit with
  | .original => old
  | .exceptWhen fs =>
    if qualifies old.evidence fs && old.restriction.state == .yes then
      { old with restriction := { old.restriction with state := .no } }
    else old
  | .replaceWithGrant =>
    if qualifies old.evidence [.label] && old.restriction.state == .yes then
      { old with restriction := { old.restriction with kind := old.grant.kind } }
    else old
  | .silenceGrant => { old with grant := { old.grant with state := .no } }

def introduced (old new : Book) := (scan new.rows).filter fun p ↦ decide (p ∉ scan old.rows)
def removed (old new : Book) := (scan old.rows).filter fun p ↦ decide (p ∉ scan new.rows)

/-- After a correction, protect every unaffected clause and the priority relation.
    No new pair may arise even when it is local or would have been defeated by priority. -/
structure Safe (old new : Book) : Prop where
  resolved : new.target = false
  noNew : ∀ p, p ∈ scan new.rows → p ∈ scan old.rows
  outside : old.target = false → new.rows = old.rows
  keepGrant : new.grant = old.grant
  keepOthers : new.safeguards = old.safeguards
  keepPriority : new.priority = old.priority

def Faithful (b : Book) : Prop :=
  (b.grant.state = .yes ↔ admitWhen b.evidence = .yes) ∧ opposite b.grant.kind b.restriction.kind = true

theorem noNewWhenSilent (a r : Norm) (xs : List Norm) (p : Norm × Norm)
    (h : p ∈ scan (a :: { r with state := .no } :: xs)) :
    p ∈ scan (a :: r :: xs) := by
  obtain ⟨x,y⟩ := p
  rw [scanIff] at h ⊢
  obtain ⟨hx, hy, hit⟩ := h
  have keep (n : Norm) (hm : n ∈ a :: { r with state := .no } :: xs)
      (hs : n.state = .yes) : n ∈ a :: r :: xs := by
    simp only [List.mem_cons] at hm ⊢
    rcases hm with h | h | h
    · exact Or.inl h
    · subst n; contradiction
    · exact Or.inr (Or.inr h)
  have states := hit
  simp [collides] at states
  exact ⟨keep x hx states.1.1, keep y hy states.1.2, hit⟩

theorem exactRepair (b : Book) (faith : Faithful b) :
    Safe b (applyEdit b (.exceptWhen fields)) := by
  have eq : (qualifies b.evidence fields && b.restriction.state == .yes) = b.target := by
    apply Bool.eq_iff_iff.mpr
    simp [Book.target, collides, faith.1, faith.2, qualifiesIff]
  simp only [applyEdit]
  rw [eq]
  split
  · rename_i yes
    refine ⟨?_, fun p h ↦ noNewWhenSilent _ _ _ p h, ?_, rfl, rfl, rfl⟩
    · simp [Book.target, collides]
    · intro h; simp [h] at yes
  · rename_i no
    exact ⟨by simpa using no, fun _ h ↦ h, fun _ ↦ rfl, rfl, rfl, rfl⟩

theorem emptyDelta (a b : Book) (h : Safe a b) : introduced a b = [] := by
  simp [introduced, List.filter_eq_nil_iff]
  exact fun x y ↦ h.noNew (x,y)

/-- A cheaper waiver can be conflict-monotone while erasing protection. -/
theorem anyExceptionNoNew (b : Book) (fs : List Field) (p : Norm × Norm)
    (h : p ∈ scan (applyEdit b (.exceptWhen fs)).rows) : p ∈ scan b.rows := by
  simp only [applyEdit] at h
  split at h
  · exact noNewWhenSilent _ _ _ p h
  · exact h

/-- Even the empty guard clears every target. This condition alone selects nothing. -/
theorem everySubsetResolves (b : Book) (faith : Faithful b) (fs : List Field)
    (candidate : fs ∈ branches fields) : (applyEdit b (.exceptWhen fs)).target = false := by
  simp only [applyEdit]
  split
  · simp [Book.target, collides]
  · rename_i no
    apply Bool.eq_false_iff.mpr
    intro hit
    simp [Book.target, collides] at hit
    have full := (qualifiesIff b.evidence).mpr (faith.1.mp hit.1.1)
    have ok : qualifies b.evidence fs = true := by
      apply List.all_eq_true.mpr
      intro x hx
      exact List.all_eq_true.mp full x (((withinBranches fields fs).mp candidate).subset hx)
    simp [ok, hit.1.2] at no

theorem silenceResolves (b : Book) : (applyEdit b .silenceGrant).target = false := by
  simp [Book.target, applyEdit, collides]

/-- Screen candidates without access to the final verdict. Test unchanged cases too. -/
def screen (b : Book) (fs : List Field) : Bool :=
  let new := applyEdit b (.exceptWhen fs)
  !new.target && (introduced b new).isEmpty && (b.target || decide (new.rows = b.rows))

def shortlist (examples : List Book) : List (List Field) :=
  (branches fields).filter fun fs ↦ examples.all fun b ↦ screen b fs

theorem necessary (examples : List Book) (fs : List Field)
    (candidate : fs ∈ branches fields)
    (safe : ∀ b ∈ examples, Safe b (applyEdit b (.exceptWhen fs))) :
    fs ∈ shortlist examples := by
  apply List.mem_filter.mpr
  refine ⟨candidate, List.all_eq_true.mpr ?_⟩
  intro b hb
  have proof := safe b hb
  unfold screen
  dsimp only
  rw [proof.resolved, emptyDelta _ _ proof]
  cases h : b.target with
  | true => simp
  | false => simp [proof.outside h]

theorem uniqueGuard {α : Type} (model : α → Book) (examples : List α)
    (valid : ∀ w, Faithful (model w))
    (result : shortlist (examples.map model) = [fields]) (fs : List Field)
    (candidate : fs ∈ branches fields) :
    (∀ w, Safe (model w) (applyEdit (model w) (.exceptWhen fs))) ↔ fs = fields := by
  constructor
  · intro safe
    have h := necessary (examples.map model) fs candidate (by
      intro b hb
      obtain ⟨w, _, rfl⟩ := List.mem_map.mp hb
      exact safe w)
    simpa [result] using h
  · rintro rfl w
    exact exactRepair _ (valid w)

theorem bothYes (a b : Truth) : both a b = .yes ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem negYes (a : Truth) : invert a = .yes ↔ a = .no := by
  cases a <;> decide

/-- A broad replacement can remove the targeted opposition whatever else it creates. -/
theorem replaceResolves (b : Book) (h : Faithful b) :
    (applyEdit b .replaceWithGrant).target = false := by
  simp only [applyEdit]
  split
  · have self (k : Kind) : opposite k k = false := by cases k <;> rfl
    simp [Book.target, collides, self]
  · rename_i no
    apply Bool.eq_false_iff.mpr
    intro hit
    simp [Book.target, collides] at hit
    have yes := h.1.mp hit.1.1
    rw [← qualifiesIff] at yes
    simp [qualifies, fields] at yes
    simp [qualifies, yes.1, hit.1.2] at no

/-- The exact patch even clears the entire scan when no secondary pair
    was active. No assumption that all collections have this property. -/
theorem clean (b : Book) (faith : Faithful b)
    (isolated : ∀ a c, (a,c) ∈ scan b.rows → a = b.grant ∧ c = b.restriction)
    (distinct : b.restriction ≠ b.grant ∧ b.restriction ∉ b.safeguards) :
    scan (applyEdit b (.exceptWhen fields)).rows = [] := by
  let new := applyEdit b (.exceptWhen fields)
  have ok := exactRepair b faith
  apply List.eq_nil_iff_forall_not_mem.mpr
  rintro ⟨a,c⟩ hit
  obtain ⟨ha, hc⟩ := isolated a c (ok.noNew _ hit)
  subst a c
  have hm := (scanIff _ _ _).mp hit
  have hr : b.restriction = new.restriction := by
    have sub : b.restriction ∈ new.grant :: new.restriction :: new.safeguards := hm.2.1
    have k : new.grant = b.grant := ok.keepGrant
    have l : new.safeguards = b.safeguards := ok.keepOthers
    simpa [k, l, distinct.1, distinct.2] using sub
  have fail : new.target = true := by
    unfold Book.target
    rw [← hr, show new.grant = b.grant from ok.keepGrant]
    exact hm.2.2
  exact Bool.false_ne_true (ok.resolved.symm.trans fail)

/-- A separate editorial policy: retain a determined winner, withhold edits
    on missing evidence, and prefer the narrow waiver on a tie or deadlock. -/
def respectPriority (b : Book) : Book :=
  if b.target then
    match b.decision with
    | .right => applyEdit b .silenceGrant
    | .unknown => b
    | _ => applyEdit b (.exceptWhen fields)
  else b

theorem silenceSubset (b : Book) (p : Norm × Norm)
    (hit : p ∈ scan (applyEdit b .silenceGrant).rows) : p ∈ scan b.rows := by
  obtain ⟨a,c⟩ := p
  rw [scanIff] at hit ⊢
  have keep (n : Norm) (m : n ∈ (applyEdit b .silenceGrant).rows)
      (yes : n.state = .yes) : n ∈ b.rows := by
    simp only [Book.rows, applyEdit, List.mem_cons] at m ⊢
    rcases m with rfl | h
    · contradiction
    · exact Or.inr h
  have states := hit.2.2
  simp [collides] at states
  exact ⟨keep _ hit.1 states.1.1, keep _ hit.2.1 states.1.2, hit.2.2⟩

theorem priorityNoNew (b : Book) (p : Norm × Norm)
    (hit : p ∈ scan (respectPriority b).rows) : p ∈ scan b.rows := by
  unfold respectPriority at hit
  split at hit
  · cases h : b.decision <;> rw [h] at hit <;>
      first | exact hit | exact silenceSubset b p hit | exact anyExceptionNoNew b fields p hit
  · exact hit

theorem priorityResidual (b : Book) (faith : Faithful b) :
    (respectPriority b).target = true ↔ b.target = true ∧ b.decision = .unknown := by
  cases t : b.target
  · simp [respectPriority, t]
  · cases d : b.decision <;>
      simp [respectPriority, t, d, (exactRepair b faith).resolved, silenceResolves]

theorem preserveWinner (b : Book) (faith : Faithful b) :
    (b.decision = .right → (respectPriority b).restriction = b.restriction) ∧
    (b.decision = .left → (respectPriority b).grant = b.grant) ∧
    (b.decision = .unknown → respectPriority b = b) ∧
    (b.target = false → respectPriority b = b) ∧
    (respectPriority b).priority = b.priority ∧
    (respectPriority b).safeguards = b.safeguards := by
  cases t : b.target
  · simp [respectPriority, t]
  · have s := exactRepair b faith
    cases d : b.decision <;>
      simp [respectPriority, t, d, s.keepGrant, s.keepPriority, s.keepOthers]
    exact ⟨rfl, rfl, rfl⟩

end Repair
