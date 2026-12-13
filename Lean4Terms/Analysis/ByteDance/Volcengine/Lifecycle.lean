import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Withdrawal.Updated20240511H5c6febe8.Funds
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.ExitBalance
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle

open Lean4Terms.Domains.Cloud
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.Withdrawal.Updated20240511H5c6febe8.Funds

-- Alternative readings and environmental facts, not defaults inferred from silence.
structure Policy where
  complaint : Bool := false  -- qualifying dispute arises during this attempt
  accrue : Bool := false       -- pending metering counts at inspection
  autoExit : Bool := true      -- failure releases quiet restriction
  assistedExit : Bool := false -- provider can separately restore after failure
  alternate : Bool := false    -- an independently authenticated payment actually exists
  advanceWaiver : Bool := false -- designated coupon only, not a cash balance
  agreed : Bool := false       -- specific agreement about the coupon
  confirmedRefund : Bool := false -- all product-specific eligibility facts checked
  refundToCash : Bool := true
  deriving DecidableEq, Repr

def normal : Policy := {}
def residual : Policy := { autoExit := false }
def amended (p : Policy) : Policy := { p with accrue := true }

def ordinaryChecks (p : Policy) (s : Account) :=
  s.prepared && s.plan == .none && !s.refundDue && !s.debt && s.cash == 0 &&
    (!s.coupon || p.agreed)

def passes (p : Policy) (s : Account) :=
  ordinaryChecks p s && !(p.accrue && unposted s)

-- Failure ends the request. A surviving restriction is an alternative interpretation,
-- not a claim about the backend. Restore changes the restriction, not identity or debt.
def failedStep (p : Policy) (s : Account) : Event → Option Account
  | .restore => grant p.assistedExit { s with phase := .active }
  | .wait n => grant (n > 0) { s with now := s.now + n }
  | .login => grant (p.autoExit && identityReady s) { s with session := true }
  | .settle => grant (access s && s.debt) { s with debt := false }
  | .externalPay => grant (p.alternate && s.debt) { s with debt := false }
  | .request => grant (access s && !s.debt) { s with phase := .preparing }
  | .ban => grant (s.kind == .linked && s.upstream == .clear)
      { s with upstream := .blocked, session := false }
  | .petition => grant (s.upstream == .blocked) { s with upstream := .pending }
  | .decideAppeal ok => grant (s.upstream == .pending)
      { s with upstream := if ok then .clear else .blocked }
  | .freeze => grant (s.cloud == .clear) { s with cloud := .blocked, session := false }
  | .appeal => grant (s.kind == .ordinary && s.cloud == .blocked) { s with cloud := .pending }
  | .resolve ok => grant (s.cloud == .pending)
      { s with cloud := if ok then .clear else .blocked }
  | _ => none

def working (s : Account) := s.phase == .active && access s

def step (p : Policy) (s : Account) (e : Event) : Option Account :=
  if s.phase == .failed then failedStep p s e
  else if s.phase == .closed then none
  else if s.phase == .fresh then
    match e with
    | .register k => some { s with phase := .active, kind := k, session := true }
    | _ => none
  else match e with
  | .register _ => none
  | .addPeer => grant (!s.peer) { s with peer := true }
  | .addChild => grant (working s && !s.child) { s with child := true }
  | .identify => grant (working s && !s.verified && !s.verifying) { s with verifying := true }
  | .verify ok => grant s.verifying { s with verifying := false, verified := ok }
  | .fund => grant (working s && !s.debt) { s with cash := s.cash + 1 }
  | .activate plan =>
      grant (working s && s.verified && s.plan == .none && s.stopped.isNone &&
        !s.debt && plan != .none && (plan == .metered || s.cash > 0))
        { s with plan, cash := if plan == .prepaid then s.cash - 1 else s.cash }
  | .consume => grant (working s && s.plan == .metered && s.used.isNone)
      { s with used := some s.now }
  | .release => grant (working s && (s.plan == .metered ||
        (s.plan == .prepaid && p.confirmedRefund)))
      { s with stopped := some s.now, plan := .none, refundDue := s.plan == .prepaid }
  | .post => grant (unposted s) (charge s)
  | .refund => grant s.refundDue
      { s with refundDue := false, cash := if p.refundToCash then s.cash + 1 else s.cash }
  | .withdraw => grant (working s && available s > 0) { s with cash := s.cash - available s }
  | .gift => grant (working s && !s.coupon) { s with coupon := true }
  | .waive => grant (s.phase == .preparing && access s && s.coupon) { s with coupon := false }
  | .prepare => grant (working s && !s.verifying) { s with prepared := true }
  | .request => grant (working s && s.prepared && !s.debt)
      { s with phase := .preparing, coupon := s.coupon && !p.advanceWaiver }
  | .cancel => grant (s.phase == .preparing && access s) { s with phase := .active }
  | .submit => grant (s.phase == .preparing && access s)
      { s with phase := .reviewing, attempts := s.attempts + 1, notified := false }
  | .inspect => grant (s.phase == .reviewing)
      (if passes p s then
        { s with phase := .quiet, session := false, since := s.now, coupon := false }
       else { s with phase := .active, notified := true })
  | .wait n => grant (n > 0 && (s.phase != .quiet || s.now + n ≤ s.since + 45))
      { s with now := s.now + n }
  | .fail => grant (s.phase == .quiet && s.debt) { s with phase := .failed, session := false }
  | .finish => grant (s.phase == .quiet && !s.debt && s.since + 45 ≤ s.now)
      { s with phase := .closed, child := false }
  | .interrupt => grant (s.phase == .quiet && p.complaint) { s with phase := .active }
  | .login => grant (s.phase != .quiet && identityReady s) { s with session := true }
  | .settle => grant (working s && s.debt) { s with debt := false }
  | .externalPay => grant (p.alternate && s.debt) { s with debt := false }
  | .restore => none
  | .ban | .petition | .decideAppeal _ | .freeze | .appeal | .resolve _ =>
      failedStep p s e

def act (p : Policy) (a : Actor) (s : Account) (e : Event) :=
  if a == actor e then step p s e else none

def run (p : Policy) := execute (step p) {}
def enrolled (k : Owner) : List Event := [.register k, .identify, .verify true]
def consumeOnce (k : Owner) :=
  enrolled k ++ [.fund, .activate .metered, .consume, .wait 1, .release]
def filing : List Event := [.prepare, .request, .submit, .inspect]
def disputed (k : Owner) := consumeOnce k ++ [.withdraw] ++ filing
def delayed (k : Owner) := disputed k ++ [.wait 12, .post, .fail]
def retry : List Event := [.login, .settle, .request, .submit, .inspect]
def finish : List Event := [.wait 45, .finish]

def failed (k : Owner) : Account :=
  { kind := k, phase := .failed, verified := true, used := some 0, posted := some 13,
    stopped := some 1, debt := true, now := 13, since := 1, prepared := true, attempts := 1 }

theorem witness :
    run normal (delayed .ordinary) = some (failed .ordinary) ∧
    run residual (delayed .linked) = some (failed .linked) := by decide

theorem failureReachable (k : Owner) (p : Policy) (h : p.accrue = false) :
    run p (delayed k) = some (failed k) := by
  cases p
  simp only at h
  subst_vars
  cases k <;> rfl

end Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
