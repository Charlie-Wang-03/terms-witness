import Lean4Terms.Analysis.ByteDance.ComponentGrant
import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material

namespace Lean4Terms.Analysis.ComponentRoutes
open Lean4Terms.Semantics Lean4Terms.Agreements
open ByteDance.ComponentGrant
open Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Material

-- Licensed, embedded parts with base use separately established. The bit means
-- positive evidence on this exact request. It does not express a legal prohibition.
def project (d : Dossier) : Part := ⟨false, true, d.cleared, true⟩

theorem faithful (ds : List Dossier) :
    publish (ds.map project) false ↔ ∀ d ∈ ds, d.evidence = .yes := by
  rw [strict]
  simp [aiInput, onward, project]
  have h (d : Dossier) : d.evidence = .yes ↔ d.cleared := by
    unfold Dossier.evidence
    split <;> simp_all [Support.yes, Support.no, Support.absent]
    split <;> decide
  simp [h]

theorem depthLimit (g : Grant) (tail : List Grant) (u : Use) (a b : Nat)
    (ok : route u b a (g :: tail)) :
    g.issuer = a ∧ g.component = u.component ∧ tail.length ≤ g.depth := by
  simp [route, Grant.matches] at ok
  grind

def item := embedded 1 2 8 6 [9] false ⟨0, some 10, true, false⟩ none
def request : Use := ⟨8, 6, 9, "CN", false, true, 5⟩
-- A separate, hypothetical permission from the owner.
def independent : Grant := {item with depth := 1}
def offered (actor : Nat) : Grant := {item with issuer := actor, holder := 3}
def dossier (component actor : Nat) : Dossier :=
  ⟨{request with component}, 1, 2, 3, [[independent, offered actor]], true⟩

theorem componentGap :
    art10_2.scope .user .duty .«具有原创或合法授权»
      (observe [.«发布», .«作品或内含组成部分»] []) = .yes ∧
    art10_3.scope .provider .permission .«多层再许可»
      (observe [.«发布», .«作品或内含组成部分»] []) .posted = .yes ∧
    route request 2 1 [item] ∧ ¬ route request 3 1 [item, offered 2] ∧
    (dossier 6 2).evidence = .yes ∧ (dossier 7 2).evidence = .no ∧
    (dossier 6 4).evidence = .no ∧
    Dossier.evidence {dossier 6 4 with complete := false} = .absent := by decide +kernel

theorem scopeChecks :
    ¬ item.matches {request with derivative := true} ∧
    ¬ item.matches {request with embedded := false} ∧
    ¬ item.matches {request with region := "US"} ∧
    ¬ item.matches {request with platform := 10} ∧
    ¬ item.matches {request with time := 10} ∧
    ¬ Grant.matches {item with revoked := some 5} request ∧
    ¬ route request 4 1 [independent, {offered 2 with depth := 1},
      {offered 3 with holder := 4}] ∧
    route request 4 1 [{independent with depth := 2}, {offered 2 with depth := 1},
      {offered 3 with holder := 4}] := by decide +kernel

-- Dropping issuer and component from the review leaves one undirected "onward" bit.
def coarse (d : Dossier) : Bool :=
  d.paths.any fun path ↦ path.any fun g ↦ g.depth > 0

theorem loss :
    ¬ ∃ f, classifies (fun d ↦ d ∈ [dossier 6 2, dossier 7 2, dossier 6 4])
      coarse Dossier.cleared f := by
  rintro ⟨f, h⟩
  have pos : f true = true := h (dossier 6 2) (by simp)
  have neg : f true = false := h (dossier 6 4) (by simp)
  exact Bool.noConfusion (pos.symm.trans neg)

end Lean4Terms.Analysis.ComponentRoutes
