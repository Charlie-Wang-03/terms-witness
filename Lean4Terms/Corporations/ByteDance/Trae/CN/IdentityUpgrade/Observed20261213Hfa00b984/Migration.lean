import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.IdentityUpgrade.Observed20261213Hfa00b984.Migration

open Lean4Terms.Domains.Portfolio

-- TU01–04, after successful personal CN migration. Separate relative to an existing ID.
def developerId (samePhone : Bool) : Login :=
  if samePhone then .shared else .separate

def developerBinding (samePhone sharedBound : Bool) := samePhone && sharedBound

end Lean4Terms.Corporations.ByteDance.Trae.CN.IdentityUpgrade.Observed20261213Hfa00b984.Migration
