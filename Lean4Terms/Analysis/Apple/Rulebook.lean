import Lean4Terms.Domains.Finite
import Lean4Terms.Analysis.Apple.Family

namespace Lean4Terms.Analysis.Apple.Rulebook

open Lean4Terms.Domains.Finite
open Lean4Terms.Corporations.Apple.MediaServices.US.Terms.Updated20260914H991f0f7c.Family

-- One transaction. 0 neither, 1 member, 2 organizer, 3 both.
-- Excluding 3 is a resource stress test, not a restriction in the terms.
def receipt (name : String) (credit : Nat) (capacity : Bool) : Sample :=
  { name, readings := ["Apple/Family"]
    controlOnly := !capacity
    assumptions := s!"Successful eligible adult family purchase, price 100, credit {credit}. Receipt masks 0..3. Can notify both={capacity}."
    introSteps := [⟨"A20", "initial", "trigger", "member", true⟩]
    domain := if capacity then [0,1,2,3] else [0,1,2]
    duties := [⟨"A22", true, [1,3]⟩, ⟨"A22", decide (billCopy 100 credit), [2,3]⟩] }

def samples := [receipt "splitPayment" 30 true, receipt "creditOnly" 100 true,
  receipt "singleRecipientStress" 30 false]

end Lean4Terms.Analysis.Apple.Rulebook
