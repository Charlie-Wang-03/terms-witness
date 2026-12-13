import Lean4Terms.Domains.Procedure
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.AccountProcess
open Lean4Terms.Semantics Lean4Terms.Agreements
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1

theorem replayIff {S E : Type} (step : S → E → Option S) (s t : S) (es : List E) :
    run step s es = some t ↔ Path step s es t := by
  induction es generalizing s with
  | nil =>
    constructor
    · intro h
      have : s = t := Option.some.inj h
      subst t
      exact .done _
    · intro h; cases h; rfl
  | cons e es ih =>
    constructor
    · intro h
      cases he : step s e with
      | none => simp [run, he] at h
      | some u => exact .next he ((ih u).mp (by simpa [run, he] using h))
    · intro h
      cases h with
      | next he tail => simp [run, he, (ih _).mpr tail]

def holder : Session := ⟨1, 55, ⟨7, 1⟩, [.individual], .yes⟩
def other : Session := ⟨2, 55, ⟨7, 2⟩, [.individual], .yes⟩
def administrator : Session := ⟨2, 55, ⟨7, 1⟩, [.admin, .payer], .yes⟩

/-- Credential access does not override the own-account restriction in 3.11. -/
def filing (s : Session) (grants : List Mandate := []) : Support :=
  let own := s.principal == holder.principal && s.account == holder.account
  let permit := supportFor (findings [art3_11]
    ⟨.user, .provider, .«申请注销», .direct, .common⟩
    (fun f ↦ if f == .«本人账号» then .ofBool own else .absent) .yes) .permission
  permit.meet (authority s holder.principal holder.account .«申请注销» grants)

def success : List Operation := [.apply, .accept, .verify, .approve, .perform, .terminate]
def retry : List Operation := [.apply, .accept, .fail, .appeal, .restore]

theorem capability :
    holder.phone = other.phone ∧ holder.account ≠ other.account ∧
    filing holder = .yes ∧ filing other = .no ∧
    authority administrator 1 holder.account .«申请注销» [] = .absent ∧
    filing administrator [⟨1, 2, holder.account, .«申请注销», .yes⟩] = .no ∧
    authority administrator 1 holder.account .«使用软件»
      [⟨1, 2, holder.account, .«使用软件», .yes⟩] = .yes := by decide +kernel

theorem reachable :
    Path (process (filing holder)) .live success .closed ∧
    Path (process (filing holder)) .live retry .restored ∧
    Path (process (filing holder)) .live [.apply] .filed ∧
    run (process (filing holder)) .live [.apply, .terminate] = none := by
  simp only [← replayIff]
  decide +kernel

theorem unilateral (s : Phase) (es : List Operation) (solo : singleParty .individual es)
    (openState : s ≠ .closed) : run (process (filing holder)) s es ≠ some .closed := by
  induction es generalizing s with
  | nil => simpa [run] using openState
  | cons e es ih =>
    have he := solo e (by simp)
    have tail : singleParty .individual es := fun f hf ↦ solo f (by simp [hf])
    cases h : process (filing holder) s e with
    | none => simp [run, h]
    | some t =>
      have ht : t ≠ .closed := by
        intro eq
        subst t
        cases e <;> simp [Operation.controller] at he
        all_goals cases s <;> simp [process] at h
        all_goals split at h <;> contradiction
      simpa [run, h] using ih t tail ht

end Lean4Terms.Analysis.AccountProcess
