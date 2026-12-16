import Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.Agreement
import Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.Agreement

namespace Lean4Terms.Analysis.Baidu.SharedPosts
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978
  (paragraph_559 paragraph_4106 paragraph_3993)
open Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029
  (paragraph_518 paragraph_2793 paragraph_11443 paragraph_8276 paragraph_3415 paragraph_3551 paragraph_14080)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem sameSyncCondition (s : Evidence) :
    paragraph_559.scope .provider .effect .«跨端同步发删帖» s =
      paragraph_518.scope .provider .effect .«跨端同步发删帖» s := rfl

/-- Distribution by the platform and publication by the user are separate observations. -/
theorem syndication :
    let s := observe [.«贴吧发帖»] [.«应用发帖»]
    paragraph_559.scope .provider .effect .«同步分发至百度应用» s = .yes ∧
    paragraph_518.scope .provider .effect .«跨端同步发删帖» s = .yes ∧
    paragraph_2793.scope .user .duty .«遵守贴吧协议吧主制度及相关规则» s = .no ∧
    paragraph_11443.scope .provider .permission .«商业开发» s = .unknown := by decide +kernel

theorem reciprocalDuties :
    let s := observe [.«应用发帖»] []
    paragraph_518.scope .provider .effect .«同步分发至贴吧» s = .yes ∧
    paragraph_2793.scope .user .duty .«遵守贴吧协议吧主制度及相关规则» s = .yes ∧
    paragraph_559.scope .user .duty .«同时遵守百度应用用户规范» s = .yes := by decide +kernel

theorem deletion :
    let s := observe [.«应用删帖»] [.«贴吧判违规», .«应用判违规»]
    paragraph_518.scope .provider .effect .«跨端同步发删帖» s = .yes ∧
    paragraph_559.scope .provider .effect .«跨端同步发删帖» s = .yes ∧
    paragraph_559.scope .provider .power .«贴吧处置» s = .no ∧
    paragraph_8276.scope .provider .power .«警告限权封禁直至注销账号» s = .unknown := by decide +kernel

theorem crossPlatformFinding :
    let s := observe [.«贴吧判违规»] [.«应用判违规», .«发现使用人并非初始注册人», .«有合理理由认为非初始注册人»]
    paragraph_559.scope .provider .power .«百度应用处置» s = .yes ∧
    paragraph_3415.scope .provider .power .«永久禁用注册账号» s = .no ∧
    paragraph_3551.scope .provider .power .«冻结账号» s = .unknown := by decide +kernel

theorem generatedPublication :
    let s := observe [.«通过传播服务发布生成合成内容», .«应用生成内容»] [.«贴吧生成内容»]
    paragraph_4106.scope .user .duty .«主动声明生成合成» s = .yes ∧
    paragraph_14080.scope .user .duty .«主动声明生成合成» s = .yes ∧
    paragraph_14080.scope .provider .duty .«添加元数据隐式标识» s = .yes ∧
    paragraph_3993.scope .provider .duty .«添加元数据隐式标识» s = .no := by decide +kernel

end Lean4Terms.Analysis.Baidu.SharedPosts
