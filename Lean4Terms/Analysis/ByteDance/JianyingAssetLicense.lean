import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Agreement

namespace Lean4Terms.Analysis.ByteDance.JianyingAssetLicense
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

-- These two independent permissions face the same dissent rule.
def collision (s : Evidence) : Prop :=
  art1_6.scope .user .ban .«使用素材» s = .yes ∧
    (paragraph_42.scope .user .permission .«使用素材» s = .yes ∨
     art2_2.scope .user .permission .«使用素材» s = .yes)

theorem independentBits : collision
    (observe [.«不同意», .«创作剪辑», .«遵守素材规则», .«遵守平台规则»] []) := by
  unfold collision
  decide +kernel

-- Alternative reading: evidence of compliance entails absence of dissent.
theorem linkedAssent (s : Evidence)
    (consistent : (s .«遵守素材规则» = .yes ∨ s .«遵守平台规则» = .yes) →
      s .«不同意» ≠ .yes) : ¬ collision s := by
  rintro ⟨ban, grant⟩
  have h : s .«不同意» = .yes := by
    change either .no (both (both (both .yes (s .«不同意»)) .yes) .yes) = .yes at ban
    cases e : s .«不同意» <;> rw [e] at ban <;> first | rfl | contradiction
  apply consistent _ h
  rcases grant with a | b
  · left
    change either .no (both (both (both (both .yes (s .«创作剪辑»)) (s .«遵守素材规则»)) .yes) .yes) = .yes at a
    cases e : s .«遵守素材规则» <;> cases f : s .«创作剪辑» <;>
      rw [e, f] at a <;> first | rfl | contradiction
  · right
    change either .no (both (both (both (both .yes (s .«创作剪辑»)) (s .«遵守平台规则»)) .yes) .yes) = .yes at b
    cases e : s .«遵守平台规则» <;> cases f : s .«创作剪辑» <;>
      rw [e, f] at b <;> first | rfl | contradiction

theorem consistentUse :
    let s := observe [.«创作剪辑», .«遵守素材规则», .«遵守平台规则»] [.«不同意»]
    (s .«不同意» ≠ .yes) ∧ art1_6.scope .user .ban .«使用素材» s = .no ∧
    paragraph_42.scope .user .permission .«使用素材» s = .yes ∧
    art2_2.scope .user .permission .«使用素材» s = .yes := by decide +kernel

theorem mixedWork :
    let s := observe [.«大陆», .«合法使用», .«遵守平台规则», .«特殊标记», .«许可期内»,
      .«混用个人及商业素材», .«使用素材»] [.«页面另定», .«会员另定», .«许可已撤销»]
    art3_2_2.scope .user .permission .«有限商用素材» s = .yes ∧
    art3_5.scope .user .ban .«商业使用作品» s = .yes ∧
    art5_1.scope .user .ban .«再许可» s = .yes := by decide +kernel

end Lean4Terms.Analysis.ByteDance.JianyingAssetLicense
