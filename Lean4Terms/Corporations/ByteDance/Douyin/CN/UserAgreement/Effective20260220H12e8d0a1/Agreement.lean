import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.ServiceAndSoftware
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Account
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Publication
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.InformationUse
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.RedressAndPrivacy
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.RightsAndServices
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Minors
import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.LiabilityAndNotice

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "douyin-cn-12e8d0a130a2dae1"
  operator := "北京抖音科技有限公司及其关联方"
  clauses := [
    serviceAndSoftware,
    account,
    publication,
    informationUse,
    redressAndPrivacy,
    rightsAndServices,
    minors,
    liabilityAndNotice].flatten

/-- §10.2 tests each part, including the submitted work as a whole. -/
def componentBasis (original licensed : Bool) : Prop := original ∨ licensed

def publicationCompliance (original licensed : Bool) : Result :=
  let s := observe [.«发布», .«作品或内含组成部分»] []
  if art10_2.scope .user .duty .«具有原创或合法授权» s != .yes then .unknown
  else if original || licensed then .fulfilled else .breached

/-- The date is the calendar anniversary of the relevant inactivity interval.
    A caller cannot replace it by an arbitrary number of days. -/
abbrev pastAnniversary (today anniversary : Nat) : Prop := today > anniversary

def idlePower (today anniversary : Nat) (s : Evidence) (view : Reading) : Truth :=
  art3_12.scope .provider .power .«收回账号»
    (fun f ↦ if f == .«超过六个月» then
      (if today > anniversary then .yes else .no) else s f) view

def afterReminder (s : Evidence) : Truth :=
  art3_12.scope .provider .duty .«冻结或收回» s

def postClosure (s : Evidence) : Truth :=
  art3_11.scope .provider .duty .«删除或匿名化等处理» s

/-- §12.2. Test only dates strictly before or after the cessation day.
    No endpoint evidence and the disputed boundary day stay unresolved. -/
def serviceWindow (s : Evidence) (start today : Nat) (stop : Option Nat) : Truth :=
  let gate := art12_2.scope .user .effect .«期限止于停止提供» s
  if gate != .yes then .unknown
  else if today < start then .no
  else match stop with
    | none => .unknown
    | some last =>
      if last < start || today == last then .unknown
      else if today < last then .yes else .no

def cap (s : Evidence) (paid award : Option Nat) : Truth :=
  withinCap (art14_7.scope .provider .effect .«赔偿以已付费用为限» s) paid award

/-- §10.3 two readings on completed submissions. A stored copy counts as an upload
    only if the caller establishes that link. -/
def submissionBasis (posted transferred countTransfer : Bool) : Prop :=
  posted ∨ (transferred ∧ countTransfer)

/-- The destination and actual exercise of a grant are distinct inputs. -/
abbrev syncBasis (posted affiliate overrideDefault other exercise : Bool) : Prop :=
  posted = true ∧ ((affiliate = true ∧ overrideDefault = false) ∨
    (other = true ∧ exercise = true))

/-- The list covers the whole interval since the selected baseline. Each observation
    pairs login with use in the same session. Missing telemetry must not be fed as false. -/
def inactivity (login used together : Bool) : Evidence := fun f ↦
  if f == .«已注册» then .yes
  else if f == .«连续未登录» then (if login then .no else .yes)
  else if f == .«连续未使用» then (if used then .no else .yes)
  else if f == .«未联合登录使用» then (if together then .no else .yes)
  else .unknown

def fromSessions (xs : List (Bool × Bool)) : Evidence :=
  inactivity (xs.any (·.1)) (xs.any (·.2)) (xs.any fun e ↦ e.1 && e.2)

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
