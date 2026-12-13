import Lean4Terms.Analysis.ByteDance.Matrix.Ledger
import Lean4Terms.Analysis.ByteDance.Matrix.Exit
import Lean4Terms.Analysis.ByteDance.Volcengine.Dependencies
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
import Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.Cascade

open Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
open Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
open Lean4Terms.Domains.Portfolio

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Dependencies
open Lean4Terms.Analysis.ByteDance.Matrix.Identity
open Lean4Terms.Analysis.ByteDance.Matrix.Exit
open Lean4Terms.Analysis.ByteDance.Matrix.Ledger

inductive Resource where
  | doubao | feishu | linkedCloud | ordinaryCloud | developer | lite | device
  | deviceOffline | originalSocial | independentCopy
  deriving DecidableEq

-- Loss through this credential only. The same actor has an explicitly mapped
-- login at each of these endpoints. Local copies and origin identities differ.
def affected (dev lite : Login) : Resource → Option Bool
  | .doubao | .feishu | .linkedCloud | .device => some true
  | .ordinaryCloud | .originalSocial | .independentCopy => some false
  | .deviceOffline => some (!deviceGate false false)
  | .developer => forPrincipal dev true
  | .lite => forPrincipal lite true

def closureSet (d l : Login) (assets : List Resource) :=
  assets.filter (fun r ↦ affected d l r == some true)

theorem impact (d l : Login) (assets : List Resource) (r : Resource) :
    r ∈ closureSet d l assets ↔ r ∈ assets ∧ affected d l r = some true := by
  simp [closureSet]

-- Status change on application (FP02) does not imply successful global closure.
-- Suppose the synced effect disables the sole linked login and no other route
-- pays the debt. The ordinary principal is outside this credential's scope.
def frozenOnRequest (s : Account) (applyAtOnce : Bool) :=
  s.kind == .linked && statusLoss .shared true applyAtOnce == some true

def pressure (s : Account) (immediate alternative : Bool) :=
  frozenOnRequest s immediate ∧ ¬cloudGate s ∧ ¬alternative

theorem pressureBoundary (now alt : Bool) :
    pressure (failed .linked) now alt ↔ now ∧ ¬alt := by
  cases now <;> cases alt <;>
    simp [pressure, frozenOnRequest, statusLoss, forPrincipal,
      cloudGate, failed, Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink.ready]

-- A closed historical account can require a second action, independently of
-- the shared-account balance check. "Prompt" denotes the observed decision.
def finished (o : Origin) (r : Resources) (cloudDone prompt returned : Bool) :=
  clean o r && priorClose o cloudDone && (!prompt || returned)

theorem secondVisit (o : Origin) (r : Resources) (c b : Bool) :
    (finished o r c false b ∧ ¬finished o r c true b) ↔
    clean o r ∧ priorClose o c ∧ ¬b := by
  simp [finished, and_assoc]
  grind

-- A local voluntary waiver need not clear the separate shared-account gate.
def balance (units : Nat) (waive : Bool) := (decide (units = 0) || waive, decide (units = 0))

theorem separateGates (n : Nat) (w : Bool) :
    balance n w = (true,false) ↔ n > 0 ∧ w := by
  simp [balance]
  grind

theorem witness :
    (play true false linked [.dropQuota]).paired ∧
    ¬(play true false linked [.dropQuota]).quotaLink ∧
    run normal (delayed .linked) = some (failed .linked) ∧
    closureSet .shared .legacy [.feishu,.linkedCloud,.ordinaryCloud,.developer,.lite,
      .device,.deviceOffline,.originalSocial,.independentCopy] = [.feishu,.linkedCloud,.developer,.device] ∧
    affected .separate .unresolved .lite = none ∧
    frozenOnRequest (failed .ordinary) true = false ∧
    finished .laterCloudUse empty true true true ∧
    ¬finished .laterCloudUse empty true true false ∧
    balance 1 true = (true,false) := by decide

end Lean4Terms.Analysis.ByteDance.Matrix.Cascade
