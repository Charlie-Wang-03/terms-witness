import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.DoubaoQuota.Observed20261213H5ebcae1c.Quota


inductive Usage where
  | seed | other | media
  deriving DecidableEq

inductive Source where
  | subscription | credits | insufficient
  deriving DecidableEq

-- TL02–04. Unit charge already converted at the applicable rate. No partial split.
def source (u : Usage) (linked valid : Bool) (amount reserve credits : Nat) : Source :=
  if u == .seed && linked && valid && amount ≤ reserve then .subscription
  else if amount ≤ credits then .credits else .insufficient

end Lean4Terms.Corporations.ByteDance.Trae.CN.DoubaoQuota.Observed20261213H5ebcae1c.Quota
