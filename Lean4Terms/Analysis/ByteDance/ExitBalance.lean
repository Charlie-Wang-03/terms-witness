import Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.ExitBalance

namespace Lean4Terms.Analysis.ByteDance.ExitBalance

open Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.ExitBalance

theorem witness : ¬ eligible true false false ∧ forfeited true true ∧
    eligible true false true ∧ ¬ eligible false true false := by
  simp [eligible, forfeited]

theorem gap (u d a f : Bool) :
    (¬ eligible u d a ∧ forfeited u f) ↔ u = true ∧ f = true ∧ a = false := by
  unfold eligible forfeited
  grind

-- Under the ordinary no-deal reading, initiation and completion have
-- different consequences. Waiver on completion cannot fund a prior clearance.
theorem repair (u d f : Bool) :
    ¬ (forfeited u f ∧ eligible u d false) := by
  unfold forfeited eligible
  grind

-- Preflight with an explicit choice to release unused rights, never debt.
theorem preflight (u d consent : Bool) :
    eligible (u && !consent) d false ↔
    d = false ∧ (u = false ∨ consent = true) := by
  simp [eligible]; grind

end Lean4Terms.Analysis.ByteDance.ExitBalance
