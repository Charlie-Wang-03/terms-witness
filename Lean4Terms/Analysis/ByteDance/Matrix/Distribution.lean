import Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution

namespace Lean4Terms.Analysis.ByteDance.Matrix.Distribution

open Lean4Terms.Corporations.ByteDance.Xigua.CN.PartnerProgram.Observed20261213H0b462592.Distribution

-- O03 fixes successful enrollment, route and publication. The three deliveries are
-- parallel outputs of the plan. The alternative X02 path is a separate conditional.
structure Work where
  restricted : Bool
  extra : Bool
  generated : Bool
  confusing : Bool
  labelled : Bool
  attributed : Bool
  retainedMark : Bool
  fromAssistant : Bool
  commercial : Bool
  deriving DecidableEq

-- H04, H08. Restricted denotes a specific Jianying + Douyin only mark.
def covered (w : Work) (o : Outlet) := !w.restricted || w.extra || o == .douyin

-- Require the Douyin/Xigua notice on the assumed non-real/confusing class.
-- An accurate source attribution on Toutiao is a distinct fact.
def identified (w : Work) (o : Outlet) :=
  if o == .toutiao then !w.generated || w.attributed else !w.confusing || w.labelled

-- Restrict assistant origin to the AT04 special service. No implication that
-- someone else's output rights have been affirmatively established.
def originOK (w : Work) :=
  w.retainedMark && !(w.fromAssistant && w.commercial) && (!w.fromAssistant || w.labelled)

def fits (w : Work) (o : Outlet) := originOK w && covered w o && identified w o

def safe (w : Work) (skip : Bool) := ∀ o, sent skip o → fits w o

theorem simultaneous (w : Work) (skip : Bool) :
    safe w skip ↔ originOK w ∧ (¬w.restricted ∨ w.extra) ∧
      (w.confusing → w.labelled) ∧ (w.generated → w.attributed) := by
  constructor
  · intro h
    have a := h .xigua rfl
    have b := h .toutiao rfl
    simp [fits, covered, identified] at a b
    grind
  · intro h o _
    cases o <;> simp [fits, covered, identified] <;> grind

-- Excluding Douyin alone changes one revenue channel but cannot fix a missing
-- license for Xigua or Toutiao, even for an arbitrarily long list of components.
theorem routeInvariant (xs : List Work) :
    (∀ w ∈ xs, safe w true) ↔ (∀ w ∈ xs, safe w false) := by simp [simultaneous]

def base : Work := ⟨false,false,true,true,true,true,true,false,true⟩

theorem witness :
    safe base false ∧ ¬safe {base with restricted := true} true ∧
    safe {base with restricted := true, extra := true} false ∧
    ¬safe {base with attributed := false} false ∧
    ¬safe {base with fromAssistant := true} true ∧
    ¬safe {base with retainedMark := false} false ∧
    ¬retained false true .douyin ∧ retained false true .xigua ∧
    retained false true .toutiao := by
  simp only [simultaneous]
  decide

-- A receipt means actual deletion of a specified copy. Hidden content need
-- not be erased. Z01 supplies discretion only, and X02 permits partial sync.
structure Trail where
  toNews : Bool
  forwarded : Bool
  newsReceipt : Bool
  otherReceipt : Bool
  deriving DecidableEq

def remaining (t : Trail) :=
  (t.toNews && !t.newsReceipt) || (t.toNews && t.forwarded && !t.otherReceipt)

theorem lastCopy (t : Trail) :
    remaining t ↔ t.toNews ∧ (¬t.newsReceipt ∨ (t.forwarded ∧ ¬t.otherReceipt)) := by
  simp [remaining]
  grind

theorem downstream :
    remaining ⟨true,true,true,false⟩ ∧ ¬remaining ⟨true,false,true,false⟩ ∧
    ¬remaining ⟨true,true,true,true⟩ := by decide

-- Assume the onward transfer happened. Even an observer who knows about the
-- transfer and the first deletion cannot decide the status of the other copy.
def visible (t : Trail) := (t.toNews, t.forwarded, t.newsReceipt)

theorem noCompleteLocalTest :
    ¬∃ test : (Bool × Bool × Bool) → Bool,
        ∀ t : Trail, test (visible t) = remaining t := by
  rintro ⟨test, ok⟩
  have a := ok ⟨true,true,true,false⟩
  have b := ok ⟨true,true,true,true⟩
  simp [visible, remaining] at a b
  exact Bool.noConfusion (a.symm.trans b)

-- One additional destination's confirmed erasure resolves the ambiguity
-- in this two-hop model. No inference to destinations outside the graph.
theorem decisive (t : Trail) :
    remaining t = remaining {t with otherReceipt := !t.otherReceipt} ↔
      ¬(t.toNews ∧ t.forwarded ∧ t.newsReceipt) := by
  simp [remaining]
  grind

-- Proposed publication filter checks each outlet. It cannot grant new rights.
def filtered (w : Work) (skip : Bool) (o : Outlet) := sent skip o && fits w o

theorem repair (w : Work) (skip : Bool) :
    (∀ o, filtered w skip o → sent skip o ∧ fits w o) ∧
    ((∀ o, filtered w skip o = sent skip o) ↔ safe w skip) := by
  simp [filtered, safe]

end Lean4Terms.Analysis.ByteDance.Matrix.Distribution
