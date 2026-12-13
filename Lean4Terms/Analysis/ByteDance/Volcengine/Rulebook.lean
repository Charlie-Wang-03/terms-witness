import Lean4Terms.Domains.Finite
import Lean4Terms.Analysis.ByteDance.Volcengine.Retention
import Lean4Terms.Analysis.ByteDance.Volcengine.Recovery

namespace Lean4Terms.Analysis.ByteDance.Volcengine.Rulebook

open Lean4Terms.Domains.Finite
open Lean4Terms.Domains.Cloud
open Lean4Terms.Analysis.ByteDance.Volcengine.Lifecycle
open Lean4Terms.Analysis.ByteDance.Volcengine.Retention
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing

def readings (specific : List String) :=
  (["Registration", "Contract", "Metering", "Ready", "PostedOnly", "Quiet"] ++
    specific).map ("ByteDance/Volcengine/" ++ ·)

-- Preserve the event arguments and a primary norm for each step. The full
-- inventory and controllers are in the corresponding transitions table.
def program (es : List Event) := es.map fun e => (reprStr e, match e with
  | .register _ => "VR01"
  | .identify => "VI01"
  | .verify _ => "VI02"
  | .fund => "VM01"
  | .activate _ => "VP01"
  | .consume => "VP03"
  | .wait _ => "VH04"
  | .release => "VP04"
  | .withdraw => "VW01"
  | .prepare => "VE06"
  | .request => "VE02"
  | .submit => "VH02"
  | .inspect => "VE01"
  | .post => "VP05"
  | .fail => "VC01"
  | _ => "")

-- Macro edges replay the existing event programs, starting at registration.
def recovery (name reading : String) (p : Policy) : Sample :=
  let f := failed .ordinary
  let a := {f with phase := Phase.active}
  let login := {f with session := true}
  let restored := {a with session := true}
  let paid := {login with debt := false}
  let paidAfter := {restored with debt := false}
  { name, readings := readings [reading]
    assumptions := s!"Ordinary personal account. delayed .ordinary to day 13, same identity, no new sanction or external payment. autoExit={p.autoExit}, assistedExit={p.assistedExit}. Target is request, not completion."
    introSteps := [⟨"VC01", "initial", "trigger", "delayed",
                    run p (delayed .ordinary) == some f⟩]
    program := program (delayed .ordinary)
    edges := [
      ⟨"VC03", "trigger", "session", "holder", step p f .login == some login⟩,
      ⟨"VH04", "trigger", "restored", "provider", step p f .restore == some a⟩,
      ⟨"VC03", "restored", "restoredSession", "holder", step p a .login == some restored⟩,
      ⟨"VP04", "session", "paid", "holder", step p login .settle == some paid⟩,
      ⟨"VP04", "restoredSession", "paidAfter", "holder", step p restored .settle == some paidAfter⟩,
      ⟨"VC03", "paid", "request", "holder",
        step p paid .request == some {paid with phase := Phase.preparing}⟩,
      ⟨"VC03", "paidAfter", "request", "holder",
        step p paidAfter .request == some {paidAfter with phase := Phase.preparing}⟩]
    goals := [⟨"VC03", "request", "holder"⟩] }

local instance (s d : Nat) (sp : Option Nat) : Decidable (hold s d sp) := by
  unfold hold
  infer_instance

def purge (name : String) (last : Nat) (special : Option Nat) : Sample :=
  let days := List.range 46
  { name, readings := readings (if last == 0 then ["Preserve", "Immediate"] else ["Preserve"])
    assumptions := s!"Same customer content. consumeOnce .ordinary, post, filing. Uninterrupted quiet. Whole days from stop and quiet entry on day 1. Hold {term special}, last purge offset {last}, no other exception."
    introSteps := [⟨"VE02", "initial", "trigger", "filing",
      run normal (consumeOnce .ordinary ++ [.post] ++ filing) == some q⟩]
    program := program (consumeOnce .ordinary ++ [.post] ++ filing)
    domain := days
    duties := [
      ⟨"VP06", true, days.filter fun d => decide (hold 1 (1+d) special)⟩,
      ⟨"VE07", true, days.filter (· ≤ last)⟩] }

-- Strictly before expiry. Same-day posting needs no zero-length wait.
def interruption (offset : Nat) (accelerate : Bool) : Sample :=
  let last := if accelerate then offset else 44
  let events := disputed .ordinary ++ (if offset == 0 then [] else [.wait offset]) ++ [.post, .fail]
  let expected := {failed .ordinary with posted := some (1 + offset), now := 1 + offset}
  let mode := if accelerate then "Interrupted" else "OriginalWindow"
  { (purge (mode ++ toString offset) last none) with
    readings := readings ["Preserve", mode]
    assumptions := s!"Same customer content, stop and quiet entry on day 1. One late bill. Failure at offset {offset}, deletion remains due by offset {last} inclusive. Default 15-day hold, no exception. Hypothetical deadline."
    introSteps := [⟨"VC01", "initial", "trigger", "latePosting", run normal events == some expected⟩]
    program := program events }

def samples := [
  recovery "exit" "Exit" normal, recovery "residual" "Residual" residual,
  recovery "providerUnlock" "Assisted" {residual with assistedExit := true},
  purge "default" 44 none, purge "immediate" 0 none,
  purge "specialOpenEnd" 44 (some 45), purge "specialClosedEnd" 45 (some 45)] ++
  (List.range 45).flatMap fun d => [interruption d true, interruption d false]

end Lean4Terms.Analysis.ByteDance.Volcengine.Rulebook
