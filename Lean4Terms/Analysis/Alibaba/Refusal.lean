import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Refusal

namespace Lean4Terms.Analysis.Alibaba.Refusal

open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Refusal

theorem witness : exempt 0 true ∧ ¬ exitRoute 0 (-1) ∧ revised 0 (-1) ∧
    exitRoute (-1) (-1) := by decide

theorem difference (s r : Int) (hr : r < 0) :
    (exempt s true ∧ ¬ exitRoute s r) ↔ s = 0 := by
  simp [exempt, exitRoute, hr]
  omega

theorem limits (s r : Int) :
    (exitRoute s r → revised s r) ∧ (revised s r → exempt s true) := by
  simp [exitRoute, revised, exempt]
  omega

end Lean4Terms.Analysis.Alibaba.Refusal
