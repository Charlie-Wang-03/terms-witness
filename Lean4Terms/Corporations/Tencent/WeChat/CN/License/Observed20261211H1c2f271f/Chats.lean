import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Chats

-- W08, W15–18. Evaluate possible recovery paths after uninstall, not actual retention.
structure Copies where
  appBackup : Bool
  chatExport : Bool
  exportReadable : Bool
  serverRetained : Bool
  serverReturn : Bool

abbrev available (c : Copies) :=
  (c.chatExport = true ∧ c.exportReadable = true) ∨
  (c.serverRetained = true ∧ c.serverReturn = true)

def onlyApp : Copies := ⟨true, false, false, true, false⟩

end Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Chats
