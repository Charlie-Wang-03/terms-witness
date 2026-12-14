import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Agreement
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Agreement

namespace Lean4Terms.Analysis.ByteDance.CloudLossAllocation

open Lean4Terms.Agreements Lean4Terms.Corporations.ByteDance

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

/-- The same loss, service and parties. A site term can be incorporated but
    still displaced. Whether the priority list classifies it as a service
    rule is external evidence. A carve-out may also count as a separate
    written agreement. Neither interpretation is silently assumed. -/
def site (written : Truth) :=
  Volcengine.CN.Terms.Effective20261203Ha1335441.art7_4.scope .provider .disclaimer .«间接损失»
    fun f => if f == .«另有书面约定» then written else .unknown

def carve (special : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art15_4.scope .parties .effect .«排除间接损失限制»
    fun f => if f == .«违反数据保密或知识产权» then special else .unknown

def exclusion (special : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_4.scope .parties .disclaimer .«间接偶然特殊惩罚性损失»
    fun f => if f == .«违反数据保密或知识产权» then special else .no

def rank (conflict : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art2_4.scope .provider .priority .«补充订单工作说明专用服务等级主协议规则依序»
    fun f => if f == .«同一事项冲突» then conflict else .no

def residual (written lower : Truth) :=
  let applies := Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art2_5.scope .user .duty .«遵守网站及产品条款» (observe [.«使用服务»] [])
  both applies (both (site written) (invert (both (rank .yes) lower)))

/-- Suppose the product exception applies and the clauses are treated as
    conflicting. Both negative facts are required to affirm the residual
    exclusion. Either affirmative fact defeats it. -/
theorem exceptionLeak (written lower : Truth) :
    carve .yes = .yes ∧ exclusion .yes = .no ∧
    (residual written lower = .yes ↔ written = .no ∧ lower = .no) ∧
    (residual written lower = .no ↔ written = .yes ∨ lower = .yes) := by
  cases written <;> cases lower <;> decide +kernel

/-- Proposed harmonization confined to the listed loss categories and the
    same transaction. It does not waive every possible defence. -/
def harmonized (special remaining : Truth) :=
  either (exclusion special) (both remaining (invert (carve special)))

theorem exactRepair (special written lower : Truth) :
    let r := residual written lower
    harmonized special r = exclusion special ∧
    (special = .no → harmonized special r = either (exclusion special) r) ∧
    (special = .yes → harmonized special r = .no) ∧
    (special = .unknown → harmonized special r = .unknown) := by
  cases special <;> cases written <;> cases lower <;> decide +kernel

/-- Particular protected data breach and economic loss established.
    The claimant must still address mitigation. The cap is tested only on
    an independently established liability, with fees for the relevant
    product in the contract's twelve-month window. -/
def redress (failed : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_4.scope .provider .duty .«赔偿经济损失» fun f =>
    if f == .«未合理减损» then failed
    else observe [.«违规处理数据», .«用户经济损失»] [] f

def cap (liability : Truth) :=
  Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art11_5.scope .provider .effect .«赔偿上限为确定损失前十二个月相关实收»
    fun f => if f == .«赔偿责任» then liability else .unknown

theorem survivingCap (fees award : Nat) :
    harmonized .yes (residual .no .no) = .no ∧ redress .no = .no ∧
    redress .unknown = .unknown ∧ redress .yes = .yes ∧
    withinCap (cap .yes) none (some award) = .unknown ∧
    (withinCap (cap .yes) (some fees) (some award) = .yes ↔ award ≤ fees) := by
  have h : cap .yes = .yes := by decide +kernel
  rw [h]
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, rfl, ?_⟩
  simp [withinCap]

/-- The scope of a loss disclaimer and a duty to cooperate can coincide.
    Hold all unselected causes negative, including the internal labour
    exception. The fifth and sixth entries need explicit fact alignment. -/
def outage (s : Evidence) :=
  let a := ([
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_1,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_2,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_3,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_4,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_5,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1_6] : List Clause).foldl (fun v c =>
    either v (c.scope .provider .effect .«约定中断» s)) Truth.no
  let b := ([
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_1,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_2,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_3,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_4,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_5,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1_6] : List Clause).foldl (fun v c =>
    either v (c.scope .provider .effect .«列明原因中断» s)) Truth.no
  (Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1.scope .provider .duty .«及时配合解决» (fun _ => a),
   Volcengine.CN.Terms.Effective20261203Ha1335441.art7_1.scope .provider .disclaimer .«中断损失» (fun _ => a),
   Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1.scope .provider .duty .«及时配合处理» (fun _ => b),
   Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_1.scope .provider .disclaimer .«中断损失» (fun _ => b))

def causes : List (List Fact) := [
  [.«不可抗力致中断»], [.«基础运营商致中断»], [.«网络安全事故致中断»], [.«约定外使用致中断»],
  [.«操作不当致中断», .«误操作致中断»], [.«用户资源故障致中断», .«用户或第三方资源故障致中断»],
  [.«不可归责中断», .«非归责中断»], [.«无法控制或预见中断», .«不可控或不可预见中断»]]

theorem cooperationSurvives :
    (causes.all fun fs => [Truth.yes, .no, .unknown].all fun t =>
      outage (fun f => if fs.contains f then t else .no) == (t,t,t,t)) = true ∧
    outage (fun f => if [Fact.«内部劳资纠纷», .«不可抗力致中断»].contains f then .yes else .no) =
      (.no,.no,.no,.no) := by
  decide +kernel

/-- Isolate independent grounds after excluding internal labour disputes.
    The notification effort uses an additional causal input. -/
theorem parallelCause (carrier breach : Truth) :
    outage (fun f => if f == .«基础运营商致中断» then carrier
      else if [Fact.«内部劳资纠纷», .«不可抗力致中断»].contains f then .yes else .no) =
      (carrier,carrier,carrier,carrier) ∧
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_3.scope .parties .effort .«及时通知» (fun _ => breach) = breach ∧
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_3.scope .parties .disclaimer .«受影响部分违约责任» (fun _ => breach) = breach := by
  cases carrier <;> cases breach <;> decide +kernel

/-- Removing an outcome guarantee cannot discharge a separate conduct duty.
    Test every enumerated disclaimer against the actual performance rows. -/
def guarantees (cs : List Clause) (head : Clause) (f : Force) (a : Action) :=
  !cs.isEmpty && cs.all fun c => !c.rules.isEmpty && c.rules.all fun r =>
    let s := observe [] []
    r.force == .disclaimer && r.assess s .no == .applicable &&
    head.rules.any fun t => t.force == f && t.action == a &&
      t.assess s .no == (if f == .duty then .breached else .applicable)

theorem noGuaranteeStillRequiresConduct :
    guarantees [
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_1,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_2,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_3,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_4,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_5,
    Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2_6] Volcengine.CN.Terms.Effective20261203Ha1335441.art7_2 .effort .«保障连贯及安全» = true ∧
    guarantees [
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_1,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_2,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_3,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_4,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_5,
    Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2_6] Volcengine.CN.ProductsAndServices.Effective20261203He3912308.art10_2 .duty .«持续改进» = true := by
  decide +kernel

end Lean4Terms.Analysis.ByteDance.CloudLossAllocation
