import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Agreement
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Agreement

namespace Lean4Terms.Analysis.ByteDance.Participation

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- Keep the object, action and qualifying circumstances fixed. Each indirect
    route must support a violation even when direct conduct is ruled out.
    Run from every row so an orphaned indirect action cannot escape the test. -/
def routes (cs : List Clause) : Bool :=
  !cs.isEmpty && cs.all fun c =>
    !c.rules.isEmpty && c.rules.all fun r =>
      let s := r.gate.exampleState
      let test := fun w => c.scope .user .ban r.action s .common w
      test .direct == .yes && test .allow == .yes && test .assist == .yes &&
      test .authorize == .unknown &&
      r.assess s .yes == .breached && r.assess s .no == .fulfilled &&
      r.assess s .unknown == .unknown

def doubao (breach other : Truth) :=
  Doubao.CN.UserAgreement.Effective20260917H4741956f.art10_1.scope .provider .power .«终止服务»
    fun f => if f == .«违反协议» then breach else other

def trae (breach : Truth) :=
  Trae.CN.Terms.Updated20261211H073876b1.art13_1.scope .provider .power .«终止服务» fun _ => breach

def coze (opinion : Truth) :=
  Coze.CN.Terms.Updated20240510H786ba6b8.art5_5.scope .provider .power .«终止服务»
    fun f => if f == .«平台认为违约» then opinion else .no

/-- The fourth way is a separate vocabulary entry, not a conclusion that the
    legal meaning of authorization can never overlap with allowing someone. -/
theorem indirectWitnesses :
    routes [
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_1,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_2,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_3,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_4,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_5,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_6,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_7,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_8,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_9,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_10,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_11,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_12,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_13,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_14,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_15,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_16,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_17,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_18,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_19,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_20,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_21,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_22,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_23,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_23_i,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_23_ii,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_23_iii,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_24,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_25,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_26,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_27] = true ∧ routes [
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_1,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_2,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_3,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_4,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_5,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_6,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_7,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_8,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_9,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_10,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_11,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_12,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_13,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_14,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_15,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_16,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_17,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_18,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_19,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_20,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_21,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_22,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_23,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_23_i,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_23_ii,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_23_iii,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_24,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_25,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_26,
    Trae.CN.Terms.Updated20261211H073876b1.art5_1_27] = true ∧
    routes [
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_1,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_2,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_3,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_4,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_5,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_6,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_7,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_8,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_9,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_10,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_11,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_12,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_13,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_14,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_15,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_16,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_17,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_18,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_19,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_20,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_21,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_22,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_22_i,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_22_ii,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_22_iii,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_23] = true ∧
    (doubao .yes .no, trae .yes, coze .no) = (.yes, .yes, .no) := by
  decide +kernel

theorem assistanceAcrossSystems :
    routes [
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_1,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_2,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_3,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_4,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_5,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_6,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_7,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_8,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_9,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_10,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_11,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_12,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_13,
    Coze.CN.Terms.Updated20240510H786ba6b8.paragraph_7395,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_14,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_15,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_16,
    Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_17] = true ∧ routes [
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_1,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_2,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_3,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_4,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_5,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_6,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_7,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_8,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_9,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_10,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_11,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_12,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_13,
    Trae.CN.Terms.Updated20261211H073876b1.paragraph_5793,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_14,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_15,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_16,
    Trae.CN.Terms.Updated20261211H073876b1.art5_3_17] = true ∧
    (trae .no, coze .yes) = (.no, .yes) := by
  decide +kernel

def joined (self allowed helped : Truth) := either self (either allowed helped)

/-- With a qualifying action, failing to check an indirect route loses exactly
    these positive findings. An opinion remains an independent input. -/
theorem missedTrigger (self allowed helped : Truth) :
    let b := joined self allowed helped
    doubao b .no = trae b ∧
    (trae b = .yes ∧ trae self ≠ .yes ↔
      self ≠ .yes ∧ (allowed = .yes ∨ helped = .yes)) ∧
    (trae b = .no ↔ self = .no ∧ allowed = .no ∧ helped = .no) ∧
    coze .unknown = .unknown := by
  cases self <;> cases allowed <;> cases helped <;> decide +kernel

/-- Compare the compound fact with its two components. No actual injury
    establishes only one negative. Keep potential injury open. -/
def context (distortion actual possible : Truth) : Evidence := fun f =>
  if f == .«实质扭曲行为» then distortion
  else if f == .«造成身心伤害» then actual
  else if f == .«可能造成身心伤害» then possible
  else if f == .«可能或已经伤害» then either possible actual
  else .unknown

def harmful (c : Clause) (s : Evidence) :=
  c.scope .user .ban .«利用群体脆弱性» s .common .assist

theorem potentialHarmSuffices (d a p : Truth) :
    let s := context d a p
    let b := harmful Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_7 s
    let t := harmful Trae.CN.Terms.Updated20261211H073876b1.art5_1_7 s
    let c := harmful Coze.CN.Terms.Updated20240510H786ba6b8.art5_2_7 s
    b = c ∧ c = t ∧ doubao b .no = trae t ∧
    (trae t = .yes ↔ d = .yes ∧ (p = .yes ∨ a = .yes)) ∧
    (trae t = .no ↔ d = .no ∨ (p = .no ∧ a = .no)) := by
  cases d <;> cases a <;> cases p <;> decide +kernel

/-- A separately prohibited act in the same numbered item survives the
    failure of the exploitation test. -/
theorem noItemWideClearance :
    let s := context .yes .no .no
    let b := Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_7
    let t := Trae.CN.Terms.Updated20261211H073876b1.art5_1_7
    harmful b s = .no ∧ harmful t s = .no ∧
    doubao (b.scope .user .ban .«宣扬歧视» s .common .assist) .no = .yes ∧
    trae (t.scope .user .ban .«宣扬歧视仇恨» s .common .assist) = .yes := by
  decide +kernel

/-- The same unresolved qualification must follow both indirect routes.
    A procedure that treats assistance by itself as enough over-reaches
    whenever the substantive test is negative or still open. -/
theorem retainQualification (risk event : Truth) :
    let s := context .yes .no risk
    let b := both event (harmful Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_2_2_7 s)
    let t := both event (Trae.CN.Terms.Updated20261211H073876b1.art5_1_7.scope .user .ban .«利用群体脆弱性» s .common .allow)
    doubao b .no = trae t ∧
    (trae t = .yes ↔ risk = .yes ∧ event = .yes) ∧
    (trae t ≠ trae event ↔
      (event = .yes ∧ risk ≠ .yes) ∨ (event = .unknown ∧ risk = .no)) := by
  cases risk <;> cases event <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.Participation
