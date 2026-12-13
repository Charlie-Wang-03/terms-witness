import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Orders

namespace Lean4Terms.Analysis.Alibaba.Orders

open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Orders

theorem witness : discharged true true ∧ historical true true ∧
    ¬ outstanding true true true true ∧ outstanding true true true false := by decide

theorem narrow (e d g c : Bool) :
    ¬ (discharged g c ∧ outstanding e d g c) ∧
    (¬ discharged g c → (outstanding e d g c ↔ historical e d)) := by
  unfold outstanding
  grind

end Lean4Terms.Analysis.Alibaba.Orders
