import Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill

namespace Lean4Terms.Analysis.ByteDance.DelayedBillRelinking

open Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill

-- Same linked account, same attempt. Here completion requires reaching closed.
-- No restart or human intervention in this trace.
def available (age : Nat) (s : Stage) := relink age (decide (s = .closed))

theorem witness : available 45 (tick 45 false) ∧ ¬ available 45 (tick 45 true) := by
  simp [available, relink, tick]

theorem elapsedInsufficient (age : Nat) (h : 45 ≤ age) :
    available age (tick age false) ∧ ¬ available age (tick age true) := by
  simp [available, relink, tick, h, Nat.not_lt.mpr h]

end Lean4Terms.Analysis.ByteDance.DelayedBillRelinking
