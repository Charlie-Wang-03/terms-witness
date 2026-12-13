import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Audience

-- D05–08, D17, D23. For a particular viewer, destination permissions may differ.
-- Sync can come from a default or separately exercised authorization.
abbrev sync (posted affiliate overrideDefault other exercise : Bool) :=
  syncBasis posted affiliate overrideDefault other exercise

abbrev proposed (copied : Prop) (source destination optIn : Bool) :=
  copied ∧ destination = true ∧ (source = true ∨ optIn = true)

-- Stress test only: a destination that ignores the original audience.
abbrev destinationOnly (copied : Prop) (destination : Bool) := copied ∧ destination = true

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Audience
