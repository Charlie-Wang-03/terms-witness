import Lean4Terms.Domains.Procedure

namespace Lean4Terms.Semantics

/-- Hour ticks and a supplied local civil-day index. Day offsets need not be constant. -/
structure Calendar where
  day : Nat → Nat
  working : Nat → Bool

inductive Clock where
  | elapsedHours | civilDays | workingDays
  deriving DecidableEq, Repr

/-- Workdays count dates in (first, last]. Earlier end points are invalid. -/
def distance (cal : Calendar) (unit : Clock) (first last : Nat) : Option Nat :=
  let a := cal.day first
  let b := cal.day last
  if last < first || b < a then none else
    match unit with
    | .elapsedHours => some (last - first)
    | .civilDays => some (b - a)
    | .workingDays =>
      some (((List.range (b - a)).filter fun i ↦ cal.working (a + i + 1)).length)

structure Billing where
  expiry : Nat
  lead : Nat
  enrolled : Nat
  cancel : Nat
  deriving Repr

def Billing.order (b : Billing) := b.expiry - b.lead

def Billing.wellTimed (b : Billing) : Bool :=
  b.lead ≤ b.expiry && b.enrolled < b.order && b.enrolled < b.cancel

/-- Keeping an instruction is separate from collection, settlement and a fresh retry. -/
structure Collection where
  order : Nat
  debit : Option Nat
  settled : Option Nat
  deriving Repr

def Collection.valid (c : Collection) : Bool :=
  match c.debit, c.settled with
  | none, none => true
  | none, some _ => false
  | some d, paid => c.order ≤ d && paid.all (d ≤ ·)

/-- One open invoice. Amounts are in one currency and cannot be split across payers. -/
structure Book where
  cash : Nat
  held : Nat := 0
  metered : Nat := 0
  invoiced : Nat := 0
  ordered : Nat := 0
  debited : Nat := 0
  paid : Nat := 0
  returned : Nat := 0
  authorized : Bool := false
  deriving DecidableEq, Repr

inductive Entry where
  | authorize | revoke | hold (amount : Nat) | consume (amount : Nat)
  | post | instruct | debit | settle | refund (amount : Nat)
  deriving DecidableEq, Repr

def postEntry (b : Book) : Entry → Option Book
  | .authorize => some {b with authorized := true}
  | .revoke => some {b with authorized := false}
  | .hold n =>
    if b.authorized && n ≤ b.cash then
      some {b with cash := b.cash - n, held := b.held + n} else none
  | .consume n => some {b with metered := b.metered + n}
  | .post => some {b with metered := 0, invoiced := b.invoiced + b.metered}
  | .instruct =>
    if b.authorized && b.ordered == 0 && b.invoiced > 0 then
      some {b with ordered := b.invoiced} else none
  | .debit =>
    let n := b.ordered
    let fromHold := min b.held n
    if 0 < n && n ≤ b.invoiced && n ≤ b.cash + b.held then
      some {b with
        cash := b.cash - (n - fromHold), held := b.held - fromHold,
        ordered := 0, debited := b.debited + n, invoiced := b.invoiced - n} else none
  | .settle =>
    if b.debited > 0 then some {b with paid := b.paid + b.debited, debited := 0} else none
  | .refund n =>
    if n ≤ b.paid then
      some {b with paid := b.paid - n, returned := b.returned + n, cash := b.cash + n} else none

def Book.total (b : Book) := b.cash + b.held + b.debited + b.paid

end Lean4Terms.Semantics
