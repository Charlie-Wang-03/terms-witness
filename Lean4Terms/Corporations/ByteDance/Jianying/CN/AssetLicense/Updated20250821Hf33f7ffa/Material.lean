import Lean4Terms.Domains.GrantChain

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material
open Lean4Terms.Semantics

-- H03, H05, H09. One marked commercial item, in a listed use with no special terms.
-- Platforms, adaptation permission and duration must be supplied, never inferred.
def embedded (owner creator work item : Nat) (platforms : List Nat) (adapt : Bool)
    (term : Window) (revoked : Option Nat) : Grant :=
  ⟨owner, creator, work, item, platforms, ["CN"], adapt, true, term, revoked, 0⟩

-- H13. A demand activates the separate written confirmation requirement.
def confirmation (terminated demand : Support) : Support := terminated.meet demand

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material
