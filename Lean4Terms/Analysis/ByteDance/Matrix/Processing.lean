import Lean4Terms.Analysis.ByteDance.Matrix.Ledger
import Lean4Terms.Corporations.ByteDance.Trae.CN.RemoteSessions.Observed20261213Hb53802ff.Session
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.Processing

open Lean4Terms.Corporations.ByteDance.Trae.CN.RemoteSessions.Observed20261213Hb53802ff.Session
open Lean4Terms.Domains.Portfolio

open Lean4Terms.Analysis.ByteDance.Matrix.Ledger

-- A scheduled privacy rule can be tested prospectively. Keep "may use"
-- distinct from actual training and from an unconditional obligation to train.

-- Strong reading of the general data class vs exception-preserving reading.
def possibleTraining (date : Nat) (r : Record) (withinGeneral ready limited carve : Bool) :=
  newPrivacy date && withinGeneral && ready && !limited && !(carve && trainingExcluded r)

theorem divergence (date : Nat) (r : Record) (included ready limited : Bool) :
    (possibleTraining date r included ready limited false ∧
      ¬possibleTraining date r included ready limited true) ↔
    20261216 ≤ date ∧ included ∧ ready ∧ ¬limited ∧ (r = .code ∨ r = .configuration) := by
  simp [possibleTraining, newPrivacy, trainingExcluded]
  grind

-- Domain-specific exception keeps every otherwise admissible nonrepository use.
theorem conservative (d : Nat) (r : Record) (a b c : Bool) :
    possibleTraining d r a b c true =
    (possibleTraining d r a b c false && !trainingExcluded r) := by
  simp [possibleTraining]

-- Data at the two association edges are different even where the UI combines
-- balances. Whether a consumption detail exposes an entitlement is a bridge.
def tension (date : Nat) (bothLinks sameRecord persisted : Bool) :=
  newPrivacy date && newLite date && bothLinks && sameRecord && persisted

theorem persistenceBoundary (d : Nat) (l same saved : Bool) :
    tension d l same saved ↔ 20261218 ≤ d ∧ l ∧ same ∧ saved := by
  simp [tension, newPrivacy, newLite]
  grind

-- Deletion concerns the agent session, not independently uploaded copies.
def surviving (r : Record) (sessionDeleted localCopy : Bool) :=
  localCopy || !(sessionDeleted && expresslyErased r)

theorem sessionBoundary (r : Record) (listed : expresslyErased r) (copy : Bool) :
    surviving r true copy = copy := by simp [surviving, listed]

-- An assistant memory is a different storage class. Simultaneous loss requires
-- a provenance bridge or another erasure rule, independently of session deletion.
def assistantCopy (date : Nat) (stored sameRecord : Bool) :=
  newPrivacy date && stored && !sameRecord

theorem residual (d : Nat) (stored same : Bool) :
    (¬surviving .chat true false ∧ assistantCopy d stored same) ↔
    20261216 ≤ d ∧ stored ∧ ¬same := by
  simp [surviving, expresslyErased, assistantCopy, newPrivacy]
  grind

-- CD01–02: separate copies after explicit export, not a shared drive by default.
inductive CopyRoute where | localProject | syncFolder | sentInChat
  deriving DecidableEq

def liteCopy (route : CopyRoute) (transfer : Bool) :=
  match route with
  | .localProject => false
  | .syncFolder => transfer
  | .sentInChat => true

theorem survivingCopy (route : CopyRoute) (sent : Bool) :
    surviving .code true (liteCopy route sent) ↔
    route = .sentInChat ∨ (route = .syncFolder ∧ sent) := by
  cases route <;> cases sent <;> decide

-- CD01, CD03–04 and CX03. Take a separately saved file. Time is measured
-- in complete retention days since a single confirmed drive deletion. Exclude
-- new uploads, additional deletions and any independently removed copies.
inductive FileEvent where
  | untouched | localOnly | confirmed (restoredAt : Option Nat)
  deriving DecidableEq

def restored (age : Nat) (atDay : Option Nat) : Bool :=
  atDay.any fun d => d < 30 && d ≤ age

-- Value refers to recovery by this user, not physical erasure. A local
-- filesystem deletion supplies neither a cloud receipt nor a trash timestamp.
def retrievable (copy closed : Bool) (age : Nat) (e : FileEvent) : Option Bool :=
  if !copy || closed then some false else
  match e with
  | .untouched => some true
  | .localOnly => none
  | .confirmed r => some (decide (age < 30) || restored age r)

theorem afterBothDeletes (route : CopyRoute) (sent closed : Bool)
    (age : Nat) (r : Option Nat) :
    (¬surviving .code true false ∧
      retrievable (liteCopy route sent) closed age (.confirmed r) = some true) ↔
    (route = .sentInChat ∨ (route = .syncFolder ∧ sent)) ∧ ¬closed ∧
      (age < 30 ∨ ∃ d, r = some d ∧ d < 30 ∧ d ≤ age) := by
  cases route <;> cases r <;>
    simp [surviving, expresslyErased, retrievable, liteCopy, restored] <;> grind

-- Equality of drive providers supplies no evidence of cloud login history.
theorem distinctOrigins :
    liteCopy .sentInChat false ∧
    ¬Lean4Terms.Domains.Portfolio.usedCloud .localPhone ∧
    Lean4Terms.Domains.Portfolio.usedCloud .laterCloudUse ∧
    retrievable true false 29 (.confirmed none) = some true ∧
    retrievable true false 30 (.confirmed none) = some false ∧
    retrievable true false 50 (.confirmed (some 29)) = some true ∧
    retrievable true false 50 (.confirmed (some 30)) = some false ∧
    retrievable true true 1 (.confirmed none) = some false ∧
    retrievable true false 50 .localOnly = none := by decide

theorem witness :
    ¬possibleTraining 20261213 .code true true false false ∧
    possibleTraining 20261216 .code true true false false ∧
    ¬possibleTraining 20261216 .code true true false true ∧
    possibleTraining 20261216 .chat true true false true ∧
    ¬tension 20261218 true false true ∧ tension 20261218 true true true ∧
    assistantCopy 20261216 true false ∧ surviving .code true true ∧ ¬surviving .code true false := by decide

end Lean4Terms.Analysis.ByteDance.Matrix.Processing
