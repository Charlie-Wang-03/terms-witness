import Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630.Agreement

namespace Lean4Terms.Analysis.ByteDance.VolcengineAccountCancellation
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem waiverDoesNotClearAccount :
    let s := observe [.«申请注销前», .«放弃全部数据权利»] [.«另行协商一致»]
    paragraph_1800.scope .user .duty .«迁出并备份数据» s = .no ∧
    paragraph_1800.scope .user .duty .«删除全部密钥» s = .yes ∧
    paragraph_1610.scope .user .duty .«结清待付费用» s = .yes ∧
    paragraph_1610.scope .user .duty .«清空余额» s = .yes := by decide +kernel

theorem initiationIsNotApproval :
    let s := observe [.«开始注销», .«存在未用权益», .«核查未通过»] [.«核查通过»]
    paragraph_1610.scope .user .effect .«推定放弃未用权益» s = .yes ∧
    paragraph_1425.scope .provider .ban .«完成注销» s = .yes ∧
    paragraph_2107.scope .provider .duty .«驳回申请» s = .yes ∧
    paragraph_2107.scope .provider .duty .«恢复找回» s = .unknown := by decide +kernel

theorem authorityExceptionIsLocal :
    let s := observe [.«静默期», .«机关要求»] [.«协议另定», .«法律规范另定»]
    let t := observe [.«已注销», .«机关要求»] [.«法律规范另定»]
    paragraph_2386.scope .provider .duty .«删除内容» s = .no ∧
    paragraph_2819.scope .provider .ban .«继续存储» t = .yes ∧
    paragraph_1039.scope .provider .duty .«删除或匿名化等处理» t = .yes := by decide +kernel

end Lean4Terms.Analysis.ByteDance.VolcengineAccountCancellation
