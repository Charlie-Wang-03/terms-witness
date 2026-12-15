import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement

namespace Lean4Terms.Analysis.Baidu.Continuity
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84 (paragraph_551 paragraph_668 paragraph_765 paragraph_1941 paragraph_2320 paragraph_2717 paragraph_3316)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f (paragraph_1454 paragraph_7032 paragraph_7129 paragraph_8353)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672 (paragraph_423 paragraph_1322 paragraph_2362 paragraph_2416 paragraph_2661 paragraph_6583 paragraph_7730 paragraph_7831)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2 (paragraph_1421 paragraph_2417 paragraph_2449 paragraph_2609)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Failure of one identity bridge cannot be repaired by assuming a second. -/
theorem thirdPartyMember :
    let s := observe [.«会员充值», .«第三方登录账号»] [.«合法网盘账号»]
    paragraph_423.scope .user .permission .«享有对应权益» s = .yes ∧
    paragraph_551.scope .user .permission .«使用平台产品» s = .unknown ∧
    paragraph_668.scope .provider .effect .«处罚状态联动» s = .unknown ∧
    paragraph_1454.scope .user .permission .«使用网盘账号» s = .unknown := by decide +kernel

theorem synchronizationDoesNotMerge :
    let s := observe [.«注册成功», .«已登录其他产品», .«首次使用本产品»,
      .«同人多个会员账号», .«不同网盘账号»] []
    paragraph_668.scope .user .permission .«同步登录» s = .yes ∧
    paragraph_765.scope .provider .possibility .«同步登录» s = .yes ∧
    paragraph_2362.scope .provider .effect .«独立识别账号» s = .yes ∧
    paragraph_2416.scope .user .ban .«跨账号转移充值记录» s = .yes := by decide +kernel

theorem credentialIsNotTitle :
    let s := observe [.«完成全部注册», .«个人原因停用绑定号码», .«未换绑»]
      [.«初始申请人», .«新机主登录致文件损害»]
    paragraph_2320.scope .user .duty .«更换绑定手机» s = .yes ∧
    paragraph_1941.scope .user .ban .«出借账号» s = .yes ∧
    paragraph_1454.scope .user .ban .«使用网盘账号» s = .yes ∧
    paragraph_7032.scope .user .liability .«未换绑致损» s = .no := by decide +kernel

theorem receiptWithoutControl :
    let s := observe [.«个人原因停用绑定号码», .«按指定渠道发送», .«停号未换绑致未收到扣费短信»,
      .«安排自动续费»] [.«新机主登录致文件损害»]
    paragraph_2320.scope .user .duty .«更换绑定手机» s = .yes ∧
    paragraph_8353.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_7831.scope .provider .effect .«发送日视为送达» s = .yes ∧
    paragraph_7730.scope .user .liability .«未收到扣费通知后果» s = .yes ∧
    paragraph_1421.scope .provider .duty .«提前五日显著通知» s = .yes ∧
    paragraph_7032.scope .user .liability .«未换绑致损» s = .no := by decide +kernel

theorem verificationDoesNotSupplyAccess :
    let s := observe [.«无法完成验证», .«材料未通过验证», .«个人原因无法使用»,
      .«无法判断账号归属», .«已开自动续费», .«电脑端», .«敏感操作», .«安全核验需要»]
      [.«登录个人中心»]
    paragraph_3316.scope .provider .permission .«向运营商核实身份» s = .yes ∧
    paragraph_2320.scope .provider .power .«拒绝找回» s = .yes ∧
    paragraph_1322.scope .provider .power .«中止服务» s = .yes ∧
    paragraph_2661.scope .provider .possibility .«找回失败» s = .yes ∧
    paragraph_2417.scope .user .permission .«官网取消续费» s = .no ∧
    paragraph_2609.scope .user .permission .«随时在设置中终止» s = .yes := by decide +kernel

theorem supportIsNotCompletion :
    let s := observe [.«会员已中止或终止», .«不能登录或享受服务», .«特定情形限制权限»] []
    paragraph_6583.scope .user .permission .«咨询客服» s = .yes ∧
    paragraph_6583.scope .provider .effort .«事后通知» s = .yes ∧
    paragraph_7129.scope .provider .duty .«限制在必要合理范围» s = .yes ∧
    paragraph_2449.scope .provider .effect .«到期后不续费» s = .unknown := by decide +kernel

theorem cancellationIsNotAccountClosure :
    let s := observe [.«成功取消续费»] [.«注销成功»]
    paragraph_2449.scope .provider .effect .«保留已生效当期权益» s = .yes ∧
    paragraph_2717.scope .provider .effect .«关联信息不可恢复» s = .no := by decide +kernel

end Lean4Terms.Analysis.Baidu.Continuity
