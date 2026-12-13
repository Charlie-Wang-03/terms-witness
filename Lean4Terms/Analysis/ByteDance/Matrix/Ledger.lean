import Lean4Terms.Analysis.ByteDance.Matrix.Identity
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
import Lean4Terms.Corporations.ByteDance.Trae.CN.DoubaoQuota.Observed20261213H5ebcae1c.Quota
import Lean4Terms.Corporations.ByteDance.Trae.CN.Renewal.Observed20261213H51afb206.Renewal
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.Ledger

open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
open Lean4Terms.Corporations.ByteDance.Trae.CN.DoubaoQuota.Observed20261213H5ebcae1c.Quota
open Lean4Terms.Corporations.ByteDance.Trae.CN.Renewal.Observed20261213H51afb206.Renewal
open Lean4Terms.Domains.Portfolio

open Lean4Terms.Analysis.ByteDance.Matrix.Identity

-- An integer unit is fixed after conversion. Exclude refunds, expiry during a request
-- and partial billing. No balance is inferred from the higher displayed tier.
structure Wallet where
  reserve : Nat
  ordinary : Nat
  deriving DecidableEq

def charge (u : Usage) (linked valid : Bool) (cost : Nat) (w : Wallet) : Option Wallet :=
  match source u linked valid cost w.reserve w.ordinary with
  | .subscription => some {w with reserve := w.reserve - cost}
  | .credits => some {w with ordinary := w.ordinary - cost}
  | .insufficient => none

theorem conserved (u : Usage) (l v : Bool) (c : Nat) (w z : Wallet)
    (ok : charge u l v c w = some z) :
    w.ordinary + w.reserve = z.ordinary + z.reserve + c := by
  simp [charge, source] at ok
  split at ok <;> simp_all <;> grind

-- A successful unlink removes TL priority. Exactly when does the same request
-- move from the member allowance into the independently pooled credits?
theorem shift (u : Usage) (v : Bool) (cost a left right : Nat) :
    (source u true v cost a (pooled left right) = .subscription ∧
     source u false v cost a (pooled left right) = .credits) ↔
     u = .seed ∧ v ∧ cost ≤ a ∧ cost ≤ left + right := by
  simp [source, pooled]
  grind

-- Same two Seed calls, valid balances and prices fixed in both orders.
-- Each call fits the allowance alone. No split across funding sources.
def pair (w : Wallet) (a b : Nat) : Option Wallet :=
  (charge .seed true true a w).bind (charge .seed true true b)

theorem orderBoundary (w : Wallet) (a b : Nat)
    (left : a ≤ w.reserve) (right : b ≤ w.reserve) :
    (pair w a b = none ∧ (pair w b a).isSome) ↔
      w.reserve < a + b ∧ a ≤ w.ordinary ∧ w.ordinary < b := by
  simp [pair, charge, source, left, right]
  grind

theorem orderWitness (n : Nat) :
    pair ⟨n + 2, pooled n 1⟩ (n + 1) (n + 2) = none ∧
    pair ⟨n + 2, pooled n 1⟩ (n + 2) (n + 1) = some ⟨0, 0⟩ := by
  simp [pair, charge, source, pooled] <;> grind

def dues (lite dev stopLite stopDev : Bool) :=
  (mandate lite stopLite, mandate dev stopDev)

theorem stillRenewing (l r stop : Bool) :
    (dues l r true stop = (false, true)) ↔ r ∧ ¬stop := by simp [dues, mandate]

theorem hiddenPair (a b balance extra : Nat) (lower : b ≤ a) (paid : 0 < extra) :
    level a b = level a 0 ∧ pooled balance 0 < pooled balance extra ∧
    dues true true true false ≠ dues true false true false := by
  simp [level, pooled, dues, mandate]
  omega

-- BQ01–02 are local to a creative task. There is no conversion edge here from
-- a separate creation pack to the IDE.
def packAvailable (valid : Bool) (units : Nat) := valid && units > 0

theorem witness :
    canPool ready true ∧
    charge .seed true true 2 ⟨2, pooled 1 1⟩ = some ⟨0, 2⟩ ∧
    charge .seed false true 2 ⟨2, pooled 1 1⟩ = some ⟨2, 0⟩ ∧
    charge .seed true true 2 ⟨1, 1⟩ = none ∧
    charge .media true true 2 ⟨2, 0⟩ = none ∧
    packAvailable true 2 ∧ charge .seed true false 2 ⟨2, 0⟩ = none ∧
    dues true true true false = (false, true) ∧ level 2 1 = level 2 0 := by decide

-- Time is measured as a local calendar date in YYYYMMDD. These constants come
-- from explicit effective dates, never inferred from the observation timestamp.
def newPrivacy (date : Nat) := decide (20261216 ≤ date)
def newLite (date : Nat) := decide (20261218 ≤ date)

-- Pre-announced LP01, restricted to a channel that can already have charged.
def extended (d : Nat) (late charged : Bool) := newLite d && late && charged

theorem possibleLate :
    ¬extended 20261213 true true ∧ extended 20261218 true true ∧
    ¬extended 20261218 true false ∧ ¬mandate true true := by decide

theorem staggered (d : Nat) :
    (newPrivacy d ∧ ¬newLite d) ↔ 20261216 ≤ d ∧ d < 20261218 := by
  simp [newPrivacy, newLite]

theorem dated :
    ¬newPrivacy 20261213 ∧ ¬newLite 20261213 ∧
    newPrivacy 20261216 ∧ ¬newLite 20261217 ∧ newLite 20261218 := by decide

end Lean4Terms.Analysis.ByteDance.Matrix.Ledger
