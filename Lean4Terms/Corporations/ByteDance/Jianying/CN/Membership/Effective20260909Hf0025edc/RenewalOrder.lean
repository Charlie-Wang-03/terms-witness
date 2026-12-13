import Lean4Terms.Foundations.Semantics
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.PriceNotice

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder

-- F appendix §§3,6,7. Scope of survival, not a prediction of settlement.
def survives (standing : Bool) (mandate order cancel : Nat) : Prop :=
  mandate < cancel ∧ (standing ∨ order < cancel)

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder
