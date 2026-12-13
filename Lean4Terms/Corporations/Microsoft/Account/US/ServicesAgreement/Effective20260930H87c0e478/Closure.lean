import Lean4Terms.Foundations.Semantics
namespace Lean4Terms
namespace Closure

inductive Status where
  | active | pending | closed
  deriving DecidableEq, Repr

inductive Endpoint where
  | exclusive | inclusive
  deriving DecidableEq, Repr

def ValidWindow (w : Int) : Prop := w = 30 ∨ w = 60

def InWindow (p : Endpoint) (elapsed w : Int) : Prop :=
  0 ≤ elapsed ∧
  match p with
  | .exclusive => elapsed < w
  | .inclusive => elapsed ≤ w

instance (p : Endpoint) (d w : Int) : Decidable (InWindow p d w) := by
  cases p <;> unfold InWindow <;> infer_instance

def step (p : Endpoint) (s : Status) (elapsed w : Int) (login : Bool) : Status :=
  match s with
  | .active => .active
  | .closed => .closed
  | .pending =>
      if InWindow p elapsed w then
        if login then .active else .pending
      else .closed

theorem thirty_days_admissible : ValidWindow 30 := by exact Or.inl rfl

theorem login_day29 : step .exclusive .pending 29 30 true = .active := by decide

theorem no_login_day29 : step .exclusive .pending 29 30 false = .pending := by decide

theorem endpoint_exclusive : step .exclusive .pending 30 30 true = .closed := by decide

theorem endpoint_inclusive : step .inclusive .pending 30 30 true = .active := by decide

theorem endpoint_sensitive :
    step .exclusive .pending 30 30 true ≠ step .inclusive .pending 30 30 true := by decide

theorem login_inside (p : Endpoint) (d w : Int) (h : InWindow p d w) :
    step p .pending d w true = .active := by
  simp [step, h]

theorem closed_absorbing (p : Endpoint) (d w : Int) (login : Bool) :
    step p .closed d w login = .closed := by rfl

theorem endpoints_agree_inside (d w : Int) (h₀ : 0 ≤ d) (h : d < w) :
    step .exclusive .pending d w true = step .inclusive .pending d w true := by
  have he : InWindow .exclusive d w := ⟨h₀, h⟩
  have hi : InWindow .inclusive d w := by
    unfold InWindow
    constructor
    · exact h₀
    · omega
  rw [login_inside .exclusive d w he, login_inside .inclusive d w hi]

/- Local request state machine. Request identity prevents an old timer from
   affecting a later closure request. Inputs outside the contract domain are
   rejected by requestClose; tick is used only for nonnegative elapsed time. -/
inductive AccountState where
  | active
  | pending (requestId : Nat) (window : Int)
  | closed
  deriving DecidableEq, Repr

def requestClose (requestId : Nat) (window : Int) (s : AccountState) :
    Option AccountState :=
  if window = 30 ∨ window = 60 then
    match s with
    | .active => some (.pending requestId window)
    | _ => none
  else none

def tick (p : Endpoint) (requestId : Nat) (elapsed : Int)
    (login : Bool) (s : AccountState) : AccountState :=
  match s with
  | .pending activeId window =>
      if requestId != activeId || elapsed < 0 then s
      else match step p .pending elapsed window login with
        | .active => .active
        | .pending => s
        | .closed => .closed
  | _ => s

theorem request_starts_thirty :
    requestClose 7 30 .active = some (.pending 7 30) := by decide

theorem request_rejects_invalid :
    requestClose 7 31 .active = none := by decide

theorem old_timer_ignored :
    tick .exclusive 7 30 false (tick .exclusive 7 29 true (.pending 7 30))
      = .active := by decide

theorem wrong_request_ignored :
    tick .exclusive 7 30 false (.pending 8 30) = .pending 8 30 := by decide

end Closure
end Lean4Terms
