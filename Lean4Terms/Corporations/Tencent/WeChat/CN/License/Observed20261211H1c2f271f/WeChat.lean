import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Research.WeChat

-- Agreement 2.2.1 names QR login on desktop; 2.3.1 says "single terminal device".
-- The two scopes below are alternative readings, not two rules asserted together.
structure Installation where
  phoneCopies : Nat
  desktopCopies : Nat
  deriving Repr

def QrLoginScenario (i : Installation) : Prop :=
  1 ≤ i.phoneCopies ∧ 1 ≤ i.desktopCopies

def GlobalSingleDevice (i : Installation) : Prop :=
  i.phoneCopies + i.desktopCopies ≤ 1

def PerVersionSingleDevice (i : Installation) : Prop :=
  i.phoneCopies ≤ 1 ∧ i.desktopCopies ≤ 1

instance (i : Installation) : Decidable (QrLoginScenario i) :=
  inferInstanceAs (Decidable (_ ∧ _))
instance (i : Installation) : Decidable (GlobalSingleDevice i) :=
  inferInstanceAs (Decidable (_ ≤ _))
instance (i : Installation) : Decidable (PerVersionSingleDevice i) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem scope_sensitive_witness :
    QrLoginScenario ⟨1, 1⟩ ∧
    PerVersionSingleDevice ⟨1, 1⟩ ∧
    ¬ GlobalSingleDevice ⟨1, 1⟩ := by decide

theorem one_device_agreement :
    PerVersionSingleDevice ⟨1, 0⟩ ∧
    GlobalSingleDevice ⟨1, 0⟩ := by decide

theorem no_global_qr (i : Installation)
    (h : QrLoginScenario i) : ¬ GlobalSingleDevice i := by
  unfold QrLoginScenario GlobalSingleDevice at *
  omega

#print axioms Lean4Terms.Research.WeChat.scope_sensitive_witness
#print axioms Lean4Terms.Research.WeChat.one_device_agreement
#print axioms Lean4Terms.Research.WeChat.no_global_qr

end Lean4Terms.Research.WeChat
