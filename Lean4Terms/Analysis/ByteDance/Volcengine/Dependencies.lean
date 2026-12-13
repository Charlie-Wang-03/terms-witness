import Lean4Terms.Analysis.ByteDance.Volcengine.Recovery

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Dependencies

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Recovery
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access

-- Request initiated via Doubao: this is its linked-cloud prerequisite, not
-- acceptance of an upstream application. A distinct peer is not a substitute.
def cloudGate (s : Account) :=
  CloudLink.ready ⟨s.upstream == .clear, s.kind == .linked, s.peer⟩ (s.plan != .none) s.debt

def relinkGate (s : Account) :=
  s.kind = .linked ∧ s.upstream = .clear ∧
    CloudLink.relink (s.now - s.since) (s.phase == .closed)

theorem witness :
    ¬ cloudGate (failed .linked) ∧ cloudGate (failed .ordinary) ∧
    ¬ relinkGate { failed .linked with now := 58 } ∧
    ∃ t, run normal (delayed .linked ++ retry ++ finish) = some t ∧ relinkGate t := by
  refine ⟨by simp [cloudGate, failed, CloudLink.ready],
    by simp [cloudGate, failed, CloudLink.ready],
    by simp [relinkGate, failed, CloudLink.relink], ?_⟩
  let t := { failed .linked with
    phase := .closed, now := 58, attempts := 2, since := 13, debt := false }
  exact ⟨t, rfl,
    by simp [t, relinkGate, failed, CloudLink.relink]⟩

-- Exact, path-relative minimal conditions. Pay-only assistance is arbitrary.
def trap (p : Policy) (k : Owner) :=
  run p (delayed k) = some (failed k) ∧
    ∀ es t, execute (step p) (failed k) es = some t → isolated t

theorem minimalTrap (p : Policy) (k : Owner) :
    trap p k ↔ p.accrue = false ∧ p.autoExit = false ∧ p.assistedExit = false := by
  constructor
  · rintro ⟨h, all⟩
    refine ⟨?_, ?_, ?_⟩
    · cases hp : p.accrue
      · rfl
      · have rejected : run p (delayed k) = none := by
          cases p
          simp only at hp
          subst_vars
          cases k <;> rfl
        rw [rejected] at h
        contradiction
    · cases hx : p.autoExit
      · rfl
      · have a := all [.login] { failed k with session := true } (by
          simp [execute, step, failedStep, failed, identityReady, hx, grant])
        exact Bool.noConfusion a.2
    · cases hx : p.assistedExit
      · rfl
      · have a := all [.restore] { failed k with phase := .active } (by
          simp [execute, step, failedStep, failed, hx, grant])
        exact Phase.noConfusion a.1
  · rintro ⟨ha, hx, hr⟩
    exact ⟨failureReachable k p ha, fun es t ok ↦
      (residualInvariant p es (failed k) t hx hr ⟨rfl, rfl⟩ ok).1⟩

theorem dropEach :
    trap residual .linked ∧ ¬ trap (amended residual) .linked ∧
    ¬ trap normal .linked ∧ ¬ trap { residual with assistedExit := true } .linked ∧
    trap { residual with alternate := true } .linked := by
  simp [minimalTrap, residual, amended, normal]

-- An appeal channel is not an undertaking to restore. Cloud review applies
-- to the ordinary identity here; the linked identity uses petition.
theorem distinctAppeals :
    run normal (delayed .linked ++ [.ban, .appeal]) = none ∧
    run normal (delayed .ordinary ++ [.freeze, .petition]) = none ∧
    run normal (delayed .ordinary ++ [.freeze, .appeal, .resolve false, .login]) = none ∧
    run normal (delayed .linked ++ [.ban, .petition, .decideAppeal true, .login]) =
      some { failed .linked with session := true } := by decide

-- VP 11.2: days overdue and working days overdue are separate inputs. Monetary
-- expression is the numerator in 1/10000 units at constant principal, before rounding.
def penaltyUnits (principal elapsed : Nat) := principal * 5 * elapsed

def terminationPower (overdue : Bool) (workdays : Nat) := overdue = true ∧ 30 < workdays

theorem clockSensitivity :
    penaltyUnits 10000 45 = 2250000 ∧
    ¬ terminationPower true 30 ∧ terminationPower true 31 ∧
    ¬ terminationPower false 45 := by
  simp [penaltyUnits, terminationPower]

theorem timeAlone (elapsed : Nat) (h : 31 ≤ elapsed) :
    ∃ a b, a ≤ elapsed ∧ b ≤ elapsed ∧
      ¬ terminationPower true a ∧ terminationPower true b := by
  exact ⟨30, 31, by omega, h, by simp [terminationPower], by simp [terminationPower]⟩

end Lean4Terms.Analysis.ByteDance.Volcengine.Dependencies
