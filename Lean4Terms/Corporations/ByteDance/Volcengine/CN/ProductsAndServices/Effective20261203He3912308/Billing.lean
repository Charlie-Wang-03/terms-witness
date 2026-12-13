import Lean4Terms.Domains.Cloud.Account

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing

open Lean4Terms.Domains.Cloud

-- VP 2.2–2.5. Only listed instruments in the default order. A distinct settlement
-- or a valid conflicting paper agreement must be resolved before using this order.
inductive Instrument where
  | supplement | order | work | special | sla | agreement | rule
  deriving DecidableEq, Repr

def rank : Instrument → Nat
  | .supplement => 0
  | .order => 1
  | .work => 2
  | .special => 3
  | .sla => 4
  | .agreement => 5
  | .rule => 6

-- VP 3.4, 3.8. One usage, one posting. Stopping does not erase incurred costs.
def unposted (s : Account) := s.used.isSome && s.posted.isNone

def charge (s : Account) : Account :=
  { s with posted := some s.now, cash := s.cash - 1, debt := s.cash == 0 }

-- VP 12.7. Only for the same covered customer content, without a retention exception.
def term (specificDays : Option Nat) := specificDays.getD 15

def hold (stop purge : Nat) (specificDays : Option Nat) :=
  stop + term specificDays ≤ purge

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing
