import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.PriceNotice

-- Hours on one clock, five days represented by 120 h for this scenario.
def timely (reminder charge : Nat) : Prop := reminder + 120 = charge
def informed (price charge lead : Nat) : Prop := price + lead ≤ charge

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.PriceNotice
