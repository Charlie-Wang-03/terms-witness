import Lean4Terms.Analysis.ByteDance.ScreenScope

namespace Lean4Terms.Analysis.ByteDance.Matrix.Preferences


-- Different purposes for the same input. Settings govern eligibility only.
inductive Channel where | mobile | desktop | browser | headset deriving DecidableEq
inductive Basis where | ordinary | feedback | guest deriving DecidableEq

structure Choice where
  ordinary : Bool
  device : Bool
  frame : Bool
  safe : Bool
  deriving DecidableEq

-- Focus on new data. No conclusion on historic training or model unlearning.
def eligibleFrame (joint : Bool) (p : Choice) (c : Channel) (b : Basis) :=
  p.frame && p.safe && b != .guest &&
  (c != .headset || p.device) &&
  ((c == .headset && !joint) || p.ordinary || b == .feedback)

theorem difference (p : Choice) (c : Channel) (b : Basis) :
    (eligibleFrame false p c b ∧ ¬eligibleFrame true p c b) ↔
    p.frame ∧ p.safe ∧ p.device ∧ ¬p.ordinary ∧ c = .headset ∧ b = .ordinary := by
  cases c <;> cases b <;> simp [eligibleFrame] <;> grind

theorem accountWide (p : Choice) (c : Channel) (h : c ≠ .headset) (j : Bool) :
    eligibleFrame j p c .ordinary = eligibleFrame true p .browser .ordinary := by
  cases c <;> first | rfl | contradiction

-- A PICO frame alone is not a durable identity memory (PE01).
def identityMemory (frameOnly otherSource memoryOn : Bool) :=
  !frameOnly && otherSource && memoryOn

theorem witness :
    let p : Choice := ⟨false,true,true,true⟩
    eligibleFrame false p .headset .ordinary ∧
    ¬eligibleFrame true p .headset .ordinary ∧
    ¬eligibleFrame false p .headset .guest ∧
    ¬eligibleFrame true p .desktop .ordinary ∧
    eligibleFrame true p .desktop .feedback ∧
    ¬eligibleFrame false {p with frame := false} .headset .ordinary ∧
    ¬identityMemory true true true := by decide

-- Explicit Feishu feedback route and Doubao account preference are separate.
-- No transfer between the two improvement purposes follows from this pair.
def improvement (accountOn submitted anonymized : Bool) :=
  (accountOn, submitted && anonymized)

theorem distinct (submitted anonymized : Bool) :
    improvement false submitted anonymized = (false,true) ↔ submitted ∧ anonymized := by
  simp [improvement]

end Lean4Terms.Analysis.ByteDance.Matrix.Preferences
