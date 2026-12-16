import Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.Agreement

namespace Lean4Terms.Analysis.Baidu.DuMate
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem noImpliedUpload :
    let s := observe [.«明确授权范围内», .«提供服务必要且合法»] [.«用户主动授权上传»]
    paragraph_4558.scope .provider .effect .«本地执行指令» s = .yes ∧
    paragraph_5589.scope .provider .ban .«主动干预采集处理客户数据» s = .no ∧
    paragraph_5589.scope .provider .ban .«上传文件内容等敏感信息至云端» s = .yes ∧
    paragraph_5589.scope .provider .permission .«上传文件内容等敏感信息至云端» s = .unknown := by decide +kernel

theorem sameArrears (s : Evidence) :
    paragraph_6861.scope .provider .power .«暂停搭子服务» s =
      paragraph_8593.scope .provider .power .«终止搭子协议» s := rfl

theorem demandAlone :
    let s := observe [.«未按期支付», .«云方催告»] []
    let t := observe [.«未按期支付», .«云方催告», .«合理期限内仍未支付»] []
    paragraph_6861.scope .provider .power .«终止搭子服务» s = .unknown ∧
    paragraph_8593.scope .provider .power .«终止搭子协议» t = .yes ∧
    paragraph_8362.scope .parties .effect .«搭子协议终止» t = .unknown := by decide +kernel

theorem terminationAndRetention :
    let s := observe [.«停止使用搭子», .«完成账户注销», .«搭子协议终止时»,
      .«合理期限内», .«合规审计安全追溯目的»] []
    paragraph_8362.scope .parties .effect .«搭子协议终止» s = .yes ∧
    paragraph_8639.scope .user .duty .«删除或销毁客户数据及配置» s = .yes ∧
    paragraph_8639.scope .provider .power .«保留必要日志与备份» s = .yes ∧
    paragraph_8639.scope .provider .duty .«保留必要日志与备份» s = .unknown := by decide +kernel

theorem backupOverride :
    let s := observe [.«双方另有备份约定», .«搭子协议终止时»] []
    paragraph_6223.scope .user .duty .«自行备份相关数据» s = .no ∧
    paragraph_8639.scope .user .duty .«提前备份转移» s = .yes := by decide +kernel

theorem compensation :
    let s := observe [.«服务中直接导致直接经济损失», .«云方重大过失»] []
    let cap := paragraph_6955.scope .provider .liability .«在责任前十二个月协议实付上限内赔偿» s
    withinCap cap (some 8) (some 8) = .yes ∧ withinCap cap (some 8) (some 9) = .no ∧
    withinCap cap none (some 8) = .unknown ∧
    paragraph_7039.scope .provider .disclaimer .«赔偿间接附带利润或数据损失» s = .yes := by decide +kernel

theorem skillsAndIntegration :
    let s := observe [.«使用第三方技能», .«用户开发配置或接入外部集成», .«法律法规另有规定»] []
    paragraph_4854.scope .user .liability .«承担配置技能风险» s = .yes ∧
    paragraph_4712.scope .provider .disclaimer .«自行集成安全合规稳定风险» s = .no ∧
    paragraph_8866.scope .external .possibility .«拒绝生成输出» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.DuMate
