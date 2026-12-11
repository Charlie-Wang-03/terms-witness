import TermsWitness.Core.Semantics

namespace TermsWitness.Research.Taobao

-- Agreement 3.2: the decision is a power; recovery is not automatic.
structure RecoveryFacts where
  verifiedAlipay : Bool
  noAliLoginSixMonths : Bool
  unexpiredBusiness : Bool
  deriving Repr

def Eligible (f : RecoveryFacts) : Prop :=
  f.verifiedAlipay = false ∧
  f.noAliLoginSixMonths = true ∧
  f.unexpiredBusiness = false

def DecisionAllowed (f : RecoveryFacts) (recover : Bool) : Prop :=
  recover = true → Eligible f

instance (f : RecoveryFacts) : Decidable (Eligible f) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

instance (f : RecoveryFacts) (recover : Bool) : Decidable (DecisionAllowed f recover) :=
  inferInstanceAs (Decidable (_ → _))

inductive Platform where
  | taobao
  | alibaba1688
  deriving DecidableEq, Repr

def TaobaoPlatform (p : Platform) : Prop := p = .taobao

def AliPlatform (p : Platform) : Prop :=
  p = .taobao ∨ p = .alibaba1688

instance (p : Platform) : Decidable (TaobaoPlatform p) := inferInstanceAs (Decidable (_ = _))
instance (p : Platform) : Decidable (AliPlatform p) := inferInstanceAs (Decidable (_ ∨ _))

-- The clause describes this account's login after recovery, not a duty to recover.
def LoginDeniedAfterRecovery (recovered : Bool) (p : Platform) : Prop :=
  recovered = true ∧ AliPlatform p

instance (recovered : Bool) (p : Platform) : Decidable (LoginDeniedAfterRecovery recovered p) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem eligible_without_recovery :
    Eligible ⟨false, true, false⟩ ∧
    DecisionAllowed ⟨false, true, false⟩ false := by decide

theorem cross_platform_effect :
    AliPlatform .alibaba1688 ∧
    ¬ TaobaoPlatform .alibaba1688 ∧
    LoginDeniedAfterRecovery true .alibaba1688 := by decide

theorem ineligible_decision_rejected :
    ¬ DecisionAllowed ⟨true, true, false⟩ true := by decide

#print axioms TermsWitness.Research.Taobao.eligible_without_recovery
#print axioms TermsWitness.Research.Taobao.cross_platform_effect
#print axioms TermsWitness.Research.Taobao.ineligible_decision_rejected

end TermsWitness.Research.Taobao
