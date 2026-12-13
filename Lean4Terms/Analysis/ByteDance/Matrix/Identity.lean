import Lean4Terms.Corporations.ByteDance.Trae.CN.IdentityUpgrade.Observed20261213Hfa00b984.Migration
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Access
import Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.Identity

open Lean4Terms.Corporations.ByteDance.Trae.CN.IdentityUpgrade.Observed20261213Hfa00b984.Migration
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Services.Effective20261125H4aa7e86f.Access
open Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
open Lean4Terms.Domains.Portfolio

-- A common phone did not identify a unique account in the older two-account cohort.
inductive Edition where | basic | professional deriving DecidableEq

def oldKey (phone : Nat) (e : Edition) := (phone, e)

-- The next steps require a successful migration for the selected account on both sides.
def canPool (p : Profile) (developerSame : Bool) :=
  eligible p && developerId developerSame == .shared &&
    liteId p.phone p.samePrincipal p.migrated == .shared

def ready : Profile := ⟨true, true, true, true, false⟩

theorem witness :
    oldKey 1 .basic ≠ oldKey 1 .professional ∧
    canPool ready true = true ∧ canPool ready false = false ∧
    canPool {ready with businessHistory := true} true = false ∧
    liteId false true true = .legacy ∧ liteId true false true = .unresolved ∧
    developerBinding true false = false := by decide

theorem conditions (p : Profile) (same : Bool) :
    canPool p same = true ↔
    p.phone ∧ p.migrated ∧ p.samePrincipal ∧ p.rollout ∧ ¬p.businessHistory ∧ same := by
  simp [canPool, eligible, developerId, liteId]
  grind

-- Shared-account request, completion and device features are separate observations.
-- Do not promote a possible freeze to definite deletion or loss of every feature.
def fileAccess (sharedClosed applied losesSession : Bool) :=
  workspaceLogin sharedClosed (applied && losesSession)

theorem earlyLoss (applied loses : Bool) :
    fileAccess false applied loses = false ↔ applied ∧ loses := by
  simp [fileAccess, workspaceLogin]

theorem independentFeature (active : Bool) :
    deviceGate false active = true ∧ deviceGate true active = active := by simp [deviceGate]

theorem statusBoundary :
    statusLoss .shared true true = some true ∧ statusLoss .shared true false = some false ∧
    statusLoss .separate true true = some false ∧ statusLoss .unresolved true true = none ∧
    fileAccess true false false = false := by decide

end Lean4Terms.Analysis.ByteDance.Matrix.Identity
