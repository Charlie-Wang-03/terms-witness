import Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade.Agreement

namespace Lean4Terms.Analysis.Baidu.Maps
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

theorem unavailableFeature :
    let s := observe [.«访问使用地图», .«设备不含该功能»] []
    paragraph_22.scope .provider .effect .«地图条款适用» s = .yes ∧
    paragraph_22.scope .provider .effect .«相应服务功能及个信约定不适用» s = .yes := by decide +kernel

theorem handover :
    let s := observe [.«设备转赠借租售予他人», .«同一账号多设备登录», .«设备不再使用»] []
    paragraph_2171.scope .provider .effect .«跨设备同步使用信息» s = .yes ∧
    paragraph_2171.scope .user .duty .«及时登出不用设备» s = .yes ∧
    paragraph_4672.scope .user .duty .«交付前登出账号» s = .yes ∧
    paragraph_4672.scope .user .liability .«未履行交付要求所致后果» s = .unknown := by decide +kernel

theorem dualCondition :
    let consent := observe [.«百度同意»] [.«其他合法事由», .«合法正当依据»]
    let bothGiven := observe [.«百度同意», .«其他合法事由», .«合法正当依据»] []
    paragraph_2424.scope .user .ban .«赠与转让售卖借租账号» consent = .yes ∧
    paragraph_2424.scope .user .ban .«赠与转让售卖借租账号» bothGiven = .no ∧
    paragraph_7326.scope .user .ban .«擅自去改向导生成或显著合成标识» consent = .yes ∧
    paragraph_7326.scope .user .ban .«擅自去改向导生成或显著合成标识» bothGiven = .no := by decide +kernel

theorem monitoring :
    let s := observe [.«法律法规要求»] []
    paragraph_10590.scope .provider .noDuty .«审查他人内容» s = .yes ∧
    paragraph_10780.scope .provider .duty .«对非法转载虚假发布盗版必要监控» s = .yes ∧
    paragraph_10780.scope .provider .disclaimer .«发现所有行为保证» s = .yes := by decide +kernel

theorem noticeChannels :
    let s := observe [.«永久终止提供地图服务», .«需暂停或终止部分或全部地图服务»] []
    paragraph_11062.scope .provider .effort .«尽可能事先公告» s = .yes ∧
    paragraph_11062.scope .provider .duty .«提前在软件或网站公告» s = .yes ∧
    paragraph_11062.scope .provider .noDuty .«单独通知» s = .yes ∧
    paragraph_11875.scope .provider .effect .«当日视为送达» s = .unknown ∧
    paragraph_11875.scope .provider .effect .«当日视为送达» (observe [.«通知已发布»] []) = .yes := by
  decide +kernel

theorem survival :
    let s := observe [.«主动不再使用地图», .«停止使用地图», .«地图条款已终止», .«原授权成立»] []
    paragraph_11427.scope .parties .effect .«地图条款终止» s = .yes ∧
    paragraph_11467.scope .parties .effect .«相关附加条款同时终止» s = .yes ∧
    paragraph_11546.scope .provider .duty .«依法保存或删除个人信息» s = .yes ∧
    paragraph_11626.scope .parties .effect .«个信知识产权保证责任免责限责法律及争议条款持续有效» s = .yes ∧
    paragraph_8883.scope .provider .effect .«授权许可继续有效» s = .yes ∧
    paragraph_8883.scope .provider .effect .«授权许可继续有效»
      (observe [.«停止使用地图»] [.«原授权成立»]) = .no := by decide +kernel

theorem commentWithoutUpload :
    let s := observe [.«提供地图用户内容»] [.«相反证明», .«用户上传或发布»]
    paragraph_8883.scope .provider .permission .«第三方再授权» s = .yes ∧
    paragraph_8883.scope .provider .permission .«商业开发» s = .no ∧
    paragraph_8883.scope .provider .permission .«商业开发»
      (observe [.«提供地图用户内容», .«用户上传或发布»] [.«相反证明»]) = .yes := by decide +kernel

theorem anonymization :
    paragraph_13707.scope .provider .effect .«构成匿名化» (observe [.«无法识别主体»] []) = .unknown ∧
    paragraph_13707.scope .provider .effect .«构成匿名化»
      (observe [.«无法识别主体»] [.«处理后信息不可复原»]) = .no ∧
    paragraph_13707.scope .provider .effect .«构成匿名化»
      (observe [.«无法识别主体», .«处理后信息不可复原»] []) = .yes := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Maps
