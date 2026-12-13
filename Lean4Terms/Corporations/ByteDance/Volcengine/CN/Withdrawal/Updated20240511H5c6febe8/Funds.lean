import Lean4Terms.Domains.Cloud.Account

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Withdrawal.Updated20240511H5c6febe8.Funds

open Lean4Terms.Domains.Cloud

-- VW, VG. Nonnegative amount, expressed in an arbitrary common currency unit.
def liquid (cash frozen arrears invoices reserve : Nat) :=
  cash - frozen - arrears - invoices - reserve

-- One live metered instance configured to reserve one unit; no credit or frozen funds.
def available (s : Account) :=
  liquid s.cash 0 (if s.debt then 1 else 0) 0 (if s.plan == .metered then 1 else 0)

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Withdrawal.Updated20240511H5c6febe8.Funds
