import Lean4Terms.Domains.Settlement
import Lean4Terms.Analysis.ByteDance.Matrix.Ledger
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308.Billing

namespace Lean4Terms.Analysis.Funds
open Lean4Terms.Semantics
open Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open ByteDance.Matrix.Ledger

theorem single (b c : Book) (e : Entry) (ok : postEntry b e = some c) :
    c.total = b.total := by
  cases e <;> simp [postEntry] at ok
  all_goals try have h := And.left ok; have hc := And.right ok
  all_goals subst c; simp [Book.total] <;> omega

theorem conserved (es : List Entry) (b c : Book) (ok : run postEntry b es = some c) :
    c.total = b.total := by
  induction es generalizing b with
  | nil => simp [run] at ok; subst c; rfl
  | cons e es ih =>
    simp only [run, Option.bind_eq_some_iff] at ok
    obtain ⟨a, ha, h⟩ := ok
    exact (ih a h).trans (single b a e ha)

def pending : Book := { cash := 0, metered := 1 }

theorem delayed :
    let s : Lean4Terms.Domains.Cloud.Account :=
      { phase := .active, plan := .metered, used := some 0, now := 1 }
    Billing.unposted s ∧ (Billing.charge s).debt ∧
    run postEntry {cash := 0} [.consume 1] = some pending ∧
    pending.cash = s.cash ∧ pending.invoiced = 0 ∧
    run postEntry pending [.post] = some {cash := 0, invoiced := 1} ∧
    run postEntry pending [.post, .authorize, .instruct, .debit] = none := by decide +kernel

theorem hiddenUsage :
    ¬ ∃ f, classifies (fun b ↦ ∃ es, run postEntry {cash := 0} es = some b)
      (fun b ↦ (b.cash, b.invoiced)) (fun b ↦ decide (b.metered > 0)) f := by
  rintro ⟨f, h⟩
  have yes : f (0, 0) = true := h pending ⟨[.consume 1], rfl⟩
  have no : f (0, 0) = false := h {cash := 0} ⟨[], rfl⟩
  exact Bool.noConfusion (yes.symm.trans no)

-- A previously issued order survives revocation under this implementation only.
theorem reachable :
    run postEntry {cash := 3}
      [.authorize, .hold 2, .consume 3, .post, .instruct, .revoke, .debit, .settle, .refund 1] =
        some {cash := 1, paid := 2, returned := 1} ∧
    run postEntry {cash := 3} [.authorize, .consume 3, .post, .revoke, .instruct] = none ∧
    run postEntry {cash := 3} [.refund 1] = none := by decide +kernel

theorem splitOrder :
    let w := Wallet.mk 2 1
    charge .seed true true 3 w = none ∧ pair w 1 2 = none ∧ pair w 2 1 = some ⟨0, 0⟩ :=
  ⟨by decide, orderWitness 0⟩

end Lean4Terms.Analysis.Funds
