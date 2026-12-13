import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Microsoft.Locked

-- M04–05, P03–04, P06, P11, P15. Only inactivity closure is considered.
-- A positive balance protects status. A qualifying purchase also explicitly bars closure.
structure State where
  overdue : Bool
  lockedBeyond : Bool
  balance : Bool
  purchase : Bool
  hold : Bool  -- separate nonclosure reservation actually exercised

abbrev activeException (s : State) := s.balance = true ∨ s.purchase = true
abbrev ordinary (s : State) := s.overdue = true ∧ ¬ activeException s
abbrev lockFirst (s : State) :=
  (s.lockedBeyond = true ∨ ordinary s) ∧ s.hold = false
abbrev exceptionFirst (s : State) :=
  (s.lockedBeyond = true ∨ s.overdue = true) ∧ ¬ activeException s ∧ s.hold = false

def funds : State := ⟨true, true, true, false, false⟩
def bought : State := ⟨true, true, false, true, false⟩

-- Parallel reading of the unprioritized sentences. Closing on this ground requires
-- inactive status. A protected purchase explicitly rules out that closure.
abbrev satisfiesBoth (s : State) (active close : Bool) :=
  (s.lockedBeyond = true → active = false ∧ close = true) ∧
  (activeException s → active = true) ∧ (s.purchase = true → close = false)

theorem witness : lockFirst funds ∧ ¬ exceptionFirst funds ∧ lockFirst bought ∧
    ¬ exceptionFirst bought ∧ exceptionFirst { funds with balance := false } ∧
    satisfiesBoth { funds with lockedBeyond := false } true false ∧
    satisfiesBoth { funds with balance := false } false true ∧
    ¬ lockFirst { funds with hold := true } := by decide

theorem collision (s : State) :
    (¬ ∃ a c, satisfiesBoth s a c) ↔ s.lockedBeyond = true ∧ activeException s := by
  unfold satisfiesBoth activeException
  simp only [Bool.exists_bool]
  grind

theorem conflictRegion (s : State) :
    (lockFirst s ∧ ¬ exceptionFirst s) ↔
      s.lockedBeyond = true ∧ activeException s ∧ s.hold = false := by
  unfold lockFirst ordinary exceptionFirst
  grind

theorem purchaseProtected (s : State) (h : s.purchase = true) : ¬ exceptionFirst s := by
  simp [exceptionFirst, activeException, h]

end Lean4Terms.Analysis.Microsoft.Locked
