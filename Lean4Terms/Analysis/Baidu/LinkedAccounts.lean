import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement

namespace Lean4Terms.Analysis.Baidu.LinkedAccounts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84 (paragraph_668 paragraph_2717 paragraph_3028 paragraph_4523 paragraph_7714 paragraph_8816)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f (paragraph_403 paragraph_1223 paragraph_3739 paragraph_5979 paragraph_6080 paragraph_6451)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672 (paragraph_2511 paragraph_2886 paragraph_4735 paragraph_7614)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2 (paragraph_2417 paragraph_2609)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

def blackout (s : Evidence) :=
  paragraph_1223.scope .provider .effect .«网盘使用中断» s

def retention (s : Evidence) :=
  paragraph_7614.scope .provider .power .«拒退剩余权益费用» s

/-- Same evidence, same two gates, even for partial records. -/
theorem duplicateGrounds (s : Evidence) :
    blackout s = paragraph_7614.scope .provider .effect .«网盘使用中断» s ∧
    retention s = paragraph_1223.scope .provider .power .«拒退剩余权益费用» s :=
  ⟨rfl, rfl⟩

theorem exactFeeScope (s : Evidence) :
    retention s = both (blackout s) (s .«有剩余付费权益») := by
  let core := both (both (both (both .yes (s .«百度运营其他产品»)) (s .«有关账号»))
    (s .«他项违规»)) (s .«封禁由该违规导致»)
  have law (c a : Truth) :
      either .no (both (both (both c a) .yes) .yes) =
        both (either .no (both (both c .yes) .yes)) a := by cases c <;> cases a <;> rfl
  exact law core (s .«有剩余付费权益»)

def riskOnly := observe [.«注册成功», .«平台判定列举异常风险», .«百度运营其他产品»,
  .«有关账号», .«有剩余付费权益»] []

theorem powerIsNotCause :
    paragraph_668.scope .provider .effect .«处罚状态联动» riskOnly = .yes ∧
    paragraph_4523.scope .provider .power .«封禁账号» riskOnly = .yes ∧
    blackout riskOnly = .unknown ∧ retention riskOnly = .unknown := by decide +kernel

/-- Even a confirmed block does not instantiate a second ground for closing membership. -/
def blocked := observe [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致»,
  .«有剩余付费权益», .«已开自动续费», .«电脑端»]
  [.«违反上传保证», .«违反网盘承诺», .«自行清空», .«取消服务», .«终止服务»,
   .«到期», .«主动终止会员», .«注销会员资格», .«登录个人中心»]

theorem noCascade :
    blackout blocked = .yes ∧ retention blocked = .yes ∧
    paragraph_3739.scope .provider .power .«取消会员资格» blocked = .no ∧
    paragraph_4735.scope .provider .effect .«会员期结束» blocked = .no ∧
    paragraph_6451.scope .provider .possibility .«存储信息不可恢复» blocked = .no ∧
    paragraph_2886.scope .provider .duty .«同步删除在线数据» blocked = .no := by decide +kernel

theorem cancellationGap :
    blackout blocked = .yes ∧
    paragraph_2609.scope .user .permission .«随时在设置中终止» blocked = .yes ∧
    paragraph_2417.scope .user .permission .«官网取消续费» blocked = .no := by decide +kernel

theorem otherExit :
    let s := observe [.«已开自动续费», .«实施回收», .«待处理交易», .«电脑端»]
      [.«登录个人中心», .«封禁由该违规导致», .«注销成功»]
    paragraph_3028.scope .provider .duty .«合理范围协助处理» s = .yes ∧
    paragraph_2717.scope .provider .effect .«原账号不能登录» s = .no ∧
    paragraph_2417.scope .user .permission .«官网取消续费» s = .no ∧
    blackout s = .no ∧ retention s = .no := by decide +kernel

theorem disablingOneGroundIsInsufficient (s : Evidence) :
    paragraph_7714.scope .provider .power .«终止账号使用» s = .yes ∧
    paragraph_6451.scope .provider .power .«终止服务» s = .yes := ⟨rfl, rfl⟩

theorem matchingDeviceCaps (s : Evidence) :
    paragraph_403.scope .user .ban .«超六设备使用» s = .yes ∧
    paragraph_403.scope .user .ban .«超两设备并发» s = .yes ∧
    paragraph_2511.scope .user .ban .«超六设备使用» s = either .no (both (both (both .yes (s .«开通会员»)) .yes) .yes) ∧
    paragraph_2511.scope .user .ban .«超两设备并发» s = either .no (both (both (both .yes (s .«开通会员»)) .yes) .yes) :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem exposureIsNotARepositoryLocator :
    let s := observe [.«主动向网络公开分享», .«经百度服务上传»] []
    paragraph_5979.scope .provider .possibility .«被搜索引擎抓取» s = .yes ∧
    paragraph_8816.scope .provider .permission .«再许可» s = .unknown ∧
    paragraph_6080.scope .provider .ban .«公开存储内容» s = .unknown := by decide +kernel

end Lean4Terms.Analysis.Baidu.LinkedAccounts
