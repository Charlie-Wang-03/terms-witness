import Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink

namespace Lean4Terms.Analysis.ByteDance.CloudLink

open Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink

theorem witness :
    let s : State := ⟨true,true,true⟩
    ¬ ready s true false ∧ ready s false false ∧
    closeCloud s ≠ closeBoth s ∧ (closeBoth s).ordinary = true := by
  simp [ready, closeCloud, closeBoth]

theorem asymmetric (s : State) : closeCloud s ≠ closeBoth s ↔ s.personal = true := by
  cases s
  simp [closeCloud, closeBoth]

theorem reopening : ¬ relink 44 false ∧ ¬ relink 45 false ∧ relink 45 true := by
  unfold relink
  decide

-- Expose the blocker before confirming an irreversible request.
theorem repair (s : State) (active : s.personal = true) (r d : Bool) :
    ¬ ready s r d ↔ s.linked = true ∧ (r = true ∨ d = true) := by
  unfold ready
  grind

end Lean4Terms.Analysis.ByteDance.CloudLink
