import Lean4Terms.Analysis.ByteDance.Matrix.Identity
import Lean4Terms.Analysis.ByteDance.Volcengine.Recovery
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.Exit

open Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
open Lean4Terms.Domains.Portfolio

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Recovery
open Lean4Terms.Analysis.ByteDance.Matrix.Identity

-- A history predicate survives the loss of a login method. CX02 is stronger than
-- a check limited to current binding or registration via the cloud.
def nowOnly (bound closed : Bool) := !bound || closed

theorem historyGap (o : Origin) (bound closed : Bool) :
    (nowOnly bound closed = true ∧ priorClose o closed = false) ↔
      usedCloud o ∧ ¬bound ∧ ¬closed := by
  simp [nowOnly, priorClose]
  grind

def empty : Resources := ⟨false, false, false, false, false⟩

theorem witness :
    keepsCloudCredential (liteId true true true) true true = some false ∧
    nowOnly false false = true ∧ priorClose .laterCloudUse false = false ∧
    priorClose .localPhone false = true ∧ clean .cloudRegistration empty = true ∧
    clean .cloudRegistration {empty with roles := true} = false ∧
    clean .laterCloudUse {empty with roles := true} = true := by decide

-- A particular personal cloud account, not every account in the portfolio.
-- Ordinary account is independent of the personal Doubao-linked one.
def mayReturn (o : Origin) (s : Account) := priorClose o (s.phase == .closed)

theorem cloudBarrier (es : List Event) (t : Account)
    (ok : execute (step residual) (failed .ordinary) es = some t) :
    run residual (delayed .ordinary) = some (failed .ordinary) ∧
    mayReturn .cloudRegistration t = false ∧ mayReturn .laterCloudUse t = false ∧
    mayReturn .localPhone t = true := by
  obtain ⟨path, ⟨phase, _⟩, _⟩ := reachableTrap .ordinary es t ok
  exact ⟨path, by simp [mayReturn, phase, priorClose, usedCloud]⟩

theorem alternatives :
    execute (step residual) (failed .ordinary) [] = some (failed .ordinary) ∧
    (run normal (delayed .ordinary ++ retry ++ finish)).map (mayReturn .laterCloudUse) =
      some true ∧
    (run {residual with assistedExit := true}
      (delayed .ordinary ++ [.restore] ++ retry ++ finish)).map (mayReturn .cloudRegistration) =
      some true := by decide

-- Whether CX01 includes the LK01 association is disputed. Start before linking.
-- 'release' is a hypothetical platform action limited to termination.
inductive Action where
  | link | clearOthers | dropQuota | release | cancel
  deriving DecidableEq

structure State where
  paired : Bool := false
  otherClear : Bool := false
  quotaLink : Bool := true
  terminated : Bool := false
  deriving DecidableEq

def change (broad help : Bool) (s : State) (e : Action) : State :=
  if s.terminated then s else
  match e with
  | .link => { s with paired := true }
  | .clearOthers => { s with otherClear := true }
  | .dropQuota => { s with quotaLink := false }
  | .release => if help then { s with paired := false } else s
  | .cancel =>
    { s with terminated := clearance broad s.paired (s.otherClear && !s.quotaLink) }

def play (broad help : Bool) (s : State) (xs : List Action) :=
  xs.foldl (change broad help) s

def linked : State := change true false {} .link

theorem permanent (xs : List Action) (s : State) (on : s.paired) (live : ¬s.terminated) :
    (play true false s xs).paired ∧ ¬(play true false s xs).terminated := by
  induction xs generalizing s with
  | nil => exact ⟨on, live⟩
  | cons a xs ih =>
    change (play true false (change true false s a) xs).paired ∧
      ¬(play true false (change true false s a) xs).terminated
    apply ih <;> cases a <;> simp_all [change, clearance]

theorem exactEscape (broad help : Bool) :
    (∃ xs, (play broad help linked xs).terminated = true) ↔ ¬broad ∨ help := by
  constructor
  · rintro ⟨xs, h⟩
    cases broad <;> cases help <;> simp
    exact (permanent xs linked rfl (by decide)).2 h
  · intro h
    refine ⟨[.clearOthers, .dropQuota, .release, .cancel], ?_⟩
    cases broad <;> cases help <;> first | decide | simp at h

-- Proposed atomic exception at exit. Does not supply a free-standing unlink action.
def closeOnly (s : State) (exit : Bool) :=
  if exit && s.otherClear && !s.quotaLink then {s with terminated := true} else s

theorem repair (s : State) (exit : Bool) (live : ¬s.terminated) :
    (closeOnly s exit).paired = s.paired ∧
    ((closeOnly s exit).terminated = true ↔ exit ∧ s.otherClear ∧ ¬s.quotaLink) ∧
    (¬exit → closeOnly s exit = s) := by
  simp [closeOnly]
  split <;> simp_all <;> grind

end Lean4Terms.Analysis.ByteDance.Matrix.Exit
