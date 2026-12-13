import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill

-- VC quiet period. Failure exits it in one reading, leaves a lock in the other.
inductive Stage where
  | quiet | failed | cleared | filed | closed
  deriving DecidableEq

def tick (age : Nat) (late : Bool) : Stage :=
  if late then .failed else if age < 45 then .quiet else .closed

def step (locked otherPayment : Bool) : Stage → Stage
  | .failed => if !locked || otherPayment then .cleared else .failed
  | .cleared => .filed
  | s => s

def run (l a : Bool) : Nat → Stage
  | 0 => .failed
  | n + 1 => step l a (run l a n)

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.CancellationFAQ.Updated20260713H36a2fd47.QuietBill
