import Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.Agreement

namespace Lean4Terms.Analysis.Baidu.Wenxin
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem disputedOutcome :
    let s := observe [.«对处理结果有疑议»] []
    paragraph_8326.scope .user .permission .«向百度申诉» s = .yes ∧
    paragraph_8786.scope .user .permission .«邮件申诉» s = .unknown ∧
    paragraph_9521.scope .user .permission .«邮件申诉» s = .unknown ∧
    paragraph_9521.scope .user .permission .«邮件申诉»
      (observe [.«对处理结果有疑议»] [.«认为使用能力受不当限制»]) = .no := by decide +kernel

theorem restrictionAppeal :
    let s := observe [.«对处理结果有疑议», .«认为使用能力受不当限制»] []
    paragraph_9521.scope .user .permission .«邮件申诉» s = .yes ∧
    paragraph_9521.scope .provider .duty .«发送回执编号» s = .unknown ∧
    paragraph_9521.scope .provider .duty .«发送回执编号»
      (observe [.«对处理结果有疑议», .«认为使用能力受不当限制», .«已提交限制申诉»] []) = .yes := by
  decide +kernel

theorem separateNotices :
    let s := observe [.«暂不收费功能», .«免费网络服务», .«变更中断终止», .«暂免费功能变更»] []
    paragraph_7904.scope .provider .power .«单方变更内容期限标准» s = .yes ∧
    paragraph_7971.scope .provider .duty .«事前页面通知或公告» s = .yes ∧
    paragraph_9949.scope .provider .noDuty .«通知变更中断终止» s = .yes ∧
    paragraph_7971.scope .provider .duty .«事前页面通知或公告»
      (observe [.«免费网络服务», .«变更中断终止»] [.«暂免费功能变更», .«开始收费»]) = .no := by
  decide +kernel

theorem closureIsNotSettlement :
    let prior := observe [.«拟注销账号»] [.«已注销账号»]
    let s := observe [.«已注销账号», .«注销时仍有虚拟收益»] []
    paragraph_3779.scope .user .duty .«确保其他权利义务结清» prior = .yes ∧
    paragraph_3779.scope .user .duty .«承担账号相关义务» prior = .no ∧
    paragraph_3779.scope .user .duty .«承担账号相关义务» s = .yes ∧
    paragraph_3983.scope .provider .power .«清除全部虚拟收益» s = .yes ∧
    paragraph_3983.scope .user .liability .«清除收益后果» s = .unknown := by decide +kernel

theorem sharedPhoneIsNotMisuse :
    let s := observe [.«同手机号»] [.«同百度账号», .«发现使用人并非初始注册人»]
    paragraph_3402.scope .provider .effect .«视为同一用户» s = .yes ∧
    paragraph_4114.scope .provider .power .«暂停部分或全部服务» s = .no := by decide +kernel

theorem exportAndPublication :
    let s := observe [.«导出下载要求删除显式标识», .«网络传播服务发布生成合成内容»] []
    paragraph_6774.scope .provider .duty .«留存日志至少六个月» s = .yes ∧
    paragraph_6634.scope .user .duty .«主动声明生成合成» s = .yes ∧
    paragraph_6634.scope .user .duty .«使用提供的标识功能» s = .yes ∧
    paragraph_5770.scope .user .ban .«擅自去除篡改深度合成显式标记» s = .unknown := by
  decide +kernel

theorem retainedRightsAndPurpose :
    let s := observe [.«依法享有输入或输出权利», .«用户上传或发布», .«法律允许范围»]
      [.«另有约定», .«为实现服务目的»]
    paragraph_7303.scope .user .effect .«输入输出合法权利不转移减损» s = .yes ∧
    paragraph_7303.scope .provider .permission .«存储使用上传发布内容» s = .no ∧
    paragraph_7597.scope .user .ban .«超出个人学习娱乐使用生成内容» s = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Wenxin
