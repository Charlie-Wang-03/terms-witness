import Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Recovery

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access

def outcome (p : Policy) (es : List Event) :=
  (run p es).map fun s ↦ (s.phase, s.attempts, s.debt, s.now)

-- The earlier local model starts in failed, not in quiet. This identifies a real
-- prefix of the joint model for its starting state and both of its lock parameters.
theorem witness :
    run residual (delayed .linked) = some (failed .linked) ∧
    QuietBill.tick 12 true = .failed ∧
    QuietBill.run true false 2 = .failed ∧ QuietBill.run false false 2 = .filed ∧
    outcome normal (delayed .linked ++ retry ++ finish) = some (.closed, 2, false, 58) := by
  decide

theorem retryBothKinds (k : Owner) :
    outcome normal (delayed k ++ retry ++ finish) = some (.closed, 2, false, 58) := by
  cases k <;> rfl

-- Explicitly discharged alternatives. Outside payment clears the debt but does
-- not supply the credential required to file again.
theorem assisted :
    outcome { residual with assistedExit := true }
      (delayed .ordinary ++ [.restore, .login, .settle] ++ filing ++ finish) =
      some (.closed, 2, false, 58) ∧
    outcome { residual with alternate := true } (delayed .linked ++ [.externalPay]) =
      some (.failed, 1, false, 13) ∧
    run { residual with alternate := true } (delayed .linked ++ [.externalPay, .request]) =
      none := by decide

def isolated (s : Account) := s.phase = .failed ∧ s.session = false

theorem residualStep (p : Policy) (s t : Account) (e : Event)
    (locked : p.autoExit = false) (noHelp : p.assistedExit = false)
    (h : isolated s) (ok : step p s e = some t) :
    isolated t ∧ (p.alternate = false → t.debt = s.debt) := by
  obtain ⟨hf, hs⟩ := h
  cases e <;> simp [step, hf, failedStep, grant, locked, noHelp, access, hs] at ok
  all_goals simp only [isolated]; grind

-- No finite sequence of any length, including appeals and arbitrary waiting,
-- escapes this region while both routes for lifting the restriction are absent.
theorem residualInvariant (p : Policy) (es : List Event) (s t : Account)
    (locked : p.autoExit = false) (noHelp : p.assistedExit = false)
    (h : isolated s) (ok : execute (step p) s es = some t) :
    isolated t ∧ (p.alternate = false → t.debt = s.debt) := by
  induction es generalizing s with
  | nil =>
    simp [execute] at ok
    subst t
    exact ⟨h, fun _ ↦ rfl⟩
  | cons e es ih =>
    cases hx : step p s e with
    | none => simp [execute, hx] at ok
    | some mid =>
      have a := residualStep p s mid e locked noHelp h hx
      have b := ih mid a.1 (by simpa [execute, hx] using ok)
      exact ⟨b.1, fun ha ↦ (b.2 ha).trans (a.2 ha)⟩

theorem reachableTrap (k : Owner) (es : List Event) (t : Account)
    (ok : execute (step residual) (failed k) es = some t) :
    run residual (delayed k) = some (failed k) ∧ isolated t ∧ t.debt = true := by
  have h := residualInvariant residual es (failed k) t rfl rfl ⟨rfl, rfl⟩ ok
  exact ⟨failureReachable k residual rfl, h.1, h.2 rfl⟩

-- A successful petition restores the identity, not the separate cloud lock.
theorem independentBarriers :
    run normal (delayed .linked ++ [.ban, .login]) = none ∧
    run normal (delayed .linked ++ [.ban, .petition, .decideAppeal false, .login]) = none ∧
    run residual (delayed .linked ++ [.ban, .petition, .decideAppeal true, .login]) = none ∧
    outcome normal (delayed .linked ++ [.ban, .petition, .decideAppeal true] ++ retry ++ finish)
      = some (.closed, 2, false, 58) ∧
    outcome normal (delayed .ordinary ++ [.freeze, .appeal, .resolve true] ++ retry ++ finish)
      = some (.closed, 2, false, 58) := by decide

-- A user-only trace starting from a banned linked identity cannot restore itself.
def banned (s : Account) :=
  isolated s ∧ s.kind = .linked ∧ s.upstream ≠ .clear

theorem noUnilateralRetry (es : List Event) (s t : Account)
    (h : banned s) (user : ∀ e ∈ es, actor e = .holder)
    (ok : execute (step normal) s es = some t) : banned t := by
  induction es generalizing s with
  | nil => simp [execute] at ok; exact ok ▸ h
  | cons e es ih =>
    have owner := user e (by simp)
    cases hx : step normal s e with
    | none => simp [execute, hx] at ok
    | some mid =>
      apply ih mid _ (fun a ha ↦ user a (by simp [ha])) (by simpa [execute, hx] using ok)
      obtain ⟨⟨hf, hs⟩, hk, hu⟩ := h
      cases e <;> simp [actor, step, hf, failedStep, normal, grant, access, hs,
        identityReady, hk, hu] at owner hx
      all_goals simp only [banned, isolated]; grind

def denied : Account := { failed .linked with upstream := .blocked }

theorem repeatedDenial (n : Nat) :
    run normal (delayed .linked ++ [.ban]) = some denied ∧ banned denied ∧
    execute (step normal) denied (List.replicate n [.petition, .decideAppeal false]).flatten =
      some denied := by
  refine ⟨rfl, by simp [banned, isolated, denied, failed], ?_⟩
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, List.flatten_cons]
    exact ih

-- CloudLink.ready is a projection only. Not every debt-free account can log in.
theorem readinessGap :
    CloudLink.ready ⟨true, true, true⟩ false false ∧
    QuietBill.run true true 2 = .filed ∧
    step { residual with alternate := true } { failed .linked with debt := false }
      .request = none := by
  exact ⟨by simp [CloudLink.ready], rfl, rfl⟩

end Lean4Terms.Analysis.ByteDance.Volcengine.Recovery
