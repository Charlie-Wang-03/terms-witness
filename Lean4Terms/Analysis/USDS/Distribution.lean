import Lean4Terms.Corporations.USDS.CapCut.US.Materials.Updated20260122He3885e4c.CommercialSound
import Lean4Terms.Corporations.USDS.TikTok.US.Terms.Updated20260715H1cccb5d1.Reuse

namespace Lean4Terms.Analysis.USDS.Distribution

open Lean4Terms.Corporations.USDS.CapCut.US.Materials.Updated20260122He3885e4c.CommercialSound
open Lean4Terms.Corporations.USDS.TikTok.US.Terms.Updated20260715H1cccb5d1.Reuse

-- US adults, lawfully created video with a Commercial Sound, no cross-region
-- assumption. The destination condition and onward rights are separate gates.
def cleared (d : Destination) (separate onward : Bool) := listed d separate && onward

theorem difference (d : Destination) (extra onward : Bool) :
    (listed d extra ∧ ¬cleared d extra onward) ↔
    (d ≠ .external ∨ extra) ∧ ¬onward := by
  simp [cleared, listed]
  grind

-- For a deleted original and a distinct derivative that remains public.
def stillVisible (settings reused removed : Bool) :=
  incorporated settings reused && !removed

theorem afterDeletion (a b c : Bool) :
    stillVisible a b c ↔ a ∧ b ∧ ¬c := by simp [stillVisible, incorporated, and_assoc]

theorem witness :
    listed .tiktok false ∧ ¬cleared .tiktok false false ∧
    cleared .tiktok false true ∧ ¬listed .external false ∧
    listed .external true ∧ stillVisible true true false ∧
    ¬stillVisible false true false ∧ ¬stillVisible true true true := by decide

end Lean4Terms.Analysis.USDS.Distribution
