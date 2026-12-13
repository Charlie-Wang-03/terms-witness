import Lean4Terms.Analysis.ByteDance.RenewalOrder
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.CollectionScope

namespace Lean4Terms.Analysis.CollectionTiming
open Lean4Terms.Semantics
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.CollectionScope
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.RenewalOrder

theorem faithful (b : Billing) (standing : Bool) :
    keeps b standing ↔ survives standing b.enrolled b.order b.cancel := by
  simp [keeps, survives]

theorem divergence (b : Billing) :
    (keeps b true ∧ ¬ keeps b false) ↔ b.enrolled < b.cancel ∧ b.cancel ≤ b.order := by
  simp only [faithful]
  exact ByteDance.RenewalOrder.split _ _ _

-- Aligned and early channels, same expiry and cancellation. Test the individual reading.
theorem channelBoundary (b : Billing) :
    (keeps b false ∧ ¬ keeps {b with lead := 0} false) ↔
      b.enrolled < b.cancel ∧ b.expiry - b.lead < b.cancel ∧ b.cancel ≤ b.expiry := by
  simp [keeps, Billing.order]
  grind

def scheduled (lead cancel : Nat) : Billing := ⟨240, lead, 0, cancel⟩

theorem comparison :
    readings (scheduled 0 217) = .split ∧ readings (scheduled 24 217) = .unanimousYes ∧
    readings (scheduled 24 216) = .split ∧ readings (scheduled 24 215) = .split ∧
    readings (scheduled 241 217) = .missing ∧
    Collection.valid ⟨216, some 219, some 241⟩ ∧
    ¬ Collection.valid ⟨216, some 219, some 218⟩ := by decide +kernel

theorem lostChannel :
    ¬ ∃ f, classifies (fun b ↦ b ∈ [scheduled 0 217, scheduled 24 217])
      (fun b ↦ (b.expiry, b.enrolled, b.cancel)) (fun b ↦ keeps b false) f := by
  rintro ⟨f, h⟩
  have no : f (240, 0, 217) = false := h (scheduled 0 217) (by simp)
  have yes : f (240, 0, 217) = true := h (scheduled 24 217) (by simp)
  exact Bool.noConfusion (yes.symm.trans no)

def shifted (offset : Nat) : Calendar :=
  ⟨fun t ↦ (t + offset) / 24, fun d ↦ d % 7 < 5⟩

theorem hours (sent debit : Nat) (h : sent ≤ debit) :
    reminder (shifted 0) .elapsedHours sent ⟨0, some debit, none⟩ = .yes ↔
      PriceNotice.timely sent debit := by
  have a : ¬ debit / 24 < sent / 24 := by omega
  simp [reminder, Collection.valid, distance, shifted, Nat.not_lt.mpr h, a,
    Support.ofBool, Support.yes, PriceNotice.timely]
  omega

theorem clocks :
    let c : Collection := ⟨119, some 120, none⟩
    reminder (shifted 0) .civilDays 23 c = .yes ∧
    reminder (shifted 8) .civilDays 23 c = .no ∧
    reminder (shifted 0) .elapsedHours 23 c = .no ∧
    reminder (shifted 0) .elapsedHours 0 c = .yes ∧
    reminder (shifted 0) .workingDays 0 c = .no ∧
    reminder (shifted 0) .civilDays 23 ⟨119, none, none⟩ = .absent := by decide +kernel

end Lean4Terms.Analysis.CollectionTiming
