import Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672.Agreement
import Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2.Agreement

namespace Lean4Terms.Analysis.Baidu.Priority
open Lean4Terms.Agreements
open Lean4Terms.Corporations.Baidu.Netdisk.CN.Membership.Observed20261215H8a9eb672 (paragraph_1045 paragraph_3452 paragraph_4070 paragraph_6708 paragraph_6741)
open Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2 (paragraph_694 paragraph_1146 paragraph_2255 paragraph_2494)

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

/-- A link is local to a concrete version and a verified common issue. -/
def orders (s : Evidence) (scope : Truth) :=
  (paragraph_1045.preference .«会员协议优先» s
    ⟨1045, "自动续费@BR", "baidu-netdisk-autorenewal-cn-55c70bd230db296b", scope⟩,
   paragraph_694.preference .«续费规则优先» s
    ⟨694, "会员服务@BV", "baidu-netdisk-membership-cn-8a9eb67213b79301", scope⟩)

theorem guardedOrder :
    orders (observe [] [.«同一事项冲突»]) .yes = (.no, .no) ∧
    orders (observe [.«同一事项冲突»] []) .unknown = (.unknown, .unknown) ∧
    orders (observe [] []) .yes = (.unknown, .unknown) ∧
    orders (observe [.«同一事项冲突»] []) .yes = (.yes, .yes) := by decide +kernel

/-- A simultaneous offer of a remedy and a no-refund statement is only a candidate.
    'strict' reads the latter as excluding even a verified duplicate. -/
def options (s : Evidence) :=
  (paragraph_4070.scope .provider .power .«办理退款» s,
   paragraph_2255.scope .provider .effect .«已收费不退» s)

def strict (s : Evidence) : Evidence :=
  fun f => if f == .«同一事项冲突» then both (options s).1 (options s).2 else s f

def compatible (p : Truth × Truth) (membershipRank renewalRank : Nat) :=
  (p.1 = .yes → renewalRank < membershipRank) ∧
  (p.2 = .yes → membershipRank < renewalRank)

def verifiedDuplicate := observe [.«续费委托默认方式支付», .«产品技术原因», .«购买时重复扣款»,
    .«核实属实», .«提供信息并配合»] [.«无法享受所购服务»]

theorem duplicateCollision :
    options verifiedDuplicate = (.yes, .yes) ∧
    orders (strict verifiedDuplicate) .yes = (.yes, .yes) := by decide +kernel

theorem noStrictRanking (m r : Nat) :
    ¬ compatible (orders (strict verifiedDuplicate) .yes) m r := by
  rw [duplicateCollision.2]
  simp only [compatible, true_implies]
  omega

theorem ordinaryCharge :
    let s := observe [.«续费委托默认方式支付»] [.«产品技术原因»]
    options s = (.no, .yes) ∧ orders (strict s) .yes = (.no, .no) := by decide +kernel

theorem pendingIsNotSettled :
    let s := observe [.«续费委托默认方式支付», .«产品技术原因», .«购买时重复扣款», .«扣费差错»] []
    options s = (.unknown, .yes) ∧
    paragraph_1146.scope .provider .duty .«配合查因» s = .yes ∧
    orders (strict s) .yes = (.unknown, .unknown) := by decide +kernel

theorem inFlightCanMatter :
    let s := observe [.«会员已中止或终止», .«平台交易仍在进行», .«选择终止前已委托指令»,
      .«该指令已扣款», .«费用已收», .«协议另有退费约定»] []
    paragraph_6741.scope .provider .power .«决定退费» s = .yes ∧
    paragraph_6708.scope .provider .effect .«已收费不退» s = .no ∧
    paragraph_2494.scope .provider .effect .«已收费不退» s = .yes ∧
    paragraph_3452.scope .provider .effect .«进入退费例外» s = .yes := by decide +kernel

/-- Route only the overlapping question. An unresolved predicate never defaults to
    final rejection. Other exceptions must be supplied separately. -/
def reserve (s : Evidence) (additional : Truth) :=
  either (options s).1 additional

def amended (s : Evidence) (additional : Truth) :=
  (reserve s additional, both (options s).2 (invert (reserve s additional)))

theorem cannotRejectReserved (s : Evidence) (a : Truth) :
    (amended s a).2 = .yes ↔ (options s).2 = .yes ∧ (options s).1 = .no ∧ a = .no := by
  unfold amended reserve
  generalize options s = o
  rcases o with ⟨x,y⟩
  cases x <;> cases y <;> cases a <;> decide

theorem preservesUnrelated (s : Evidence) (h : (options s).1 = .no) :
    amended s .no = options s := by
  unfold amended reserve
  generalize options s = o at *
  rcases o with ⟨x,y⟩
  cases x <;> cases y <;> revert h <;> decide

theorem repairAndControl :
    amended verifiedDuplicate .no = (.yes, .no) ∧
    amended (observe [.«续费委托默认方式支付»] [.«产品技术原因»]) .no = (.no, .yes) ∧
    amended (observe [.«续费委托默认方式支付»] [.«产品技术原因»]) .unknown = (.unknown, .unknown) := by
  decide +kernel

end Lean4Terms.Analysis.Baidu.Priority
