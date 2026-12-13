import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Domains.Refunds

-- The policy supplies the counted minutes. No rounding or eligibility is inferred.
def belowTwoHours (minutes : Nat) : Prop := minutes < 120

end Lean4Terms.Domains.Refunds
