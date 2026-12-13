import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.USDS.CapCut.US.Materials.Updated20260122He3885e4c.CommercialSound


inductive Destination where
  | capcut | tiktok | business | external
  deriving DecidableEq

-- CM03, US commercial sounds in video. Check only the listed destination condition.
def listed (d : Destination) (separate : Bool) := d != .external || separate

end Lean4Terms.Corporations.USDS.CapCut.US.Materials.Updated20260122He3885e4c.CommercialSound
