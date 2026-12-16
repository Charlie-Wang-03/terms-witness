import Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement

namespace Lean4Terms.Analysis.Baidu.CloudRemedies
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396
  (paragraph_24 paragraph_552 paragraph_6308 paragraph_6062 paragraph_6987 paragraph_3552 paragraph_1894 paragraph_4268 paragraph_2355)
open Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09
  (paragraph_74 paragraph_1191 paragraph_8209 paragraph_9231 paragraph_7361 paragraph_6541 paragraph_7047 paragraph_5290)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f
  (paragraph_1223)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672
  (paragraph_7614)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- Two agreements apply to the same order only when its terms have been identified. -/
theorem orderIncorporation :
    let s := observe [.«访问使用智能云», .«使用云产品服务», .«智能云个人账号»] []
    paragraph_24.scope .parties .effect .«选择接受或使用较早时达成» s = .yes ∧
    paragraph_552.needs.contains "百度智能云用户服务协议@BC" = true ∧
    paragraph_74.scope .parties .effect .«智能云协议适用» s = .yes ∧
    paragraph_1191.scope .user .effect .«属百度通用账号» s = .yes := by decide +kernel

theorem maintenance :
    let s := observe [.«检修维护升级所致», .«合理时间内», .«法律允许», .«服务器配置维护», .«需要短时中断»]
      [.«已提前通知»]
    paragraph_8209.scope .provider .disclaimer .«维护升级所致中断暂停责任» s = .yes ∧
    paragraph_6308.scope .provider .disclaimer .«服务异常责任» s = .no ∧
    paragraph_6062.scope .provider .duty .«按服务赔偿标准赔偿» s = .unknown := by decide +kernel

theorem sentAndReceived (s : Evidence) :
    paragraph_9231.scope .provider .effect .«当日视为送达» s =
      paragraph_6987.scope .provider .effect .«当日视为送达» s := rfl

theorem notification :
    let s := observe [.«通知已发送», .«发现订购违约»] []
    paragraph_7361.scope .provider .disclaimer .«收到或及时收到通知保证» s = .yes ∧
    paragraph_6987.scope .provider .effect .«当日视为送达» s = .yes ∧
    paragraph_3552.scope .user .duty .«接通知后三工作日内改正» s = .unknown ∧
    paragraph_3552.scope .provider .power .«直接暂停终止使用权或服务» s = .yes := by decide +kernel

theorem missedPayment :
    let s := observe [.«未按约支付», .«余额不足停服», .«后付费»] [.«资源已彻底销毁», .«已发生免责三所述云注销»]
    paragraph_1894.scope .provider .power .«单方拒绝或终止产品服务» s = .yes ∧
    paragraph_4268.scope .provider .disclaimer .«余额不足停服及所致相关损失责任» s = .yes ∧
    paragraph_6541.scope .provider .power .«彻底销毁资源» s = .unknown ∧
    paragraph_6541.scope .provider .effect .«资源不可恢复» s = .no ∧
    paragraph_7047.scope .provider .effect .«所有网站服务同时终止» s = .no := by decide +kernel

theorem sitesAndNetdisk :
    let s := observe [.«使用云欺诈», .«已发生免责三所述云注销», .«百度运营其他产品», .«有关账号»,
      .«他项违规», .«有剩余付费权益»] []
    paragraph_7047.scope .provider .effect .«所有网站服务同时终止» s = .yes ∧
    paragraph_1223.scope .provider .effect .«网盘使用中断» s = .unknown ∧
    paragraph_7614.scope .provider .power .«拒退剩余权益费用» s = .unknown := by decide +kernel

theorem backups :
    let s := observe [.«数据存在百度服务器», .«资源已彻底销毁»] []
    paragraph_2355.scope .user .duty .«备份数据» s = .yes ∧
    paragraph_2355.scope .provider .noDuty .«完全备份用户数据» s = .yes ∧
    paragraph_5290.scope .user .duty .«服务外采取合理安全措施保障完整安全» s = .yes ∧
    paragraph_6541.scope .provider .effect .«资源不可恢复» s = .yes := by decide +kernel

end Lean4Terms.Analysis.Baidu.CloudRemedies
