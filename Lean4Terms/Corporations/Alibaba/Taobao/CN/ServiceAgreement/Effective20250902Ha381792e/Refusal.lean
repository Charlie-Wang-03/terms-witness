import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Refusal

-- T16, T17, T22. Day of effect is day zero. A single final stop, no resumption.
abbrev exempt (stop : Int) (objects : Bool) := objects = true ∧ stop ≤ 0
abbrev exitRoute (stop refusal : Int) := stop < 0 ∧ refusal < 0
abbrev revised (stop refusal : Int) := stop ≤ 0 ∧ refusal ≤ 0

end Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Refusal
