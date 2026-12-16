import Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28.Agreement
import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement
import Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.Agreement

namespace Lean4Terms.Analysis.Baidu.DuMateScope
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836
  (paragraph_7001 paragraph_11763 paragraph_15808 paragraph_15445 paragraph_15940)
open Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1
  (paragraph_4558 paragraph_5589 paragraph_4854 paragraph_8639 paragraph_8362 paragraph_3913 paragraph_4163 paragraph_6861 paragraph_8593)
open Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28
  (paragraph_6786 paragraph_4185 paragraph_18442 paragraph_17765)
open Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84
  (paragraph_2717)
open Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396
  (paragraph_1894)
open Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09
  (paragraph_6541)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2
  (paragraph_2494)
open Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f
  (paragraph_2951 paragraph_2213)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- An observed operating-system grant for a local task does not establish
    an affirmative authorization to send the file to the cloud. -/
theorem localFile :
    let s := observe [.«明确授权范围内», .«使用本地文件处理», .«文件访问已获同意»] [.«用户主动授权上传»]
    paragraph_7001.scope .provider .effect .«收集文件内容名称类型时间路径» s = .yes ∧
    paragraph_4558.scope .provider .effect .«本地执行指令» s = .yes ∧
    paragraph_5589.scope .provider .ban .«上传文件内容等敏感信息至云端» s = .yes ∧
    paragraph_6786.scope .provider .possibility .«评估分析并训练服务数据与回复» s = .unknown := by decide +kernel

theorem grantNotProved :
    let s := observe [.«使用本地文件处理», .«文件访问已获同意», .«用户主动授权上传»] []
    paragraph_7001.scope .provider .effect .«收集文件内容名称类型时间路径» s = .yes ∧
    paragraph_5589.scope .provider .ban .«上传文件内容等敏感信息至云端» s = .no ∧
    paragraph_5589.scope .provider .permission .«上传文件内容等敏感信息至云端» s = .unknown := by decide +kernel

theorem disableSkill :
    let s := observe [.«已停用对应技能», .«已撤回同意»] []
    paragraph_4854.scope .user .permission .«增删修改停用技能» s = .yes ∧
    paragraph_11763.scope .external .effect .«终止技能信息获取与调用» s = .yes ∧
    paragraph_15808.scope .provider .effect .«此前基于同意的处理不受影响» s = .yes ∧
    paragraph_15445.scope .user .claim .«请求删除个人信息» s = .yes ∧
    paragraph_8639.scope .provider .power .«保留必要日志与备份» s = .unknown := by decide +kernel

theorem pendingClosure :
    let s := observe [.«本人账号», .«依程序», .«需要终止账号服务», .«注销请求», .«网盘仍有资料»,
      .«停止使用搭子»] [.«注销成功», .«完成百度账号注销», .«完成账户注销», .«约定终止情形已发生»]
    paragraph_2717.scope .user .permission .«申请注销» s = .yes ∧
    paragraph_15940.scope .provider .effect .«不立即支持注销» s = .yes ∧
    paragraph_15940.scope .provider .effect .«全线产品不可用» s = .no ∧
    paragraph_2717.scope .provider .effect .«原账号不能登录» s = .no ∧
    paragraph_8362.scope .parties .effect .«搭子协议终止» s = .no := by decide +kernel

theorem referencesNotOrders :
    let s := observe [.«点击同意»] []
    paragraph_3913.needs.contains "百度智能云线上订购协议@BO" = true ∧
    paragraph_3913.needs.contains "百度智能云用户服务协议@BC" = true ∧
    paragraph_4163.scope .parties .effect .«搭子条款生效» s = .yes ∧
    paragraph_4185.scope .user .effect .«适用个人订阅专约» s = .unknown ∧
    paragraph_1894.scope .provider .power .«单方拒绝或终止产品服务» s = .unknown := by decide +kernel

/-- Compare only when the cloud order and the desktop service both apply. -/
theorem separateArrears :
    let s := observe [.«未按约支付», .«未按期支付»] [.«云方催告»]
    paragraph_1894.scope .provider .power .«单方拒绝或终止产品服务» s = .yes ∧
    paragraph_6861.scope .provider .power .«暂停搭子服务» s = .no ∧
    paragraph_8593.scope .provider .power .«终止搭子协议» s = .no ∧
    paragraph_6541.scope .provider .power .«彻底销毁资源» s = .unknown := by decide +kernel

theorem priorAuthorization :
    let s := observe [.«选择终止前已委托指令», .«退订前已授权扣款指令»]
      [.«终止选择前已执行完毕», .«该指令已扣款»]
    paragraph_2494.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_2951.scope .provider .effect .«旧指令继续有效» s = .no ∧
    paragraph_18442.scope .provider .effect .«旧指令继续有效» s = .yes ∧
    paragraph_18442.scope .provider .effect .«已收费不退» s = .no := by decide +kernel

theorem noticeAnchors :
    let s := observe [.«拟接受或续费», .«安排续期扣费»] []
    paragraph_2213.scope .provider .duty .«接受前或到期前五日显著提示» s = .yes ∧
    paragraph_17765.scope .provider .duty .«扣费日五日之前提示» s = .yes ∧
    paragraph_17765.scope .external .possibility .«发送续费提示» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Baidu.DuMateScope
