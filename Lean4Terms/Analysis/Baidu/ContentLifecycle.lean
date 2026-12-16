import Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19.Agreement
import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade.Agreement
import Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.Agreement
import Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396.Agreement
import Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.Agreement

namespace Lean4Terms.Analysis.Baidu.ContentLifecycle
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19
  (paragraph_8220 paragraph_7965 paragraph_4337)
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84
  (paragraph_8816)
open Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade
  (paragraph_8883)
open Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029
  (paragraph_11443)
open Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978
  (paragraph_6672)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672
  (paragraph_7614)
open Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396
  (paragraph_5204)
open Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d
  (paragraph_1361 paragraph_5624)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- The help snapshot does not itself establish present-day availability. -/
theorem privateUpload :
    let s := observe [.«向文库上传», .«经百度服务上传»] [.«网站可公开获取»]
    paragraph_8220.scope .provider .permission .«再许可» s = .yes ∧
    paragraph_8816.scope .provider .permission .«再许可» s = .no ∧
    paragraph_8816.scope .provider .permission .«再许可»
      (observe [.«向文库上传», .«经百度服务上传», .«网站可公开获取»] []) = .yes := by decide +kernel

theorem separatePermissions :
    let maps := observe [.«原授权成立», .«停止使用地图»] []
    let s := observe [.«应用发布内容», .«相反证明»] []
    paragraph_8883.scope .provider .effect .«授权许可继续有效» maps = .yes ∧
    paragraph_11443.scope .provider .permission .«商业开发» s = .no := by decide +kernel

theorem independentCopies :
    let s := observe [.«内容已删除», .«双方相关法律问题解决», .«据此提出恢复申请», .«终止服务»] []
    paragraph_7965.scope .provider .power .«恢复被删除内容» s = .yes ∧
    paragraph_6672.scope .user .possibility .«储存信息可能无法恢复» s = .yes ∧
    paragraph_7965.scope .provider .duty .«恢复被删除内容» s = .unknown := by decide +kernel

theorem earningsAndMembership :
    let s := observe [.«文档上线后被删除», .«有剩余付费权益»] [.«封禁由该违规导致»]
    paragraph_4337.scope .provider .effect .«扣除文档全部财富收益» s = .yes ∧
    paragraph_4337.scope .provider .effect .«扣除文档全部经验收益» s = .yes ∧
    paragraph_7614.scope .provider .power .«拒退剩余权益费用» s = .no := by decide +kernel

theorem privateData :
    let s := observe [.«通过云服务处理的数据», .«用户输入»] [.«为技术协助排障», .«为技术协助解决问题»]
    paragraph_5204.scope .user .effect .«完全拥有用户数据» s = .yes ∧
    paragraph_5204.scope .provider .ban .«访问用户数据» s = .yes ∧
    paragraph_1361.scope .provider .effect .«输入不视为隐私资料» s = .yes ∧
    paragraph_5624.scope .provider .permission .«独占发布展示翻译分发转授权» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Baidu.ContentLifecycle
