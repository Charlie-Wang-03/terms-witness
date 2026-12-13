import Lean4Terms.Domains.Finite
import Lean4Terms.Analysis.Tencent.Backup
import Lean4Terms.Analysis.Tencent.Chats

namespace Lean4Terms.Analysis.Tencent.Rulebook

open Lean4Terms.Domains.Finite
open Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Backup
open Lean4Terms.Corporations.Tencent.WeChat.CN.License.Observed20261211H1c2f271f.Chats

def backup (name : String) (counts : Option Bool) (writing : Bool) (dropWriting : Bool := false) : Sample :=
  { name, readings := ["Tencent/Backup", "Tencent/Chats"]
    controlOnly := dropWriting
    assumptions := s!"One copy during use, backup only, notices intact. No legal exception. Agreement counts as writing={counts}, other writing={writing}. Deliberately omit that exception={dropWriting}."
    introSteps := [⟨"W04", "initial", "trigger", "user", true⟩]
    positions := [
      ⟨"W05", .permit, "user", "copy", "software", "inUse", decide (compliant 1 true true)⟩,
      ⟨"W16", .permit, "user", "copy", "serviceData", "inUse", true⟩,
      ⟨"W21", .forbid, "user", "copy", "software", "inUse",
        counts.map fun b => decide (barred false (writing && !dropWriting) b 1 true true)⟩] }

-- Deliberately defective extraction: forget a known separate writing in W21.
def missingException := backup "omittedWritingControl" false true true

def recovery (name : String) (exported : Bool) (returned : Option Bool) : Sample :=
  { name, readings := ["Tencent/Chats"]
    assumptions := s!"After uninstall. Software backup and retained server data. Readable chat export={exported}, server returns data={returned}. Access is a research objective."
    introSteps := [⟨"W08", "initial", "trigger", "user", true⟩]
    edges := [
      ⟨"W16", "trigger", "archive", "user", exported⟩,
      ⟨"W16", "archive", "read", "user",
        decide (available {onlyApp with chatExport := exported, exportReadable := true})⟩,
      ⟨"W18", "trigger", "read", "provider",
        returned.map fun b => decide (available {onlyApp with serverReturn := b})⟩]
    goals := [⟨"W08", "read", "user"⟩] }

def licensing (name : String) (separate : Option Bool) : Sample :=
  { name, readings := ["Tencent/Backup"]
    assumptions := s!"Same software, personal noncommercial use, one device. Probe third-party licensing. Separate written authority specifically including delegation={separate}."
    introSteps := [⟨"W04", "initial", "trigger", "user", true⟩]
    grants := [
      ⟨"W04", "owner", "user", "software", true, false⟩,
      ⟨"W22", "owner", "user", "software", separate, separate⟩]
    demands := [⟨"W22", "owner", "user", "thirdParty", "software"⟩] }

def samples : List Sample := [
  backup "separateWriting" false false, backup "agreementCounts" true false,
  backup "otherWriting" false true, missingException, backup "unresolvedWriting" none false,
  recovery "onlySoftware" false false, recovery "withExport" true false,
  recovery "withReturn" false true, recovery "unknownReturn" false none,
  licensing "baseLicense" false, licensing "ownClearance" true, licensing "noEvidence" none]

end Lean4Terms.Analysis.Tencent.Rulebook
