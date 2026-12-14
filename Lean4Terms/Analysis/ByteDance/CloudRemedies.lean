import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Agreement

namespace Lean4Terms.Analysis.ByteDance.CloudRemedies

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- A breach of the site terms enters the product agreement only on the
    reading that the incorporated obligation covers this use and incident.
    The service, account, version and time must match. -/
def product (siteBreach use linked : Truth) :=
  let duty := Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art2_5.scope .user .duty .«遵守网站及产品条款»
    (fun f => if f == .«使用服务» then use else .unknown)
  both siteBreach (both duty linked)

def suspend (b : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_1.scope .provider .power .«暂停服务» (fun _ => b)

def restrict (b need : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_1.scope .provider .power .«限制功能»
    (fun f => if f == .«用户违约» then b else need)

def freeze (b : Truth) :=
  Volcengine.CN.Terms.Effective20261203Ha1335441.art6_1.scope .provider .power .«冻结账号» (fun f =>
    if f == .«违反协议» then b else .unknown)

/-- A witness per predicate, including its qualifying facts. Compare the same
    completed act with and without a proved link. Only this route is tested. -/
def chain (cs : List Clause) (head : Truth) : Bool :=
  !cs.isEmpty && cs.all fun c =>
    !c.rules.isEmpty && c.rules.all fun r =>
      let s := r.gate.exampleState
      let b := both head (c.scope .user .ban r.action s)
      r.assess s .yes == .breached && r.assess s .no == .fulfilled &&
      freeze b == .yes && suspend (product b .yes .yes) == .yes &&
      suspend (product b .yes .unknown) == .unknown &&
      suspend (product b .no .yes) == .no && restrict (product b .yes .yes) .no == .no

theorem siteUseBridge :
    chain [
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1_a,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1_b,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1_c,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1_d,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_1_e,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_2_a,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_2_b,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_2_c,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_a,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_b,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_c,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_d,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_e,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_f,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_g,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_h,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_4,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_4_a,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_4_b,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_5,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_6] (Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1.scope .user .ban .«实施禁止行为»
      (observe [.«使用服务»] [])) = true := by
  decide +kernel

/-- Under `3.2, making includes private storage. Publication is not required.
    The input must still match the individual prohibited category. -/
theorem storageBridge :
    chain [
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_1,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_2,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_3,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_4,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_5,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_6,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_7,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_8,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_9,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_10,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_11,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_12,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_13,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_14,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_15,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_16,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_17,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2_18] (Volcengine.CN.Terms.Effective20261203Ha1335441.art3_2.scope .user .duty .«确保合规»
      (observe [.«制作内容»] [])) = true := by
  decide +kernel

/-- Same access, distinct purposes. Authorizing one act leaves the
    independent purpose test intact. The proposed exception has to name
    both the authorization and its coverage of this specific purpose. -/
def review (licensed : Truth) :=
  Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_3_f.scope .user .ban .«尝试探查扫描测试弱点»
    (fun f => if f == .«授权» then licensed else .unknown)

def purpose := Volcengine.CN.Terms.Effective20261203Ha1335441.art3_1_2_c.scope .user .ban .«为执行或披露测试访问» (observe [] [])

theorem scopedPurpose (licensed coversPurpose : Truth) :
    let old := either (review licensed) purpose
    let revised := either (review licensed) (both purpose (invert (both licensed coversPurpose)))
    suspend (product old .yes .yes) = .yes ∧
    suspend (product revised .yes .yes) = invert (both licensed coversPurpose) ∧
    (freeze revised = .no ↔ licensed = .yes ∧ coversPurpose = .yes) := by
  cases licensed <;> cases coversPurpose <;> decide +kernel

def grounds : List Clause := [
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_1,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_2,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_3,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_4,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_5,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_6,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_7,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_8,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_9]

def possible (s : Evidence) := grounds.foldl (fun v c =>
  either v (c.scope .provider .possibility .«冻结账号» s)) Truth.no

def appeal (done : Truth) :=
  Volcengine.CN.Terms.Effective20261203Ha1335441.art1_5_1.scope .user .permission .«申诉解除限制»
    (fun f => if f == .«已冻结» then done else .no)

/-- Each ground admits a pre-exercise state. The site list does not assert a
    completed freeze. It also cannot establish the product link by itself. -/
theorem noAutomaticCascade :
    (grounds.all fun c => !c.rules.isEmpty && c.rules.all fun r =>
      let s := r.gate.exampleState
      c.scope .provider .possibility .«冻结账号» s == .yes &&
      Volcengine.CN.Terms.Effective20261203Ha1335441.art1_3_3102.scope .provider .possibility .«冻结全部或部分权限»
        (fun _ => possible s) == .yes &&
      appeal .no == .no && appeal .yes == .yes &&
      suspend (product (s .«违反协议») .yes .unknown) != .yes) = true := by
  decide +kernel

/-- The complainant supplied evidence. Vary rebuttal, ruling out the other
    eight grounds explicitly. Actual restriction is a separate observation. -/
def complaint (rebuttal : Truth) : Evidence := fun f =>
  if f == .«及时适当反证» then rebuttal
  else if f == .«被投诉» || f == .«对方举证» then .yes else .no

def otherAccount (caused : Truth) :=
  Volcengine.CN.Terms.Effective20261203Ha1335441.art1_4_4.scope .provider .power .«冻结其他账号»
    (fun f => if f == .«违规致账号冻结或注销» then caused else .yes)

theorem complaintAlone (rebuttal : Truth) :
    let s := complaint rebuttal
    possible s = invert rebuttal ∧ freeze (s .«违反协议») = .no ∧
    suspend (product (s .«违反协议») .yes .yes) = .no ∧
    otherAccount .no = .no ∧ otherAccount .unknown = .unknown := by
  cases rebuttal <;> decide +kernel

def compensation (breach loss : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_3.scope .user .duty .«全额赔偿损失»
    (fun f => if f == .«用户违约» then breach else loss)

/-- On this route suppose the site violation is proved. A revision requires
    necessity for suspension too. It leaves the loss and site tests intact. -/
theorem necessityRepair (link need loss : Truth) :
    let b := product .yes .yes link
    freeze .yes = .yes ∧ suspend b = link ∧
    restrict b need = both (suspend b) need ∧
    (suspend b ≠ restrict b need ↔
      (link = .yes ∧ need ≠ .yes) ∨ (link = .unknown ∧ need = .no)) ∧
    compensation b loss = both link loss := by
  cases link <;> cases need <;> cases loss <;> decide +kernel

/-- A proved violation does not supply the severity input for early
    termination. A blanket severity gate would also change `11.1. -/
theorem terminationRoutes (severity : Truth) :
    let s := observe [.«违反协议», .«使用服务»] []
    let b := product (s .«违反协议») (s .«使用服务») .yes
    freeze (s .«违反协议») = .yes ∧
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_1.scope .provider .power .«终止服务» (fun _ => b) = .yes ∧
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art12_8_2.scope .provider .power .«提前终止服务» (fun _ => severity) =
      severity := by
  cases severity <;> decide +kernel

end Lean4Terms.Analysis.ByteDance.CloudRemedies
