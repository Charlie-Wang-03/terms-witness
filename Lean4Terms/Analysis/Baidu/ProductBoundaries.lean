import Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.Agreement
import Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade.Agreement
import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.Agreement
import Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.Agreement

namespace Lean4Terms.Analysis.Baidu.ProductBoundaries
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029
  (paragraph_3226 paragraph_11989)
open Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade
  (paragraph_2926 paragraph_13756 paragraph_11062)
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84
  (paragraph_3028 paragraph_1941 paragraph_2717)
open Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d
  (paragraph_6844 paragraph_7123 paragraph_8943)
open Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978
  (paragraph_6469)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem credentialScope :
    let s := observe [.«连续六个月未登录»] [.«半年未用», .«半年未以认可其他方式登录»]
    paragraph_3226.scope .provider .power .«收回昵称» s = .yes ∧
    paragraph_2926.scope .provider .power .«注销地图条款所指账号» s .separateIdle = .no ∧
    paragraph_3028.scope .provider .power .«回收账号» s .separateIdle = .no := by decide +kernel

/-- One observed absence only. The product-specific consequence is an extra event. -/
theorem idleReadings :
    let s := observe [.«半年未以认可其他方式登录»] [.«半年未用», .«已按地图条款注销», .«实施回收»]
    paragraph_2926.scope .provider .power .«注销地图条款所指账号» s .separateIdle = .yes ∧
    paragraph_3028.scope .provider .power .«回收账号» s .separateIdle = .yes ∧
    paragraph_2926.scope .provider .power .«注销地图条款所指账号» s .jointIdle = .no ∧
    paragraph_3028.scope .provider .power .«回收账号» s .jointIdle = .no ∧
    paragraph_2926.scope .user .effect .«不再能用原账号登录或使用地图» s = .no ∧
    paragraph_3028.scope .provider .effect .«原账号不能登录» s = .no := by decide +kernel

theorem localFreeze :
    let s := observe [] [.«翻译权限永久冻结», .«翻译权限注销», .«合理判断账号交易», .«合理判断被盗风险»]
    paragraph_6844.scope .provider .power .«暂时冻结翻译权限» s = .yes ∧
    paragraph_7123.scope .provider .power .«删除或其他处理账号内容信息» s = .no ∧
    paragraph_1941.scope .provider .power .«冻结账号» s = .no ∧
    paragraph_2717.scope .provider .effect .«原账号不能登录» s = .unknown := by decide +kernel

/-- A given percentage in one definition does not decide the other edition's test. -/
theorem controlEvidence :
    let s := observe [.«持有超过半数投票权»] []
    paragraph_8943.scope .provider .effect .«构成控制» s = .yes ∧
    paragraph_13756.scope .provider .effect .«构成控制» s = .unknown ∧
    paragraph_13756.scope .provider .effect .«构成控制»
      (observe [.«直接间接有管理决策指示权»] []) = .yes := by decide +kernel

theorem noticeContrast :
    let s := observe [.«永久终止提供地图服务», .«免费网络服务», .«服务变更中断或终止»] []
    paragraph_11062.scope .provider .duty .«提前在软件或网站公告» s = .yes ∧
    paragraph_11062.scope .provider .noDuty .«单独通知» s = .yes ∧
    paragraph_11989.scope .provider .noDuty .«通知服务变动» s = .yes ∧
    paragraph_6469.scope .provider .noDuty .«通知服务变动» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Baidu.ProductBoundaries
