import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement
import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement

namespace Lean4Terms.Analysis.ByteDance.ProtectionMandate

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- A work is uploaded. Test posting separately. The model deliberately
    fixes the object and does not infer ownership from an upstream licence. -/
def work (posted owner mandate : Truth) : Evidence := fun f =>
  if f == .«发布» then posted
  else if f == .«用户有知识产权» || f == .«用户享有知识产权» then owner
  else if f == .«前款授权» then mandate
  else observe [.«上传», .«作品或内含组成部分», .«已上传发布», .«上传发布»,
    .«功能支持», .«功能允许再创作», .«内容被侵权»] [] f

def promise (c : Clause) (p : Truth) :=
  c.scope .user .duty .«具有原创或合法授权» (work p .unknown .unknown)

def grant (c : Clause) (p : Truth) (reading : Reading) :=
  c.scope .provider .permission .«多层再许可» (work p .unknown .unknown) reading

/-- Assume the protection paragraph covers uploads. The scope of the
    preceding grant is then a second, independent gate. -/
def enforce (c : Clause) (owner mandate : Truth) (p : Truth := .no) :=
  c.scope .provider .power .«自行维权» (work p owner mandate)

def test (w g e : Clause) : Bool :=
  [Truth.yes, .no, .unknown].all fun p =>
    let broad := grant g p .uploaded
    let narrow := grant g p .posted
    promise w p == p && broad == .yes && narrow == p &&
    [Truth.yes, .no, .unknown].all fun owner =>
      enforce e owner broad p == owner && enforce e owner narrow p == both owner p

theorem cascadingLoss :
    test Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art10_2 Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art10_3 Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art10_4 = true ∧
    test Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_2 Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_3 Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_4 = true ∧
    test Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_2 Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_3 Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_4 = true ∧
    test Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art7_2 Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art7_3 Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art7_4 = true := by
  decide +kernel

/-- In the matched infringement case, Toutiao uses an independent mandate.
    Under the broad reading of the object, no preceding grant is required
    by its enforcement rule. No platform is obliged to bring a claim. -/
def news (owner mandate : Truth) :=
  Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art9_4.scope .provider .power .«自行实施维权» (work .no owner mandate)

theorem independentRoute (owner : Truth) :
    promise Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art9_2 .no = .yes ∧ promise Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_2 .no = .no ∧
    news owner .no = owner ∧
    (news owner .no ≠ enforce Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_4 owner (grant Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_3 .no .posted)
      ↔ owner ≠ .no) := by
  cases owner <;> decide +kernel

/-- Proposed separate, optional authority to protect the work. It neither
    revives commercial sublicensing nor implies that an owner consented. -/
def protectedOnly (p owner optIn : Truth) :=
  let licence := grant Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_3 p .posted
  (licence, enforce Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_4 owner (either licence optIn) p)

theorem independentOptIn (p owner optIn : Truth) :
    let pair := protectedOnly p owner optIn
    pair.1 = promise Xigua.CN.UserAgreement.Effective20250215H45e427b5.art10_2 p ∧
    pair.2 = both owner (either p optIn) ∧
    (pair.2 = .yes ↔ owner = .yes ∧ (p = .yes ∨ optIn = .yes)) ∧
    (optIn = .yes → pair.2 = news owner .no) := by
  cases p <;> cases owner <;> cases optIn <;> decide +kernel

/-- Fix the feature as enabled. Delaying the grant alone leaves another
    route under an upload-inclusive reading of the separate reuse clause. -/
def reuse (c : Clause) (f : Force) (a : Action) (p : Truth) :=
  c.scope .otherUser f a (work p .unknown .no)

theorem remainingReuse (p : Truth) :
    let d := reuse Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art10_5 .possibility .«复用创作» p
    let u := reuse Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_5 .permission .«创作使用» p
    let z := reuse Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art9_5 .permission .«创作发布时使用他人内容» p
    d = .yes ∧ u = .yes ∧ z = .yes ∧
    (u ≠ grant Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_3 p .posted ↔ p ≠ .yes) ∧
    both u p = grant Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art11_3 p .posted ∧ both d p = grant Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art10_3 p .posted := by
  cases p <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.ProtectionMandate
