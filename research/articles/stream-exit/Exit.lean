import Std

namespace StreamExit

/-- One candidate rival stream, one disputed termination and one fee.
Times are ordered event slots. A missing event is known absent up to the
stream. Unresolved facts must be varied, not encoded as absence. -/
structure Deal where
  start : Nat
  stop : Nat
  stream : Nat
  rivalWork : Bool
  consent : Option Nat
  priorExit : Bool
  existingGround : Bool
  clearDeclaration : Bool
  regularDelivery : Bool
  backupDelivery : Bool
  receipt : Nat

structure Invoice where
  eligible : Bool
  due : Nat
  demand : Nat
  paid : Option Nat

def before (event : Option Nat) (cut : Nat) : Bool :=
  match event with
  | none => false
  | some t => decide (t < cut)

def exposed (d : Deal) : Bool :=
  decide (d.start ≤ d.stream ∧ d.stream < d.stop) && d.rivalWork &&
    !before d.consent d.stream && !d.priorExit

def notice (d : Deal) (backup : Bool) : Bool :=
  d.clearDeclaration && (d.regularDelivery || (backup && d.backupDelivery)) &&
    decide (d.start ≤ d.receipt ∧ d.receipt < d.stream)

/-- Proposed independent contractual ground. Payment through receipt counts. -/
def additional (d : Deal) (i : Invoice) (grace : Nat) : Bool :=
  i.eligible && decide (d.start ≤ i.due ∧ i.due < i.demand ∧
    i.demand + grace < d.receipt) && !before i.paid (d.receipt + 1)

def conflict (d : Deal) (backup newGround : Bool) : Bool :=
  exposed d && !(notice d backup && (d.existingGround || newGround))

def original (d : Deal) := conflict d false false
def routed (d : Deal) := conflict d true false
def revised (d : Deal) (i : Invoice) (g : Nat) := conflict d true (additional d i g)

-- June 29 is day 120 after March 1. No declaration, so the receipt slot is inert.
def historical : Deal :=
  ⟨0, 365, 120, true, none, false, false, false, false, false, 0⟩

theorem caseControl :
    original historical = true ∧
    original {historical with existingGround := true} = true ∧
    routed {historical with clearDeclaration := true, backupDelivery := true, receipt := 119}
      = true := by
  decide

theorem noDeclaration (d : Deal) (i : Invoice) (g : Nat)
    (h : d.clearDeclaration = false) :
    revised d i g = exposed d := by
  simp [revised, conflict, notice, h]

theorem routeLimit (d : Deal) :
    original d = true ∧ routed d = false ↔
      exposed d = true ∧ d.existingGround = true ∧
      notice d false = false ∧ notice d true = true := by
  unfold original routed conflict
  grind

theorem changeExactly (d : Deal) (i : Invoice) (g : Nat) :
    routed d = true ∧ revised d i g = false ↔
      exposed d = true ∧ d.existingGround = false ∧ notice d true = true ∧
      additional d i g = true := by
  unfold routed revised conflict
  grind

theorem preserveExit (d : Deal) (i : Invoice) (g : Nat)
    (h : original d = false) : revised d i g = false := by
  simp [original, conflict, notice] at h
  simp [revised, conflict, notice]
  grind

theorem preserveClaim (d : Deal) (i : Invoice) (g : Nat)
    (h : routed d = true) (p : Nat) (hp : i.paid = some p) (ht : p ≤ d.receipt) :
    revised d i g = true := by
  have hn : additional d i g = false := by
    simp [additional, before, hp, Nat.lt_succ_of_le ht]
  simpa [revised, hn, routed] using h

theorem graceBoundary (d : Deal) (i : Invoice) (short long : Nat) :
    revised d i short = false ∧ revised d i long = true ↔
      routed d = true ∧ notice d true = true ∧ i.eligible = true ∧
      d.start ≤ i.due ∧ i.due < i.demand ∧
      i.demand + short < d.receipt ∧ d.receipt ≤ i.demand + long ∧
      before i.paid (d.receipt + 1) = false := by
  simp [revised, routed, conflict, additional]
  grind

def sample (g : Nat) : Deal :=
  ⟨0, g+6, g+4, true, none, false, false, true, false, true, g+3⟩

def invoice : Invoice := ⟨true, 1, 2, none⟩

theorem anyGrace (g : Nat) :
    routed (sample g) = true ∧ revised (sample g) invoice g = false ∧
    revised (sample g) invoice (g+1) = true := by
  simp [sample, invoice, revised, routed, conflict, exposed, before, notice, additional]
  omega

theorem pairedControls :
    (let d := sample 4
     let bill := {invoice with paid := some 7}
     original {d with existingGround := true} = true ∧
     routed {d with existingGround := true} = false ∧
     revised d bill 4 = true ∧
     revised {d with receipt := 8} invoice 4 = true ∧
     revised {d with consent := some 7} bill 4 = false ∧
     revised {d with consent := some 9} bill 4 = true ∧
     revised {d with priorExit := true} bill 4 = false) := by
  decide

end StreamExit
