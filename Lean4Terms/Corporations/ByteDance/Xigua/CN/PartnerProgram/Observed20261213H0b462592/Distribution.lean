import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution


inductive Outlet where
  | douyin | xigua | toutiao
  deriving DecidableEq

-- O03. Eligible route and successful publication fixed by the caller.
def sent (skip : Bool) (o : Outlet) := o != .douyin || !skip

-- O04. Track future eligibility on this publication only.
def retained (skip hidden : Bool) (o : Outlet) :=
  sent skip o && !(hidden && o == .douyin)

end Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution
