import Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Quota

namespace Lean4Terms.Analysis.Microsoft.Quota

open Lean4Terms.Corporations.Microsoft.Account.US.ServicesAgreement.Effective20260930H87c0e478.Quota

theorem witness : suspended blocked ∧ broadDrive blocked ∧ ¬ strictDrive blocked ∧
    ¬ mailAction blocked ∧ strictDrive { blocked with otherReceived := true } ∧
    mailAction { blocked with earlier := true } ∧
    ¬ strictDrive { blocked with otherReceived := true, responded := true } := by decide

theorem gap (t : Event) :
    (broadDrive t ∧ ¬ strictDrive t) ↔
    t.driveOver = true ∧ t.sentToOutlook = true ∧ suspended t ∧
    t.earlier = false ∧ t.otherReceived = false ∧ t.responded = false ∧ t.fixed = false := by
  unfold strictDrive broadDrive issued received
  grind

theorem repair (t : Event) (h : suspended t) :
    strictDrive t ↔ broadDrive t ∧ (t.earlier = true ∨ t.otherReceived = true) := by
  simp [strictDrive, received, h]

end Lean4Terms.Analysis.Microsoft.Quota
