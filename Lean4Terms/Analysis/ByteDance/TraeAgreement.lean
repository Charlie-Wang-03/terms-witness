import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Agreement

namespace Lean4Terms.Analysis.ByteDance.TraeAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

/-- Fix payment, TRAE use and a resulting dispute. Vary only whether the
    disputed service was supplied by Volcengine. -/
def channel (cause : Truth) : Evidence := fun f ↦
  if f == .«火山引擎服务引发问题或争议» then cause
  else observe [.«经火山引擎付费», .«使用», .«使用TRAE引发问题或争议»] [] f

def barred (s : Evidence) := paragraph_752.scope .user .ban .«向公司索赔请求» s
def enterprise (s : Evidence) :=
  paragraph_752.scope .parties .effect .«适用企业版及火山引擎相关协议» s

theorem routing (cause : Truth) :
    enterprise (channel cause) = .yes ∧ barred (channel cause) = cause ∧
    paragraph_752.scope .user .duty .«与火山引擎沟通解决» (channel cause) = cause := by
  cases cause <;> decide +kernel

theorem choiceOfTermsInsufficient (decideBar : Truth → Truth) :
    ∃ cause, decideBar (enterprise (channel cause)) ≠ barred (channel cause) := by
  by_cases h : decideBar .yes = .yes
  · exact ⟨.no, by rw [(routing .no).1, (routing .no).2.1, h]; decide⟩
  · exact ⟨.yes, by rw [(routing .yes).1, (routing .yes).2.1]; exact h⟩

theorem linkedDoesNotRoute :
    let s := observe [.«已注册», .«同一豆包飞书账号», .«有效豆包付费订阅», .«完成关联»,
      .«指定场景», .«通过豆包付费»] [.«在TRAE使用豆包权益引发问题或争议»]
    paragraph_1051.scope .user .permission .«消耗豆包剩余额度» s = .yes ∧
    paragraph_1051.scope .user .ban .«向公司索赔请求» s = .no ∧
    paragraph_1051.scope .user .duty .«与豆包沟通解决» s = .no := by decide +kernel

theorem combinedDispute :
    let s := observe [.«通过豆包付费», .«在TRAE使用豆包权益引发问题或争议»,
      .«火山引擎服务引发问题或争议»] []
    paragraph_752.scope .user .duty .«与火山引擎沟通解决» s = .yes ∧
    paragraph_1051.scope .user .duty .«与豆包沟通解决» s = .yes ∧
    enterprise s = .unknown := by decide +kernel

theorem returningAndNew :
    let existing := observe [.«手机号登录», .«验证成功», .«已有豆包飞书账号»] []
    let newUser := observe [.«手机号登录», .«验证成功», .«同意本协议», .«同意隐私政策»]
      [.«已有豆包飞书账号»]
    art4_1.scope .provider .effect .«自动登录豆包飞书账号» existing = .yes ∧
    art4_1.scope .provider .duty .«注册豆包飞书账号» existing = .no ∧
    art4_1.scope .provider .effect .«自动登录豆包飞书账号» newUser = .no ∧
    art4_1.scope .provider .duty .«注册豆包飞书账号» newUser = .unknown := by decide +kernel

theorem outputReservation :
    let s := observe [.«输出含平台权利内容»] []
    paragraph_6687.scope .provider .effect .«不主张模型输出权利» s = .yes ∧
    paragraph_6847.scope .provider .effect .«不主张输出所有权» s = .yes ∧
    paragraph_6847.scope .provider .effect .«保留已有权利» s = .yes := by decide +kernel

def mixed (web remote : Truth) : Evidence := fun f ↦
  if f == .«网页端访问» then web else if f == .«使用非本地处理功能» then remote
  else observe [.«主要本地运行», .«处理完成», .«用户内容»] [] f

theorem overlapBoundary (web remote : Truth) :
    let s := mixed web remote
    paragraph_7283.scope .provider .ban .«存储实际代码库文件» s = .yes ∧
    paragraph_7283.scope .provider .duty .«永久删除全部明文代码» s = .yes ∧
    paragraph_7397.scope .user .effect .«同意传输代码库并存至服务器» s = either web remote := by
  cases web <;> cases remote <;> decide +kernel

/-- Consent is not a storage event. Under a same-file, same-stage reading,
    a server copy would breach the local ban even when consent is observed. -/
def storageAllowedByLocalRule (state : Evidence) (kept : Bool) : Prop :=
  paragraph_7283.scope .provider .ban .«存储实际代码库文件» state = .yes → kept = false

theorem mixedConsentNotSufficient (kept : Bool) :
    (paragraph_7397.scope .user .effect .«同意传输代码库并存至服务器» (mixed .no .yes) = .yes ∧
      storageAllowedByLocalRule (mixed .no .yes) kept) ↔ kept = false := by
  cases kept <;> unfold storageAllowedByLocalRule <;> decide +kernel

theorem generalUseNotAnOverride :
    let s := mixed .no .no
    paragraph_7173.scope .provider .possibility .«训练优化模型使用内容» s = .yes ∧
    paragraph_7283.scope .provider .ban .«索引嵌入计算以外使用代码库» s = .yes ∧
    paragraph_7173.scope .provider .priority .«训练优化模型使用内容» s = .unknown := by
  decide +kernel

theorem delegationAndMonitoring :
    let s := observe [.«发送任务指令», .«依据用户指令», .«助理执行», .«代执行功能»,
      .«使用代执行», .«通过功能执行»] []
    paragraph_7592.scope .user .effect .«视为本人发起授权行为» s = .yes ∧
    paragraph_7592.scope .user .duty .«监控重要操作» s = .yes ∧
    art14_8.scope .provider .possibility .«自动执行不经人工审核确认» s = .yes ∧
    art14_8.scope .user .duty .«建立监控机制» s = .yes ∧
    art14_8.scope .user .liability .«全部操作与结果责任» s = .yes := by decide +kernel

theorem uncertainInstructionMatch :
    let s := observe [.«发送任务指令», .«助理执行», .«通过功能执行»] []
    paragraph_7592.scope .user .effect .«视为本人发起授权行为» s = .unknown ∧
    art14_8.scope .user .liability .«全部操作与结果责任» s = .yes := by decide +kernel

theorem mandatoryRefund :
    let s := observe [.«购买服务», .«已付费», .«强制法律另定», .«法律明确要求退款»] [.«使用»]
    paragraph_9076.scope .user .effect .«视为已享用» s = .yes ∧
    paragraph_9076.scope .user .effect .«已付费用不退» s = .no ∧
    paragraph_9076.scope .provider .duty .«依法退款» s = .yes ∧
    paragraph_9076.scope .provider .duty .«依法退款» (observe [.«认为符合退款条件»] []) =
      .unknown := by decide +kernel

theorem repeatedLabelDistinct :
    let s := observe [] []
    art5_3_13.scope .user .ban .«假冒或企图假冒平台个人实体» s = .yes ∧
    paragraph_5793.scope .user .ban .«提供有害材料» s = .yes ∧
    art5_3_13.start ≠ paragraph_5793.start := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.TraeAgreement
