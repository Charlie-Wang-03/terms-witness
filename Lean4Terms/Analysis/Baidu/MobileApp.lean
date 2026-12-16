import Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.Agreement

namespace Lean4Terms.Analysis.Baidu.MobileApp
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem nicknameNotAccount :
    let s := observe [.«连续六个月未登录»] [.«发现使用人并非初始注册人», .«有合理理由认为非初始注册人»]
    paragraph_3226.scope .provider .power .«收回昵称» s = .yes ∧
    paragraph_3415.scope .provider .power .«永久禁用注册账号» s = .no ∧
    paragraph_3380.scope .provider .power .«收回昵称»
      (observe [.«系统自动分配昵称»] [.«连续六个月未登录»]) = .yes := by decide +kernel

theorem accountAndConsent :
    let s := observe [.«公司书面同意», .«有合理理由认为非初始注册人»] []
    paragraph_3415.scope .user .ban .«赠借出租转卖等许可他人使用账号» s = .no ∧
    paragraph_3415.scope .provider .power .«永久禁用注册账号» s = .yes := by decide +kernel

theorem complaintNotFinding :
    let s := observe [.«收到违约举报或投诉»] [.«违规账号»]
    paragraph_8276.scope .provider .power .«不经通知随时删除或屏蔽相关内容» s = .yes ∧
    paragraph_8276.scope .provider .power .«警告限权封禁直至注销账号» s = .no := by decide +kernel

theorem transmitOnly :
    let s := observe [.«应用传输内容»] [.«相反证明», .«应用上传内容», .«应用发布内容»]
    paragraph_11443.scope .provider .permission .«第三方再授权» s = .yes ∧
    paragraph_11443.scope .group .permission .«商业开发» s = .no ∧
    paragraph_10968.scope .user .effect .«向公众传播共享» s = .no := by decide +kernel

theorem rebuttal :
    let s := observe [.«应用发布内容», .«相反证明»] []
    paragraph_10968.scope .user .effect .«权属用户或相关权利人» s = .yes ∧
    paragraph_11443.scope .provider .permission .«商业开发» s = .no ∧
    paragraph_11443.scope .provider .permission .«商业开发»
      (observe [.«应用发布内容»] []) = .unknown ∧
    paragraph_11443.scope .provider .permission .«商业开发»
      (observe [.«应用发布内容»] [.«相反证明»]) = .yes := by decide +kernel

theorem commercialReadings :
    let s := observe [.«公司书面许可»] [.«超出书面许可目的»]
    paragraph_7365.scope .anyone .ban .«销售商用数据» s .independentBans = .yes ∧
    paragraph_7365.scope .anyone .ban .«销售商用数据» s .purposeLimited = .no ∧
    paragraph_7365.scope .user .ban .«盗取内容» s = .no := by decide +kernel

theorem exportIsNotPermission :
    let s := observe [.«导出下载自行去隐显式标识»] [.«通过传播服务发布生成合成内容»]
    paragraph_14080.scope .provider .duty .«留存日志至少六个月» s = .yes ∧
    paragraph_14080.scope .user .ban .«删除篡改伪造隐匿标识» s = .yes ∧
    paragraph_14080.scope .user .permission .«删除篡改伪造隐匿标识» s = .unknown ∧
    paragraph_14080.scope .user .duty .«主动声明生成合成» s = .no := by decide +kernel

theorem cleanupClock :
    let s := observe [.«获取其他应用服务内容»] [.«百度书面指明», .«获取用户信息»]
    paragraph_3940.scope .user .duty .«获取后二十四小时内停止使用» s = .yes ∧
    paragraph_3940.scope .user .duty .«获取后二十四小时内删除» s = .yes ∧
    paragraph_3940.scope .user .duty .«获取后二十四小时内删除»
      (observe [.«获取其他应用服务内容»] []) = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.MobileApp
