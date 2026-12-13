import Lean4Terms.Domains.Finite
import Lean4Terms.Analysis.ByteDance.ComponentGrant
import Lean4Terms.Analysis.ByteDance.GuestHistory

namespace Lean4Terms.Analysis.ByteDance.Rulebook

open Lean4Terms.Domains.Finite
open Lean4Terms.Analysis.ByteDance.GuestHistory
open Lean4Terms.Analysis.ByteDance.ComponentGrant

local instance (w : Bool) (o : Origin) : Decidable (promised w o) := by
  unfold promised
  infer_instance
local instance (o : Origin) : Decidable (lostAtLogin o) := by
  unfold lostAtLogin
  infer_instance
local instance (p : Part) : Decidable (onward p) := by
  unfold onward
  infer_instance

def guest (name : String) (wide : Option Bool) (login : Bool) : Sample :=
  { name, readings := ["ByteDance/GuestHistory"]
    controlOnly := !login
    assumptions := s!"Same device-only records and recovery channel. Toutiao login={login}, then authorized binding. Sync covers device history={wide}."
    introSteps := [⟨"AT03", "initial", "signedIn", "user", login⟩,
                   ⟨"AT02", "signedIn", "trigger", "user", true⟩]
    positions := [
      ⟨"AT02", .assure, "service", "retrieve", "history", "afterLogin",
        wide.map fun w => decide (promised w .device)⟩,
      ⟨"AT03", .deny, "service", "retrieve", "history", "afterLogin",
        decide (lostAtLogin .device)⟩] }

-- Conditional D23 edge, effective downstream only if the creator has authority.
-- No import of the completed work's rights into a distinct music component.
def component (name : String) (separate : Option Bool) : Sample :=
  { name, readings := ["ByteDance/ComponentGrant"]
    assumptions := s!"One licensed embedded component, in-scope mainland use, same term and destination, strict component reading. Separate onward authority={separate}. Independent visual rights assumed. Proposed uses only."
    introSteps := [⟨"H03", "initial", "edited", "creator", true⟩,
                   ⟨"D22", "edited", "trigger", "creator", true⟩]
    grants := [
      ⟨"H09", "owner", "creator", "music", true, false⟩,
      ⟨"H08", "owner", "creator", "music", separate,
        separate.map fun b => decide (onward ⟨false, true, b, true⟩)⟩,
      ⟨"D22", "owner", "creator", "visual", true, true⟩,
      ⟨"D23", "creator", "platform", "music", true, true⟩]
    demands := [⟨"U01", "owner", "creator", "AI", "music"⟩,
                ⟨"D23", "owner", "platform", "partner", "music"⟩] }

def samples := [guest "deviceIncluded" true true, guest "virtualOnly" false true,
  guest "ambiguousHistory" none true, guest "noLoginControl" true false,
  component "embeddedOnly" false, component "extraGrant" true, component "uncertainGrant" none]

end Lean4Terms.Analysis.ByteDance.Rulebook
