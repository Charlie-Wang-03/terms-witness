import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Rewards

-- One calendar year. The two amounts are totals including the proposed redemption.
-- Extra allowance means an actual increase, never an inference from silence.
def oldCap (own partner : Nat) := own + partner ≤ 550000
def splitCap (own partner extraOwn extraPartner : Nat) :=
  own ≤ 1550000 + extraOwn ∧ partner ≤ 550000 + extraPartner

end Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Rewards
