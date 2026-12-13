import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.ExitBalance

-- VE §2. Snapshot just before initiation. Other requirements held satisfied.
def eligible (unused debt deal : Bool) : Prop :=
  deal ∨ (unused = false ∧ debt = false)
def forfeited (unused filed : Bool) : Prop := unused ∧ filed

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.ExitBalance
