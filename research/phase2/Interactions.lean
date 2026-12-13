import Std

/-!
Six captured agreements. Each namespace isolates one question in questions.json.
Predicates state local triggers, never an exhaustive account of legal entitlements.
The proposed wording in README.md is tested separately from the captured text.
-/

namespace TermsWitness.Research.Phase2

namespace Inbox

-- T05–06, T19–20, T23. One attempted internal notice after actual recovery.
structure Trace where
  eligible : Bool
  recovered : Bool
  sentOK : Bool
  alternateRead : Bool  -- independent access to the internal message
  outsideDelivered : Bool
  outsideReadable : Bool

abbrev possible (t : Trace) := t.recovered = true → t.eligible = true
abbrev deemed (t : Trace) := t.sentOK = true ∨ t.outsideDelivered = true
abbrev reachable (t : Trace) :=
  (t.sentOK = true ∧ (t.recovered = false ∨ t.alternateRead = true)) ∨
  (t.outsideDelivered = true ∧ t.outsideReadable = true)

-- Proposed fallback requires a usable independent channel after recovery.
abbrev revised (t : Trace) :=
  (t.sentOK = true ∧ t.recovered = false) ∨
  (t.outsideDelivered = true ∧ t.outsideReadable = true)

def lost : Trace := ⟨true, true, true, false, false, false⟩

theorem witness : possible lost ∧ lost.recovered = true ∧ deemed lost ∧
    ¬ reachable lost ∧ ¬ revised lost := by decide

theorem repaired (t : Trace) (h : revised t) : deemed t ∧ reachable t := by
  unfold revised at h
  unfold reachable deemed
  grind

theorem fallback : revised { lost with outsideDelivered := true, outsideReadable := true } ∧
    revised { lost with recovered := false } := by decide

end Inbox

namespace Refusal

-- T16, T17, T22. Day of effect is day zero. A single final stop, no resumption.
abbrev exempt (stop : Int) (objects : Bool) := objects = true ∧ stop ≤ 0
abbrev exitRoute (stop refusal : Int) := stop < 0 ∧ refusal < 0
abbrev revised (stop refusal : Int) := stop ≤ 0 ∧ refusal ≤ 0

theorem witness : exempt 0 true ∧ ¬ exitRoute 0 (-1) ∧ revised 0 (-1) ∧
    exitRoute (-1) (-1) := by decide

theorem difference (s r : Int) (hr : r < 0) :
    (exempt s true ∧ ¬ exitRoute s r) ↔ s = 0 := by
  simp [exempt, exitRoute, hr]
  omega

theorem limits (s r : Int) :
    (exitRoute s r → revised s r) ∧ (revised s r → exempt s true) := by
  simp [exitRoute, revised, exempt]
  omega

end Refusal

namespace Orders

-- T09–11, T26. One order formed during the agreement. Scope: no contrary rule.
abbrev discharged (ground closed : Bool) := ground = true ∧ closed = true
abbrev historical (ended demand : Bool) := ended = true ∧ demand = true
abbrev outstanding (ended demand ground closed : Bool) :=
  historical ended demand ∧ ¬ discharged ground closed

theorem witness : discharged true true ∧ historical true true ∧
    ¬ outstanding true true true true ∧ outstanding true true true false := by decide

theorem narrow (e d g c : Bool) :
    ¬ (discharged g c ∧ outstanding e d g c) ∧
    (¬ discharged g c → (outstanding e d g c ↔ historical e d)) := by
  unfold outstanding
  grind

end Orders

namespace Backup

-- W05–07, W21–22. Same copying act in use. Other clearances treated separately.
abbrev compliant (copies : Nat) (soleBackup notices : Bool) :=
  copies = 1 ∧ soleBackup = true ∧ notices = true
abbrev barred (law otherWriting agreementCounts : Bool) (n : Nat) (b c : Bool) :=
  law = false ∧ otherWriting = false ∧
  ¬ (agreementCounts = true ∧ compliant n b c)

theorem witness : compliant 1 true true ∧ barred false false false 1 true true ∧
    ¬ barred false false true 1 true true ∧ barred false false true 2 true true := by
  decide

-- Proposed explicit recognition changes the ban only for the narrow backup category.
theorem exactChange (law other b c : Bool) (n : Nat) :
    (barred law other false n b c ∧ ¬ barred law other true n b c) ↔
    law = false ∧ other = false ∧ compliant n b c := by
  simp [barred]
  grind

end Backup

namespace Chats

-- W08, W15–18. Evaluate possible recovery paths after uninstall, not actual retention.
structure Copies where
  appBackup : Bool
  chatExport : Bool
  exportReadable : Bool
  serverRetained : Bool
  serverReturn : Bool

abbrev available (c : Copies) :=
  (c.chatExport = true ∧ c.exportReadable = true) ∨
  (c.serverRetained = true ∧ c.serverReturn = true)

def onlyApp : Copies := ⟨true, false, false, true, false⟩

theorem witness : onlyApp.appBackup = true ∧ ¬ available onlyApp ∧
    available { onlyApp with serverReturn := true } ∧
    available { onlyApp with chatExport := true, exportReadable := true } := by decide

theorem independent (c : Copies) (v : Bool) :
    available { c with appBackup := v } ↔ available c := by rfl

theorem noReturn (c : Copies) (h : c.serverReturn = false) :
    available c ↔ c.chatExport = true ∧ c.exportReadable = true := by
  simp [available, h]

end Chats

namespace Reminder

-- D13–16, D18, D27. Idle duration is compared to the actual six-month anniversary.
-- No login or use in the interval. Prompt precedes any decision. Separate violation ground.
abbrev procedural (now anniversary : Nat) (prompt : Bool) :=
  now > anniversary ∧ prompt = true
abbrev commitment (now anniversary : Nat) (p receipt responded : Bool) :=
  procedural now anniversary p ∧ receipt = true ∧ responded = false
abbrev revised (now anniversary received wait : Nat) (p receipt responded : Bool) :=
  commitment now anniversary p receipt responded ∧ 0 < wait ∧ received + wait ≤ now

theorem witness : procedural 8 6 true ∧ ¬ commitment 8 6 true false false ∧
    ¬ procedural 6 6 true ∧ commitment 8 6 true true false ∧
    ¬ revised 8 6 8 1 true true false ∧ revised 9 6 8 1 true true false := by decide

theorem safe (n a r w : Nat) (p seen acted : Bool)
    (h : revised n a r w p seen acted) :
    procedural n a p ∧ seen = true ∧ acted = false ∧ r < n := by
  obtain ⟨⟨hp, hs, ha⟩, hw, ht⟩ := h
  exact ⟨hp, hs, ha, by omega⟩

end Reminder

namespace Audience

-- D05–08, D17, D23. For a particular viewer, destination permissions may differ.
-- Sync can come from a default or separately exercised authorization.
abbrev sync (posted affiliate overrideDefault other exercise : Bool) :=
  posted = true ∧ ((affiliate = true ∧ overrideDefault = false) ∨
    (other = true ∧ exercise = true))

abbrev proposed (copied : Prop) (source destination optIn : Bool) :=
  copied ∧ destination = true ∧ (source = true ∨ optIn = true)

-- Stress test only: a destination that ignores the original audience.
abbrev destinationOnly (copied : Prop) (destination : Bool) := copied ∧ destination = true

theorem witness : sync true true false false false ∧ ¬ sync true false false true false ∧
    sync true false false true true ∧ ¬ sync true true true false false ∧
    destinationOnly (sync true true false false false) true ∧
    ¬ proposed (sync true true false false false) false true false ∧
    proposed (sync true true false false false) true true false := by decide

theorem blocked (copied : Prop) (s d o : Bool) :
    (destinationOnly copied d ∧ ¬ proposed copied s d o) ↔
      copied ∧ d = true ∧ s = false ∧ o = false := by
  unfold destinationOnly proposed
  grind

theorem noExpansion (copied : Prop) (s d : Bool) :
    proposed copied s d false ↔ copied ∧ d = true ∧ s = true := by
  simp [proposed]

theorem consentLimit (copied : Prop) (s d : Bool) :
    proposed copied s d true ↔ copied ∧ d = true := by simp [proposed]

end Audience

namespace Rental

-- A06–08. Hours elapsed since rental. One device. The first start is immutable.
abbrev startOnly (start finish : Nat) :=
  start ≤ 720 ∧ start ≤ finish ∧ finish ≤ start + 48
abbrev hardStop (start finish : Nat) := startOnly start finish ∧ finish ≤ 720

theorem witness : startOnly 710 734 ∧ ¬ hardStop 710 734 ∧ hardStop 650 690 ∧
    ¬ startOnly 710 759 := by decide

theorem disagreement (s f : Nat) :
    (startOnly s f ∧ ¬ hardStop s f) ↔
      672 < s ∧ s ≤ 720 ∧ 720 < f ∧ f ≤ s + 48 := by
  unfold hardStop startOnly
  omega

theorem fullWindow (s : Nat) (hs : s ≤ 720) :
    startOnly s (s + 48) ∧ (hardStop s (s + 48) ↔ s ≤ 672) := by
  unfold hardStop startOnly
  omega

end Rental

namespace Family

-- A20–24. Adult member, eligible purchase, successful payment, no other payment source.
-- Loss is a possible outcome on departure, not an automatic revocation.
abbrev organizerCharge (price credit : Nat) := price - credit
abbrev billCopy (price credit : Nat) := 0 < organizerCharge price credit
abbrev lossScenario (left independentAccess loss : Bool) :=
  loss = true → left = true ∧ independentAccess = false

theorem witness : billCopy 100 30 ∧ organizerCharge 100 30 = 70 ∧
    lossScenario true false true ∧ lossScenario true false false ∧
    ¬ billCopy 100 100 := by decide

theorem receiptBoundary (price credit : Nat) :
    billCopy price credit ↔ credit < price := by
  unfold billCopy organizerCharge
  omega

-- A cost warning targeted exactly to a payer exposed to this departure risk.
abbrev warning (p c : Nat) (independentAccess : Bool) :=
  c < p ∧ independentAccess = false

theorem completeWarning (p c : Nat) (i : Bool) :
    warning p c i ↔ billCopy p c ∧ lossScenario true i true := by
  simp [warning, receiptBoundary, lossScenario]

end Family

namespace Devices

-- A03–05. Computers signed in and authorized. Synced noncomputers form a separate set.
abbrev valid (pc synced signedSynced : Nat) :=
  pc ≤ 5 ∧ signedSynced ≤ synced ∧ pc + signedSynced ≤ 10 ∧ (0 < synced → 0 < pc)

theorem witness : valid 5 6 5 ∧ ¬ valid 5 6 6 ∧ valid 5 5 5 := by decide

theorem unboundedSync (n : Nat) : valid 1 n 0 := by
  simp [valid]

theorem allSigned (pc n : Nat) (h : 0 < pc) (lim : pc ≤ 5) :
    valid pc n n ↔ n ≤ 10 - pc := by
  unfold valid
  omega

end Devices

namespace Locked

-- M04–05, P03–04, P06, P11, P15. Only inactivity closure is considered.
-- A positive balance protects status. A qualifying purchase also explicitly bars closure.
structure State where
  overdue : Bool
  lockedBeyond : Bool
  balance : Bool
  purchase : Bool
  hold : Bool  -- separate nonclosure reservation actually exercised

abbrev activeException (s : State) := s.balance = true ∨ s.purchase = true
abbrev ordinary (s : State) := s.overdue = true ∧ ¬ activeException s
abbrev lockFirst (s : State) :=
  (s.lockedBeyond = true ∨ ordinary s) ∧ s.hold = false
abbrev exceptionFirst (s : State) :=
  (s.lockedBeyond = true ∨ s.overdue = true) ∧ ¬ activeException s ∧ s.hold = false

def funds : State := ⟨true, true, true, false, false⟩
def bought : State := ⟨true, true, false, true, false⟩

-- Parallel reading of the unprioritized sentences. Closing on this ground requires
-- inactive status. A protected purchase explicitly rules out that closure.
abbrev satisfiesBoth (s : State) (active close : Bool) :=
  (s.lockedBeyond = true → active = false ∧ close = true) ∧
  (activeException s → active = true) ∧ (s.purchase = true → close = false)

theorem witness : lockFirst funds ∧ ¬ exceptionFirst funds ∧ lockFirst bought ∧
    ¬ exceptionFirst bought ∧ exceptionFirst { funds with balance := false } ∧
    satisfiesBoth { funds with lockedBeyond := false } true false ∧
    satisfiesBoth { funds with balance := false } false true ∧
    ¬ lockFirst { funds with hold := true } := by decide

theorem collision (s : State) :
    (¬ ∃ a c, satisfiesBoth s a c) ↔ s.lockedBeyond = true ∧ activeException s := by
  unfold satisfiesBoth activeException
  simp only [Bool.exists_bool]
  grind

theorem conflictRegion (s : State) :
    (lockFirst s ∧ ¬ exceptionFirst s) ↔
      s.lockedBeyond = true ∧ activeException s ∧ s.hold = false := by
  unfold lockFirst ordinary exceptionFirst
  grind

theorem purchaseProtected (s : State) (h : s.purchase = true) : ¬ exceptionFirst s := by
  simp [exceptionFirst, activeException, h]

end Locked

namespace Annual

-- M04–07, P07. Compare exposure to closure of a particular service.
-- A visit implies an account login within the longer period, not the converse.
abbrev accountOK (recent paid : Bool) := recent = true ∨ paid = true
abbrev separate (here : Bool) := here = false
abbrev coupled (here other : Bool) := here = false ∨ other = false

theorem witness : accountOK true true ∧ ¬ separate true ∧ coupled true false ∧
    separate false ∧ accountOK false true ∧ coupled false false := by decide

theorem difference (a b : Bool) :
    (coupled a b ∧ ¬ separate a) ↔ a = true ∧ b = false := by
  cases a <;> cases b <;> decide

theorem sameWhenAligned (a : Bool) : coupled a a ↔ separate a := by
  simp [coupled, separate]

end Annual

namespace Expiry

-- M04–05, P07–08. Months indexed by anniversaries, after expiry, no other exception.
-- 24 denotes the first missed deadline. The comparison is made after that instant.
abbrev rolling (now login : Nat) := login + 24 ≤ now
abbrev resetClock (now login expiry : Nat) := max login expiry + 24 ≤ now

theorem witness : rolling 37 0 ∧ ¬ resetClock 37 0 36 ∧ resetClock 60 0 36 ∧
    ¬ resetClock 60 50 36 := by decide

theorem difference (n l e : Nat) :
    (rolling n l ∧ ¬ resetClock n l e) ↔ l + 24 ≤ n ∧ n < e + 24 := by
  unfold rolling resetClock
  omega

theorem subsequentLogin (n l e : Nat) (h : e ≤ l) :
    rolling n l ↔ resetClock n l e := by
  unfold rolling resetClock
  omega

theorem grace (n l e : Nat) (h : n < e + 24) : ¬ resetClock n l e := by
  unfold resetClock
  omega

-- Natural subtraction clips time already elapsed at expiry to zero.
abbrev remaining (deadline expiry : Nat) := deadline - expiry

theorem deadlineAndWindow (login expiry : Nat) :
    (max login expiry + 24) - (login + 24) = expiry - login ∧
    remaining (max login expiry + 24) expiry - remaining (login + 24) expiry =
      min (expiry - login) 24 := by
  unfold remaining
  omega

theorem windowExamples :
    remaining 36 12 - remaining 24 12 = 12 ∧
    remaining 48 24 - remaining 24 24 = 24 ∧
    60 - 24 = 36 ∧ remaining 60 36 - remaining 24 36 = 24 := by decide

end Expiry

namespace Quota

-- M19–23. Evaluate after both OneDrive and Microsoft storage exceed quota.
-- "earlier" is a relevant notice received before the mailbox stopped accepting mail.
structure Event where
  driveOver : Bool
  storageOver : Bool
  mailboxOver : Bool
  sentToOutlook : Bool
  earlier : Bool
  otherReceived : Bool
  responded : Bool
  fixed : Bool

abbrev suspended (t : Event) := t.storageOver = true ∨ t.mailboxOver = true
abbrev received (t : Event) :=
  t.earlier = true ∨ t.otherReceived = true ∨
  (t.sentToOutlook = true ∧ ¬ suspended t)
abbrev issued (t : Event) :=
  t.earlier = true ∨ t.otherReceived = true ∨ t.sentToOutlook = true
abbrev broadDrive (t : Event) :=
  t.driveOver = true ∧ issued t ∧ t.responded = false ∧ t.fixed = false
abbrev strictDrive (t : Event) := broadDrive t ∧ received t
abbrev mailAction (t : Event) := suspended t ∧ received t ∧ t.fixed = false

def blocked : Event := ⟨true, true, false, true, false, false, false, false⟩

theorem witness : suspended blocked ∧ broadDrive blocked ∧ ¬ strictDrive blocked ∧
    ¬ mailAction blocked ∧ strictDrive { blocked with otherReceived := true } ∧
    mailAction { blocked with earlier := true } ∧
    ¬ strictDrive { blocked with otherReceived := true, responded := true } := by decide

theorem gap (t : Event) :
    (broadDrive t ∧ ¬ strictDrive t) ↔
    t.driveOver = true ∧ t.sentToOutlook = true ∧ suspended t ∧
    t.earlier = false ∧ t.otherReceived = false ∧ t.responded = false ∧ t.fixed = false := by
  unfold strictDrive broadDrive issued received
  grind

theorem repair (t : Event) (h : suspended t) :
    strictDrive t ↔ broadDrive t ∧ (t.earlier = true ∨ t.otherReceived = true) := by
  simp [strictDrive, received, h]

end Quota

namespace Rewards

-- One calendar year. The two amounts are totals including the proposed redemption.
-- Extra allowance means an actual increase, never an inference from silence.
def oldCap (own partner : Nat) := own + partner ≤ 550000
def splitCap (own partner extraOwn extraPartner : Nat) :=
  own ≤ 1550000 + extraOwn ∧ partner ≤ 550000 + extraPartner

theorem witness :
    ¬ oldCap 600000 0 ∧ splitCap 600000 0 0 0 ∧
    ¬ splitCap 0 600000 0 0 ∧ splitCap 0 600000 0 50000 ∧
    splitCap 300000 300000 0 0 ∧ ¬ oldCap 300000 300000 ∧
    splitCap 1550000 550000 0 0 ∧ ¬ splitCap 1550001 0 0 0 := by
  unfold splitCap oldCap
  decide

theorem preserved (o p x y : Nat) (h : oldCap o p) : splitCap o p x y := by
  unfold oldCap at h
  unfold splitCap
  omega

theorem divergence (o p : Nat) :
    (splitCap o p 0 0 ∧ ¬ oldCap o p) ↔
    o ≤ 1550000 ∧ p ≤ 550000 ∧ 550000 < o + p := by
  unfold oldCap splitCap
  omega

-- Proposed per-category display. Truncated subtraction alone hides prior excess.
def display (used request limit : Nat) :=
  used ≤ limit ∧ request ≤ limit - used

theorem repair (o p addO addP x y : Nat) :
    (display o addO (1550000 + x) ∧ display p addP (550000 + y)) ↔
    splitCap (o + addO) (p + addP) x y := by
  unfold display splitCap
  omega

end Rewards

end TermsWitness.Research.Phase2
