import Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.Agreement

namespace Lean4Terms.Analysis.Baidu.DuMatePrivacy
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem selectiveWithdrawal :
    let s := observe [.«已取消文件读写权限», .«使用办公自动化», .«办公自动化已获同意»] []
    paragraph_7179.scope .provider .effect .«停止文件信息收集» s = .yes ∧
    paragraph_7179.scope .provider .effect .«不影响无关功能» s = .yes ∧
    paragraph_7368.scope .provider .effect .«收集文档记录内容表格图表配置» s = .yes ∧
    paragraph_7557.scope .provider .effect .«停止办公信息收集» s = .unknown ∧
    paragraph_7950.scope .provider .effect .«停止系统自动化信息收集» s = .unknown := by decide +kernel

theorem skillRevocation :
    let s := observe [.«已停用对应技能», .«已撤回同意»] []
    paragraph_11763.scope .external .effect .«终止技能信息获取与调用» s = .yes ∧
    paragraph_15673.scope .user .power .«停用部分技能撤销部分授权» s = .yes ∧
    paragraph_15808.scope .provider .effect .«此前基于同意的处理不受影响» s = .yes ∧
    paragraph_15445.scope .user .claim .«请求删除个人信息» s = .yes ∧
    paragraph_15470.scope .provider .duty .«删除备份信息» s = .unknown := by decide +kernel

theorem backupLag :
    let s := observe [.«已从服务删除信息», .«法定或政策保存期限未满»] [.«备份更新时»]
    paragraph_15470.scope .provider .possibility .«备份不立即删除» s = .yes ∧
    paragraph_15470.scope .provider .duty .«删除备份信息» s = .no ∧
    paragraph_15470.scope .provider .duty .«停止存储及必要保护以外处理» s = .yes ∧
    paragraph_13362.scope .provider .duty .«依法删除或匿名化» s = .unknown := by decide +kernel

theorem distinctObjects :
    let s := observe [] []
    paragraph_15123.scope .user .permission .«清除对话记录» s = .yes ∧
    paragraph_16135.scope .provider .effect .«暂不支持清除使用痕迹» s = .yes ∧
    paragraph_15940.scope .provider .duty .«依要求删除个人信息» s = .unknown := by decide +kernel

theorem noticeException :
    let s := observe [.«个人信息安全事件», .«措施有效避免所列危害»] [.«监管要求通知»]
    let t := observe [.«个人信息安全事件», .«措施有效避免所列危害», .«监管要求通知»] []
    paragraph_14651.scope .provider .permission .«不通知用户» s = .yes ∧
    paragraph_14651.scope .provider .duty .«依监管要求主动上报» s = .yes ∧
    paragraph_14651.scope .provider .permission .«不通知用户» t = .no ∧
    paragraph_14651.scope .provider .duty .«及时告知情况影响措施建议补救» t = .yes := by decide +kernel

theorem generalConsent :
    let s := observe [.«仅同意隐私政策», .«使用本地文件处理», .«使用浏览器业务自动化»] []
    paragraph_4998.scope .provider .ban .«强制捆绑收集全部个人信息» s = .yes ∧
    paragraph_7001.scope .provider .effect .«申请文件读写与目录读取» s = .yes ∧
    paragraph_7001.scope .provider .effect .«收集文件内容名称类型时间路径» s = .unknown ∧
    paragraph_7744.scope .provider .effect .«收集浏览操作输入截图配置» s = .unknown := by decide +kernel

theorem responseClock :
    let s := observe [.«行权请求», .«不满意答复»] []
    let t := observe [.«行权请求», .«身份验证通过», .«无端重复»] []
    paragraph_16734.scope .provider .duty .«十五个工作日内答复» s = .unknown ∧
    paragraph_16734.scope .provider .duty .«十五个工作日内答复» t = .yes ∧
    paragraph_16863.scope .provider .possibility .«拒绝请求» t = .yes ∧
    paragraph_18123.scope .user .permission .«向海淀区法院起诉» s = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.DuMatePrivacy
