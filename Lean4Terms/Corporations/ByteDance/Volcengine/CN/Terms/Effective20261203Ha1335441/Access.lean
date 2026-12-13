import Lean4Terms.Domains.Cloud.Account

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access

open Lean4Terms.Domains.Cloud

-- VT 1.4.3. A power, independent of whether it is exercised.
def dormantPower (months : Nat) (usable : Bool) := 12 ≤ months ∧ usable = false

def identityReady (s : Account) :=
  s.cloud == .clear && (s.kind == .ordinary || s.upstream == .clear)

-- A cloud restriction and a Doubao identity sanction are different objects of appeal.
def access (s : Account) := identityReady s && s.session

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Access
