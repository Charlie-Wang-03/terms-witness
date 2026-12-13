import Lean4Terms.Domains.Context
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.AgreementEvidence
open Lean4Terms.Semantics Lean4Terms.Agreements

theorem foldBridge (xs : List Fact) (f : Evidence) (v : Truth)
    (op : Truth → Truth → Truth) (rich : Support → Support → Support)
    (compat : ∀ a b, rich (.embed a) (.embed b) = .embed (op a b)) :
    xs.foldl (fun a x ↦ rich a (.embed (f x))) (.embed v) =
      .embed (xs.foldl (fun a x ↦ op a (f x)) v) := by
  induction xs generalizing v with
  | nil => rfl
  | cons x xs ih => simp only [List.foldl_cons, compat, ih]

/-- Exact on every three-valued input, including missing facts. -/
theorem gateConservative (g : Gate) (f : Evidence) :
    condition g (fun k ↦ .embed (f k)) = .embed (g.eval f) := by
  have m : ∀ a b, Support.meet (.embed a) (.embed b) = .embed (both a b) := by
    intro a b; cases a <;> cases b <;> rfl
  have j : ∀ a b, Support.join (.embed a) (.embed b) = .embed (either a b) := by
    intro a b; cases a <;> cases b <;> rfl
  have n : ∀ a, Support.negate (.embed a) = .embed (invert a) := by
    intro a; cases a <;> rfl
  have a := foldBridge g.required f .yes both Support.meet m
  have b := foldBridge g.excluded (fun k ↦ invert (f k)) .yes both Support.meet m
  have c := foldBridge g.alternatives f .no either Support.join j
  unfold condition Gate.eval
  simp only [n]
  rw [show Support.yes = .embed .yes from rfl, show Support.no = .embed .no from rfl]
  rw [a, b, c, m]
  split <;> apply m

theorem oldObservation (positive negative : List Fact) (f : Fact) :
    (signed positive negative f).forget = observe positive negative f := by
  unfold signed observe Support.forget
  cases positive.contains f <;> cases negative.contains f <;> rfl

theorem oldLoss :
    observe [] [] .«书面许可» = observe [.«书面许可»] [.«书面许可»] .«书面许可» ∧
    signed [] [] .«书面许可» ≠ signed [.«书面许可»] [.«书面许可»] .«书面许可» := by decide +kernel

section Doubao
open Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f

def license (s : Record) (domain : Support := .yes) :=
  findings [art2_11] ⟨.user, .provider, .«使用软件», .direct, .common⟩ s domain

def baseFacts : Record := signed [.«个人用途», .«合法使用»] [.«许可已撤销», .«商业用途»]

def application : Application :=
  ⟨"CN", agreement.version, .yes, .yes, .absent, .yes, .yes, ⟨10, some 20, true, false⟩, .no⟩

theorem distinguish :
    decision (license baseFacts) = .permitted ∧
    decision (license (signed [] [])) = .unresolved ∧
    decision (license baseFacts .no) = .outside ∧
    decision (license (signed [.«个人用途», .«合法使用», .«商业用途»]
      [.«许可已撤销», .«商业用途»])) = .disputedEvidence ∧
    decision (findings [art2_2] ⟨.user, .provider, .«商用输出», .direct, .common⟩
      (signed [.«生成输出»] []) .yes) = .prohibited := by decide +kernel

theorem applicability :
    applicable agreement "CN" application 10 false true = .yes ∧
    applicable agreement "CN" application 10 true true = .absent ∧
    applicable agreement "CN" application 20 false false = .no ∧
    applicable agreement "CN" application 9 false false = .no ∧
    applicable agreement "CN" {application with retroactive := .yes} 9 false false = .yes ∧
    applicable agreement "US" application 15 false true = .no ∧
    applicable agreement "CN" {application with version := "other"} 15 false true = .no ∧
    applicable agreement "CN" {application with assent := .disputed} 15 false true =
      .disputed := by decide +kernel

def special : Override :=
  ⟨⟨2706, "AI云盘须知", "hypothetical", .yes⟩, 1, 2, .«使用软件», .yes, .yes⟩

def priorityFacts := signed [.«使用专项», .«存在专项协议», .«同一事项冲突»] []

theorem priorityLocal (n : Nat) (other : n ≠ special.item) :
    displaces art2_6 .«专项优先» n 2 .«使用软件» priorityFacts special = .no := by
  simp [displaces, Ne.symm other]

theorem scopeWitness :
    displaces art2_6 .«专项优先» 1 2 .«使用软件» priorityFacts special = .yes ∧
    displaces art2_6 .«专项优先» 2 2 .«使用软件» priorityFacts special = .no ∧
    displaces art2_6 .«专项优先» 1 2 .«使用软件» priorityFacts
      {special with binding := ⟨2706, "更新公告", "newer", .yes⟩} = .absent ∧
    displaces art2_6 .«专项优先» 1 2 .«使用软件» priorityFacts
      {special with conflict := .disputed} = .disputed := by decide +kernel

-- A deliberately introduced, opposite rule. No claim that this rule exists in the contract.
def opposite : Clause := clause 0 "control" "" [express .user .ban .provider [.«使用软件»]]

theorem conflictIsLocal :
    let rows := findings [art2_11, opposite] ⟨.user, .provider, .«使用软件», .direct, .common⟩
      baseFacts .yes
    decision rows = .conflict ∧ supportFor rows .duty = .absent ∧
    decision [] = .unresolved := by decide +kernel

theorem limits :
    let warranty := findings [art14_6] ⟨.provider, .user, .«明示担保», .direct, .common⟩
      (signed [] []) .yes
    let power := findings [art2_11] ⟨.provider, .user, .«撤销软件许可», .direct, .common⟩
      (signed [] []) .yes
    supportFor warranty .disclaimer = .yes ∧ supportFor warranty .ban = .absent ∧
    supportFor power .power = .yes ∧ supportFor power .duty = .absent ∧
    decision (license (signed [.«个人用途», .«合法使用»] [.«商业用途»])) = .unresolved ∧
    decision (license baseFacts ++ findings [opposite]
      ⟨.user, .provider, .«使用软件», .direct, .common⟩ baseFacts .absent) = .unresolved := by
  decide +kernel

theorem interpretations :
    compareViews [Support.embed (disclosureBan .independentBans true false),
      Support.embed (disclosureBan .purposeLimited true false)] = .split ∧
    compareViews [Support.embed (disclosureBan .independentBans false false),
      Support.embed (disclosureBan .purposeLimited false false)] = .unanimousYes ∧
    compareViews [.yes, .absent] = .missing ∧
    compareViews [.disputed, .yes] = .contradictory ∧ compareViews [] = .missing := by
  decide +kernel

end Doubao

section Douyin
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1

theorem directed :
    let claims := findings [art8_5] ⟨.user, .provider, .«依法保护删除权», .direct, .common⟩
      (signed [.«法律范围»] []) .yes
    let powers := findings [art14_4] ⟨.provider, .user, .«处理违规内容», .direct, .common⟩
      (signed [.«违规内容»] []) .yes
    supportFor claims .claim = .yes ∧
    (claims.map (fun c ↦ c.performance.isSome)) = [true] ∧
    supportFor powers .power = .yes ∧ supportFor powers .duty = .absent ∧
    (powers.map (fun c ↦ c.performance.isSome)) = [false] := by decide +kernel

end Douyin
end Lean4Terms.Analysis.AgreementEvidence
