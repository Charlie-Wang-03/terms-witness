import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Orders

-- T09–11, T26. One order formed during the agreement. Scope: no contrary rule.
abbrev discharged (ground closed : Bool) := ground = true ∧ closed = true
abbrev historical (ended demand : Bool) := ended = true ∧ demand = true
abbrev outstanding (ended demand ground closed : Bool) :=
  historical ended demand ∧ ¬ discharged ground closed

end Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Orders
