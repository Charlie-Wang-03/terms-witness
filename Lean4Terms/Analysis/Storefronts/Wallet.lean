import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Analysis.Storefronts.Wallet

-- Only a voluntary route to reverse the deposit itself, not a purchase with credit.
inductive Store where
  | valve | epic | sony
  deriving DecidableEq

def exceptionRoute (shop : Store) (direct untouched timely : Bool) :=
  shop = .valve ∧ direct = true ∧ untouched = true ∧ timely = true

inductive Object where
  | deposit | product
  deriving DecidableEq

def screen (obj : Object) (depositTest itemTest : Prop) :=
  (obj = .deposit ∧ depositTest) ∨ (obj = .product ∧ itemTest)

theorem witness :
    exceptionRoute .valve true true true ∧ ¬ exceptionRoute .valve true false true ∧
    ¬ exceptionRoute .sony true true true ∧ ¬ exceptionRoute .epic true true true ∧
    screen .product (exceptionRoute .epic true true true) True ∧
    ¬ screen .deposit (exceptionRoute .epic true true true) True := by
  unfold screen exceptionRoute
  decide

theorem wrongObject (d p : Prop) :
    (screen .product d p ∧ ¬ screen .deposit d p) ↔ p ∧ ¬ d := by
  simp [screen]

theorem repair (shop : Store) (d u t : Bool) (item : Prop) :
    screen .deposit (exceptionRoute shop d u t) item ↔
    shop = .valve ∧ d = true ∧ u = true ∧ t = true := by
  simp [screen, exceptionRoute]

end Lean4Terms.Analysis.Storefronts.Wallet
