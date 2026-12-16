import Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19.Agreement

namespace Lean4Terms.Analysis.Baidu.WenkuHelp
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- Counts and sizes are supplied in the units of the page, with a nonempty batch.
    Neither a byte conversion nor a converse refusal is inferred. -/
def batch (count size : Nat) : Evidence
  | .«附件数至多十» => if count ≤ 10 then .yes else .no
  | .«总附件小于二十M» => if size < 20 then .yes else .no
  | .«单份文档超过二十M» => if count = 1 then (if size > 20 then .yes else .no) else .unknown
  | _ => .unknown

theorem sizeBoundary :
    paragraph_880.scope .user .permission .«批量提交附件» (batch 10 19) = .yes ∧
    paragraph_880.scope .user .permission .«批量提交附件» (batch 11 19) = .no ∧
    paragraph_880.scope .user .permission .«批量提交附件» (batch 1 20) = .no ∧
    paragraph_935.scope .user .advice .«分拆上传» (batch 1 20) = .no ∧
    paragraph_935.scope .user .advice .«分拆上传» (batch 1 21) = .yes := by decide +kernel

def download (credit price : Nat) (blocked : Truth) : Evidence
  | .«已登录» => .yes
  | .«文库账号被封禁» => blocked
  | .«财富值足额» => if price ≤ credit then .yes else .no
  | _ => .unknown

theorem sufficientCredit :
    paragraph_2741.scope .user .permission .«下载文档» (download 5 5 .no) = .yes ∧
    paragraph_2741.scope .user .permission .«下载文档» (download 4 5 .no) = .no ∧
    paragraph_2741.scope .user .permission .«下载文档» (download 5 5 .unknown) = .unknown ∧
    paragraph_2741.scope .user .permission .«下载文档» (download 5 5 .yes) = .no ∧
    paragraph_562.scope .user .ban .«下载文档» (download 5 5 .yes) = .yes := by decide +kernel

def freeDownload (n : Nat) : Evidence
  | .«他人下载» | .«免费文档» => .yes
  | .«下载序号一至二百» => if 1 ≤ n ∧ n ≤ 200 then .yes else .no
  | .«下载序号大于五百至六百» => if 500 < n ∧ n ≤ 600 then .yes else .no
  | _ => .unknown

/-- Test the inclusive upper-end reading of the displayed band. -/
theorem rewardBands :
    paragraph_3986.scope .provider .effect .«财富加一» (freeDownload 200) = .yes ∧
    paragraph_3986.scope .provider .effect .«财富加一» (freeDownload 201) = .no ∧
    paragraph_3986.scope .provider .effect .«财富加二» (freeDownload 500) = .no ∧
    paragraph_3986.scope .provider .effect .«财富加二» (freeDownload 501) = .yes ∧
    paragraph_3986.scope .provider .effect .«财富加二» (freeDownload 600) = .yes ∧
    paragraph_3986.scope .provider .effect .«财富加二» (freeDownload 601) = .no := by decide +kernel

theorem capAndBonus :
    let s := observe [.«他人下载», .«文档标价非零», .«下载序号大于五百至六百»] []
    paragraph_3809.scope .provider .effect .«每次财富加标价每份最多二百» s = .yes ∧
    paragraph_3809.scope .provider .effect .«每次财富加标价及额外一分» s = .yes ∧
    paragraph_4685.scope .provider .effect .«标价财富转入作者账户» s = .yes := by decide +kernel

theorem failedConversion :
    let s := observe [.«转换失败», .«文档内容正常», .«不可抗因素致转换无法正常显示»] []
    paragraph_5037.scope .provider .effect .«拒绝通过且个人中心显示未通过» s = .yes ∧
    paragraph_7432.scope .provider .effect .«文档不通过» s = .yes ∧
    paragraph_7870.scope .provider .power .«暂停或终止服务» s = .unknown := by decide +kernel

theorem restoration :
    let s := observe [.«内容已删除», .«双方相关法律问题解决», .«据此提出恢复申请»] []
    paragraph_7965.scope .provider .power .«恢复被删除内容» s = .yes ∧
    paragraph_7965.scope .provider .duty .«恢复被删除内容» s = .unknown ∧
    paragraph_7965.scope .provider .power .«恢复被删除内容»
      (observe [.«内容已删除», .«双方相关法律问题解决»] [.«据此提出恢复申请»]) = .no := by decide +kernel

theorem fairUseException :
    let s := observe [.«符合法定合理使用»] [.«事先许可»]
    paragraph_8324.scope .user .ban .«自行或交第三方营利使用文库所得信息» s = .no ∧
    paragraph_8324.scope .user .permission .«自行或交第三方营利使用文库所得信息» s = .unknown := by
  decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.WenkuHelp
