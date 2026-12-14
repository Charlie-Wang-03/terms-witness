import Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1.Agreement

namespace Lean4Terms.Analysis.ByteDance.DouyinAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1

set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

def inactive : Evidence :=
  observe [.«已注册», .«连续未登录», .«连续未使用»] []

theorem idleThreshold (today anniversary : Nat) :
    idlePower today anniversary inactive .separateIdle = .yes ↔
    pastAnniversary today anniversary := by
  unfold idlePower pastAnniversary
  by_cases h : today > anniversary
  · simp only [h]
    decide +kernel
  · simp only [h]
    decide +kernel

theorem loginWithoutUse :
    let s := observe [.«已注册», .«未联合登录使用», .«连续未使用»] [.«连续未登录»]
    idlePower 7 6 s .jointIdle = .yes ∧ idlePower 7 6 s .separateIdle = .no ∧
    idlePower 6 6 s .jointIdle = .no := by decide +kernel

theorem reminderStages :
    let sent := observe [.«闲置处置拟实施», .«已发提示»] [.«按提示操作»]
    let received := observe [.«闲置处置拟实施», .«已发提示», .«已收提示»] [.«按提示操作»]
    idlePower 7 6 inactive .separateIdle = .yes ∧
    afterReminder sent = .unknown ∧ afterReminder received = .yes ∧
    art3_12.scope .provider .duty .«事前适当提示» sent = .yes := by decide +kernel

theorem closureExceptions :
    postClosure (observe [.«已注销»] []) = .unknown ∧
    postClosure (observe [.«已注销», .«法律规范另定»] []) = .no ∧
    postClosure (observe [.«已注销»] [.«法律规范另定», .«注销须知另定»]) = .yes ∧
    art3_11.scope .provider .duty .«删除个人信息» (observe [.«已注销»] []) = .unknown := by
  decide +kernel

theorem transferWithoutPosting :
    let s := observe [.«上传», .«作品或内含组成部分»] [.«发布»]
    art10_3.scope .provider .permission .«多层再许可» s .uploaded = .yes ∧
    art10_3.scope .provider .permission .«多层再许可» s .posted = .no := by decide +kernel

theorem componentOrigin (own licensed : Bool) :
    (publicationCompliance own licensed == .fulfilled) = true ↔
      componentBasis own licensed := by
  unfold componentBasis
  cases own <;> cases licensed <;> decide +kernel

theorem distinctDistribution :
    let s := observe [] []
    art4_3_1.scope .user .duty .«标题夸张且严重不符» s .common .resistSpread = .yes ∧
    art4_3_1.scope .user .ban .«标题夸张且严重不符» s .common .distribute = .unknown ∧
    art4_2_1.scope .user .ban .«违背宪制原则» s .common .distribute = .yes := by decide +kernel

theorem noGeneralDutyButComplaint :
    let s := observe [.«违规内容», .«收到侵权通知»] []
    art14_4.scope .provider .power .«处理违规内容» s = .yes ∧
    art14_4.scope .provider .noDuty .«主动处置» s = .yes ∧
    art6_2.scope .provider .duty .«依法及时处理侵权投诉» s = .yes := by decide +kernel

def permanent : Evidence := observe [.«开始使用专项», .«标永久»] []

theorem permanentEnds (start today stop : Nat) (valid : start ≤ stop) (later : stop < today) :
    serviceWindow permanent start today (some stop) = .no := by
  have active : art12_2.scope .user .effect .«期限止于停止提供» permanent = .yes := by
    decide +kernel
  simp [serviceWindow, active, show ¬ today < start by omega, show ¬ stop < start by omega,
    show today ≠ stop by omega, show ¬ today < stop by omega]

theorem permanentWitness :
    serviceWindow permanent 1 2 (some 3) = .yes ∧
    serviceWindow permanent 1 3 (some 3) = .unknown ∧
    serviceWindow permanent 1 4 (some 3) = .no ∧
    serviceWindow permanent 1 4 none = .unknown := by decide +kernel

theorem adultPublisher :
    art13_2.scope .user .duty .«取得展示同意»
      (observe [.«含未成年人素材», .«发布»] [.«未成年»]) = .yes := by decide +kernel

theorem noticeAndAcceptance :
    let s := observe [.«修订», .«继续使用»] []
    art15_1.scope .provider .duty .«生效前适当提醒» s = .yes ∧
    art15_1.scope .user .effect .«推定接受修订» s = .yes ∧
    art15_1.scope .user .effect .«推定接受修订» (observe [.«修订»] []) = .unknown := by
  decide +kernel

def yn (b : Bool) : Truth := if b then .yes else .no

theorem submissionBridge (posted uploaded broad : Bool) :
    (art10_3.scope .provider .permission .«多层再许可»
      (fun f ↦ if f == .«发布» then yn posted else
        if f == .«上传» then yn uploaded else if f == .«作品或内含组成部分» then .yes else .unknown)
      (if broad then .uploaded else .posted) = .yes) ↔
    submissionBasis posted uploaded broad := by
  unfold submissionBasis
  cases posted <;> cases uploaded <;> cases broad <;> decide +kernel

def destination (published affiliate special other : Bool) : Evidence := fun f ↦
  if f == .«发布» then yn published else
  if f == .«关联版本» then yn affiliate else
  if f == .«特别说明» then yn special else
  if f == .«平台运营其他产品» then yn other else .unknown

theorem destinationBridge (p a exceptional other exercise : Bool) :
    let s := destination p a exceptional other
    (art3_7.scope .provider .duty .«关联版本同步» s = .yes ∨
      (art3_9.scope .provider .permission .«自动同步» s = .yes ∧ exercise = true)) ↔
    syncBasis p a exceptional other exercise := by
  cases p <;> cases a <;> cases exceptional <;> cases other <;> cases exercise <;>
    decide +kernel

/-- For any complete history past the threshold, the readings disagree exactly
    when there was activity but no session contained both actions. -/
theorem historyDifference (xs : List (Bool × Bool)) (today anniversary : Nat)
    (h : today > anniversary) :
    (idlePower today anniversary (fromSessions xs) .jointIdle = .yes ∧
      idlePower today anniversary (fromSessions xs) .separateIdle = .no) ↔
    (xs.any (fun e ↦ e.1 && e.2)) = false ∧
      (xs.any (·.1) = true ∨ xs.any (·.2) = true) := by
  unfold idlePower fromSessions
  simp only [h]
  generalize xs.any (fun e ↦ e.1 && e.2) = together
  generalize xs.any (·.1) = login
  generalize xs.any (·.2) = used
  cases together <;> cases login <;> cases used <;> decide +kernel

theorem historyWitness :
    let s := fromSessions [(true, false), (false, true)]
    idlePower 7 6 s .jointIdle = .yes ∧ idlePower 7 6 s .separateIdle = .no ∧
    idlePower 7 6 (fromSessions [(true, true)]) .jointIdle = .no ∧
    idlePower 7 6 (fromSessions []) .separateIdle = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.DouyinAgreement
