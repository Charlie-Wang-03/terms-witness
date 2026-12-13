import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Backup

-- W05–07, W21–22. Same copying act in use. Other clearances treated separately.
abbrev compliant (copies : Nat) (soleBackup notices : Bool) :=
  copies = 1 ∧ soleBackup = true ∧ notices = true
abbrev barred (law otherWriting agreementCounts : Bool) (n : Nat) (b c : Bool) :=
  law = false ∧ otherWriting = false ∧
  ¬ (agreementCounts = true ∧ compliant n b c)

end Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Backup
