import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.Agreement
import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement
import Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.Agreement
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Agreement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Agreement
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Agreement
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Agreement

namespace Lean4Terms.Analysis.ByteDance.ServiceLicenses
open Lean4Terms.Agreements

abbrev douyin :=
  Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.art2_4
abbrev doubao :=
  Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.art2_11
abbrev jianying :=
  Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.art2_4
abbrev xigua :=
  Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5.art2_4
abbrev toutiao :=
  Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.art2_6
abbrev hongguo :=
  Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.art1_6
abbrev coze :=
  Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.paragraph_10666
abbrev trae :=
  Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.paragraph_6534
abbrev cozeAccess :=
  Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.art5_4_15
abbrev traeAccess :=
  Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.art5_3_15
abbrev cloudSite :=
  Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.art2_5
abbrev cloudChange :=
  Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art6_4
abbrev cloudBackup :=
  Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art6_5

/-- Compare a single natural person's otherwise lawful, compliant use before
    revocation. Project ONE purpose observation onto the local vocabularies.
    This tests the grant itself, never an independent conduct restriction. -/
def purpose (commercial : Truth) : Evidence := fun f ↦
  if f == .«商业用途» || f == .«商业使用» then commercial
  else if f == .«非商业» || f == .«非商业目的» then invert commercial
  else observe [.«个人用途», .«个人使用», .«个人目的», .«合法使用», .«守约»] [.«许可已撤销»] f

def grants (c : Truth) : List Truth :=
  let s := purpose c
  [douyin.scope .user .permission .«使用软件» s,
   doubao.scope .user .permission .«使用软件» s,
   jianying.scope .user .permission .«合法使用» s,
   xigua.scope .user .permission .«使用软件» s,
   toutiao.scope .user .permission .«使用软件与服务» s,
   hongguo.scope .user .permission .«使用软件» s,
   coze.scope .user .permission .«使用服务» s]

def editorGrant (c : Truth) := trae.scope .user .permission .«使用服务» (purpose c)

theorem purposeBoundary (c : Truth) :
    grants c = List.replicate 7 (invert c) ∧ editorGrant c = .yes := by
  cases c <;> decide +kernel

theorem commonResultExactly (c : Truth) :
    grants c = List.replicate 7 (editorGrant c) ↔ c = .no := by
  rw [(purposeBoundary c).1, (purposeBoundary c).2]
  cases c <;> decide +kernel

/-- Hold all other prerequisites fixed. A literal reading covers even ordinary
    manual access. A narrower reading additionally requires an extraction method.
    Neither text supplies a settled definition of that boundary. -/
def overlap (permit restriction : Clause) (extractionOnly extracting : Bool) : Bool :=
  let s := purpose .no
  permit.scope .user .permission .«访问服务» s == .yes &&
  restriction.scope .user .ban .«自动或手动访问服务» s == .yes &&
  (!extractionOnly || extracting)

theorem sharedAccessBoundary (limited extracting : Bool) :
    (overlap coze cozeAccess limited extracting = true ↔ limited = false ∨ extracting = true) ∧
    (overlap trae traeAccess limited extracting = true ↔ limited = false ∨ extracting = true) := by
  cases limited <;> cases extracting <;> decide +kernel

theorem manualCarveOut :
    overlap coze cozeAccess false false = true ∧ overlap trae traeAccess false false = true ∧
    overlap coze cozeAccess true false = false ∧ overlap trae traeAccess true false = false ∧
    overlap coze cozeAccess true true = true ∧ overlap trae traeAccess true true = true := by
  decide +kernel

/-- Both cloud contracts apply by hypothesis. Vary whether this service is
    covered and backup is legally required. Data are stored and later changed
    by the customer. No interpretation of the external law is supplied. -/
def backup (covered mandatory : Truth) : Evidence := fun f ↦
  if f == .«特定服务» then covered
  else if f == .«法定备份» then mandatory
  else observe [.«使用服务», .«存有客户数据», .«数据删除或更改»] [] f

theorem backupVsRestoration (covered mandatory : Truth) :
    let s := backup covered mandatory
    cloudSite.scope .user .duty .«备份客户数据» s = .yes ∧
    cloudBackup.scope .user .duty .«备份客户数据» s = .yes ∧
    cloudBackup.scope .provider .duty .«依法备份» s = both covered mandatory ∧
    cloudChange.scope .provider .noDuty .«恢复数据» s = .yes := by
  cases covered <;> cases mandatory <;> decide +kernel

theorem mandatoryBackupNotRecovery :
    let s := backup .yes .yes
    cloudSite.scope .user .duty .«备份客户数据» s = .yes ∧
    cloudBackup.scope .provider .duty .«依法备份» s = .yes ∧
    cloudChange.scope .provider .noDuty .«恢复数据» s = .yes ∧
    cloudChange.scope .provider .duty .«恢复数据» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.ByteDance.ServiceLicenses
