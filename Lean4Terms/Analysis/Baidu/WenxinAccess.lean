import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.Agreement
import Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33.Agreement

namespace Lean4Terms.Analysis.Baidu.WenxinAccess
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84
  (paragraph_668 paragraph_1313 paragraph_4631)
open Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9
  (paragraph_2512 paragraph_3402 paragraph_8326 paragraph_9521)
open Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33
  (paragraph_1517 paragraph_2781)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Registration and login are given. Evidence of real-name registration is varied. -/
theorem authenticationBoundary :
    let s := observe [.«注册成功», .«服务要求实名», .«已登录»] [.«实名注册»]
    paragraph_668.scope .user .permission .«同步登录» s = .yes ∧
    paragraph_1313.scope .user .duty .«提供真实身份资料» s = .yes ∧
    paragraph_2512.scope .user .ban .«使用限实名功能» s = .yes ∧
    paragraph_2512.scope .user .ban .«使用限实名功能»
      (observe [.«注册成功», .«服务要求实名», .«已登录», .«实名注册»] []) = .no := by decide +kernel

/-- Parallel observations under each edition, without a claim of succession. -/
theorem commonPhoneDistinctAccounts :
    let s := observe [.«同手机号», .«同手机号多百度账号», .«购买会员»] [.«同百度账号»]
    paragraph_3402.scope .provider .effect .«视为同一用户» s = .yes ∧
    paragraph_1517.scope .provider .duty .«仅向购买时登录百度账号发放» s = .yes ∧
    paragraph_2781.scope .user .ban .«跨账号转移会员权益» s = .yes := by decide +kernel

/-- Three distinct predicates. A challenge to an outcome need not be a complaint
    about a restriction, and neither is evidence that no cheating occurred. -/
theorem independentAppeals :
    let s := observe [.«对处理结果有疑议»] [.«认为使用能力受不当限制»]
    paragraph_8326.scope .user .permission .«向百度申诉» s = .yes ∧
    paragraph_9521.scope .user .permission .«邮件申诉» s = .no ∧
    paragraph_4631.scope .user .permission .«提出作弊申诉» s = .unknown ∧
    paragraph_4631.scope .user .permission .«提出作弊申诉»
      (observe [.«对处理结果有疑议», .«有未作弊证据»] [.«认为使用能力受不当限制»]) = .yes := by
  decide +kernel

end Lean4Terms.Analysis.Baidu.WenxinAccess
