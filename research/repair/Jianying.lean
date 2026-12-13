import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Agreement
import research.repair.Engine

namespace Repair.Jianying
open Lean4Terms Lean4Terms.Agreements Scoped
open Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
  (art3_2_2 art3_5 art5_15 art10_5)
open Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
  (art10_1 art10_2 art2_3)

set_option maxHeartbeats 4000000

/-- One commercial use of a paid component in one design. Other compliance is
    assessed independently of the disputed ban. No presumption of ownership. -/
structure Use where
  mainland : Truth := .yes
  lawful : Truth := .yes
  compliant : Truth := .yes
  marked : Truth := .yes
  listed : Truth := .yes
  inTerm : Truth := .yes
  revoked : Truth := .no
  pageOverride : Truth := .no
  special : Truth := .no
  mixed : Truth := .no
  outsideRaw : Truth := .no
  paidService : Truth := .yes
  companyRight : Truth := .yes
  beyond : Truth := .no
  otherTerm : Truth := .no
  written : Truth := .no
  sameMatter : Truth := .yes
  inconsistent : Truth := .yes
  deriving Repr

def facts (u : Use) : Evidence
  | .«大陆» => u.mainland
  | .«合法使用» => u.lawful
  | .«遵守平台规则» => u.compliant
  | .«特殊标记» => u.marked
  | .«许可期内» => u.inTerm
  | .«页面另定» => u.pageOverride
  | .«会员另定» => u.special
  | .«许可已撤销» => u.revoked
  | .«协议另有约定» => u.otherTerm
  | .«公司事先书面同意» => u.written
  | .«混用个人及商业素材» => u.mixed
  | .«使用付费素材» => .yes
  | .«付费服务» => u.paidService
  | .«规则不一致» => u.inconsistent
  | .«同一事项冲突» => u.sameMatter
  | _ => .unknown

def licenseGate (u : Use) := art3_2_2.scope .user .permission .«有限商用素材» (facts u)

theorem source (u : Use) :
    licenseGate u = either .no (both (both
      (conjunction [u.mainland, u.lawful, u.compliant, u.marked, u.inTerm])
      (conjunction [invert u.pageOverride, invert u.special, invert u.revoked])) .yes) := by rfl

def support (u : Use) := conjunction [licenseGate u, u.listed, invert u.mixed,
  invert u.outsideRaw, invert u.beyond]

def guard (u : Use) : Field → Truth
  | .label => u.marked
  | .scope => conjunction [u.mainland, u.lawful, u.compliant, u.listed]
  | .timing => both u.inTerm (invert u.revoked)
  | .limits => conjunction [invert u.mixed, invert u.outsideRaw, invert u.beyond]
  | .exceptions => both (invert u.pageOverride) (invert u.special)

def vote (cl : Clause) (act : Action) (ref : String) (u : Use) : Truth :=
  if cl.rules.any fun r ↦ r.action == act && r.takesPriority.contains ref then
    cl.scope .provider .priority act (facts u)
  else .unknown

def book (u : Use) : Book where
  grant := ⟨"H", "3.2.2", .permission, support u⟩
  restriction := ⟨"F", "10.1", .ban, conjunction [u.paidService, u.companyRight,
    art10_1.scope .user .ban .«商业使用» (facts u)]⟩
  safeguards := [
    ⟨"H", "3.5", .ban, art3_5.scope .user .ban .«商业使用作品» (facts u)⟩,
    ⟨"H", "5(15)", .ban, both u.outsideRaw (art5_15.scope .user .ban .«站外使用素材» (facts u))⟩,
    ⟨"F", "10.2", .ban, conjunction [u.paidService, u.beyond,
      art10_2.scope .user .ban .«超范围使用内容» (facts u)]⟩]
  evidence := guard u
  priority := [
    ⟨.named 0 1, vote art10_5 .«素材协议优先» "其他服务协议及规则" u⟩,
    ⟨.named 1 0, vote art2_3 .«付费协议优先» "素材许可@H" u⟩]

theorem binding (u : Use) : Faithful (book u) := by
  refine ⟨?_, rfl⟩
  change support u = .yes ↔ admitWhen (guard u) = .yes
  have eitherYes (v : Truth) : either .no v = .yes ↔ v = .yes := by cases v <;> decide
  simp [support, source, eitherYes, admitWhen, fields, guard, allKnown, bothYes,
    and_assoc, and_comm, and_left_comm]

theorem safe (u : Use) : Safe (book u) (applyEdit (book u) (.exceptWhen fields)) :=
  exactRepair _ (binding u)

theorem noNew (u : Use) : introduced (book u) (applyEdit (book u) (.exceptWhen fields)) = [] :=
  emptyDelta _ _ (safe u)

def regular : Use := {}
def mixed : Use := { mixed := .yes }
def externalUse : Use := { outsideRaw := .yes }
def memberWins : Use := { sameMatter := .no }
def uncertain : Use := { sameMatter := .unknown }
def tests : List Use :=
  [regular, { regular with marked := .no }, { regular with listed := .no },
   { regular with revoked := .yes }, mixed, externalUse, { regular with pageOverride := .yes },
   { regular with written := .yes }, { regular with companyRight := .unknown },
   { regular with paidService := .no }, { regular with special := .yes },
   { regular with inTerm := .unknown }, { regular with beyond := .yes }, memberWins, uncertain]

theorem synthesized : shortlist (tests.map book) = [fields] := by decide +kernel

theorem allRepairs (fs : List Field) (h : fs ∈ branches fields) :
    (∀ u, Safe (book u) (applyEdit (book u) (.exceptWhen fs))) ↔ fs = fields :=
  uniqueGuard book tests binding synthesized fs h

theorem concrete :
    (book regular).decision = .competing ∧
    (book { regular with sameMatter := .no }).decision = .right ∧
    (book { regular with sameMatter := .unknown }).decision = .unknown ∧
    (book { regular with special := .yes }).target = false ∧
    (book { regular with written := .yes }).target = false ∧
    (book { regular with otherTerm := .yes }).target = false ∧
    (book { regular with companyRight := .unknown }).decision = .unknown ∧
    (book { regular with inTerm := .unknown }).decision = .unknown ∧
    (applyEdit (book regular) (.exceptWhen fields)).decision = .coexist ∧
    scan (applyEdit (book regular) (.exceptWhen fields)).rows = [] := by
  decide +kernel

theorem broadResolves (u : Use) : (applyEdit (book u) .replaceWithGrant).target = false :=
  replaceResolves _ (binding u)

theorem displaced :
    scan (book mixed).rows = [] ∧
    introduced (book mixed) (applyEdit (book mixed) .replaceWithGrant) =
      [(⟨"F", "10.1", .permission, .yes⟩, ⟨"H", "3.5", .ban, .yes⟩)] ∧
    introduced (book externalUse) (applyEdit (book externalUse) .replaceWithGrant) =
      [(⟨"F", "10.1", .permission, .yes⟩, ⟨"H", "5(15)", .ban, .yes⟩)] ∧
    introduced (book { regular with beyond := .yes })
        (applyEdit (book { regular with beyond := .yes }) .replaceWithGrant) =
      [(⟨"F", "10.1", .permission, .yes⟩, ⟨"F", "10.2", .ban, .yes⟩)] ∧
    (applyEdit (book mixed) (.exceptWhen [.label])).rows ≠ (book mixed).rows ∧
    (applyEdit (book mixed) (.exceptWhen fields)).rows = (book mixed).rows := by
  decide +kernel

theorem clearScan (u : Use) :
    scan (applyEdit (book u) (.exceptWhen fields)).rows = [] := by
  have mx : art3_5.scope .user .ban .«商业使用作品» (facts u) = .yes ↔ u.mixed = .yes := by
    change either .no (both (both (both .yes u.mixed) .yes) .yes) = .yes ↔ _
    cases u.mixed <;> decide
  apply clean _ (binding u)
  · intro a c hit
    rw [scanIff] at hit
    obtain ⟨ha,hc,h⟩ := hit
    simp only [Book.rows, book, List.mem_cons, List.not_mem_nil, or_false] at ha hc
    rcases ha with rfl|rfl|rfl|rfl|rfl <;> rcases hc with rfl|rfl|rfl|rfl|rfl <;>
      simp [collides, opposite, support, allKnown, bothYes, negYes, mx, book] at h ⊢ <;> grind
  · simp [book]

/-- Equal conflict counts can conceal opposite dispositions. -/
theorem differentOutcomes :
    (book memberWins).decision = .right ∧
    (applyEdit (book memberWins) (.exceptWhen fields)).restriction.state = .no ∧
    (respectPriority (book memberWins)).restriction.state = .yes ∧
    (respectPriority (book memberWins)).grant.state = .no ∧
    scan (respectPriority (book memberWins)).rows = [] ∧
    (respectPriority (book regular)).grant.state = .yes ∧
    (respectPriority (book regular)).restriction.state = .no ∧
    (book uncertain).decision = .unknown ∧
    (respectPriority (book uncertain)).target = true := by
  decide +kernel

end Repair.Jianying
