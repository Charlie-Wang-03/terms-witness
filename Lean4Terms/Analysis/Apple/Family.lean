import Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Family

namespace Lean4Terms.Analysis.Apple.Family

open Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Family

theorem witness : billCopy 100 30 ∧ organizerCharge 100 30 = 70 ∧
    lossScenario true false true ∧ lossScenario true false false ∧
    ¬ billCopy 100 100 := by decide

theorem receiptBoundary (price credit : Nat) :
    billCopy price credit ↔ credit < price := by
  unfold billCopy organizerCharge
  omega

-- A cost warning targeted exactly to a payer exposed to this departure risk.
abbrev warning (p c : Nat) (independentAccess : Bool) :=
  c < p ∧ independentAccess = false

theorem completeWarning (p c : Nat) (i : Bool) :
    warning p c i ↔ billCopy p c ∧ lossScenario true i true := by
  simp [warning, receiptBoundary, lossScenario]

end Lean4Terms.Analysis.Apple.Family
