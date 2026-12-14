import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement
import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement

namespace Lean4Terms.Analysis.ByteDance.ConsentScope

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- A letter scoped to information use is not evidence of prior consent
    to a different activity. Vary one fact on a qualifying valuation. -/
def replace (s : Evidence) (key : Fact) (v : Truth) : Evidence :=
  fun f => if f == key then v else s f

def useMatrix (cs : List Clause) (key : Fact) (extended : Bool) : Bool :=
  !cs.isEmpty && cs.all fun c =>
    !c.rules.isEmpty && c.rules.all fun r =>
      let s := r.gate.exampleState
      let test := fun w => c.scope .userOrThird .ban r.action s .common w
      let extra := if extended then Truth.yes else .unknown
      test .direct == .yes && test .assist == .yes &&
      test .allow == extra && test .authorize == extra &&
      r.assess s .yes == .breached &&
      r.assess (replace s key .yes) .yes == .outside &&
      r.assess (replace s key .unknown) .yes == .unknown &&
      r.assess (replace s .«事先书面许可» .yes) .yes == .breached &&
      r.assess (replace s .«法律允许» .yes) .yes == .breached

/-- Keep any specific authorization, knowledge or use input fixed. The
    experiment concerns the inherited exceptions of the surrounding list. -/
def conductMatrix (cs : List Clause) (key : Fact) (inherited : Bool) : Bool :=
  !cs.isEmpty && cs.all fun c =>
    !c.rules.isEmpty && c.rules.all fun r =>
      let s := r.gate.exampleState
      r.force == .ban && r.assess s .yes == .breached &&
      r.assess (replace s key .yes) .yes == .breached &&
      [Fact.«事先书面许可», .«法律允许»].all fun e =>
        r.assess (replace s e .yes) .yes == (if inherited then .outside else .breached) &&
        r.assess (replace s e .unknown) .yes == (if inherited then .unknown else .breached)

def paired (conduct info : List Clause) (key : Fact) (extended : Bool) :=
  conductMatrix conduct key extended && useMatrix info key extended

theorem asymmetricExceptions :
    paired [
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_1,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_2,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_3,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_4,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_5,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_6,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_7,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_8,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_9,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_10,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_11,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_12] [
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_1,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_2,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_3,
    Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_4] .«书面许可» true = true ∧
    paired [
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_1,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_2,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_3,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_4,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_5,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_6,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_7,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_8,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_9,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_10,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_11] [
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art6_1_1,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art6_1_2,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art6_1_3,
    Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art6_1_4] .«公司书面许可» true = true := by
  decide +kernel

theorem localExceptionsOnly :
    paired [
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_1,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_2,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_3,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_4,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_5,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_6,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_7,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_8,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_9,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_10,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_2_11] [
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_1,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_2,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_3,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_4,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_5,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_6,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_7,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_8,
    Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_9] .«书面许可» false = true ∧
    paired [
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_1,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_2,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_3,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_4,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_5,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_6,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_7,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_8,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_9,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_10,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_2_11] [
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_1,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_2,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_3,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_4,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_5,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_6,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_7,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_8,
    Xigua.CN.UserAgreement.Effective20250215H45e427b5.art5_3_9] .«书面许可» false = true ∧
    paired [
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_1,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_2,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_3,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_4,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_5,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_6,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_7,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_8,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_9,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_10,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_2_11] [
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_1,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_2,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_3,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_4,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_5,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_6,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_7,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_8,
    Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art5_3_9] .«公司书面同意» false = true ∧
    paired [
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_1,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_2,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_3,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_4,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_5,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_6,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_7,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_8,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_9,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_10,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_2_11] [
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_1,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_2,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_3,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_4,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_5,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_6,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_7,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_8,
    Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art4_1_3_9] .«书面许可» false = true := by
  decide +kernel

/-- Compare two independently evidenced acts. The common business purpose
    is fixed. A legal exception is expressly ruled out for this test. -/
def facts (prior letter : Truth) : Evidence := fun f =>
  if f == .«事先书面许可» then prior
  else if f == .«书面许可» || f == .«公司书面许可» then letter
  else observe [.«使用», .«商业用途», .«明知他人危害», .«明知他人危害网络安全»] [.«法律允许»] f

def doubao (p l : Truth) :=
  let s := facts p l
  either (Doubao.CN.UserAgreement.Effective20260917H4741956f.art5_1_2_3.scope .user .ban .«推广帮助» s)
    (Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_1.scope .userOrThird .ban .«复制内容» s .common .assist)

def toutiao (p l : Truth) :=
  let s := facts p l
  either (Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art5_1_2_3.scope .user .ban .«广告推广» s)
    (Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art6_1_1.scope .userOrThird .ban .«复制信息» s .common .assist)

/-- A single permission flag gives a different answer precisely when the two
    records differ, including the case of a missing record. -/
theorem blanketFlag (prior letter : Truth) :
    let flag := either prior letter
    doubao prior letter = toutiao prior letter ∧
    doubao prior letter = invert (both prior letter) ∧
    (toutiao flag flag ≠ doubao prior letter ↔ prior ≠ letter) := by
  cases prior <;> cases letter <;> decide +kernel

/-- Copying for business and copying by improper means are separate tests.
    Evaluate the two contracts independently under matched assumptions. -/
def copying (business improper : Truth) : Evidence := fun f =>
  if f == .«商业用途» then business
  else if f == .«不正当手段» then improper
  else if f == .«书面许可» then .no else .unknown

theorem copyingIsNotOnePredicate (business improper : Truth) :
    let s := copying business improper
    (Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art5_3_4.scope .userOrThird .ban .«复制内容» s .common .assist ≠
      Doubao.CN.UserAgreement.Effective20260917H4741956f.art6_1_1.scope .userOrThird .ban .«复制内容» s .common .assist ↔
      business ≠ improper) := by
  cases business <;> cases improper <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.ConsentScope
