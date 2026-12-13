import Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Retention

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing

-- Identical data, service ended, successful uninterrupted quiet period, no
-- exception. Purge at the retention boundary is sequenced after the hold expires.
def compatible (stop quiet : Nat) (special : Option Nat) (last : Nat) :=
  ∃ purge, hold stop purge special ∧ quiet ≤ purge ∧ purge ≤ quiet + last

def sameTrace (s : Account) (last : Nat) :=
  ∃ stop, s.stopped = some stop ∧ s.phase = .quiet ∧ compatible stop s.since none last

def q : Account :=
  { phase := .quiet, verified := true, used := some 0, posted := some 1, now := 1,
    stopped := some 1, since := 1, attempts := 1, prepared := true }

theorem window (stop quiet last : Nat) (special : Option Nat) :
    compatible stop quiet special last ↔ stop + term special ≤ quiet + last := by
  unfold compatible hold
  constructor
  · rintro ⟨_, h, _, b⟩
    exact Nat.le_trans h b
  · intro h
    exact ⟨quiet + last, h, Nat.le_add_right _ _, Nat.le_refl _⟩

theorem witness :
    run normal (consumeOnce .ordinary ++ [.post] ++ filing) = some q ∧
    sameTrace q 44 ∧ ¬ sameTrace q 0 ∧ ¬ compatible 1 1 (some 46) 45 := by
  refine ⟨rfl, ?_⟩
  simp [sameTrace, q, window, term]

-- A day strictly inside the quiet interval suffices even under the open-end reading.
theorem noDefaultCollision (stop quiet : Nat) (order : stop ≤ quiet) :
    compatible stop quiet none 44 := by
  rw [window]
  simp [term]
  omega

theorem immediateConflict (stop quiet : Nat) :
    ¬ compatible stop quiet none 0 ↔ quiet < stop + 15 := by
  simp [window, term]

-- A failed request shortens the interval. Two readings of whether the purge
-- deadline accelerates must not be conflated.
theorem failedAttempt :
    run normal (delayed .ordinary) = some (failed .ordinary) ∧
    ¬ compatible 1 1 none 12 ∧ compatible 1 1 none 44 ∧
    compatible 1 1 (some 45) 45 ∧ ¬ compatible 1 1 (some 45) 44 := by
  refine ⟨rfl, ?_⟩
  simp [window, term]

-- Classification of a particular personal record after final closure. Distinct
-- from customer content. If another obligation applies its details remain open.
inductive Treatment where
  | erase | anonymize | retain
  deriving DecidableEq

def disposition (exception : Bool) (action : Treatment) : Lean4Terms.Truth :=
  if exception then .unknown else if action == .retain then .no else .yes

theorem exceptionBoundary :
    disposition false .erase = .yes ∧ disposition false .anonymize = .yes ∧
    disposition false .retain = .no ∧ disposition true .retain = .unknown := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end Lean4Terms.Analysis.ByteDance.Volcengine.Retention
