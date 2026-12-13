import Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae.Agreement

namespace Lean4Terms.Analysis.ByteDance.JianyingAgreement
open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem witnesses : agreement.checked = true := by decide +kernel

-- Compare two readings on the same component, holding all other facts fixed.
def uploadedOnly : Evidence := observe [.«上传», .«作品或内含组成部分»] [.«发布»]

theorem uploadBoundary :
    art11_3.scope .provider .permission .«多层再许可» uploadedOnly .uploaded = .yes ∧
    art11_3.scope .provider .permission .«多层再许可» uploadedOnly .posted = .no ∧
    art11_2.scope .user .duty .«具有原创或合法授权» uploadedOnly = .no ∧
    art11_2.scope .user .effect .«上传作品归用户或原作者» uploadedOnly = .yes := by
  decide +kernel

-- An AI input and a component in a publication need not have the same rights chain.
theorem distinctUpstream :
    let s := observe [.«发布», .«作品或内含组成部分»] [.«使用AI功能», .«提交输入»]
    art11_3.scope .provider .permission .«多层再许可» s .posted = .yes ∧
    art11_2.scope .user .duty .«具有原创或合法授权» s = .yes ∧
    art6_2.scope .user .duty .«自有或获含转授权许可» s = .no ∧
    art6_3.scope .user .duty .«具有原权或合法授权» s = .no := by decide +kernel

theorem closureAndCopies :
    let s := observe [.«发布内容», .«已注销»] [.«另有保存处理规定»]
    art3_8.scope .provider .permission .«账号自动同步至其他产品» s = .yes ∧
    art3_10.scope .provider .duty .«删除或匿名化等处理» s = .yes ∧
    art3_10.scope .provider .duty .«删除内容» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.ByteDance.JianyingAgreement
