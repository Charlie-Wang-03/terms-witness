import Lean4Terms.Domains.Refunds.Playtime

namespace Lean4Terms.Analysis.Storefronts.GiftRoute

open Lean4Terms.Domains.Refunds

-- Redeemed Steam gift, or an Epic gift still awaiting acceptance.
-- Compare who can cause a return to the sender, keeping each lifecycle distinct.
inductive Actor where
  | sender | recipient
  deriving DecidableEq

def steam (actor : Actor) (inWindow : Bool) (minutes : Nat) :=
  inWindow = true ∧ belowTwoHours minutes ∧ actor = .recipient

def epicDecline (actor : Actor) (pending : Bool) :=
  pending = true ∧ actor = .recipient

-- E09 constrains an automatic return to the payment method, not every return to sender.
def methodBound (original decline owns cannotAccept : Bool) :=
  original = true → decline = true ∨ (owns = true ∧ cannotAccept = true)

-- Supplementary store and help descriptions. Assume the gift was not accepted.
def explained (decline duplicate expired delisted : Bool) :=
  decline = true ∨ duplicate = true ∨ expired = true ∨ delisted = true

def compatible (original sender d o c e r : Bool) :=
  methodBound original d o c ∧ (original = true → sender = true) ∧
  (explained d (o && c) e r → sender = true)

theorem witness :
    steam .recipient true 50 ∧ ¬ steam .sender true 50 ∧
    ¬ steam .recipient true 120 ∧ epicDecline .recipient true ∧
    ¬ epicDecline .sender true ∧ ¬ epicDecline .recipient false ∧
    compatible true true false true true false false ∧
    compatible false true false false false true false ∧
    ¬ compatible true true false false false true false ∧
    ¬ compatible false false false true true false false := by
  simp [steam, belowTwoHours, epicDecline, compatible, methodBound, explained]

-- Add a stronger assumption that every return goes back to the original method.
theorem tension (d o c e r : Bool) :
    (¬ ∃ paid, compatible paid paid d o c e r) ↔
    (e = true ∨ r = true) ∧ d = false ∧ ¬ (o = true ∧ c = true) := by
  simp [Bool.exists_bool, compatible, methodBound, explained]
  grind

theorem separateChannels (d o c e r : Bool) :
    compatible (d || (o && c)) (d || (o && c) || e || r) d o c e r := by
  simp [compatible, methodBound, explained]
  grind

-- Proposed wording adds expiry and delisting to the permitted original-method routes.
theorem expanded (d o c e r : Bool) :
    ∃ paid : Bool, (explained d (o && c) e r → paid = true) ∧
      (paid = true → d = true ∨ (o = true ∧ c = true) ∨ e = true ∨ r = true) := by
  refine ⟨d || (o && c) || e || r, ?_⟩
  simp [explained]
  grind

-- Proposed receipt separates the actor from the refund destination.
def receipt (trigger : Actor → Prop) (actor payee : Actor) :=
  trigger actor ∧ payee = .sender

theorem repair (trigger : Actor → Prop) (onlyRecipient : ∀ a, trigger a → a = .recipient)
    (a p : Actor) (h : receipt trigger a p) : a ≠ p := by
  have ha := onlyRecipient a h.1
  rw [ha, h.2]
  decide

theorem routes :
    (∀ a, steam a true 50 → a = .recipient) ∧
    (∀ a, epicDecline a true → a = .recipient) ∧
    receipt (fun a => steam a true 50) .recipient .sender ∧
    receipt (fun a => epicDecline a true) .recipient .sender := by
  unfold receipt steam epicDecline belowTwoHours
  simp

end Lean4Terms.Analysis.Storefronts.GiftRoute
