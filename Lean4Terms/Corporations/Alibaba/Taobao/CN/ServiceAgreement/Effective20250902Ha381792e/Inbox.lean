import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Inbox

-- T05–06, T19–20, T23. One attempted internal notice after actual recovery.
structure Trace where
  eligible : Bool
  recovered : Bool
  sentOK : Bool
  alternateRead : Bool  -- independent access to the internal message
  outsideDelivered : Bool
  outsideReadable : Bool

abbrev possible (t : Trace) := t.recovered = true → t.eligible = true
abbrev deemed (t : Trace) := t.sentOK = true ∨ t.outsideDelivered = true
abbrev reachable (t : Trace) :=
  (t.sentOK = true ∧ (t.recovered = false ∨ t.alternateRead = true)) ∨
  (t.outsideDelivered = true ∧ t.outsideReadable = true)

-- Proposed fallback requires a usable independent channel after recovery.
abbrev revised (t : Trace) :=
  (t.sentOK = true ∧ t.recovered = false) ∨
  (t.outsideDelivered = true ∧ t.outsideReadable = true)

def lost : Trace := ⟨true, true, true, false, false, false⟩

end Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Inbox
