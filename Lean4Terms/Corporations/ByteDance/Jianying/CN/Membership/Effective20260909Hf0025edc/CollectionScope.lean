import Lean4Terms.Domains.Settlement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.CollectionScope
open Lean4Terms.Semantics

-- F09, F13–14. Candidate schedule, with cancellation winning a tie.
def keeps (b : Billing) (standing : Bool) : Bool :=
  b.enrolled < b.cancel && (standing || b.order < b.cancel)

def readings (b : Billing) : AgreementAcross :=
  if b.wellTimed then
    compareViews [.ofBool (keeps b true), .ofBool (keeps b false)]
  else .missing

-- F11. Compare two exact offsets. No inference from the expiry date alone.
def reminder (cal : Calendar) (unit : Clock) (sent : Nat) (c : Collection) : Support :=
  if !c.valid then .absent else
    match c.debit.bind (distance cal unit sent) with
    | none => .absent
    | some n => .ofBool (n == if unit == .elapsedHours then 120 else 5)

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.CollectionScope
