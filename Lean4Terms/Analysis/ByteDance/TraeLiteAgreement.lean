import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Agreement

namespace Lean4Terms.Analysis.ByteDance.TraeLiteAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have checked : agreement.rules.all
      (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by decide +kernel
  exact ⟨r.gate.exampleState, of_decide_eq_true (List.all_eq_true.mp checked r hr)⟩

/-- This object covers the announced edition. The date alone is necessary,
    never evidence that an account migrated or that any operation occurred. -/
def asOf (date : Nat) (applicable : Truth) : Truth :=
  both (if 20261218 ≤ date then .yes else .no) applicable

theorem associationIsNotTheDate :
    let s := observe [.«双端注册», .«同一豆包飞书账号»] []
    paragraph_1368.scope .user .permission .«发起关联» s = .yes ∧
    paragraph_1368.scope .user .effect .«关联不可撤销» s = .unknown ∧
    asOf 20261217 .yes = .no ∧ asOf 20261218 .unknown = .unknown ∧
    asOf 20261218 .yes = .yes := by decide +kernel

theorem associationConsequences :
    let s := observe [.«完成关联»] []
    paragraph_1368.scope .user .effect .«关联不可撤销» s = .yes ∧
    paragraph_1368.scope .user .effect .«视为已阅读同意TRAE用户协议» s = .yes ∧
    paragraph_1368.scope .user .effect .«视为已阅读同意自动续费规则» s = .yes ∧
    paragraph_1368.scope .user .effect .«视为已享用» s = .unknown := by decide +kernel

theorem storageIsNotSubscription :
    let s := observe [.«云存储服务»] [.«火山订阅争议», .«飞书订阅争议»]
    paragraph_469.scope .external .effect .«火山引擎提供云存储» s = .yes ∧
    paragraph_1545.scope .user .effect .«放弃向公司索赔请求» s = .no := by decide +kernel

theorem alternateCredential :
    let s := observe [.«无法注册或登录豆包飞书账号», .«已设置备用凭证»] []
    art4_3.scope .user .permission .«账号密码登录移动端» s = .yes ∧
    art4_1.scope .provider .effect .«自动登录豆包飞书账号» s = .unknown := by decide +kernel

def advice (review : Truth) (view : Reading) : Truth :=
  art5_2_24.scope .user .ban .«唯一依据或最终依据或自动化处理专业决定»
    (fun f ↦ if f == .«专业人员审查» then review else .unknown) view

theorem reviewScope (review : Truth) :
    advice review .reviewFirstOnly = .yes ∧
    advice review .reviewAppliesToBoth = invert review ∧
    (advice review .reviewFirstOnly = advice review .reviewAppliesToBoth ↔ review = .no) := by
  cases review <;> decide +kernel

def classification (s : Evidence) : Truth :=
  [art5_6_1, art5_6_2, art5_6_3, art5_6_4].foldl
    (fun t c ↦ either t (c.scope .provider .effect .«属于重要操作» s)) .no

def instructed (important : Truth) : Evidence := fun f ↦
  if f == .«执行重要操作» then important else observe [.«使用智能体发指令»] [] f

def pause (importance : Truth) :=
  art5_6.scope .provider .duty .«自动暂停任务» (instructed importance)

theorem eachCategory :
    [Fact.«支付操作», .«协议授权操作», .«永久删除», .«云设备敏感设置»].all
      (fun f ↦ pause (classification (observe [f] [])) == .yes) = true ∧
    pause (classification (observe [] [])) = .unknown := by decide +kernel

/-- Literal commitment vs a hypothetical reading conditioned on recognition.
    Both concern the same instructed operation. -/
def onRecognition (importance recognized : Truth) := both (pause importance) recognized

theorem missedOperation (recognized : Truth) :
    art16_3.scope .provider .disclaimer .«保证识别全部重要操作» (observe [] []) = .yes ∧
    pause .yes = .yes ∧ onRecognition .yes recognized = recognized ∧
    (pause .yes = onRecognition .yes recognized ↔ recognized = .yes) := by
  cases recognized <;> decide +kernel

def pauseAssessment (importance event : Truth) : Result :=
  match art5_6.rules.filter (fun r ↦ r.actor == .provider && r.force == .duty &&
      r.action == .«自动暂停任务») with
  | [r] => r.assess (instructed importance) event
  | _ => .unknown

theorem silentTrace :
    pauseAssessment .yes .unknown = .unknown ∧
    pauseAssessment .yes .no = .breached ∧
    pauseAssessment .no .no = .outside := ⟨rfl, rfl, rfl⟩

theorem eventAloneInsufficient (assess : Truth → Result) :
    ∃ importance, assess .no ≠ pauseAssessment importance .no := by
  by_cases h : assess .no = .breached
  · exact ⟨.no, by rw [h, silentTrace.2.2]; intro bad; cases bad⟩
  · exact ⟨.yes, by rwa [show pauseAssessment .yes .no = .breached from silentTrace.2.1]⟩

theorem attributionIsNotConfirmation :
    let s := observe [.«自行接入第三方», .«第三方逻辑自动触发»] [.«完成手动确认»]
    art12_4_3.scope .user .effect .«视为用户自身行为» s = .yes ∧
    paragraph_8024.scope .user .effect .«视为本人真实意思» s = .no ∧
    art5_6.scope .provider .duty .«自动暂停任务» s = .unknown := by decide +kernel

theorem distinctMarkingStages :
    let s := observe [.«开关持续开启», .«账号生成合成内容», .«网络发布生成合成内容»,
      .«新技术生成», .«发布»] []
    art5_10.scope .provider .effect .«不添加生成明水印» s = .yes ∧
    art5_10.scope .provider .effect .«保留品牌水印» s = .yes ∧
    art5_9.scope .user .duty .«显著标识或提示» s = .yes ∧
    art5_10.scope .user .duty .«主动声明» s = .yes ∧
    art5_10.scope .user .duty .«使用传播平台标识» s = .yes := by decide +kernel

theorem intermediateAndAutomatic :
    let s := observe [.«按指令或配置产生中间文件», .«获授权或配置的自动调用»]
      [.«主动上传文件», .«命令行本人指令»]
    art5_12.scope .provider .effect .«自动存入云盘» s = .yes ∧
    art16_4.scope .user .effect .«视为本人真实意思及操作» s = .yes ∧
    art16_4.scope .user .liability .«全部后果及费用» s = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.ByteDance.TraeLiteAgreement
