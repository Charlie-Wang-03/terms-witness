import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.ServiceAndSoftware
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.IdentityAndPrivacy
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.ConductAndRedress
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.InformationUse
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.OrganizationAndRights
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.RemediesAndLiability
import Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f.MinorsAndTerms

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "doubao-cn-4741956f094e94ca"
  operator := "北京春田知韵科技有限公司及/或关联方"
  clauses := [
    serviceAndSoftware,
    identityAndPrivacy,
    conductAndRedress,
    informationUse,
    organizationAndRights,
    remediesAndLiability,
    minorsAndTerms].flatten

/-- §9.3 tests authority for the input itself, independently for each component. -/
def inputBasis (owns licensed : Bool) : Prop := owns ∨ licensed

def inputCompliance (owns licensed : Bool) : Result :=
  let scope := art9_3.scope .user .duty .«具有原权或合法授权» (observe [.«提交输入»] [])
  if scope != .yes then .unknown
  else if owns || licensed then .fulfilled else .breached

/-- §2.5 concerns instruction-level authority. No implied grant to bypass the prompt. -/
def taskAuthorization (s : Evidence) : Truth :=
  art2_5.scope .user .effect .«授权不可撤销» s

def mustCheck (s : Evidence) : Truth :=
  art2_5_2444.scope .user .duty .«核对授权范围» s

def cap (s : Evidence) (paid award : Option Nat) : Truth :=
  withinCap (art11_7.scope .provider .effect .«赔偿以已付费用为限» s) paid award

/-- Both readings concern already licensed sharing of obtained data. A prior consent
    to disclosure and the licensed purpose are separate facts. -/
def disclosureFacts (consent beyond : Bool) : Evidence := fun f ↦
  if f == .«事先书面同意» then (if consent then .yes else .no)
  else if f == .«超出许可用途» then (if beyond then .yes else .no)
  else observe [.«取得数据», .«书面许可», .«分享或转发»] [] f

def disclosureBan (view : Reading) (consent beyond : Bool) : Truth :=
  let s := disclosureFacts consent beyond
  either (art6_3_1.scope .userOrThird .ban .«向第三人提供数据» s)
    (art6_3_4.scope .userOrThird .ban .«向第三人提供数据» s view)

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
