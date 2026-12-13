import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Quota

-- M19–23. Evaluate after both OneDrive and Microsoft storage exceed quota.
-- "earlier" is a relevant notice received before the mailbox stopped accepting mail.
structure Event where
  driveOver : Bool
  storageOver : Bool
  mailboxOver : Bool
  sentToOutlook : Bool
  earlier : Bool
  otherReceived : Bool
  responded : Bool
  fixed : Bool

abbrev suspended (t : Event) := t.storageOver = true ∨ t.mailboxOver = true
abbrev received (t : Event) :=
  t.earlier = true ∨ t.otherReceived = true ∨
  (t.sentToOutlook = true ∧ ¬ suspended t)
abbrev issued (t : Event) :=
  t.earlier = true ∨ t.otherReceived = true ∨ t.sentToOutlook = true
abbrev broadDrive (t : Event) :=
  t.driveOver = true ∧ issued t ∧ t.responded = false ∧ t.fixed = false
abbrev strictDrive (t : Event) := broadDrive t ∧ received t
abbrev mailAction (t : Event) := suspended t ∧ received t ∧ t.fixed = false

def blocked : Event := ⟨true, true, false, true, false, false, false, false⟩

end Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Quota
