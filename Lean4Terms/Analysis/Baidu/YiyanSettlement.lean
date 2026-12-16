import Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33.Agreement
import Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement

namespace Lean4Terms.Analysis.Baidu.YiyanSettlement
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33
  (paragraph_1287 paragraph_5085)
open Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f
  (paragraph_889 paragraph_1751 paragraph_2213 paragraph_2431 paragraph_2951)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2
  (paragraph_1421 paragraph_2659)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Assume the two historical texts govern the same charge. The membership
    reference is generic. Its coverage of the renewal text is a separate input. -/
def priorityPair (s : Evidence) (generic : Truth) :=
  (paragraph_1287.preference .«会员协议优先» s
    ⟨1287, "百度相关协议规范", "baidu-yiyan-autorenewal-cn-dc60502f", generic⟩,
   paragraph_889.preference .«续费规则优先» s
    ⟨889, "文心一言会员服务@BI", "baidu-yiyan-membership-cn-6b765c3354772a11", .yes⟩)

theorem genericReference :
    let s := observe [.«同一事项冲突»] []
    priorityPair s .unknown = (.unknown, .yes) ∧
    priorityPair s .yes = (.yes, .yes) ∧
    priorityPair (observe [] [.«同一事项冲突»]) .yes = (.no, .no) := by decide +kernel

/-- Concurrent grounds are not a decision on whether an excess debit is a fee. -/
theorem differenceInClassification :
    let s := observe [.«产品技术原因», .«购买时重复扣款», .«提供信息并配合», .«核实属实»] []
    paragraph_5085.scope .provider .power .«办理退款» s = .yes ∧
    paragraph_2431.scope .provider .effect .«已收费不退» s = .unknown ∧
    paragraph_2431.scope .provider .effect .«已收费不退»
      (observe [.«产品技术原因», .«购买时重复扣款», .«提供信息并配合», .«核实属实»,
        .«续费委托默认方式支付»] []) = .yes := by decide +kernel

/-- Parallel hypothetical cases, not a shared order or a shared billing agent. -/
theorem parallelNotices :
    let s := observe [.«安排自动续费», .«拟接受或续费»] []
    paragraph_1421.scope .provider .duty .«提前五日显著通知» s = .yes ∧
    paragraph_1751.scope .provider .permission .«扣款前通知» s = .yes ∧
    paragraph_2213.scope .provider .duty .«接受前或到期前五日显著提示» s = .yes := by
  decide +kernel

theorem completionDifference :
    let s := observe [.«选择终止前已委托指令»] [.«终止选择前已执行完毕»]
    paragraph_2659.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_2951.scope .provider .effect .«旧指令继续有效» s = .no := by decide +kernel

end Lean4Terms.Analysis.Baidu.YiyanSettlement
