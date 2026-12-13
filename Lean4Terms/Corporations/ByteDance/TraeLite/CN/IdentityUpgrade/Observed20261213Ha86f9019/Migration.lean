import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration

open Lean4Terms.Domains.Portfolio

-- CU02,03,05. Limit the merge to the documented same-number rows.
def liteId (phone same migrated : Bool) : Login :=
  if !migrated then .unresolved
  else if !phone then .legacy
  else if same then .shared else .unresolved

def keepsCloudCredential (id : Login) (matchingSocial had : Bool) : Option Bool :=
  if !had then some false else
  match id with
  | .legacy => some true
  | .shared => if matchingSocial then some false else none
  | _ => none

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.IdentityUpgrade.Observed20261213Ha86f9019.Migration
