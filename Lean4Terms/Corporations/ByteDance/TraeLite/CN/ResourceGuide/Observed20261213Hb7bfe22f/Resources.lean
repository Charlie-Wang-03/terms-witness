import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources

open Lean4Terms.Domains.Portfolio

-- CY02. Only the enumerated resource classes. Other cloud requirements are separate.
def clean (o : Origin) (r : Resources) :=
  !r.workspace && !r.projects && !r.published && !r.listings &&
    (o != .cloudRegistration || !r.roles)

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.ResourceGuide.Observed20261213Hb7bfe22f.Resources
