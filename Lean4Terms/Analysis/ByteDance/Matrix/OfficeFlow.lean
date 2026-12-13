import Lean4Terms.Corporations.ByteDance.Doubao.CN.WorkTasks.Observed20261213Hcac453c5.Task
import Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Analysis.ByteDance.Matrix.OfficeFlow

open Lean4Terms.Corporations.ByteDance.Doubao.CN.WorkTasks.Observed20261213Hcac453c5.Task
open Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
open Lean4Terms.Domains.Portfolio

-- One document and a third-party connector. Transfers between steps are concrete
-- successful events, not inferred from an account being present.
structure Work where
  drive : Bool := false
  selected : Bool := false
  external : Bool := false
  key : Bool := false
  memoryOn : Bool := true
  note : Bool := false
  history : Bool := false
  deriving DecidableEq

inductive Step where
  | createInFeishu | chooseDocument | authorize | send | disable
  | summarize | stopMemory | startMemory | forget | eraseChat | eraseFile
  deriving DecidableEq

structure Context where
  login : Login
  office : Bool
  scope : Bool
  instruction : Bool
  necessary : Bool
  deriving DecidableEq

def linkedOffice : Context := ⟨.shared,true,true,true,true⟩

def maySend (p : Context) (s : Work) :=
  s.selected && callGate s.key p.scope p.instruction p.necessary

-- External processing is a separate decision. Track the fact of receipt only.
def move (p : Context) (s : Work) : Step → Work
  | .createInFeishu => {s with drive := true}
  | .chooseDocument =>
    if s.drive && officeMirror p.login p.office == some true then
      {s with selected := true, history := true} else s
  | .authorize => {s with key := true}
  | .send => {s with external := s.external || maySend p s}
  | .disable => {s with key := false}
  | .summarize => {s with note := s.note || (s.memoryOn && s.history)}
  | .stopMemory => {s with memoryOn := false}
  | .startMemory => {s with memoryOn := true}
  | .forget => {s with note := false}
  | .eraseChat => {s with selected := false, history := false}
  | .eraseFile => {s with drive := false}

def run (p : Context) (xs : List Step) := xs.foldl (move p) {}
def route : List Step := [.createInFeishu, .chooseDocument, .authorize, .stopMemory, .send]

theorem transfer (p : Context) :
    (run p route).external ↔ p.login = .shared ∧ p.office ∧
      p.scope ∧ p.instruction ∧ p.necessary := by
  cases p with
  | mk l o a i n =>
    cases l <;> simp [run, route, move, maySend, officeMirror, forPrincipal, callGate] <;> grind

theorem disabling (p : Context) (s : Work) :
    ¬maySend p (move p s .disable) ∧
    maySend p (move p s .stopMemory) = maySend p s := by simp [move, maySend, callGate]

-- No later local operation changes the past fact of receipt, even after deletion.
theorem received (p : Context) (s : Work) (xs : List Step) (h : s.external) :
    (xs.foldl (move p) s).external := by
  induction xs generalizing s with
  | nil => exact h
  | cons a xs ih =>
    apply ih
    cases a <;> simp [move, h] <;> split <;> simp_all

def hasMemory (s : Work) := s.memoryOn && s.note

theorem witness :
    (run linkedOffice route).external ∧ ¬(run linkedOffice route).memoryOn ∧
    ¬(run {linkedOffice with scope := false} route).external ∧
    ¬(run linkedOffice [.createInFeishu, .authorize, .send]).external ∧
    (run linkedOffice (route ++ [.disable, .eraseChat])).drive ∧
    hasMemory (run linkedOffice [.createInFeishu, .chooseDocument, .summarize, .eraseChat,
                              .stopMemory, .startMemory]) ∧
    ¬hasMemory (run linkedOffice [.createInFeishu, .chooseDocument, .summarize, .forget]) ∧
    partnerGate true true true ∧ ¬partnerGate true false true := by decide

-- Proposed per-task confirmation. A refusal affects only the outbound step.
def confirmed (ok : Bool) (p : Context) (s : Work) (e : Step) :=
  if e == .send && !ok then s else move p s e

theorem repair (ok : Bool) (p : Context) (s : Work) (e : Step) :
    (confirmed ok p s e ≠ move p s e ↔
      e = .send ∧ ¬ok ∧ ¬s.external ∧ maySend p s) := by
  cases s
  cases e <;> cases ok <;> simp [confirmed, move] <;> grind

end Lean4Terms.Analysis.ByteDance.Matrix.OfficeFlow
