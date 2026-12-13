import Lean4Terms.Analysis.ByteDance.Matrix.Cascade
import Lean4Terms.Analysis.ByteDance.Matrix.Processing
import Lean4Terms.Analysis.ByteDance.Matrix.Distribution
import Lean4Terms.Analysis.ByteDance.Matrix.OfficeFlow
import Lean4Terms.Domains.Finite
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
import Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution

namespace Lean4Terms.Analysis.ByteDance.Matrix.Rulebook

open Lean4Terms.Domains.Finite
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
open Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
open Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution

open Lean4Terms.Analysis.ByteDance.Matrix
open Lean4Terms.Analysis.ByteDance.Matrix.Identity

def ids (ks : List String) := ks.map ("ByteDance/Matrix/" ++ ·)

-- Evaluate after a voluntary link. Require a path through the actual grant,
-- clearing of the other bindings and the applicable termination predicate.
def association (broad : Bool) (release : Option Bool) : Sample :=
  let s := Exit.play broad false Exit.linked [.clearOthers, .dropQuota]
  let released := Exit.change broad true s .release
  { name := s!"paired{broad}{release.getD false}{release.isSome}"
    readings := ids ["Credentials","Merge","Application", if broad then "BindingWide" else "BindingNarrow", "Quota", "Plans"]
    assumptions := s!"Eligible migrated adult confirms pairing. Other gates open. Target is eligibility, not backend completion. Includes benefits link={broad}. Separate platform release={release}. Conditional application of the cancellation notice."
    introSteps := [
      ⟨"LK01","initial","eligible","service", canPool ready true⟩,
      ⟨"LK01","eligible","trigger","holder", Exit.linked.paired⟩]
    edges := [
      ⟨"CX01","trigger","cleared","holder",s.otherClear⟩,
      ⟨"TL04","cleared","quotaOff","holder",!s.quotaLink⟩,
      ⟨"CX01","quotaOff","exitEligible","holder",(Exit.change broad false s .cancel).terminated⟩,
      ⟨"CX01","quotaOff","released","provider",release⟩,
      ⟨"CX01","released","exitEligible","holder",(Exit.change broad true released .cancel).terminated⟩]
    goals := [⟨"CX01","exitEligible","holder"⟩] }

-- A strong permission interpretation is tested, not asserted. The date-gated
-- general class and the explicit exclusion are instantiated independently.
def training (date : Nat) (carve : Bool) : Sample :=
  { name := s!"repository{date}{carve}"
    readings := ids [if carve then "RepositoryCarve" else "RepositoryBroad"]
    assumptions := s!"Same code, general may-use read as permission if applicable, no opt-out, safety prerequisites met. Date {date}, carve-out={carve}."
    introSteps := [⟨"TS01","initial","trigger","holder",true⟩]
    positions := [
      ⟨"TPC01",.permit,"provider","train","code","session",
        Processing.possibleTraining date .code true true false carve⟩,
      ⟨"TS01",.forbid,"provider","train","code","session",true⟩] }

-- Shared plan variable: 0 stops, 1 sends only to Douyin, 2 sends to Xigua
-- and Toutiao, 3 sends to all three. Hold the eligible submission fixed.
def distribution (skip extra : Bool) : Sample :=
  let w := { Distribution.base with restricted := true, extra := extra }
  let plan := if sent skip .douyin then 3 else 2
  let both := Distribution.covered w .xigua && Distribution.covered w .toutiao
  { name := s!"distribution{skip}{extra}", readings := ids ["Outlets"]
    assumptions := s!"Fixed post, one restricted component. Skip Douyin={skip}, independent destination rights={extra}. Conflict is with the selected delivery plan."
    introSteps := [⟨"O02","initial","trigger","holder",true⟩]
    domain := [0,1,2,3]
    duties := [⟨"O03",true,[plan]⟩, ⟨"H04",true,if both then [0,1,2,3] else [0,1]⟩] }

def onward (other : Option Bool) : Sample :=
  { name := s!"component{other.isSome}{other.getD false}"
    readings := ids ["Outlets","Generation"]
    assumptions := s!"One licensed commercial component in term. Strict component reading. Separate delegation authority={other}. No automatic propagation from the finished work."
    introSteps := [⟨"H03","initial","trigger","holder",true⟩]
    grants := [⟨"H09","owner","editor","component",true,false⟩,
      ⟨"H08","owner","editor","component",other,other⟩,
      ⟨"D23","editor","platform","component",true,true⟩]
    demands := [⟨"D23","owner","platform","partner","component"⟩] }

def task (off : Bool) : Sample :=
  let p := OfficeFlow.linkedOffice
  let s := OfficeFlow.run p [.createInFeishu, .chooseDocument, .authorize, .stopMemory]
  let next := if off then OfficeFlow.move p s .disable else s
  { name := s!"connector{off}", readings := ids ["Office"]
    assumptions := s!"Same personal file, real selection, external authority and instruction. Memory off. Connector disabled={off}."
    introSteps := [⟨"FP01","initial","drive","holder",s.drive⟩,
      ⟨"G07","drive","selected","holder",s.selected⟩,
      ⟨"MI02","selected","trigger","holder",!s.memoryOn⟩]
    edges := [⟨"GA02","trigger","credential","service",next.key⟩,
      ⟨"GA01","credential","outbound","service",OfficeFlow.maySend p next⟩]
    goals := [⟨"GA01","outbound","holder"⟩] }

open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle

-- Counterfactual duty to revisit the Lite portal. Customer already cleared
-- projects and cloud roles. Initial payment failure is reachable from signup.
def cloud (auto prompt : Bool) : Sample :=
  let p := {normal with autoExit := auto}
  let closed := (run p (delayed .ordinary ++ retry ++ finish)).any (fun s ↦ s.phase == .closed)
  { name := s!"priorCloud{auto}{prompt}"
    readings := ids ["CloudHistory","TwoGates"] ++
      (["Registration","Contract","Metering","Ready","Quiet","PostedOnly",
        if auto then "Exit" else "Residual"].map ("ByteDance/Volcengine/" ++ ·))
    assumptions := s!"Prior cloud registration. delayed ordinary, no external payment or unlock. Login resumes={auto}, second visit required={prompt}. Target clears only the historical prerequisite."
    introSteps := [⟨"VC01","initial","trigger","delayed",run p (delayed .ordinary) == some (failed .ordinary)⟩]
    edges := [
      ⟨"VC03","trigger","cloudClosed","provider",closed⟩,
      ⟨"CX02","cloudClosed","return","holder",prompt⟩,
      ⟨"CY02","return","cleared","holder",
        Cascade.finished .cloudRegistration Exit.empty closed prompt true⟩,
      ⟨"CX02","cloudClosed","cleared","holder",
        Cascade.finished .cloudRegistration Exit.empty closed prompt false⟩]
    goals := [⟨"CX02","cleared","holder"⟩] }

def samples :=
  ([true,false].flatMap fun b ↦ [some true,some false,none].map (association b)) ++
  ([20261213,20261216].flatMap fun d ↦ [true,false].map (training d)) ++
  ([true,false].flatMap fun s ↦ [true,false].map (distribution s)) ++
  ([true,false].flatMap fun a ↦ [true,false].map (cloud a)) ++
  [some true,some false,none].map onward ++ [true,false].map task

end Lean4Terms.Analysis.ByteDance.Matrix.Rulebook
