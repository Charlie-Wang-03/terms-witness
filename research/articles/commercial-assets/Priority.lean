import research.repair.Jianying
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement

namespace Repair.Jianying.Audit
open Lean4Terms Lean4Terms.Agreements Scoped
open Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae (art5_3_7)
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc (art6_5_2)

set_option maxHeartbeats 5000000

theorem directions (u : Use) (paid : u.paidService = .yes) :
    (book u).priority = [⟨.named 0 1, u.sameMatter⟩, ⟨.named 1 0, u.inconsistent⟩] := by
  change ([⟨.named 0 1, either .no (both (both (both .yes u.sameMatter) .yes) .yes)⟩,
    ⟨.named 1 0, either .no (both (both (both (both .yes u.paidService) u.inconsistent) .yes) .yes)⟩] : List Direction) = _
  rw [paid]
  cases u.sameMatter <;> cases u.inconsistent <;> rfl

theorem soleBan (u : Use) (hit : (book u).target = true) :
    (book u).decision = .right ↔ u.sameMatter = .no ∧ u.inconsistent = .yes := by
  simp [Book.target, collides] at hit
  have hr := hit.1.2
  simp [book, allKnown] at hr
  simp only [Book.decision, hit.1.1, hit.1.2, hit.2, directions u hr.1]
  cases u.sameMatter <;> cases u.inconsistent <;> decide

def Meets (P : Use → Prop) (fs : List Field) : Prop :=
  ∀ u, P u → Safe (book u) (applyEdit (book u) (.exceptWhen fs)) ∧
    ((book u).target = true → (book u).decision = .right →
      (applyEdit (book u) (.exceptWhen fs)).restriction = (book u).restriction)

theorem incompatibility (a b : Book) (hit : a.target = true)
    (resolved : b.target = false) (keep : b.grant = a.grant) :
    b.restriction ≠ a.restriction := by
  intro eq
  unfold Book.target at hit resolved
  rw [keep, eq, hit] at resolved
  contradiction

theorem feasible (P : Use → Prop) :
    (∃ fs ∈ branches fields, Meets P fs) ↔
    ¬ ∃ u, P u ∧ (book u).target = true ∧ u.sameMatter = .no ∧ u.inconsistent = .yes := by
  constructor
  · rintro ⟨fs, _, ok⟩ ⟨u, hu, hit, split⟩
    obtain ⟨s, keep⟩ := ok u hu
    exact incompatibility _ _ hit s.resolved s.keepGrant (keep hit ((soleBan u hit).mpr split))
  · intro h
    exact ⟨fields, (withinBranches _ _).mpr (List.Sublist.refl _), fun u hu ↦ ⟨safe u, fun hit win ↦
      (h ⟨u, hu, hit, (soleBan u hit).mp win⟩).elim⟩⟩

theorem unrestricted : ¬ ∃ fs ∈ branches fields, Meets (fun _ ↦ True) fs := by
  rw [feasible]
  exact fun h ↦ h ⟨memberWins, trivial, by decide +kernel, rfl, rfl⟩

def Linked (u : Use) : Prop := u.sameMatter = u.inconsistent

def controls := tests.filter fun u ↦ u.sameMatter == .yes && u.inconsistent == .yes

theorem rerun : controls.length = 13 ∧ shortlist (controls.map book) = [fields] := by
  decide +kernel

theorem restricted (fs : List Field) (hf : fs ∈ branches fields) :
    Meets Linked fs ↔ fs = fields := by
  constructor
  · intro ok
    have h := necessary (controls.map book) fs hf (by
      intro b hb
      obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hb
      simp [controls] at hu
      exact (ok u (hu.2.1.trans hu.2.2.symm)).1)
    simpa [rerun.2] using h
  · rintro rfl u hu
    refine ⟨safe u, fun hit win ↦ ?_⟩
    obtain ⟨h, g⟩ := (soleBan u hit).mp win
    exact absurd (h.symm.trans (hu.trans g)) (by decide)

theorem nonempty : Linked regular ∧ (book regular).target = true ∧
    (book regular).decision = .competing := by
  exact ⟨rfl, by decide +kernel, concrete.1⟩

/-- Align the same use with U and isolate only the profit limb of F 6.5(2).
    No sale, lending, transfer or illicit proceeds. No inference from payment to profit. -/
structure Context where
  covered : Truth := .yes
  permission : Truth := .no
  profit : Truth := .yes
  serviceAllows : Truth := .no
  deriving Repr

def extra (c : Context) : Evidence
  | .«公司书面同意» => c.permission
  | .«营利» => c.profit
  | .«单项服务允许商用» => c.serviceAllows
  | .«非法获利» | .«销售权益» | .«转让权益» | .«许可权益» | .«转移权益» | .«有偿出借权益» => .no
  | _ => .unknown

def mainBan (c : Context) : Norm :=
  ⟨"U", "5.3(7)", .ban, both c.covered
    (art5_3_7.scope .userOrThird .ban .«商业使用信息内容» (extra c))⟩

def exposure (u : Use) (c : Context) : Truth :=
  both u.paidService (art6_5_2.scope .user .effect .«违法不当开通使用» (extra c))

theorem mainRule (c : Context) :
    (mainBan c).state = both c.covered (invert c.permission) := by
  obtain ⟨v,w,p,s⟩ := c
  cases v <;> cases w <;> rfl

theorem profitRule (u : Use) (c : Context) :
    exposure u c = both u.paidService (both c.profit (invert c.serviceAllows)) := by
  obtain ⟨v,w,p,s⟩ := c
  change both u.paidService _ = both u.paidService _
  congr 1
  cases p <;> cases s <;> rfl

def amended (u : Use) := applyEdit (book u) (.exceptWhen fields)

def remaining (u : Use) (c : Context) : Prop :=
  collides (amended u).grant (mainBan c) = true

theorem residual (u : Use) (c : Context) :
    remaining u c ↔ support u = .yes ∧ c.covered = .yes ∧ c.permission = .no := by
  unfold remaining collides amended
  rw [(safe u).keepGrant, mainRule]
  simp [book, mainBan, opposite, bothYes, negYes]

/-- No automatic carry-over from a copyright grant to either writing or service scope. -/
def settledUse (u : Use) (c : Context) : Prop :=
  (amended u).grant.state = .yes ∧ (amended u).restriction.state = .no ∧
    (mainBan c).state = .no ∧ exposure u c = .no

theorem twoKeys (u : Use) (c : Context) (hit : (book u).target = true)
    (scope : c.covered = .yes) (gain : c.profit = .yes) :
    settledUse u c ↔ c.permission = .yes ∧ c.serviceAllows = .yes := by
  have yes := hit
  simp [Book.target, collides] at yes
  have hr := yes.1.2
  simp [book, allKnown] at hr
  have gate := (qualifiesIff _).mpr ((binding u).1.mp yes.1.1)
  unfold settledUse amended
  rw [(safe u).keepGrant, yes.1.1, mainRule, profitRule, scope, gain, hr.1]
  simp only [applyEdit, gate, yes.1.2, beq_self_eq_true, Bool.and_self, ite_true]
  cases c.permission <;> cases c.serviceAllows <;> decide

theorem separation :
    remaining regular { serviceAllows := .yes } ∧
    exposure regular { serviceAllows := .yes } = .no ∧
    (mainBan { permission := .yes }).state = .no ∧
    exposure regular { permission := .yes } = .yes ∧
    (mainBan { permission := .unknown }).state = .unknown ∧
    exposure regular { serviceAllows := .unknown } = .unknown ∧
    (mainBan { covered := .no }).state = .no ∧
    exposure regular { profit := .no } = .no ∧
    settledUse regular { permission := .yes, serviceAllows := .yes } := by
  unfold remaining settledUse
  decide +kernel

/-- Proposed prospective policy, not a reconstruction of historical consent.
    Where eligibility is established, confer both permissions for this use only. -/
def identified (u : Use) : Bool := u.paidService == .yes && u.companyRight == .yes

def coordinated (u : Use) (c : Context) :=
  if identified u && support u == .yes then {c with permission := .yes, serviceAllows := .yes} else c

theorem noExpansion (u : Use) (c : Context) (h : support u ≠ .yes) :
    coordinated u c = c ∧ amended u = book u := by
  have hq : qualifies (book u).evidence fields ≠ true := by
    intro eq
    exact h ((binding u).1.mpr ((qualifiesIff _).mp eq))
  simp [coordinated, h, amended, applyEdit, hq]

theorem identityRequired (u : Use) (c : Context) (h : identified u = false) :
    coordinated u c = c ∧ amended u = book u := by
  have no : (book u).restriction.state ≠ .yes := by
    intro yes
    simp [book, allKnown] at yes
    simp [identified, yes.1, yes.2.1] at h
  simp [coordinated, h, amended, applyEdit, no]

theorem coordinatedResult (u : Use) (c : Context) (who : identified u = true) (h : support u = .yes) :
    (mainBan (coordinated u c)).state = .no ∧ exposure u (coordinated u c) = .no ∧
    (amended u).target = false ∧ scan (amended u).rows = [] := by
  refine ⟨?_, ?_, (safe u).resolved, clearScan u⟩
  · rw [mainRule]
    simp [coordinated, who, h]
    cases c.covered <;> rfl
  · rw [profitRule]
    simp [coordinated, who, h]
    cases u.paidService <;> cases c.profit <;> rfl

/-- A distinct interpretation: H compliance includes the contemplated use under U.
    F otherwise allows it. Only an effective H licence could supply U writing.
    Other conditions are met. Iterate neither by default nor by assuming success. -/
def feedback (candidate : Truth) (independent : Truth) : Truth :=
  let evidence : Context := { permission := either independent candidate }
  support { regular with otherTerm := .yes, compliant := invert (mainBan evidence).state }

theorem cycle (candidate : Truth) :
    feedback candidate .no = candidate ∧ feedback candidate .yes = .yes := by
  cases candidate <;> decide +kernel

theorem loopBreak (candidate : Truth) :
    candidate = feedback candidate .yes ↔ candidate = .yes := by
  rw [(cycle candidate).2]

/-- Vary the underlying term separately. An independent written licence addresses
    U only. It never supplies a missing term under H. -/
def draft (term candidate independent : Truth) : Truth :=
  let evidence : Context := { permission := either independent candidate }
  support { regular with inTerm := term, otherTerm := .yes, compliant := invert (mainBan evidence).state }

theorem termLaw (term candidate independent : Truth) :
    draft term candidate independent = both term (either independent candidate) := by
  cases term <;> cases candidate <;> cases independent <;> decide +kernel

theorem fixedTerm (term candidate : Truth) :
    (candidate = draft term candidate .yes ↔ candidate = term) ∧
    (candidate = draft term candidate .no ↔ candidate = both term candidate) := by
  rw [termLaw, termLaw]
  cases term <;> cases candidate <;> decide

theorem priorityUnknown :
    (book uncertain).target = true ∧ (book uncertain).decision = .unknown ∧
    (amended uncertain).restriction.state = .no ∧
    (respectPriority (book uncertain)).target = true ∧
    (book {regular with sameMatter := .unknown, inconsistent := .unknown}).decision = .unknown := by
  decide +kernel

/-- Even synchronised priorities can be jointly unknown. Keeping such cases
    entirely pending is a stronger instruction than protecting a known winner. -/
def pending : Use := { regular with sameMatter := .unknown, inconsistent := .unknown }

theorem pendingWitness :
    Linked pending ∧ (book pending).target = true ∧
    (book pending).decision = .unknown ∧
    respectPriority (book pending) = book pending ∧
    (amended pending).restriction.state = .no := by
  have h : (book pending).decision = .unknown := by decide +kernel
  exact ⟨rfl, by decide +kernel, h, (preserveWinner _ (binding pending)).2.2.1 h, by decide +kernel⟩

theorem pendingLimit :
    ¬ ∃ edit : Use → Book, ∀ u, Linked u →
      (edit u).target = false ∧ ((book u).decision = .unknown → edit u = book u) := by
  rintro ⟨edit, ok⟩
  obtain ⟨linked, hit, unknown, _⟩ := pendingWitness
  obtain ⟨resolved, keep⟩ := ok pending linked
  rw [keep unknown, hit] at resolved
  contradiction

/-- Removing the F ban by interpretation can leave U untouched. -/
theorem incorporation :
    (book { regular with otherTerm := .yes }).target = false ∧
    remaining { regular with otherTerm := .yes } {} ∧
    (book { regular with special := .yes }).grant.state = .no ∧
    (book { regular with special := .yes }).restriction.state = .yes ∧
    (book { regular with written := .yes }).target = false ∧
    (mainBan { permission := .yes }).state = .no ∧
    exposure { regular with written := .yes } {} = .yes ∧
    (amended { regular with companyRight := .unknown }).restriction.state = .unknown := by
  unfold remaining
  decide +kernel


/-- With paid membership and company ownership fixed, derive exactly which
    two exceptions can defeat the original commercial restriction. -/
theorem consent (u : Use) (who : identified u = true) :
    (book u).restriction.state = .no ↔ u.otherTerm = .yes ∨ u.written = .yes := by
  obtain ⟨a,b,d,e,f,g,i,j,k,l,m,p,q,r,o,w,x,y⟩ := u
  simp [identified] at who
  obtain ⟨rfl,rfl⟩ := who
  change (book {regular with otherTerm := o, written := w}).restriction.state = .no ↔ o = .yes ∨ w = .yes
  cases o <;> cases w <;> decide +kernel

def clearBefore (u : Use) (c : Context) : Prop :=
  (book u).grant.state = .yes ∧ (book u).restriction.state = .no ∧
    (mainBan c).state = .no ∧ exposure u c = .no

theorem originalTest (u : Use) (c : Context) (who : identified u = true)
    (scope : c.covered = .yes) (gain : c.profit = .yes) :
    clearBefore u c ↔ support u = .yes ∧ (u.otherTerm = .yes ∨ u.written = .yes) ∧
      c.permission = .yes ∧ c.serviceAllows = .yes := by
  unfold clearBefore
  rw [consent u who, mainRule, profitRule, scope, gain]
  simp [identified] at who
  rw [who.1]
  change support u = .yes ∧ _ ∧ both .yes (invert c.permission) = .no ∧
    both .yes (both .yes (invert c.serviceAllows)) = .no ↔ _
  have aux (t : Truth) : both .yes (invert t) = .no ↔ t = .yes := by cases t <;> decide
  have neutral (t : Truth) : both .yes t = t := by cases t <;> rfl
  rw [aux, neutral (both _ _), aux]

theorem counterReading :
    clearBefore { regular with written := .yes } { permission := .yes, serviceAllows := .yes } ∧
    clearBefore { regular with otherTerm := .yes } { permission := .yes, serviceAllows := .yes } := by
  unfold clearBefore
  decide +kernel

end Repair.Jianying.Audit
