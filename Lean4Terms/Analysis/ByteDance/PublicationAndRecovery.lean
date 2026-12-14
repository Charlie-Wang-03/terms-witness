import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement
import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.ByteDance.PublicationAndRecovery
open Lean4Terms.Agreements
abbrev toutiaoArt3_3 :=
  Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art3_3
abbrev toutiaoArt3_9 :=
  Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art3_9
abbrev hongguoArt2_4 :=
  Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art2_4
abbrev hongguoArt2_9 :=
  Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art2_9
abbrev hongguoArt4_2_4_1 :=
  Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_1
abbrev xiguaArt3_4 :=
  Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.art3_4
abbrev xiguaArt4_3_1 :=
  Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_1
abbrev douyinArt3_4 :=
  Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art3_4
abbrev douyinArt4_3_1 :=
  Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_1

/-- The input is measured from actual receipt, not from last use or sending.
    Both products share the complete, inactive history. A supplied deadline is
    evaluated independently from the calendar anniversary in the Toutiao text. -/
def quiet (n d : Nat) : Evidence :=
  observe ([.«已收提示», .«期间未登录», .«期间未使用»] ++
    (if 6 ≤ n then [.«收提示后六个月届满»] else []) ++
    (if d ≤ n then [.«提示后指定期限届满»] else []))
    ((if 6 ≤ n then [] else [.«收提示后六个月届满»]) ++
    (if d ≤ n then [] else [.«提示后指定期限届满»]))

def news (n d : Nat) := toutiaoArt3_9.scope .provider .duty .«收回账号» (quiet n d)
def drama (n d : Nat) := hongguoArt2_9.scope .provider .duty .«收回账号» (quiet n d)

theorem differentIntervals (n d : Nat) :
    news n d ≠ drama n d ↔ (6 ≤ n ∧ n < d) ∨ (d ≤ n ∧ n < 6) := by
  have h : n < d ↔ ¬ d ≤ n := by omega
  have k : n < 6 ↔ ¬ 6 ≤ n := by omega
  rw [h,k]
  unfold news drama quiet
  by_cases a : 6 ≤ n <;> by_cases b : d ≤ n <;>
    simp only [a, b, ite_true, ite_false] <;> decide +kernel

theorem uniformExactly (d : Nat) :
    (∀ n, news n d = drama n d) ↔ d = 6 := by
  constructor
  · intro same
    apply Nat.le_antisymm
    · exact Nat.le_of_not_gt fun h ↦
        (differentIntervals 6 d).mpr (.inl ⟨Nat.le_refl _, h⟩) (same 6)
    · exact Nat.le_of_not_gt fun h ↦
        (differentIntervals d d).mpr (.inr ⟨Nat.le_refl _, h⟩) (same d)
  · intro h n
    apply Classical.byContradiction
    intro diverge
    have bad := (differentIntervals n d).mp diverge
    omega

theorem bothErrors :
    news 6 7 = .yes ∧ drama 6 7 = .no ∧
    news 4 4 = .no ∧ drama 4 4 = .yes := by decide +kernel

theorem headline :
    let s := observe [] []
    douyinArt4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .erase = .unknown ∧
    hongguoArt4_2_4_1.scope .user .ban .«标题夸张且严重不符» s .common .erase = .unknown ∧
    xiguaArt4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .erase = .yes ∧
    douyinArt4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .distribute = .unknown ∧
    hongguoArt4_2_4_1.scope .user .ban .«标题夸张且严重不符» s .common .distribute = .yes ∧
    xiguaArt4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .distribute = .yes := by
  decide +kernel

theorem accountLoan :
    let s := observe [.«公司书面同意», .«合理怀疑非本人»] []
    toutiaoArt3_3.scope .user .ban .«借用账号» s = .no ∧
    hongguoArt2_4.scope .user .ban .«借用账号» s = .no ∧
    xiguaArt3_4.scope .user .ban .«借用账号» s = .yes ∧
    douyinArt3_4.scope .user .ban .«借用账号» s = .yes ∧
    hongguoArt2_4.scope .provider .power .«注销账号» s = .yes ∧
    toutiaoArt3_3.scope .provider .power .«注销账号» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.ByteDance.PublicationAndRecovery
