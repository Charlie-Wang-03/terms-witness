import Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Backup

namespace Lean4Terms.Analysis.Tencent.Backup

open Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Backup

theorem witness : compliant 1 true true ∧ barred false false false 1 true true ∧
    ¬ barred false false true 1 true true ∧ barred false false true 2 true true := by
  decide

-- Proposed explicit recognition changes the ban only for the narrow backup category.
theorem exactChange (law other b c : Bool) (n : Nat) :
    (barred law other false n b c ∧ ¬ barred law other true n b c) ↔
    law = false ∧ other = false ∧ compliant n b c := by
  simp [barred]
  grind

end Lean4Terms.Analysis.Tencent.Backup
