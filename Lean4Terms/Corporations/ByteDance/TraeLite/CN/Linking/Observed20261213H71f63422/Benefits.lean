import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits

open Lean4Terms.Domains.Portfolio

-- LK01. Eligibility to choose the operation does not perform it.
def eligible (p : Profile) :=
  p.phone && p.migrated && p.samePrincipal && p.rollout && !p.businessHistory

-- LK02–03. Existing active plans, no re-purchase or fee settlement.
def level (left right : Nat) := max left right

def pooled (left right : Nat) := left + right

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Linking.Observed20261213H71f63422.Benefits
