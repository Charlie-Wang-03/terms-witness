import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit

open Lean4Terms.Domains.Portfolio

-- CX01–02. Other financial, verified identity and dispute gates held satisfied.
def clearance (countsAsBinding linked cleared : Bool) :=
  cleared && !(countsAsBinding && linked)

def priorClose (origin : Origin) (cloudClosed : Bool) :=
  !usedCloud origin || cloudClosed

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Cancellation.Observed20261213H3bbaab9d.Exit
