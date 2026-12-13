import Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Inspection

open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Withdrawal.Updated20240511H5c6febe8.Funds
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703

def blocked : Account :=
  { phase := .active, session := true, verified := true, used := some 0, now := 1,
    stopped := some 1, notified := true, prepared := true, attempts := 1 }

def completed (p : Policy) (es : List Event) :=
  (run p es).map fun s ↦ (s.phase, s.debt, s.cash, s.attempts)

theorem witness :
    run (amended normal) (disputed .ordinary) = some blocked ∧
    completed (amended normal)
      (disputed .ordinary ++ [.post, .settle] ++ filing ++ finish) =
      some (.closed, false, 0, 2) ∧
    completed normal (consumeOnce .linked ++ [.post] ++ filing ++ finish) =
      some (.closed, false, 0, 1) := by decide

-- Compare identical use. Releasing the reserve is distinct from settling the bill.
theorem cashOrder :
    run normal (enrolled .ordinary ++ [.fund, .activate .metered, .withdraw]) = none ∧
    (run normal (consumeOnce .ordinary ++ [.withdraw, .post])).map Account.debt =
      some true ∧
    (run normal (consumeOnce .ordinary ++ [.post])).map Account.debt = some false ∧
    run normal (consumeOnce .ordinary ++ [.post, .withdraw]) = none := by decide

theorem newRejections (p : Policy) (s : Account) :
    (passes p s = true ∧ passes (amended p) s = false) ↔
      ordinaryChecks p s = true ∧ p.accrue = false ∧ unposted s = true := by
  simp [passes, ordinaryChecks, amended]
  grind

-- Closed region for a conservative inspection. No postable use enters quiet.
def safe (s : Account) :=
  s.phase = .quiet → s.debt = false ∧ unposted s = false

theorem safeStep (p : Policy) (s t : Account) (e : Event)
    (h : safe s) (ok : step (amended p) s e = some t) : safe t := by
  have inspect : passes (amended p) s = true → s.debt = false ∧ unposted s = false := by
    simp [passes, amended, ordinaryChecks]
    grind
  have prev : s.phase = .quiet → s.debt = false ∧ unposted s = false := h
  unfold step at ok
  split at ok
  · cases e <;> simp [failedStep, grant] at ok
    all_goals unfold safe; grind
  · split at ok
    · contradiction
    · split at ok
      · cases e <;> simp at ok
        all_goals unfold safe; grind
      · cases e <;> simp [grant, failedStep, working, charge] at ok
        all_goals simp only [safe, unposted] at prev inspect ok ⊢; grind

theorem noDelayedFailure (p : Policy) (es : List Event) (s t : Account)
    (h : safe s) (ok : execute (step (amended p)) s es = some t) :
    safe t ∧ step (amended p) t .fail = none := by
  have invariant : safe t := by
    induction es generalizing s with
    | nil => simp [execute] at ok; exact ok ▸ h
    | cons e es ih =>
      cases hx : step (amended p) s e with
      | none => simp [execute, hx] at ok
      | some mid =>
        exact ih mid (safeStep p s mid e h hx) (by simpa [execute, hx] using ok)
  refine ⟨invariant, ?_⟩
  by_cases q : t.phase = .quiet
  · simp [step, grant, q, (invariant q).1]
  · simp [step, failedStep, grant, q]

theorem repair (p : Policy) (es : List Event) (s : Account)
    (ok : run (amended p) es = some s) : step (amended p) s .fail = none :=
  (noDelayedFailure p es {} s (by simp [safe]) ok).2

-- No additional access or ability to spend, withdraw, or release is granted.
theorem unchanged (p : Policy) (s : Account) (e : Event)
    (h : e ≠ .inspect ∨ unposted s = false) :
    step (amended p) s e = step p s e := by
  cases e <;> try rfl
  simp [step, failedStep, amended, passes, ordinaryChecks, h.resolve_left (by simp)]

-- The inspection outcome follows the assembled checks, including the billing reading.
theorem inspectionLaw (p : Policy) (s : Account) (review : s.phase = .reviewing) :
    (step p s .inspect).map Account.phase = some .quiet ↔ passes p s = true := by
  cases h : passes p s <;> simp [step, review, grant, h]

-- Equal clock values have an order. Processing completion first leaves an
-- unresolved obligation in the abstract ledger, not authority to charge it.
theorem boundaryRace :
    completed normal (disputed .ordinary ++ [.wait 45, .post, .fail]) =
      some (.failed, true, 0, 1) ∧
    (run normal (disputed .ordinary ++ finish)).map unposted = some true ∧
    run normal (disputed .ordinary ++ finish ++ [.post]) = none ∧
    run normal (disputed .ordinary ++ [.wait 44, .finish]) = none := by decide

theorem childAndPeer :
    let start := enrolled .linked ++ [.addChild, .addPeer] ++ filing
    let q : Account := { phase := .quiet, kind := .linked, child := true, peer := true,
                         prepared := true, verified := true, attempts := 1 }
    run normal start = some q ∧ act normal .otherRoot q .login = none ∧
    act normal .child q .login = none ∧ act normal .holder q .login = none ∧
    step normal q .cancel = none ∧ step normal q (.activate .metered) = none ∧
    (run normal (start ++ finish)).map (fun t ↦ (t.child, t.peer)) = some (false, true) ∧
    (CloudLink.closeCloud ⟨true, true, true⟩).ordinary = true := by decide

theorem interruption :
    run normal (enrolled .ordinary ++ filing ++ [.interrupt]) = none ∧
    completed { normal with complaint := true }
      (enrolled .ordinary ++ filing ++ [.interrupt]) = some (.active, false, 0, 1) ∧
    completed { normal with complaint := true }
      (enrolled .ordinary ++ filing ++ finish) = some (.closed, false, 0, 1) := by decide

-- Two reachable review states. The only difference is an unreported unit
-- of earlier consumption. All posted records and account fields agree.
def reviewTrace (use : Bool) : List Event :=
  enrolled .ordinary ++ [.fund, .activate .metered] ++
    (if use then [.consume] else []) ++
    [.wait 1, .release, .withdraw, .prepare, .request, .submit]

def pending (use : Bool) : Account :=
  { blocked with phase := .reviewing, notified := false, used := if use then some 0 else none }

def visible (s : Account) := { s with used := none }

theorem indistinguishable :
    run normal (reviewTrace true) = some (pending true) ∧
    run normal (reviewTrace false) = some (pending false) ∧
    visible (pending true) = visible (pending false) ∧
    passes normal (pending false) = true ∧ passes normal (pending true) = true ∧
    passes (amended normal) (pending false) = true ∧
    passes (amended normal) (pending true) = false := by decide

-- Any deterministic gate using only that observation must either delay
-- the clean account or miss the late charge on this pair.
theorem missingSignal (gate : Account → Bool) :
    gate (visible (pending false)) = false ∨ gate (visible (pending true)) = true := by
  rw [indistinguishable.2.2.1]
  cases gate (visible (pending false)) <;> simp

-- One reliable extra bit suffices for the proposed rule on the entire domain.
def preflight (p : Policy) (view : Account) (outstanding : Bool) :=
  ordinaryChecks p view && !outstanding

theorem sufficientSignal (p : Policy) (s : Account) :
    preflight p (visible s) (unposted s) = passes (amended p) s := by
  simp [preflight, visible, ordinaryChecks, passes, amended]

end Lean4Terms.Analysis.ByteDance.Volcengine.Inspection
