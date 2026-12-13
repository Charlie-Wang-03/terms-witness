import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink

-- VD FAQ 1–4,10. An independent cloud account is outside the transition.
structure State where
  personal : Bool
  linked : Bool
  ordinary : Bool
  deriving DecidableEq

def closeCloud (s : State) : State := {s with linked := false}
-- Model completed closure, conditional on successful processing, not a request.
def closeBoth (s : State) : State := {s with personal := false, linked := false}
def ready (s : State) (resources debt : Bool) : Prop :=
  s.personal ∧ (s.linked → (resources = false ∧ debt = false))

-- VC allows a fresh independent registration. VD requires completion for relinking.
def relink (age : Nat) (complete : Bool) : Prop := 45 ≤ age ∧ complete

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.DoubaoLink.Updated20261022H542c1703.CloudLink
