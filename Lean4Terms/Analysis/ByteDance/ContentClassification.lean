import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement
import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement

namespace Lean4Terms.Analysis.ByteDance.ContentClassification

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- One classified item per action. A match under another heading has to be
    established separately. A missing verb leaves the textual question open. -/
def covers (items : List Clause) (spread erase resist : Truth) : Bool :=
  !items.isEmpty && items.all fun c =>
    !c.rules.isEmpty && c.rules.all fun r =>
      let ban := fun w => c.scope .user .ban r.action (observe [] []) .common w
      ban .publish == .yes && ban .make == .yes && ban .copy == .yes &&
      ban .distribute == spread && ban .erase == erase &&
      c.scope .user .duty r.action (observe [] []) .common .resistSpread == resist

def removal (c : Clause) (a : Action) (breach other : Truth) : Truth :=
  c.scope .provider .power a fun f => if f == .«违反协议» then breach else other

/-- Isolate this ground, then restore the independent trigger. -/
def grounds (c : Clause) (a : Action) (separate : Bool) : Bool :=
  [Truth.yes, .no, .unknown].all fun b =>
    [Truth.yes, .no, .unknown].all fun o =>
      removal c a b o == (if separate then either b o else b)

def check (illegal adverse : List Clause) (spread erase : Truth)
    (c : Clause) (a : Action) (separate : Bool) :=
  covers illegal .yes .unknown .unknown && covers adverse spread erase .yes &&
  grounds c a separate

theorem distributionRequiresClassification :
    check [
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_1,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_2,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_3,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_4,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_5,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_6,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_7,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_8,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_9,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_10,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_11,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_12] [
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_1,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_2,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_3,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_4,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_5,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_6,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_7,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_8,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_9,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_10,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_11] .unknown .unknown
      Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art7_1 .«删除内容» true = true ∧
    check [
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_1,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_2,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_3,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_4,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_5,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_6,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_7,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_8,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_9,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_10,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_11,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_2_12] [
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_1,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_2,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_3,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_4,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_5,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_6,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_7,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_8,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_9,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_10,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art4_3_11] .unknown .unknown
      Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art8_1 .«删除内容» false = true ∧
    check [
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_1,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_2,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_3,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_4,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_5,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_6,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_7,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_8,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_9,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_10,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_11,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_3_12] [
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_1,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_2,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_3,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_4,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_5,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_6,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_7,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_8,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_9,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_10,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_2_4_11] .unknown .unknown
      Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art10_1 .«删除内容评论» true = true := by
  decide +kernel

theorem sameDistributionDifferentErasure :
    check [
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_1,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_2,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_3,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_4,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_5,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_6,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_7,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_8,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_9,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_10,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_11,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_2_12] [
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_1,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_2,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_3,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_4,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_5,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_6,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_7,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_8,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_9,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_10,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_11] .yes .yes
      Xigua.CN.UserAgreement.Effective20250215H45e427b5.art7_1 .«删除内容» true = true ∧
    check [
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_1,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_2,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_3,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_4,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_5,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_6,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_7,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_8,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_9,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_10,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_12,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_13,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_14] [
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_1,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_2,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_3,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_4,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_5,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_6,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_7,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_8,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_9,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_10,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_11,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_12] .yes .unknown
      Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art8_1 .«删除内容» true = true := by
  decide +kernel

/-- Pure distribution, no making/copying/posting. Resistance is independently
    evidenced. Do not infer either compliance or failure from the verb alone. -/
def relay (bad illegal : Clause) (a b : Action) (alsoIllegal : Truth) :=
  either (bad.scope .user .ban a (observe [] []) .common .distribute)
    (both alsoIllegal (illegal.scope .user .ban b (observe [] []) .common .distribute))

def firstRelay (t : Truth) :=
  relay Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_3_1 Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art4_2_1 .«标题夸张且严重不符»
    .«违背宪制原则» t

def secondRelay (t : Truth) :=
  relay Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_1 Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_3_1
    .«标题夸张且严重不符»
    .«违背宪制原则» t

theorem selectiveDivergence (t : Truth) :
    removal Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art7_1 .«删除内容» (firstRelay t) .no ≠
    removal Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art8_1 .«删除内容» (secondRelay t) .no ↔ t ≠ .yes := by
  cases t <;> decide +kernel

/-- Suppose the user successfully resisted by removing their own copy.
    Compare a verb-specific exception with clearing the whole case. -/
def eraseGround (c : Clause) : Truth :=
  c.rules.foldl (fun v r => either v
    (c.scope .user .ban r.action (observe [] []) .common .erase)) .no

def narrow (independent platform : Truth) :=
  removal Xigua.CN.UserAgreement.Effective20250215H45e427b5.art7_1 .«删除内容» independent platform

def blanket (platform : Truth) := removal Xigua.CN.UserAgreement.Effective20250215H45e427b5.art7_1 .«删除内容» .no platform

theorem overCorrection (independent platform : Truth) :
    eraseGround Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_1 = .yes ∧ eraseGround Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_1 = .unknown ∧
    narrow independent platform = either independent platform ∧
    (blanket platform ≠ narrow independent platform ↔
      (independent = .yes ∧ platform ≠ .yes) ∨
      (independent = .unknown ∧ platform = .no)) := by
  cases independent <;> cases platform <;> decide +kernel

/-- Only amend an express prohibition. Never fill another product's
    silence with an exception, including when all three facts are proved. -/
def corrected (c : Clause) (own protective hold : Truth) :=
  let g := eraseGround c
  if g == .yes then both g (invert (both own (both protective (invert hold)))) else g

theorem boundedException (own protective hold : Truth) :
    let x := corrected Xigua.CN.UserAgreement.Effective20250215H45e427b5.art4_3_1 own protective hold
    let h := corrected Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_2_4_1 own protective hold
    (x = .no ↔ own = .yes ∧ protective = .yes ∧ hold = .no) ∧
    (x = .yes ↔ own = .no ∨ protective = .no ∨ hold = .yes) ∧
    h = .unknown ∧
    removal Xigua.CN.UserAgreement.Effective20250215H45e427b5.art7_1 .«删除内容» (either x .yes) .no =
      removal Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art8_1 .«删除内容» (either h .yes) .no := by
  cases own <;> cases protective <;> cases hold <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.ContentClassification
