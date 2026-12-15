import Lean4Terms.Analysis.Baidu.LinkedAccounts
import Lean4Terms.Analysis.Baidu.Account

namespace BaiduMatrix
open Lean4Terms Lean4Terms.Agreements Lean4Terms.Analysis.Baidu.LinkedAccounts

-- One observed sanction. Classification of a local ban is a policy input.
-- A different product, a different operator, or uncertain causation is not silently matched.
inductive Measure where
  | appWarning | translationFreeze | tiebaRemoval | mapDormancy
  | cloudOrderStop | cloudSiteExit | localBan | unifiedBan
  deriving DecidableEq, Repr

inductive Reach where
  | localCounts | unifiedOnly | unresolved
  deriving DecidableEq

def reaches (v : Reach) : Measure → Truth
  | .localBan => match v with
    | .localCounts => .yes
    | .unifiedOnly => .no
    | .unresolved => .unknown
  | .unifiedBan => .yes
  | .cloudSiteExit => .unknown
  | _ => .no

structure Incident where
  operated : Truth
  same : Truth
  violation : Truth
  causal : Truth
  measure : Measure
  paid : Truth

def facts (v : Reach) (x : Incident) : Evidence
  | .«百度运营其他产品» => x.operated
  | .«有关账号» => x.same
  | .«他项违规» => x.violation
  | .«封禁由该违规导致» => both (reaches v x.measure) x.causal
  | .«有剩余付费权益» => x.paid
  | _ => .unknown

def allTrue (x : Incident) :=
  x.operated = .yes ∧ x.same = .yes ∧ x.violation = .yes ∧ x.causal = .yes

theorem yesBoth (a b : Truth) : both a b = .yes ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem jointTrigger (x : Incident) (v : Reach) :
    blackout (facts v x) = .yes ↔ allTrue x ∧ reaches v x.measure = .yes := by
  have id (t : Truth) : either .no t = t := by cases t <;> rfl
  change either .no (both (both (both (both (both (both .yes x.operated) x.same)
    x.violation) (both (reaches v x.measure) x.causal)) .yes) .yes) = _ ↔ _
  rw [id]
  simp only [yesBoth, allTrue]
  grind

theorem exactDisagreement (x : Incident) :
    (blackout (facts .localCounts x) = .yes ∧
     blackout (facts .unifiedOnly x) ≠ .yes) ↔
      allTrue x ∧ x.measure = .localBan := by
  simp only [Ne, jointTrigger]
  cases h : x.measure <;> simp [reaches]

theorem feesNeedMore (x : Incident) (v : Reach) :
    retention (facts v x) = .yes ↔
      (allTrue x ∧ reaches v x.measure = .yes) ∧ x.paid = .yes := by
  rw [exactFeeScope, yesBoth, jointTrigger]
  rfl

def direct (m : Measure) : Incident := ⟨.yes,.yes,.yes,.yes,m,.yes⟩

theorem endpointCases :
    blackout (facts .localCounts (direct .localBan)) = .yes ∧
    blackout (facts .unifiedOnly (direct .localBan)) = .no ∧
    blackout (facts .unresolved (direct .localBan)) = .unknown ∧
    blackout (facts .unresolved (direct .unifiedBan)) = .yes ∧
    blackout (facts .localCounts (direct .appWarning)) = .no ∧
    blackout (facts .localCounts (direct .translationFreeze)) = .no ∧
    blackout (facts .localCounts (direct .tiebaRemoval)) = .no ∧
    blackout (facts .localCounts (direct .mapDormancy)) = .no ∧
    blackout (facts .localCounts (direct .cloudOrderStop)) = .no ∧
    blackout (facts .unresolved (direct .cloudSiteExit)) = .unknown := by decide +kernel

-- A receipt that observes product, account, and the word "ban" lacks scope.
def publicLabel : Measure → Bool
  | .localBan | .unifiedBan => true
  | _ => false

theorem labelInsufficient :
    ¬ ∃ f : Bool → Truth, ∀ m : Measure, f (publicLabel m) =
      blackout (facts .unifiedOnly (direct m)) := by
  rintro ⟨f,h⟩
  have e : f true = .yes := h .unifiedBan
  have n : f true = .no := h .localBan
  simp [e] at n

-- Proposed wording requires a unified ban and separately verified evidence.
-- A true local ban is expressly excluded; absence of classification stays unknown.
def proposed (x : Incident) (verified : Truth) :=
  both (blackout (facts .unifiedOnly x)) verified

theorem amendmentBoundary (x : Incident) (verified : Truth) :
    proposed x verified = .yes ↔ allTrue x ∧ x.measure = .unifiedBan ∧ verified = .yes := by
  unfold proposed
  rw [yesBoth, jointTrigger]
  cases x.measure <;> simp [reaches]

theorem preservesSameAccount (x : Incident) (h : x.measure = .unifiedBan) :
    proposed x .yes = blackout (facts .localCounts x) := by
  have eq : facts .unifiedOnly x = facts .localCounts x := by
    funext f
    unfold facts
    rw [h]
    rfl
  unfold proposed
  rw [eq]
  cases blackout (facts .localCounts x) <;> rfl

theorem noDefaultWhenMissing :
    proposed (direct .unifiedBan) .unknown = .unknown ∧
    proposed (direct .localBan) .yes = .no ∧
    proposed { direct .unifiedBan with causal := .unknown } .yes = .unknown := by decide +kernel

-- BA allows common login. BP requires login for posting in Tieba and imports its rules.
-- Rule applicability and a moderation decision remain different events.
def applies (postedInTieba viaApp : Bool) := (postedInTieba && viaApp, postedInTieba)

theorem simultaneousRulesSeparateMeasures :
    applies true true = (true, true) ∧
    blackout (facts .localCounts (direct .tiebaRemoval)) = .no ∧
    blackout (facts .unifiedOnly (direct .unifiedBan)) = .yes := by decide +kernel

-- No assumption that every online order case is a severe site-wide event.
-- 'ordinary' models the notice-and-correction ground only.
def mayStop (directChoice notice uncorrected : Bool) (elapsedBusinessDays : Nat) :=
  directChoice = true ∨ (notice = true ∧ uncorrected = true ∧ 3 < elapsedBusinessDays)

theorem noUniversalGrace (d : Nat) (h : d ≤ 3) :
    mayStop true true true d ∧ ¬ mayStop false true true d ∧
    mayStop false true true (d+4) := by
  unfold mayStop
  simp
  omega

def siteLoss (severe exercised covered : Bool) := severe && exercised && covered

theorem pathsIndependent :
    mayStop true false false 0 ∧ siteLoss false false true = false ∧
    siteLoss true true true = true ∧ siteLoss true true false = false ∧
    blackout (facts .unresolved (direct .cloudSiteExit)) = .unknown := by
  unfold mayStop
  decide +kernel

-- Compare agreement objects, not real identifiers. All four fields here are
-- populated. A missing identifier must not create an equality.
structure Identity where
  account : Nat
  phone : Nat
  payment : Nat
  card : Nat

def shares (x y : Identity) :=
  x.account = y.account ∨ x.phone = y.phone ∨ x.payment = y.payment ∨ x.card = y.card

def receives (buyer visitor : Identity) := buyer.account = visitor.account

def first : Identity := ⟨1, 11, 21, 31⟩
def bridge : Identity := ⟨2, 11, 22, 32⟩
def last : Identity := ⟨3, 13, 22, 33⟩

theorem bridgeAccounts :
    shares first bridge ∧ shares bridge last ∧ ¬ shares first last ∧
    ¬ receives first bridge ∧ ¬ receives first last := by
  unfold shares receives
  decide

theorem noPartition :
    ¬ ∃ key : Identity → Nat, ∀ x y, shares x y ↔ key x = key y := by
  rintro ⟨key,h⟩
  exact bridgeAccounts.2.2.1 ((h first last).mpr
    (((h first bridge).mp bridgeAccounts.1).trans ((h bridge last).mp bridgeAccounts.2.1)))

theorem noBenefitByLink (x y : Identity) (different : x.account ≠ y.account) :
    shares x y → ¬ receives x y := fun _ => different

def stack (activeHere activeOther overlapping : Bool) :=
  activeHere && activeOther && overlapping

theorem stackingDoesNotIdentifyOwner :
    stack true true true = true ∧ ¬ receives first bridge ∧
    stack true false true = false := by unfold receives; decide

-- A remaining service may itself count as an unresolved right. If that
-- interpretation is used, an applicant cannot pass this prerequisite with it.
def clearable (unsettled active counts : Bool) :=
  !unsettled && !(active && counts)

theorem balanceBoundary (u a : Bool) :
    (clearable u a false = true ∧ a = true ↔ u = false ∧ a = true) ∧
    (clearable u a true = true → a = false) := by
  cases u <;> cases a <;> decide

-- The account terms mention public areas; the old Wenku help text refers
-- to uploads as such. A hit indicates that this particular grant was found.
structure Work where
  uploaded : Bool
  publicArea : Bool
  wenku : Bool
  tieba : Bool
  privateDisk : Bool
  exception : Bool

def grants (w : Work) :=
  (w.uploaded && w.publicArea, w.uploaded && w.wenku, w.uploaded && w.tieba)

def undertaking (w : Work) := w.privateDisk && !w.exception

theorem scopeDelta (w : Work) :
    ((grants w).1 = false ∧ (grants w).2.1 = true) ↔
      w.uploaded = true ∧ w.wenku = true ∧ w.publicArea = false := by
  unfold grants
  simp
  grind

theorem retentionIsNotAVisibilityFlag :
    let w : Work := ⟨true,false,false,false,true,false⟩
    grants w = (false,false,false) ∧ undertaking w = true ∧
    grants {w with publicArea := true, privateDisk := false, tieba := true} =
      (true,false,true) ∧
    grants {w with wenku := true, privateDisk := false} = (false,true,false) := by decide

-- Proposed activity screen for the specific six-month route only.
-- Both product texts use the same disjunction. The outcomes have different names.
inductive Outcome where
  | recycle | mapCancellation
  deriving DecidableEq

def route (o : Outcome) (u l : Truth) : Truth :=
  match o with
  | .recycle => Lean4Terms.Analysis.Baidu.Account.recovery .separateIdle u l
  | .mapCancellation => either u l

theorem matchedScreen (u l : Truth) :
    route .recycle u l = route .mapCancellation u l ∧
    (Lean4Terms.Analysis.Baidu.Account.recovery .jointIdle u l = .yes ↔ u = .yes ∧ l = .yes) := by
  cases u <;> cases l <;> decide +kernel

theorem counterexampleRequiresIndependentSignals (u l : Truth) (sameSignal : u = l) :
    route .mapCancellation u l = Lean4Terms.Analysis.Baidu.Account.recovery .jointIdle u l := by
  subst l
  cases u <;> rfl

-- Both BA II.17 and II.19 enumerate possible restrictions on
-- appeals. A chosen measure and permission to submit rebuttal are separate.
-- Scope is one first filing, on the same decision, with nonempty evidence.
structure Appeal where
  evidence : Bool
  imposed : Bool
  coversFirst : Bool
  channel : Bool
  external : Bool

def openDoor (a : Appeal) := a.channel || a.external
def restricted (a : Appeal) := a.imposed && a.coversFirst
def canFile (a : Appeal) := a.evidence && !restricted a && openDoor a
def preserveFirst (a : Appeal) := { a with coversFirst := false }
def alternative (a : Appeal) (verified : Bool) := { a with external := a.external || verified }

theorem obstruction (a : Appeal) (h : a.evidence = true) :
    canFile a = false ↔
      (a.imposed = true ∧ a.coversFirst = true) ∨
      (a.channel = false ∧ a.external = false) := by
  simp [canFile, restricted, openDoor, h]
  grind

theorem singleChangeFails :
    let a : Appeal := ⟨true, true, true, false, false⟩
    canFile (preserveFirst a) = false ∧
    canFile (alternative a true) = false ∧
    canFile (alternative (preserveFirst a) true) = true ∧
    blackout (facts .unifiedOnly (direct .unifiedBan)) = .yes := by decide +kernel

theorem dualRepair (a : Appeal) (verified : Bool) :
    let b := alternative (preserveFirst a) verified
    (canFile b = true ↔ a.evidence = true ∧
      (a.channel = true ∨ a.external = true ∨ verified = true)) ∧
    (canFile a = true → canFile b = true) ∧
    (a.evidence = false → canFile b = false) := by
  simp [canFile, alternative, preserveFirst, restricted, openDoor]
  grind

-- Deletion, restoration power and an outside copy have no common postcondition.
def mayRestore (disputeResolved applied : Bool) := disputeResolved && applied
def goneEverywhere (fileCleared publicCopy : Bool) := fileCleared && !publicCopy

theorem copySurvives :
    mayRestore true true = true ∧ mayRestore false true = false ∧
    goneEverywhere true true = false ∧ goneEverywhere true false = true := by decide

-- Compute the common device ceiling on a fixed device set; this assumes a
-- single counting period, not an interpretation of how devices are retired.
def withinLimits (registered active : Nat) := registered ≤ 6 ∧ active ≤ 2

theorem independentCeilings :
    withinLimits 6 2 ∧ ¬ withinLimits 7 2 ∧ ¬ withinLimits 6 3 := by
  unfold withinLimits
  decide

end BaiduMatrix
