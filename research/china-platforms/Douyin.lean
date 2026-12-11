import TermsWitness.Core.Semantics

namespace TermsWitness.Research.Douyin

-- 4.1 explicitly mentions published content whether public or not.
-- 3.9 and 10.3 use broader published/uploaded wording without a visibility carveout.
structure Content where
  uploadedAndPublished : Bool
  publiclyVisible : Bool
  deriving Repr

def BroadGrant (c : Content) : Prop := c.uploadedAndPublished = true

def PublicOnlyGrant (c : Content) : Prop :=
  c.uploadedAndPublished = true ∧ c.publiclyVisible = true

instance (c : Content) : Decidable (BroadGrant c) := inferInstanceAs (Decidable (_ = _))
instance (c : Content) : Decidable (PublicOnlyGrant c) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Grant is permission to sync/promote, not a statement that either action occurred.
structure UseDecision where
  synced : Bool
  promoted : Bool
  deriving Repr

def UseWithinGrant (c : Content) (d : UseDecision) : Prop :=
  (d.synced = true → BroadGrant c) ∧
  (d.promoted = true → BroadGrant c)

instance (c : Content) (d : UseDecision) : Decidable (UseWithinGrant c d) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem nonpublic_scope_divergence :
    BroadGrant ⟨true, false⟩ ∧
    ¬ PublicOnlyGrant ⟨true, false⟩ := by decide

theorem grant_does_not_force_use :
    BroadGrant ⟨true, false⟩ ∧
    UseWithinGrant ⟨true, false⟩ ⟨false, false⟩ := by decide

theorem public_scope_agreement :
    BroadGrant ⟨true, true⟩ ∧
    PublicOnlyGrant ⟨true, true⟩ := by decide

#print axioms TermsWitness.Research.Douyin.nonpublic_scope_divergence
#print axioms TermsWitness.Research.Douyin.grant_does_not_force_use
#print axioms TermsWitness.Research.Douyin.public_scope_agreement

end TermsWitness.Research.Douyin
