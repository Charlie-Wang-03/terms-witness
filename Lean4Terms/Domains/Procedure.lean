import Lean4Terms.Domains.Context

namespace Lean4Terms.Semantics

/-- Closed traces have no fairness assumption. An invalid step invalidates the trace. -/
def run {S E : Type} (step : S → E → Option S) (s : S) : List E → Option S
  | [] => some s
  | e :: es => (step s e).bind (fun t ↦ run step t es)

inductive Path {S E : Type} (step : S → E → Option S) : S → List E → S → Prop where
  | done (s) : Path step s [] s
  | next {s t u e es} : step s e = some t → Path step t es u → Path step s (e :: es) u

inductive Phase where
  | live | filed | received | verified | approved | performed | failed | appealed | restored | closed
  deriving DecidableEq, Repr

inductive Operation where
  | apply | accept | verify | approve | perform | fail | appeal | restore | terminate
  deriving DecidableEq, Repr

def Operation.controller : Operation → Role
  | .apply | .appeal => .individual
  | .verify => .processor
  | _ => .operator

/-- Stylized implementation with external review. No review or appeal timing is inferred. -/
def process (fileAllowed : Support) : Phase → Operation → Option Phase
  | .live, .apply | .restored, .apply =>
    if fileAllowed == .yes then some .filed else none
  | .filed, .accept => some .received
  | .received, .verify => some .verified
  | .verified, .approve => some .approved
  | .approved, .perform => some .performed
  | .performed, .terminate => some .closed
  | .received, .fail | .verified, .fail | .approved, .fail => some .failed
  | .failed, .appeal => some .appealed
  | .appealed, .restore => some .restored
  | _, _ => none

def singleParty (r : Role) (es : List Operation) : Prop := ∀ e ∈ es, e.controller = r

end Lean4Terms.Semantics
