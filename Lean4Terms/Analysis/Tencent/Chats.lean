import Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Chats

namespace Lean4Terms.Analysis.Tencent.Chats

open Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Chats

theorem witness : onlyApp.appBackup = true ∧ ¬ available onlyApp ∧
    available { onlyApp with serverReturn := true } ∧
    available { onlyApp with chatExport := true, exportReadable := true } := by decide

theorem independent (c : Copies) (v : Bool) :
    available { c with appBackup := v } ↔ available c := by rfl

theorem noReturn (c : Copies) (h : c.serverReturn = false) :
    available c ↔ c.chatExport = true ∧ c.exportReadable = true := by
  simp [available, h]

end Lean4Terms.Analysis.Tencent.Chats
