import Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.Agreement

namespace DuMateTraining

open Lean4Terms Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28
  (paragraph_6786 paragraph_13764)
open Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836
  (paragraph_10448 paragraph_15445 paragraph_15808 paragraph_19143)

set_option maxRecDepth 16000
set_option maxHeartbeats 14000000

/-- One contemplated operation for one personal subscription. All facts concern
    the same material and recipient. A downstream grant requires its own record.
    The results below are signals from specified clauses, not final authorization. -/
structure Use where
  grant : Truth      -- §8.4 first licence covers this party and item
  training : Truth   -- this training falls within the optimization purpose
  direct : Truth     -- claimant is "we" in §3.3.8, not just a sublicensee
  data : Truth       -- collected service data or corresponding AI reply
  safe : Truth       -- encrypted AND strictly de-identified AND not re-identifiable
  queueOff : Truth   -- switch at hypothetical scheduling
  useOff : Truth     -- effective switch at the proposed use

inductive ReadingMode where
  | independent | linked

def overlap (x : Use) := both x.direct x.data
def technical (x : Use) := both x.safe (invert x.useOff)
def channel (x : Use) := both (both (overlap x) x.training) (technical x)
def basis (x : Use) := both x.grant x.training

/-- On a joint reading only the matched part is subject to the specific
    conditions here. No inference about actual data use or privacy compliance. -/
def prior (v : ReadingMode) (x : Use) : Truth :=
  match v with
  | .independent => basis x
  | .linked => both (basis x) (either (invert (overlap x)) (technical x))

def snapshot (v : ReadingMode) (x : Use) := both (prior v x) (invert x.queueOff)
def directOnly (v : ReadingMode) (x : Use) :=
  both (prior v x) (invert (both x.direct x.useOff))
def revised (v : ReadingMode) (x : Use) := both (prior v x) (invert x.useOff)

/-- Stronger drafting option: expressly carry the three safeguards across
    for matching material in addition to the use-time check for every grantee. -/
def harmonized (v : ReadingMode) (x : Use) :=
  both (revised v x) (either (invert (overlap x)) x.safe)

def results (x : Use) : List Truth :=
  channel x :: [ReadingMode.independent, .linked].flatMap fun v =>
    [prior v x, snapshot v x, directOnly v x, revised v x, harmonized v x]

def exampleUse : Use := ⟨.yes, .yes, .yes, .yes, .yes, .no, .yes⟩

/-- Match the aggregate model to actual clause queries for a paid user's input.
    The off switch is varied separately from evidence of the three safeguards. -/
def paidInput (e d r off : Truth) : Evidence
  | .«使用搭子付费服务» | .«输入内容» => .yes
  | .«安全加密» => e
  | .«严格去标识化» => d
  | .«无法重识别个人» => r
  | .«已关闭优化设置» => off
  | _ => .unknown

theorem paidBridge (e d r off : Truth) :
    let s := paidInput e d r off
    let x := { exampleUse with safe := both (both e d) r, useOff := off }
    paragraph_6786.scope .provider .possibility .«评估分析并训练服务数据与回复» s = channel x ∧
    paragraph_13764.scope .provider .permission .«免费全球永久优化模型服务» s = basis x ∧
    paragraph_13764.scope .provider .effect .«评估分析并训练服务数据与回复» s = .unknown := by
  cases e <;> cases d <;> cases r <;> cases off <;> decide +kernel


theorem privacyBoundary :
    let s := observe [.«已关闭优化设置», .«严格去标识化», .«无法重识别个人»] []
    let t := observe [.«已关闭优化设置», .«严格去标识化», .«无法重识别个人», .«已撤回同意»] []
    paragraph_15808.scope .provider .ban .«继续使用相应个人信息» s = .unknown ∧
    paragraph_19143.scope .provider .effect .«不属于个人信息» s = .unknown ∧
    paragraph_10448.scope .provider .duty .«事先征求同意» s = .unknown ∧
    paragraph_15808.scope .provider .ban .«继续使用相应个人信息» t = .yes ∧
    paragraph_15808.scope .provider .effect .«此前基于同意的处理不受影响» t = .yes ∧
    paragraph_15445.scope .user .claim .«请求删除个人信息» t = .yes := by decide +kernel

theorem matchedWitness :
    let x := exampleUse
    let y := { x with useOff := Truth.no }
    channel x = .no ∧ prior .independent x = .yes ∧ prior .linked x = .no ∧
    channel y = .yes ∧ prior .independent y = .yes ∧ prior .linked y = .yes := by decide +kernel

theorem objectControl :
    let x := { exampleUse with data := Truth.no }
    let y := { exampleUse with grant := Truth.unknown }
    prior .independent x = .yes ∧ prior .linked x = .yes ∧ channel x = .no ∧
    prior .independent y = .unknown ∧
    prior .independent { exampleUse with training := .no } = .no := by decide +kernel

private theorem conjunction (a b : Truth) :
    both a b = .yes ↔ a = .yes ∧ b = .yes := by cases a <;> cases b <;> decide
private theorem denial (a b : Truth) :
    both a b = .no ↔ a = .no ∨ b = .no := by cases a <;> cases b <;> decide
private theorem blocked (a b : Truth) :
    either (invert a) b = .no ↔ a = .yes ∧ b = .no := by cases a <;> cases b <;> decide
private theorem offValue (a : Truth) : invert a = .no ↔ a = .yes := by cases a <;> decide
private theorem onValue (a : Truth) : invert a = .yes ↔ a = .no := by cases a <;> decide

theorem exactDisagreement (x : Use) :
    (prior .independent x = .yes ∧ prior .linked x = .no) ↔
    x.grant = .yes ∧ x.training = .yes ∧ x.direct = .yes ∧ x.data = .yes ∧
      (x.safe = .no ∨ x.useOff = .yes) := by
  change (basis x = .yes ∧ both (basis x) (either (invert (overlap x)) (technical x)) = .no) ↔ _
  rw [denial, blocked]
  by_cases h : basis x = .yes
  · rw [h]
    have pair := (conjunction _ _).mp h
    simp only [overlap, technical, conjunction, denial, offValue, pair.1, pair.2]
    simp [and_assoc]
  · simp only [h, false_and, false_iff]
    exact fun p => h ((conjunction _ _).mpr ⟨p.1, p.2.1⟩)

theorem linkedNeedsBasis (x : Use) (h : prior .linked x = .yes) :
    prior .independent x = .yes := ((conjunction _ _).mp h).1

theorem queueCounterexample :
    let resumed := { exampleUse with queueOff := Truth.yes, useOff := Truth.no }
    snapshot .independent exampleUse = .yes ∧ revised .independent exampleUse = .no ∧
    snapshot .linked resumed = .no ∧ revised .linked resumed = .yes := by decide +kernel

theorem onwardCounterexample (v : ReadingMode) :
    let downstream := { exampleUse with direct := Truth.no }
    directOnly v downstream = .yes ∧ snapshot v downstream = .yes ∧
    revised v downstream = .no ∧
    prior v { downstream with grant := .unknown } = .unknown := by cases v <;> decide +kernel

theorem exactResidual (v : ReadingMode) (x : Use) (off : x.useOff = .yes) :
    (snapshot v x = .yes ↔ prior v x = .yes ∧ x.queueOff = .no) ∧
    (directOnly v x = .yes ↔ prior v x = .yes ∧ x.direct = .no) := by
  simp [snapshot, directOnly, conjunction, onValue, denial, off]

theorem exactRevision (v : ReadingMode) (x : Use) :
    (revised v x = .yes ↔ prior v x = .yes ∧ x.useOff = .no) ∧
    (revised v x = .no ↔ prior v x = .no ∨ x.useOff = .yes) := by
  simp only [revised, conjunction, denial, onValue, offValue, iff_self, and_self]

theorem preservation (v : ReadingMode) (x : Use) :
    (x.useOff = .no → revised v x = prior v x) ∧
    (x.useOff = .unknown → prior v x ≠ .no → revised v x = .unknown) ∧
    (prior v x = .no → revised v x = .no) := by
  unfold revised
  cases prior v x <;> cases x.useOff <;> decide

theorem protectionControl :
    let x := { exampleUse with safe := Truth.no, useOff := Truth.no }
    revised .linked x = .no ∧ revised .independent x = .yes ∧ channel x = .no ∧
    harmonized .independent x = .no := by decide +kernel

private theorem combine (b o s u : Truth) :
    let guard := either (invert o) s
    let joint := both b (either (invert o) (both s (invert u)))
    both (both b (invert u)) guard = both joint (invert u) ∧
    both (both joint (invert u)) guard = both joint (invert u) := by
  cases b <;> cases o <;> cases s <;> cases u <;> decide

theorem agreementAfterRepair (v : ReadingMode) (x : Use) :
    harmonized v x = revised .linked x := by
  have h := combine (basis x) (overlap x) x.safe x.useOff
  cases v
  · exact h.1
  · exact h.2

theorem exactLoss (v : ReadingMode) (x : Use) (h : prior v x = .yes) :
    (harmonized v x = .no ↔
      x.useOff = .yes ∨ (x.direct = .yes ∧ x.data = .yes) ∧ x.safe = .no) := by
  unfold harmonized revised
  rw [h, denial, denial, offValue, blocked, overlap, conjunction]
  simp

theorem stableProtection (v : ReadingMode) (x : Use) :
    (prior v x = .no → harmonized v x = .no) ∧
    (x.useOff = .yes → harmonized v x = .no) ∧
    (x.useOff = .unknown → harmonized v x ≠ .yes) ∧
    (x.useOff = .no → x.safe = .yes → harmonized v x = prior v x) := by
  unfold harmonized revised
  cases prior v x <;> cases x.useOff <;> cases overlap x <;> cases x.safe <;> decide

end DuMateTraining
