import Lean4Terms.Domains.Erasure
import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material
import Lean4Terms.Analysis.ByteDance.CopyRecall
import Lean4Terms.Analysis.ByteDance.MemoryLag
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.CopyEvidence
open Lean4Terms.Semantics Lean4Terms.Agreements
open ByteDance.CopyRecall
open Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1

-- The scope list is supplied by the reading. Group repeated local serials
-- conservatively: every matching recipient must be under control.
theorem faithful (actor : Nat) (xs : List Copy) :
    controllable actor xs ↔ feasible (fun i ↦ ∃ x ∈ xs, x.address.serial = i)
      (fun i ↦ ∀ x ∈ xs, x.address.serial = i → x.controller = actor) := by
  rw [criterion]
  simp only [controllable, List.all_eq_true, beq_iff_eq]
  exact ⟨fun h _ _ x hx _ ↦ h x hx, fun h x hx ↦
    h x.address.serial ⟨x, hx, rfl⟩ x hx rfl⟩

def original : Copy := ⟨⟨1, 7⟩, .original, none, 1, true, true⟩
def memory : Copy := ⟨⟨1, 8⟩, .memory, some original.address, 1, true, false⟩
def shared (recipient : Nat) : Copy :=
  ⟨⟨recipient, 7⟩, .independent, some original.address, recipient, true, true⟩

theorem retention :
    removeAt original.address [original, memory, shared 2] =
      [{original with present := false}, memory, shared 2] ∧
    memory.present ∧ ¬ ByteDance.MemoryLag.available memory.useEnabled 3 1 ∧
    ByteDance.MemoryLag.available true 3 1 ∧
    controllable 1 [original, memory] ∧ ¬ controllable 1 [original, memory, shared 2] := by
  unfold ByteDance.MemoryLag.available
  decide +kernel

def duty (s : Record) := supportFor (findings [art3_11]
  ⟨.provider, .user, .«删除或匿名化等处理», .direct, .common⟩ s .yes) .duty

theorem exception :
    duty (signed [.«已注销»] []) = .absent ∧
    duty (signed [.«已注销»] [.«注销须知另定», .«法律规范另定»]) = .yes ∧
    duty (signed [.«已注销», .«法律规范另定»] []) = .no := by decide +kernel

def start : Recall := {copy := shared 2}
def delivered : Recall := {start with sent := true, receipt := .delivery}
def done : Recall := {delivered with copy := {shared 2 with present := false}}
def certified : Recall := {done with receipt := .completion}
def send : List RecallEvent := [.request ⟨2, 7⟩, .acknowledge 2]

theorem receiptCases :
    reachableFrom start delivered ∧ reachableFrom start done ∧ reachableFrom start certified ∧
    run recallStep start [.request ⟨3, 7⟩] = none ∧
    recallStep done (.certify 2 ⟨3, 7⟩) = none ∧ recallStep done (.certify 3 ⟨2, 7⟩) = none ∧
    recallStep delivered (.certify 2 ⟨2, 7⟩) = none ∧
    proofOfRemoval delivered = .absent ∧ proofOfRemoval done = .absent ∧
    proofOfRemoval certified = .yes := by
  exact ⟨⟨send, by decide⟩, ⟨send ++ [.erase 2], by decide⟩,
    ⟨send ++ [.erase 2, .certify 2 ⟨2, 7⟩], by decide⟩, by decide +kernel⟩

theorem demand :
    confirmation .yes .absent = .absent ∧ confirmation .yes .no = .no ∧
    confirmation .yes .yes = .yes ∧ evidenceAt ⟨2, 7⟩ delivered = .absent ∧
    evidenceAt ⟨2, 7⟩ certified = .yes ∧ evidenceAt ⟨3, 7⟩ certified = .absent := by
  decide +kernel

theorem invisible :
    ¬ (∃ f, classifies (reachableFrom start) visible (fun s ↦ s.copy.present) f) ∧
    ¬ Knows (reachableFrom start) visible (visible delivered) (fun s ↦ ¬ s.copy.present) ∧
    ¬ Knows (reachableFrom start) visible (visible delivered) (fun s ↦ s.copy.present) := by
  obtain ⟨a, b, _⟩ := receiptCases
  refine ⟨?_, fun h ↦ h.2 delivered a rfl rfl, fun h ↦ Bool.noConfusion (h.2 done b rfl)⟩
  rintro ⟨f, h⟩
  have yes : f (visible delivered) = true := h delivered a
  have no : f (visible delivered) = false := h done b
  exact Bool.noConfusion (yes.symm.trans no)

def sound (s : Recall) : Prop := s.receipt = .completion → s.copy.present = false

theorem invariant (events : List RecallEvent) (s t : Recall) (prior : sound s)
    (ok : run recallStep s events = some t) : sound t := by
  induction events generalizing s with
  | nil => simp [run] at ok; subst t; exact prior
  | cons e es ih =>
    simp only [run, Option.bind_eq_some_iff] at ok
    obtain ⟨u, hu, h⟩ := ok
    apply ih u _ h
    unfold sound at *
    cases e <;> simp [recallStep] at hu <;> obtain ⟨_, rfl⟩ := hu <;> simp_all

theorem bound (t : Recall) (target : Address) (path : reachableFrom start t)
    (verified : evidenceAt target t = .yes) :
    target = t.copy.address ∧ t.copy.present = false := by
  obtain ⟨es, h⟩ := path
  have hs := invariant es start t (by simp [sound, start]) h
  unfold evidenceAt proofOfRemoval at verified
  split at verified
  · rename_i same
    refine ⟨eq_of_beq same, hs ?_⟩
    split at verified
    · rename_i completed
      exact eq_of_beq completed
    · contradiction
  · contradiction

theorem verifiable :
    Knows (reachableFrom start) visible (visible certified) (fun s ↦ ¬ s.copy.present) := by
  refine ⟨⟨certified, receiptCases.2.2.1, rfl⟩, ?_⟩
  rintro t ⟨es, h⟩ seen
  have certificate : t.receipt = .completion := congrArg (fun p ↦ p.2.2) seen
  rw [invariant es start t (by simp [sound, start]) h certificate]
  decide

end Lean4Terms.Analysis.CopyEvidence
