import Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84.Agreement

namespace Lean4Terms.Analysis.Baidu.Account
open Lean4Terms.Agreements Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84

set_option maxHeartbeats 14000000
set_option maxRecDepth 16000

theorem witnesses : agreement.checked = true := by decide +kernel

theorem everyRuleHasWitness (r : Rule) (hr : r ∈ agreement.rules) :
    ∃ s : Evidence, r.gate.eval s = .yes := by
  have ok : agreement.rules.all (fun x ↦ decide (x.gate.eval x.gate.exampleState = .yes)) = true := by
    decide +kernel
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok r hr)⟩

/-- The six-month phrase is held fixed. Vary only whether either absence suffices. -/
def idle (u l : Truth) : Evidence
  | .«半年未用» => u
  | .«半年未以认可其他方式登录» => l
  | _ => .unknown

def recovery (v : Reading) (u l : Truth) :=
  paragraph_3028.scope .provider .power .«回收账号» (idle u l) v

theorem exactIdleSplit (u l : Truth) :
    (recovery .separateIdle u l = .yes ∧ recovery .jointIdle u l = .no) ↔
      (u = .yes ∧ l = .no) ∨ (u = .no ∧ l = .yes) := by
  cases u <;> cases l <;> decide +kernel

theorem stricterPreservesConfirmed (u l : Truth)
    (h : recovery .jointIdle u l = .yes) :
    recovery .separateIdle u l = .yes ∧ u = .yes ∧ l = .yes := by
  revert h
  cases u <;> cases l <;> decide +kernel

theorem missingLoginIsNotAbsence :
    recovery .jointIdle .yes .unknown = .unknown ∧
    recovery .separateIdle .no .unknown = .unknown := by decide +kernel

theorem noSafeHarbour (s : Evidence) :
    paragraph_7714.scope .provider .power .«终止账号使用» s = .yes ∧
    paragraph_7714.scope .provider .power .«移除账号内容» s = .yes ∧
    paragraph_7714.scope .provider .duty .«移除账号内容» s = .unknown :=
  ⟨rfl, rfl, rfl⟩

theorem assistanceWithoutLoginPromise :
    let s := observe [.«实施回收», .«待处理交易»] [.«注销成功»]
    paragraph_3028.scope .provider .duty .«合理范围协助处理» s = .yes ∧
    paragraph_2717.scope .provider .effect .«关联信息不可恢复» s = .no ∧
    paragraph_3028.scope .provider .duty .«同步登录» s = .unknown := by decide +kernel

theorem linkedDoesNotMeanBanned :
    let s := observe [.«注册成功», .«平台判定列举异常风险»] []
    paragraph_668.scope .provider .effect .«处罚状态联动» s = .yes ∧
    paragraph_4523.scope .provider .power .«封禁账号» s = .yes ∧
    paragraph_4523.scope .provider .duty .«封禁账号» s = .unknown := by decide +kernel

theorem everyInputMatters (r : Rule) (hr : r ∈ agreement.rules)
    (input : Fact × Bool) (hi : input ∈ r.gate.inputs) (value : Truth) :
    r.gate.response input value := by
  have all : agreement.rules.all (fun x ↦ x.gate.sensitive) = true := by decide +kernel
  have keys : r.gate.sensitive = true := List.all_eq_true.mp all r hr
  have values := List.all_eq_true.mp keys input hi
  have hv : value ∈ [Truth.yes, .no, .unknown] := by cases value <;> simp
  exact of_decide_eq_true (List.all_eq_true.mp values value hv)

end Lean4Terms.Analysis.Baidu.Account
