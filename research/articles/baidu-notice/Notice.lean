import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement
import Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.Agreement
import Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.Agreement
import Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade.Agreement
import Lean4Terms.Corporations.Baidu.Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.Agreement
import Lean4Terms.Corporations.Baidu.Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.Agreement
import Lean4Terms.Corporations.Baidu.Yiyan.CN.Membership.Observed20261215H6b765c33.Agreement
import Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.Agreement
import Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.Agreement
import Lean4Terms.Corporations.Baidu.Cloud.CN.OnlineOrder.Observed20261215H2a36f396.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.PersonalSubscription.Effective20260507H555abd28.Agreement
import Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.Agreement

namespace BaiduNotice

open Lean4Terms Lean4Terms.Agreements Lean4Terms.Corporations.Baidu

set_option maxRecDepth 16000
set_option maxHeartbeats 14000000

/-- Keep all observations outside this one comparison unknown. -/
def vary (key : Fact) (v : Truth) (positive negative : List Fact) : Evidence :=
  fun f => if f == key then v else observe positive negative f

-- BA. Independent observations for the paired question and the exclusion control.
theorem accountUpdate (v : Truth) :
    let s := vary .«会员条款更新» v [] []
    Account.CN.UserAgreement.Observed20261215H82546a84.paragraph_339.scope
      .provider .noDuty .«另行通知更新» s = .yes ∧
    Netdisk.CN.Membership.Observed20261215H8a9eb672.paragraph_877.scope
      .provider .duty .«告知更新» s = v := by
  cases v <;> decide +kernel

theorem accountUpdateException (v : Truth) :
    let s := vary .«另有约定» v [.«注销成功»] [.«法定另规»]
    Account.CN.UserAgreement.Observed20261215H82546a84.paragraph_2717.scope
      .provider .effect .«原账号不能登录» s = invert v := by
  cases v <;> decide +kernel

-- BN. Independent observations for the paired question and the exclusion control.
theorem netdiskPaid (v : Truth) :
    let s := vary .«合理中断时间» v [.«维护中断收费服务», .«变更中断终止»] [.«免费服务»]
    Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.paragraph_6341.scope
      .provider .effort .«事先通告» s = v ∧
    Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.paragraph_6234.scope
      .provider .noDuty .«通知变更中断终止» s = .no := by
  cases v <;> decide +kernel

theorem netdiskPaidException (v : Truth) :
    let s := vary .«用户同意» v [.«非公开存储内容»] [.«法规或合法程序规定», .«紧急维护权益», .«其他法定公开需要»]
    Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.paragraph_6080.scope
      .provider .ban .«公开存储内容» s = invert v := by
  cases v <;> decide +kernel

-- BV. Independent observations for the paired question and the exclusion control.
theorem memberAcceptance (v : Truth) :
    let s := vary .«变更后继续使用» v [.«按指定渠道发送»] []
    Netdisk.CN.Membership.Observed20261215H8a9eb672.paragraph_7831.scope
      .provider .effect .«发送日视为送达» s = .yes ∧
    Netdisk.CN.Membership.Observed20261215H8a9eb672.paragraph_877.scope
      .user .effect .«视为接受变更» s = v := by
  cases v <;> decide +kernel

theorem memberAcceptanceException (v : Truth) :
    let s := vary .«协议另有退费约定» v [.«会员已中止或终止», .«费用已收»] [.«法定另规»]
    Netdisk.CN.Membership.Observed20261215H8a9eb672.paragraph_6708.scope
      .provider .effect .«已收费不退» s = invert v := by
  cases v <;> decide +kernel

-- BR. Independent observations for the paired question and the exclusion control.
theorem renewalReminder (v : Truth) :
    let s := vary .«续费规则修改» v [.«安排自动续费»] []
    Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.paragraph_1259.scope
      .provider .noDuty .«个别通知» s = v ∧
    Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.paragraph_1421.scope
      .provider .duty .«提前五日显著通知» s = .yes := by
  cases v <;> decide +kernel

theorem renewalReminderException (v : Truth) :
    let s := vary .«至少提前二十四小时取消» v [.«已开自动续费»] []
    Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.paragraph_985.scope
      .provider .effect .«进入续订扣款安排» s = invert v := by
  cases v <;> decide +kernel

-- BP. Independent observations for the paired question and the exclusion control.
theorem appMaintenance (v : Truth) :
    let s := vary .«合理时间内» v [.«检修维护所致», .«收费服务中断»] []
    MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.paragraph_12101.scope
      .provider .disclaimer .«收费服务中断责任» s = v ∧
    MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.paragraph_12101.scope
      .provider .effort .«尽可能预先通告» s = v := by
  cases v <;> decide +kernel

theorem appMaintenanceException (v : Truth) :
    let s := vary .«公司书面同意» v [] []
    MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029.paragraph_3415.scope
      .user .ban .«赠借出租转卖等许可他人使用账号» s = invert v := by
  cases v <;> decide +kernel

-- BT. Independent observations for the paired question and the exclusion control.
theorem tiebaMaintenance (v : Truth) :
    let s := vary .«合理时间内» v [.«检修维护所致», .«收费服务中断»] []
    Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.paragraph_6569.scope
      .provider .disclaimer .«收费服务中断责任» s = v ∧
    Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.paragraph_6569.scope
      .provider .effort .«尽可能预先通告» s = v := by
  cases v <;> decide +kernel

theorem tiebaMaintenanceException (v : Truth) :
    let s := vary .«用户许可» v [] [.«法定情形»]
    Tieba.CN.UserAgreement.Observed20261215Hdb0b0978.paragraph_4255.scope
      .provider .ban .«向第三方披露个人信息» s = invert v := by
  cases v <;> decide +kernel

-- BM. Independent observations for the paired question and the exclusion control.
theorem mapAcceptance (v : Truth) :
    let s := vary .«继续使用» v [.«通知已发布», .«公布新版», .«新版生效»] [.«通知已发送»]
    Maps.CN.UserTerms.Observed20261215Hd25f1ade.paragraph_11875.scope
      .provider .effect .«当日视为送达» s = .yes ∧
    Maps.CN.UserTerms.Observed20261215Hd25f1ade.paragraph_1116.scope
      .user .effect .«视为接受变更» s = v := by
  cases v <;> decide +kernel

theorem mapAcceptanceException (v : Truth) :
    let s := vary .«有合法权利或授权» v [.«提供地图用户内容»] []
    Maps.CN.UserTerms.Observed20261215Hd25f1ade.paragraph_4367.scope
      .provider .power .«屏蔽或删除用户内容» s = invert v := by
  cases v <;> decide +kernel

-- BF. Independent observations for the paired question and the exclusion control.
theorem translationFee (v : Truth) :
    let s := vary .«开始收费» v [.«通知已发送»] [.«通知已发布», .«收费标准方式变化»]
    Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.paragraph_8853.scope
      .provider .effect .«发送或发布日视为送达» s = .yes ∧
    Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.paragraph_1640.scope
      .provider .duty .«事前页面通知或公告» s = v := by
  cases v <;> decide +kernel

theorem translationFeeException (v : Truth) :
    let s := vary .«十日内线上退回» v [.«专家增强版», .«异议期限已过»] []
    Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.paragraph_656.scope
      .user .effect .«视为满意» s = invert v := by
  cases v <;> decide +kernel

-- BE. Independent observations for the paired question and the exclusion control.
theorem wenxinChange (v : Truth) :
    let s := vary .«暂免费功能变更» v [.«暂不收费功能»] [.«开始收费»]
    Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.paragraph_7904.scope
      .provider .power .«单方变更内容期限标准» s = .yes ∧
    Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.paragraph_7971.scope
      .provider .duty .«事前页面通知或公告» s = v := by
  cases v <;> decide +kernel

theorem wenxinChangeException (v : Truth) :
    let s := vary .«百度存在过错» v [.«行动前已产生后果»] []
    Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.paragraph_3612.scope
      .provider .disclaimer .«行动前损失» s = invert v := by
  cases v <;> decide +kernel

-- BI. Independent observations for the paired question and the exclusion control.
theorem yiyanDelay (v : Truth) :
    let s := vary .«联系方式错误或未更新致迟收» v [.«通知已发送»] []
    Yiyan.CN.Membership.Observed20261215H6b765c33.paragraph_8283.scope
      .provider .effect .«发送日视为送达» s = .yes ∧
    Yiyan.CN.Membership.Observed20261215H6b765c33.paragraph_8283.scope
      .user .liability .«未及时收取通知损失及后果» s = v := by
  cases v <;> decide +kernel

theorem yiyanDelayException (v : Truth) :
    let s := vary .«百度产品且一号多百度账号» v [.«联合会员支付成功»] []
    Yiyan.CN.Membership.Observed20261215H6b765c33.paragraph_4143.scope
      .provider .effect .«以订购手机号开通» s = invert v := by
  cases v <;> decide +kernel

-- BJ. Independent observations for the paired question and the exclusion control.
theorem yiyanReminder (v : Truth) :
    let s := vary .«安排自动续费» v [.«拟接受或续费»] []
    Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.paragraph_1751.scope
      .provider .permission .«扣款前通知» s = v ∧
    Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.paragraph_2213.scope
      .provider .duty .«接受前或到期前五日显著提示» s = .yes := by
  cases v <;> decide +kernel

theorem yiyanReminderException (v : Truth) :
    let s := vary .«主动取消续费» v [.«已开自动续费»] [.«另定且经同意»]
    Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f.paragraph_2285.scope
      .provider .effect .«长期有效» s = invert v := by
  cases v <;> decide +kernel

-- BW. Independent observations for the paired question and the exclusion control.
theorem wenkuPlan (v : Truth) :
    let s := vary .«维护升级等需暂停» v [] [.«硬件故障导致暂停», .«其他不可抗力导致暂停»]
    Wenku.CN.HelpTerms.Observed20261215H52beaa19.paragraph_8577.scope
      .provider .disclaimer .«暂停期间损失责任» s = .no ∧
    Wenku.CN.HelpTerms.Observed20261215H52beaa19.paragraph_8577.scope
      .provider .duty .«事先公告» s = v := by
  cases v <;> decide +kernel

theorem wenkuPlanException (v : Truth) :
    let s := vary .«文库账号被封禁» v [.«已登录», .«财富值足额»] []
    Wenku.CN.HelpTerms.Observed20261215H52beaa19.paragraph_2741.scope
      .user .permission .«下载文档» s = invert v := by
  cases v <;> decide +kernel

-- BC. Independent observations for the paired question and the exclusion control.
theorem cloudPublication (v : Truth) :
    let s := vary .«协议变更» v [] []
    Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.paragraph_491.scope
      .provider .noDuty .«单独通知» s = v ∧
    Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.paragraph_9053.scope
      .provider .duty .«网站公布修改结果» s = v := by
  cases v <;> decide +kernel

theorem cloudPublicationException (v : Truth) :
    let s := vary .«及时提供认证资料» v [.«服务要求认证资料»] []
    Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.paragraph_1666.scope
      .provider .power .«拒绝相关服务» s = invert v := by
  cases v <;> decide +kernel

-- BO. Independent observations for the paired question and the exclusion control.
theorem cloudReceipt (v : Truth) :
    let s := vary .«接到改正通知» v [.«通知已发送»] []
    Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_6987.scope
      .provider .effect .«当日视为送达» s = .yes ∧
    Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_3552.scope
      .user .duty .«接通知后三工作日内改正» s = v := by
  cases v <;> decide +kernel

theorem cloudReceiptException (v : Truth) :
    let s := vary .«已经改正» v [.«接到改正通知», .«已过三工作日»] []
    Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_3552.scope
      .provider .power .«逾期停止提供产品服务» s = invert v := by
  cases v <;> decide +kernel

-- BD. Independent observations for the paired question and the exclusion control.
theorem duMateRevision (v : Truth) :
    let s := vary .«通知发出后仍使用搭子» v [.«修订搭子条款时»] []
    DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.paragraph_8410.scope
      .provider .duty .«提前通知修订» s = .yes ∧
    DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.paragraph_8410.scope
      .user .effect .«视为接受修订» s = v := by
  cases v <;> decide +kernel

theorem duMateRevisionException (v : Truth) :
    let s := vary .«双方另有备份约定» v [] []
    DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.paragraph_6223.scope
      .user .duty .«自行备份相关数据» s = invert v := by
  cases v <;> decide +kernel

-- BDP. Independent observations for the paired question and the exclusion control.
theorem duMatePrice (v : Truth) :
    let s := vary .«续费有效期内对应调价» v [.«安排续期扣费»] []
    DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_17765.scope
      .provider .duty .«扣费日五日之前提示» s = .yes ∧
    DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_17875.scope
      .provider .duty .«通知续费调价» s = v := by
  cases v <;> decide +kernel

theorem duMatePriceException (v : Truth) :
    let s := vary .«续购其他档» v [.«订阅期满»] [.«已续费»]
    DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_6492.scope
      .user .effect .«失去订阅权益» s = invert v := by
  cases v <;> decide +kernel

-- BDI. Independent observations for the paired question and the exclusion control.
theorem duMateConsent (v : Truth) :
    let s := vary .«明确同意» v [.«重大变更»] []
    DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.paragraph_17476.scope
      .provider .duty .«通过可触达方式通知» s = .yes ∧
    DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.paragraph_17421.scope
      .provider .ban .«削减政策权利» s = invert v := by
  cases v <;> decide +kernel

theorem duMateConsentException (v : Truth) :
    let s := vary .«事先单独同意» v [] [.«其他法定共享情形», .«不可识别且不可复原»]
    DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.paragraph_11227.scope
      .provider .ban .«向百度外共享个人信息» s = invert v := by
  cases v <;> decide +kernel

/-- A log used to certify one particular safeguard. Keep independent requirements
    separate. The proposal never turns a negative or unknown into a positive. -/
def certified (basis verified : Truth) := both basis verified

theorem ledger (basis verified : Truth) :
    (certified basis verified = .yes ↔ basis = .yes ∧ verified = .yes) ∧
    (certified basis verified = .no ↔ basis = .no ∨ verified = .no) ∧
    (verified = .yes → certified basis verified = basis) ∧
    (basis = .yes → verified = .unknown → certified basis verified = .unknown) := by
  cases basis <;> cases verified <;> decide

/-- Draft for paid maintenance: condition ONLY the interruption disclaimer
    on evidence of prior efforts. The effort itself stays due. -/
def maintenance (scope efforts : Truth) := (scope, certified scope efforts)

theorem maintenanceControl (v attempts : Truth) :
    let s := vary .«合理中断时间» v [.«维护中断收费服务»] []
    let clause := Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f.paragraph_6341
    let effort := clause.scope .provider .effort .«事先通告» s
    let exemption := clause.scope .provider .disclaimer .«中断责任» s
    effort = v ∧ exemption = v ∧
      (maintenance exemption attempts).1 = effort ∧
      ((maintenance exemption attempts).2 = .yes ↔ exemption = .yes ∧ attempts = .yes) ∧
      (attempts = .yes → (maintenance exemption attempts).2 = exemption) := by
  cases v <;> cases attempts <;> decide +kernel

/-- A timely announcement about the right product, not just the availability
    of a communication channel. A change in price need not change the feature. -/
def pageRecord (rightPage early : Truth) := both rightPage early

theorem pageControl (v : Truth) :
    let t := observe [.«开始收费», .«通知已发送»] [.«收费标准方式变化», .«通知已发布»]
    let u := observe [.«开始收费»] [.«暂免费功能变更»]
    Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.paragraph_8853.scope
      .provider .effect .«发送或发布日视为送达» t = .yes ∧
    Translate.CN.ServiceAgreement.Observed20261215Hb2798c5d.paragraph_1640.scope
      .provider .duty .«事前页面通知或公告» t = .yes ∧
    Wenxin.CN.UserAgreement.Effective20251222Ha37fd6d9.paragraph_7971.scope
      .provider .duty .«事前页面通知或公告» u = .yes ∧
    pageRecord .no v = .no ∧ pageRecord .yes v = v := by
  cases v <;> decide +kernel

/-- A hypothetical renewal cycle. Whole day indices, inclusive five-day
    lead for comparison only. Prices apply to this particular upcoming charge. -/
def advance (notice debit : Nat) : Prop := notice + 5 ≤ debit
instance (n d : Nat) : Decidable (advance n d) := by unfold advance; infer_instance

def priceCheck (reminder price debit : Nat) (changed : Truth) : Truth :=
  certified (if advance reminder debit then .yes else .no)
    (either (invert changed) (if advance price debit then .yes else .no))

theorem priceGap (r p d : Nat) (old : advance r d) :
    (priceCheck r p d .yes = .no ↔ d < p + 5) ∧
    (priceCheck r p d .yes = .yes ↔ max r p + 5 ≤ d) ∧
    priceCheck r p d .no = .yes ∧
    (d < p + 5 → priceCheck r p d .unknown = .unknown) := by
  unfold priceCheck advance at *
  by_cases h : p + 5 ≤ d <;>
    simp [old, h, certified, both, either, invert] <;> omega

theorem priceWitness :
    let s := observe [.«安排续期扣费», .«续费有效期内对应调价»] []
    DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_17765.scope
      .provider .duty .«扣费日五日之前提示» s = .yes ∧
    DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_17875.scope
      .provider .duty .«通知续费调价» s = .yes ∧
    advance 3 10 ∧ priceCheck 3 9 10 .yes = .no ∧
    priceCheck 3 5 10 .yes = .yes ∧ priceCheck 3 9 10 .no = .yes := by
  decide +kernel

theorem reminderPreserved (r p d : Nat) (changed : Truth) :
    (priceCheck r p d changed = .yes → advance r d) ∧
    (¬ advance r d → priceCheck r p d changed = .no) := by
  by_cases h : advance r d <;> simp [priceCheck, h, certified, both]

/-- Working-day indices, with the triggering day at zero. The late path
    is kept distinct from immediate measures and contract termination. -/
def late (origin now : Nat) (fixed : Truth) : Truth :=
  both (if origin + 3 < now then .yes else .no) (invert fixed)

def orderState (origin now : Nat) (fixed breach : Truth) : Evidence
  | .«接到改正通知» => .yes
  | .«已过三工作日» => if origin + 3 < now then .yes else .no
  | .«已经改正» => fixed
  | .«发现订购违约» => breach
  | _ => .unknown

theorem cloudBridge (origin now : Nat) (fixed breach : Truth) :
    let c := Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_3552
    let s := orderState origin now fixed breach
    c.scope .provider .power .«逾期停止提供产品服务» s = late origin now fixed ∧
    c.scope .provider .power .«直接暂停终止使用权或服务» s = breach := by
  -- The clause only queries the elapsed-day bit.
  let bit : Truth := if origin + 3 < now then .yes else .no
  suffices h : ∀ b : Truth,
      let state : Evidence := fun
        | .«接到改正通知» => .yes
        | .«已过三工作日» => b
        | .«已经改正» => fixed
        | .«发现订购违约» => breach
        | _ => .unknown
      let c := Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_3552
      c.scope .provider .power .«逾期停止提供产品服务» state = both b (invert fixed) ∧
      c.scope .provider .power .«直接暂停终止使用权或服务» state = breach from h bit
  intro b
  cases b <;> cases fixed <;> cases breach <;> decide +kernel

theorem clockDifference (sent received now : Nat) (ordered : sent ≤ received) (fixed : Truth) :
    (late sent now fixed = .yes ∧ late received now fixed ≠ .yes ↔
      sent + 3 < now ∧ now ≤ received + 3 ∧ fixed = .no) ∧
    (late received now fixed = .yes → late sent now fixed = .yes) ∧
    (fixed = .yes → late received now fixed = .no) := by
  unfold late
  split <;> split <;> cases fixed <;> simp [both, invert] <;> omega

/-- The second proposal conditions immediate action on independently
    established urgency. Other legal grounds are outside these two routes. -/
def stop (direct urgent overdue : Truth) := either (both direct urgent) overdue

theorem immediateControl :
    late 0 4 .no = .yes ∧ late 2 4 .no = .no ∧
    stop .yes .yes (late 2 4 .no) = .yes ∧
    stop .yes .no (late 2 4 .no) = .no ∧
    stop .yes .unknown (late 2 4 .no) = .unknown ∧
    stop .yes .no (late 2 6 .no) = .yes := by decide +kernel

theorem twoRoutes (direct urgent overdue : Truth) :
    (stop direct urgent overdue = .yes ↔
       (direct = .yes ∧ urgent = .yes) ∨ overdue = .yes) ∧
    (stop direct urgent overdue = .yes → either direct overdue = .yes) ∧
    (urgent = .yes → stop direct urgent overdue = either direct overdue) ∧
    (overdue = .yes → stop direct urgent overdue = .yes) ∧
    (either direct overdue = .yes ∧ stop direct urgent overdue = .no ↔
       direct = .yes ∧ urgent = .no ∧ overdue = .no) := by
  cases direct <;> cases urgent <;> cases overdue <;> decide

/-- Two scopes of negation for §3.3.5. A subsequent purchase does not
    by itself attest a currently active binding. -/
def neither (expired renewed other : Truth) := both expired (both (invert renewed) (invert other))
def firstOnly (expired renewed other : Truth) := both expired (either (invert renewed) other)

def subscriptionState (expired renewed other : Truth) : Evidence
  | .«订阅期满» => expired
  | .«已续费» => renewed
  | .«续购其他档» => other
  | _ => .unknown

theorem expiryBridge (e r o : Truth) :
    let c := DuMate.CN.PersonalSubscription.Effective20260507H555abd28.paragraph_6492
    let s := subscriptionState e r o
    c.scope .user .effect .«恢复普通账号» s = neither e r o ∧
    c.scope .user .effect .«失去订阅权益» s = neither e r o := by
  cases e <;> cases r <;> cases o <;> decide +kernel

theorem expirySplit (e r o : Truth) :
    (firstOnly e r o = .yes ∧ neither e r o = .no ↔ e = .yes ∧ o = .yes) ∧
    (o = .no → firstOnly e r o = neither e r o) ∧
    (neither e r o = .yes → firstOnly e r o = .yes) := by
  cases e <;> cases r <;> cases o <;> decide

/-- An amendment separates ending the old entitlement and demoting the account. -/
def expiryDraft (expired renewed live : Truth) : Truth × Truth :=
  (both expired (invert renewed), both (both expired (invert renewed)) (invert live))

theorem bindingControl (e r live : Truth) :
    (expiryDraft e r live).1 = both e (invert r) ∧
    (expiryDraft e r live).2 = neither e r live ∧
    (live = .yes → (expiryDraft e r live).2 = .no) ∧
    (r = .yes → expiryDraft e r live = (.no, .no)) ∧
    ((expiryDraft e r live).2 = .yes ↔ e = .yes ∧ r = .no ∧ live = .no) := by
  cases e <;> cases r <;> cases live <;> decide

theorem switchControl :
    neither .yes .no .yes = .no ∧ firstOnly .yes .no .yes = .yes ∧
    expiryDraft .yes .no .yes = (.yes, .no) ∧
    expiryDraft .yes .no .unknown = (.yes, .unknown) ∧
    expiryDraft .yes .no .no = (.yes, .yes) := by decide +kernel

/-- A document covering both a change and a renewal is acceptable only
    where its evidence satisfies each triggered protection separately. -/
def discharge (required proof : Truth) : Truth := either (invert required) proof

def combined (a b pa pb : Truth) : Truth :=
  both (discharge a pa) (discharge b pb)

theorem separateNotices (a b pa pb : Truth) :
    (combined a b pa pb = .yes ↔ (a = .no ∨ pa = .yes) ∧ (b = .no ∨ pb = .yes)) ∧
    (combined a b pa pb = .no ↔ (a = .yes ∧ pa = .no) ∨ (b = .yes ∧ pb = .no)) ∧
    (b = .no → combined a b pa pb = discharge a pa) ∧
    (a = .no → combined a b pa pb = discharge b pb) ∧
    (a = .yes → b = .yes → pa = .yes → combined a b pa pb = pb) := by
  cases a <;> cases b <;> cases pa <;> cases pb <;> decide

theorem dualMessage (v : Truth) :
    let s := observe [.«续费规则修改», .«安排自动续费»] []
    let a := Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.paragraph_1259.scope
      .provider .duty .«公示或告知修改» s
    let b := Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.paragraph_1421.scope
      .provider .duty .«提前五日显著通知» s
    a = .yes ∧ b = .yes ∧ combined a b .yes v = v ∧ combined a b v .yes = v := by
  cases v <;> decide +kernel

/-- One must not use the loss of an individual right as a proxy for the
    entire agreement. Notification is not consent to a reduction. -/
theorem privacyChange (consent proof : Truth) :
    let s := vary .«明确同意» consent [.«重大变更», .«政策变更»] []
    let page := DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.paragraph_17421
    let specific := DuMate.CN.PrivacyPolicy.Effective20260321H99aea836.paragraph_17476
    let notice := combined (page.scope .provider .duty .«页面发布» s)
      (specific.scope .provider .duty .«通过可触达方式通知» s) .yes proof
    notice = proof ∧ page.scope .provider .ban .«削减政策权利» s = invert consent ∧
    (certified notice consent = .yes ↔ proof = .yes ∧ consent = .yes) := by
  cases consent <;> cases proof <;> decide +kernel

/-- For a binding calculated from a revised term, add a recorded opportunity
    before later use. A negative never becomes positive. -/
def acceptance (existing opportunity : Truth) := certified existing opportunity

theorem laterUse (used seen : Truth) :
    let m := vary .«继续使用» used [.«公布新版», .«新版生效»] []
    let d := vary .«通知发出后仍使用搭子» used [.«修订搭子条款时»] []
    let n := vary .«变更后继续使用» used [.«按指定渠道发送»] []
    let maps := Maps.CN.UserTerms.Observed20261215Hd25f1ade.paragraph_1116.scope
      .user .effect .«视为接受变更» m
    let desk := DuMate.CN.ServiceAgreement.Updated20261201H72c554e1.paragraph_8410.scope
      .user .effect .«视为接受修订» d
    let member := Netdisk.CN.Membership.Observed20261215H8a9eb672.paragraph_877.scope
      .user .effect .«视为接受变更» n
    acceptance maps seen = both used seen ∧ acceptance desk seen = both used seen ∧
    acceptance member seen = both used seen ∧
    (used = .yes → seen = .unknown → acceptance member seen = .unknown) := by
  cases used <;> cases seen <;> decide +kernel

/-- One short, reasonable maintenance interruption. Other exclusions must
    be established independently. No general priority is built into scope. -/
def cloudMaintenance (priorNotice product : Truth) : Evidence
  | .«检修维护升级所致» | .«合理时间内» | .«法律允许» | .«服务器配置维护»
  | .«需要短时中断» | .«有正当理由» | .«拟变更中断或终止服务»
  | .«服务变更中断或终止» => .yes
  | .«已提前通知» => priorNotice
  | .«产品规则另列免责情形» => product
  | _ => .unknown

theorem maintenanceRoutes (n p : Truth) :
    let s := cloudMaintenance n p
    let g := Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.paragraph_8093
    let m := Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09.paragraph_8209
    let o := Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_6308
    let e := Cloud.CN.OnlineOrder.Observed20261215H2a36f396.paragraph_6543
    g.scope .provider .effort .«尽可能事前通知» s = .yes ∧
    g.scope .provider .disclaimer .«正当变动责任» s = .yes ∧
    m.scope .provider .disclaimer .«维护升级所致中断暂停责任» s = .yes ∧
    o.scope .provider .disclaimer .«服务异常责任» s = n ∧
    o.scope .provider .effect .«不视为违约» s = n ∧
    e.scope .provider .disclaimer .«服务异常责任» s = p := by
  cases n <;> cases p <;> decide +kernel

/-- Only for matching orders, on the reading that the general grounds
    are independently available for the same loss. -/
def generalGrounds (justified maintenanceScope : Truth) := either justified maintenanceScope
def protectedExemption (general notice separate : Truth) :=
  either (certified general notice) separate

theorem cloudExemption (g notice other : Truth) :
    (protectedExemption g notice other = .yes ↔
      (g = .yes ∧ notice = .yes) ∨ other = .yes) ∧
    (either g other = .yes ∧ protectedExemption g notice other = .no ↔
      g = .yes ∧ notice = .no ∧ other = .no) ∧
    (notice = .yes → protectedExemption g notice other = either g other) ∧
    (other = .yes → protectedExemption g notice other = .yes) ∧
    (either g other = .no → protectedExemption g notice other = .no) := by
  cases g <;> cases notice <;> cases other <;> decide

theorem singleEditFails :
    let g := generalGrounds .yes .yes
    either .yes (certified .yes .no) = .yes ∧
    either (certified .yes .no) .yes = .yes ∧
    protectedExemption g .no .no = .no ∧
    protectedExemption g .no .unknown = .unknown ∧
    protectedExemption g .no .yes = .yes ∧
    protectedExemption g .yes .no = .yes := by decide +kernel

/-- The general reading and the notice-only reading are compared on the
    matched domain, where the three other order conditions already hold. -/
theorem matchingOrder (n p : Truth) :
    let general := generalGrounds .yes .yes
    either general (either n p) = .yes ∧
    (either n p = .no ↔ n = .no ∧ p = .no) ∧
    protectedExemption general n (either n p) = either n p := by
  cases n <;> cases p <;> decide

end BaiduNotice
