import Std

/-!
Captured agreements and policies. Each namespace isolates one question in questions.json.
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

/-!
US storefront examples, scoped to the named policy tests in stores.md.
Passing a test does not assert payment, approval, or actual interface behavior.
All time inputs are nonnegative elapsed units, with no clock rounding.
-/

-- A common strict runtime threshold. Each policy supplies its own counted minutes.
def belowTwoHours (minutes : Nat) : Prop := minutes < 120

namespace BetaTime

-- Pre-release, eligible PC order. No overlap between beta and other early play.
def steam (early _beta : Nat) := belowTwoHours early
def epic (early beta : Nat) := belowTwoHours (early + beta)

-- Alternative reading of "any time": the self-service label alone suffices.
def broad (selfService beforeRelease : Bool) :=
  selfService = true ∧ beforeRelease = true

def clarified (selfService beforeRelease : Bool) (early beta : Nat) :=
  broad selfService beforeRelease ∧ epic early beta

theorem witness :
    steam 0 120 ∧ ¬ epic 0 120 ∧ epic 0 119 ∧ ¬ steam 120 0 ∧
    broad true true ∧ ¬ clarified true true 0 120 ∧ clarified true true 0 119 := by
  unfold steam clarified broad epic belowTwoHours
  decide

theorem gap (e b : Nat) :
    (steam e b ∧ ¬ epic e b) ↔ e < 120 ∧ 120 ≤ e + b := by
  unfold steam epic belowTwoHours
  omega

theorem inclusion (e b : Nat) (h : epic e b) : steam e b := by
  unfold epic belowTwoHours at h
  unfold steam belowTwoHours
  omega

theorem repair (e b : Nat) (s r : Bool) :
    (broad s r ∧ ¬ clarified s r e b) ↔ broad s r ∧ 120 ≤ e + b := by
  unfold clarified epic belowTwoHours
  grind

end BetaTime

namespace Preorder

-- Post-release request. Both clocks use whole elapsed hours for this sensitivity test.
-- lead = payment to release. age = release to request. Main product only, no fault.
def within (inclusive : Bool) (hours : Nat) :=
  hours < 336 ∨ (inclusive = true ∧ hours = 336)

def releaseClock (inclusive : Bool) (age : Nat) := within inclusive age
def paymentClock (inclusive : Bool) (lead age : Nat) (started : Bool) :=
  lead ≤ 336 ∧ within inclusive (lead + age) ∧ started = false

def preview (inclusive : Bool) (lead age : Nat) (started : Bool) :=
  started = false ∧ lead ≤ 336 ∧
    (age < 336 - lead ∨ (inclusive = true ∧ age = 336 - lead))

theorem witness :
    releaseClock false 48 ∧ ¬ paymentClock true 312 48 false ∧
    paymentClock false 312 12 false ∧ ¬ paymentClock true 312 12 true ∧
    paymentClock true 336 0 false ∧ ¬ paymentClock false 336 0 false ∧
    ¬ paymentClock true 337 0 false := by
  unfold releaseClock paymentClock within
  decide

theorem gap (l a : Nat) :
    (releaseClock false a ∧ ¬ paymentClock true l a false) ↔
    a < 336 ∧ 336 < l + a := by
  simp [releaseClock, paymentClock, within]
  omega

theorem preload (l a : Nat) (i : Bool) :
    (paymentClock i l a false ∧ ¬ paymentClock i l a true) ↔
    l ≤ 336 ∧ within i (l + a) := by
  simp [paymentClock]

theorem repair (l a : Nat) (s i : Bool) :
    preview i l a s ↔ paymentClock i l a s := by
  unfold preview paymentClock within
  cases i <;> cases s <;> simp <;> omega

end Preorder

namespace GiftRoute

-- Redeemed Steam gift, or an Epic gift still awaiting acceptance.
-- Compare who can cause a return to the sender, keeping each lifecycle distinct.
inductive Actor where
  | sender | recipient
  deriving DecidableEq

def steam (actor : Actor) (inWindow : Bool) (minutes : Nat) :=
  inWindow = true ∧ belowTwoHours minutes ∧ actor = .recipient

def epicDecline (actor : Actor) (pending : Bool) :=
  pending = true ∧ actor = .recipient

-- E09 constrains an automatic return to the payment method, not every return to sender.
def methodBound (original decline owns cannotAccept : Bool) :=
  original = true → decline = true ∨ (owns = true ∧ cannotAccept = true)

-- Supplementary store and help descriptions. Assume the gift was not accepted.
def explained (decline duplicate expired delisted : Bool) :=
  decline = true ∨ duplicate = true ∨ expired = true ∨ delisted = true

def compatible (original sender d o c e r : Bool) :=
  methodBound original d o c ∧ (original = true → sender = true) ∧
  (explained d (o && c) e r → sender = true)

theorem witness :
    steam .recipient true 50 ∧ ¬ steam .sender true 50 ∧
    ¬ steam .recipient true 120 ∧ epicDecline .recipient true ∧
    ¬ epicDecline .sender true ∧ ¬ epicDecline .recipient false ∧
    compatible true true false true true false false ∧
    compatible false true false false false true false ∧
    ¬ compatible true true false false false true false ∧
    ¬ compatible false false false true true false false := by
  simp [steam, belowTwoHours, epicDecline, compatible, methodBound, explained]

-- Add a stronger assumption that every return goes back to the original method.
theorem tension (d o c e r : Bool) :
    (¬ ∃ paid, compatible paid paid d o c e r) ↔
    (e = true ∨ r = true) ∧ d = false ∧ ¬ (o = true ∧ c = true) := by
  simp [Bool.exists_bool, compatible, methodBound, explained]
  grind

theorem separateChannels (d o c e r : Bool) :
    compatible (d || (o && c)) (d || (o && c) || e || r) d o c e r := by
  simp [compatible, methodBound, explained]
  grind

-- Proposed wording adds expiry and delisting to the permitted original-method routes.
theorem expanded (d o c e r : Bool) :
    ∃ paid : Bool, (explained d (o && c) e r → paid = true) ∧
      (paid = true → d = true ∨ (o = true ∧ c = true) ∨ e = true ∨ r = true) := by
  refine ⟨d || (o && c) || e || r, ?_⟩
  simp [explained]
  grind

-- Proposed receipt separates the actor from the refund destination.
def receipt (trigger : Actor → Prop) (actor payee : Actor) :=
  trigger actor ∧ payee = .sender

theorem repair (trigger : Actor → Prop) (onlyRecipient : ∀ a, trigger a → a = .recipient)
    (a p : Actor) (h : receipt trigger a p) : a ≠ p := by
  have ha := onlyRecipient a h.1
  rw [ha, h.2]
  decide

theorem routes :
    (∀ a, steam a true 50 → a = .recipient) ∧
    (∀ a, epicDecline a true → a = .recipient) ∧
    receipt (fun a => steam a true 50) .recipient .sender ∧
    receipt (fun a => epicDecline a true) .recipient .sender := by
  unfold receipt steam epicDecline belowTwoHours
  simp

end GiftRoute

namespace Renewal

-- Inside the stated windows. Equality at 48 or 336 hours is not resolved here.
def steam (cycleHours : Nat) (played benefitUsed : Bool) :=
  cycleHours < 48 ∧ played = false ∧ benefitUsed = false

def sony (trialHours paidHours : Nat) := trialHours + paidHours < 336

def remaining (trialHours : Nat) := 336 - trialHours

-- Stop future billing versus immediate termination. No concurrent grounds for cutoff.
def stillCovered (stopNow : Bool) (now due : Nat) := stopNow = false ∧ now < due

theorem witness :
    steam 24 false false ∧ ¬ steam 24 false true ∧ sony 168 24 ∧
    ¬ sony 360 24 ∧ sony 168 167 ∧ ¬ sony 168 169 ∧
    stillCovered false 24 720 ∧ ¬ stillCovered true 24 720 ∧
    ¬ stillCovered false 720 720 := by
  unfold steam sony stillCovered
  decide

theorem lostWindow (t h : Nat) :
    (h < 336 ∧ ¬ sony t h) ↔ h < 336 ∧ remaining t ≤ h := by
  unfold sony remaining
  omega

theorem opposite (t h : Nat) (p b : Bool) :
    (sony t h ∧ ¬ steam h p b) ↔
    t + h < 336 ∧ (48 ≤ h ∨ p = true ∨ b = true) := by
  cases p <;> cases b <;> simp [sony, steam]

theorem repair (t h : Nat) : sony t h ↔ h < remaining t := by
  unfold sony remaining
  omega

theorem cutoff (n d : Nat) :
    (stillCovered false n d ∧ ¬ stillCovered true n d) ↔ n < d := by
  simp [stillCovered]

end Renewal

namespace Wallet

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

end Wallet

namespace Reprice

-- Same item, positive price drop, voluntary refund route, balances below the cap.
-- Face-value units, wholly paid from one source. No mixed tender or cash equivalence.
def usable (face : Nat) (expired extended : Bool) :=
  if expired && !extended then 0 else face

def shortfall (face sale : Nat) (expired extended : Bool) :=
  sale - usable face expired extended

-- A sale alone creates no new route. Rebuy still needs a qualifying refund.
def rebuy (eligible : Bool) (credit price : Nat) :=
  eligible = true ∧ price ≤ credit

theorem witness :
    shortfall 20 15 true false = 15 ∧ shortfall 20 15 true true = 0 ∧
    shortfall 20 15 false false = 0 ∧ ¬ rebuy false 20 15 ∧
    rebuy true 20 15 ∧ ¬ rebuy true (usable 20 true false) 15 := by
  unfold shortfall usable rebuy
  decide

theorem gap (f p : Nat) (e x : Bool) (discount : p < f) :
    0 < shortfall f p e x ↔ 0 < p ∧ e = true ∧ x = false := by
  cases e <;> cases x <;> simp [shortfall, usable] <;> omega

-- Proposed usable-at-credit guarantee, conditional on eligibility and availability.
theorem repair (f p : Nat) (e : Bool) (h : p ≤ f) :
    rebuy true (usable f e e) p := by
  cases e <;> simp [rebuy, usable, h]

end Reprice

namespace BundleTime

-- Two items. Availability of a refund for the bundle is established separately.
def combined (a b : Nat) := belowTwoHours (a + b)
def separate (a b : Nat) := belowTwoHours a ∧ belowTwoHours b
def steam (a b : Nat) (transferred : Bool) := combined a b ∧ transferred = false
def epic (a b : Nat) (marked : Bool) := combined a b ∧ marked = true
def sony (startedA startedB : Bool) := startedA = false ∧ startedB = false

theorem witness :
    separate 70 50 ∧ ¬ combined 70 50 ∧ combined 70 49 ∧
    steam 70 49 false ∧ ¬ steam 70 49 true ∧
    epic 70 49 true ∧ ¬ epic 70 49 false ∧
    steam 0 0 false ∧ epic 0 0 true ∧ ¬ sony false true ∧ sony false false := by
  unfold steam epic sony combined separate belowTwoHours
  decide

theorem gap (a b : Nat) :
    (separate a b ∧ ¬ combined a b) ↔ a < 120 ∧ b < 120 ∧ 120 ≤ a + b := by
  unfold separate combined belowTwoHours
  omega

theorem repair (a b : Nat) (transfer marked : Bool) :
    (steam a b transfer ∧ epic a b marked) ↔
    transfer = false ∧ marked = true ∧ b < 120 - a := by
  unfold steam epic combined belowTwoHours
  grind

end BundleTime

/- 剪映与抖音。Each test is local to the stated right, event or restriction. -/
namespace DraftScope

-- H §§3.2–3.6. Fix one listed mainland commercial use and one destination.
structure Asset where
  marked : Bool
  destination : Bool
  stopSeen : Bool -- change or withdrawal seen at publication of a qualifying draft

def fits (a : Asset) : Prop := a.marked ∧ a.destination ∧ a.stopSeen = false
def scope (xs : List Asset) : Prop := ∀ a ∈ xs, fits a
-- F §§2.3,10.1–2. Company-owned resource, assuming the paid rule applies.
def paid (xs : List Asset) (written markCounts : Bool) : Prop :=
  scope xs ∧ (written ∨ markCounts)

theorem intersection (xs ys : List Asset) :
    scope (xs ++ ys) ↔ scope xs ∧ scope ys := by
  simp only [scope, List.mem_append]
  grind

theorem witness :
    paid [⟨true,true,false⟩] false true ∧
    ¬ paid [⟨true,true,false⟩] false false ∧
    ¬ scope [⟨true,true,false⟩,⟨false,true,false⟩] ∧
    ¬ scope [⟨true,true,true⟩] := by
  simp [paid, scope, fits]

theorem divergence (xs : List Asset) (written : Bool) :
    (paid xs written true ∧ ¬ paid xs written false) ↔
    scope xs ∧ written = false := by simp [paid]; grind

-- A proposed destination-specific receipt supplies the writing for the listed use.
theorem repair (xs : List Asset) (reading : Bool) :
    paid xs true reading ↔ scope xs := by simp [paid]

end DraftScope

namespace ComponentGrant

-- For each component, test authority for the exact proposed onward use.
-- H §5(1) supplies no onward grant. Independent authority must be checked separately.
structure Part where
  own : Bool
  baseUse : Bool
  independentOnward : Bool
  embeddedOnly : Bool

def authorized (p : Part) : Prop := p.own ∨ p.baseUse
def onward (p : Part) : Prop := p.own ∨ (p.baseUse ∧ p.independentOnward)
def covers (workOnly : Bool) (p : Part) : Prop :=
  authorized p ∧ (onward p ∨ (workOnly ∧ p.embeddedOnly))
def publish (parts : List Part) (workOnly : Bool) : Prop :=
  ∀ p ∈ parts, covers workOnly p
-- U §6.2, where the input includes each component as an object of the warranty.
def aiInput (parts : List Part) : Prop := ∀ p ∈ parts, onward p

theorem witness :
    let music : Part := ⟨false,true,false,true⟩
    publish [music] true ∧ ¬ publish [music] false ∧ ¬ aiInput [music] ∧
    aiInput [⟨false,true,true,true⟩] := by
  simp [publish, covers, authorized, onward, aiInput]

theorem strict (xs : List Part) : publish xs false ↔ aiInput xs := by
  unfold publish covers aiInput authorized onward
  grind

theorem missing (xs : List Part) (h : publish xs true) :
    ¬ publish xs false ↔ ∃ p ∈ xs, p.embeddedOnly = true ∧ ¬ onward p := by
  rw [strict]
  unfold aiInput
  unfold publish covers at h
  grind

-- Proposed carve-out. Require base use and exclude every uncleared part from
-- onward grants. Reject the project if the exclusion cannot be honored.
def carveOut (xs : List Part) (exclude : Part → Prop) : Prop :=
  ∀ p ∈ xs, authorized p ∧ (exclude p → p.embeddedOnly) ∧ (¬ exclude p → onward p)

theorem repair (xs : List Part) :
    (∃ exclude, carveOut xs exclude) ↔ publish xs true := by
  constructor
  · rintro ⟨exclude, h⟩ p hp
    obtain ⟨a, e, n⟩ := h p hp
    exact ⟨a, by by_cases he : exclude p
                 · exact Or.inr ⟨rfl, e he⟩
                 · exact Or.inl (n he)⟩
  · refine fun h => ⟨fun p => ¬ onward p, ?_⟩
    intro p hp
    have hh := h p hp
    unfold covers at hh
    grind

end ComponentGrant

namespace BeforePublish

-- A completed, cancelled or failed submission. A server copy is an observed fact.
inductive Outcome where
  | cancelled | failed | posted
  deriving DecidableEq

def purgeDue (server : Bool) (o : Outcome) : Prop := server ∧ o ≠ .posted
def broad (server countTransfer : Bool) (o : Outcome) : Prop :=
  o = .posted ∨ (server ∧ countTransfer)
def service (paid uploaded necessary : Bool) : Prop := paid ∧ uploaded ∧ necessary

theorem witness :
    purgeDue true .cancelled ∧ broad true true .cancelled ∧
    ¬ broad true false .cancelled ∧ service true true true ∧
    ¬ service true true false ∧ broad true false .posted := by
  simp [purgeDue, broad, service]

theorem difference (s : Bool) (o : Outcome) :
    (broad s true o ∧ ¬ broad s false o) ↔ purgeDue s o := by
  unfold broad purgeDue
  grind

theorem repair (s : Bool) (o : Outcome) (h : purgeDue s o) :
    ¬ broad s false o := by simp [broad, h.2]

end BeforePublish

namespace RemixControls

-- H §5(12),(14). Model only actual paths to material, holding all others closed.
def exposure (download remix separable reusable : Bool) : Prop :=
  (download ∧ separable) ∨ (remix ∧ reusable)

theorem witness : exposure false true false true ∧
    ¬ exposure true true false false ∧ exposure true false true false := by
  simp [exposure]

theorem residual (r s u : Bool) :
    exposure false r s u ↔ r = true ∧ u = true := by simp [exposure]

-- Preserve harmless paths, disable only the two paths that expose the asset.
theorem repair (d r s u : Bool) :
    ¬ exposure (d && !s) (r && !u) s u := by
  simp [exposure]

end RemixControls

namespace CopyRecall

-- Universe of relevant copies at termination. Control means unilateral deletion now.
def feasible (scope control : Nat → Prop) : Prop :=
  ∃ erase : Nat → Prop, (∀ i, erase i → control i) ∧ (∀ i, scope i → erase i)

theorem criterion (s c : Nat → Prop) : feasible s c ↔ ∀ i, s i → c i := by
  constructor
  · rintro ⟨_, allowed, complete⟩ i hi
    exact allowed i (complete i hi)
  · exact fun h => ⟨s, h, fun _ hi => hi⟩

theorem witness :
    ¬ feasible (fun i => i ≤ 1) (fun i => i = 0) ∧
    feasible (fun i => i ≤ 1) (fun i => i ≤ 1) := by
  rw [criterion, criterion]
  exact ⟨fun h => by have := h 1 (by decide); omega, fun _ h => h⟩

-- Request removal of remote copies instead. Even that requires a reachable party.
theorem repair (s c reachable : Nat → Prop) :
    (feasible (fun i => s i ∧ c i) c ∧
      feasible (fun i => s i ∧ ¬ c i) reachable) ↔
    ∀ i, s i → c i ∨ reachable i := by
  rw [criterion, criterion]
  grind

end CopyRecall

namespace CloudSpace

-- F §§4.1.2(5),4.2.2(4). Remaining occupied space after a confirmed release.
def spare (used cap freed : Nat) : Prop := used - freed < cap
def needed (used cap : Nat) : Nat := used + 1 - cap

theorem witness : ¬ spare 12 10 2 ∧ spare 12 10 3 ∧ ¬ spare 12 0 12 := by
  unfold spare
  decide

theorem threshold (u c n : Nat) (valid : n ≤ u) :
    spare u c n ↔ 0 < c ∧ needed u c ≤ n := by
  unfold spare needed
  omega

-- Require room for the whole incoming object, with no overhead.
theorem repair (u c n size : Nat) (valid : n ≤ u) (positive : 0 < size) :
    (spare u c n ∧ u - n + size ≤ c) ↔ size ≤ c ∧ u + size - c ≤ n := by
  unfold spare
  omega

theorem fileWitness : spare 12 10 3 ∧ ¬ (12 - 3 + 2 ≤ (10 : Nat)) ∧
    12 - 4 + 2 ≤ (10 : Nat) := by unfold spare; decide

-- Keep the old excess on downgrade. An unrelated later loss remains possible.
-- One compatible history disproves the inference to guaranteed permanence.
theorem retention : ∃ kept : Nat → Prop, kept 0 ∧ ¬ (∀ t, kept t) := by
  refine ⟨fun t => t = 0, rfl, ?_⟩
  intro h
  exact Nat.one_ne_zero (h 1)

end CloudSpace

namespace PriceNotice

-- Hours on one clock, five days represented by 120 h for this scenario.
def timely (reminder charge : Nat) : Prop := reminder + 120 = charge
def informed (price charge lead : Nat) : Prop := price + lead ≤ charge

theorem witness : timely 0 120 ∧ informed 119 120 1 ∧
    ¬ informed 119 120 120 ∧ 120 + 24 = (144 : Nat) := by
  unfold timely informed
  decide

theorem deficit (r p t : Nat) (h : timely r t) :
    ¬ informed p t 120 ↔ r < p := by unfold timely at h; unfold informed; omega

-- First charge respecting both original schedule and five days after the final price.
theorem repair (p t x : Nat) :
    max t (p + 120) ≤ x ↔ t ≤ x ∧ informed p x 120 := by
  unfold informed
  omega

end PriceNotice

namespace RenewalOrder

-- F appendix §§3,6,7. Scope of survival, not a prediction of settlement.
def survives (standing : Bool) (mandate order cancel : Nat) : Prop :=
  mandate < cancel ∧ (standing ∨ order < cancel)

theorem witness :
    survives true 0 110 100 ∧ ¬ survives false 0 110 100 ∧
    survives false 0 90 100 ∧ 100 + 24 < (144 : Nat) := by
  unfold survives
  decide

theorem split (m o c : Nat) :
    (survives true m o c ∧ ¬ survives false m o c) ↔ m < c ∧ c ≤ o := by
  unfold survives
  grind

-- An individualized instruction must already have been issued. Later settlement
-- is different from a fresh retry. This tie rule is proposed, not observed.
theorem repair (m o c settle : Nat) (h : survives false m o c)
    (later : c ≤ settle) : o < settle ∧ ¬ survives false m settle c := by
  unfold survives at *
  grind

-- Join the price clock to the surviving order. We require that cancellation at
-- ANY instant in the closed window prevents this instruction from surviving.
def protectedWindow (m o p width : Nat) : Prop :=
  ∀ c, p ≤ c → c ≤ p + width → ¬ survives false m o c

theorem delayedDebit :
    PriceNotice.timely 119 239 ∧ PriceNotice.informed 119 239 120 ∧
    survives false 0 120 121 ∧ ¬ protectedWindow 0 120 119 120 ∧
    protectedWindow 0 239 119 120 := by
  unfold PriceNotice.timely PriceNotice.informed protectedWindow survives
  constructor
  · decide
  refine ⟨by decide, by decide, fun h => h 121 (by decide) (by decide) (by decide), ?_⟩
  intro c _ last old
  exact (old.2.elim (by decide) (Nat.not_lt.mpr last))

theorem orderCutoff (m p o w : Nat) (active : m < p) :
    protectedWindow m o p w ↔ p + w ≤ o := by
  unfold protectedWindow survives
  constructor
  · intro h
    have := h (p + w) (by omega) (by omega)
    omega
  · intro h c _ last old
    exact (old.2.elim (by decide) (Nat.not_lt.mpr (Nat.le_trans last h)))

end RenewalOrder

namespace OrderSync

-- Orders otherwise eligible for display. Map each order to its provider.
def localHide (deny : Nat → Prop) (provider : Nat → Nat) (i : Nat) : Prop :=
  deny (provider i)
def globalHide (deny : Nat → Prop) : Prop := ∃ p, deny p

theorem witness :
    globalHide (fun p => p = 1) ∧ ¬ localHide (fun p => p = 1) id 2 ∧
    localHide (fun p => p = 1) id 1 := by simp [globalHide, localHide]

theorem disagreement (d : Nat → Prop) (f : Nat → Nat) :
    (∃ i, globalHide d ∧ ¬ localHide d f i) ↔
    (∃ p, d p) ∧ (∃ i, ¬ d (f i)) := by
  unfold globalHide localHide
  grind

-- Removing a single additional provider cannot newly suppress unrelated orders.
theorem repair (d : Nat → Prop) (f : Nat → Nat) (i p : Nat) :
    (localHide (fun x => d x ∨ x = p) f i ∧ ¬ localHide d f i) ↔
    f i = p ∧ ¬ d p := by
  unfold localHide
  grind

end OrderSync

/- Personal accounts only. Each namespace isolates one contractual question. -/
namespace CloudLink

-- VD FAQ 1–4,10. An independent cloud account is outside the transition.
structure State where
  personal : Bool
  linked : Bool
  ordinary : Bool
  deriving DecidableEq

def closeCloud (s : State) : State := {s with linked := false}
-- Model completed closure, conditional on successful processing, not a request.
def closeBoth (s : State) : State := {s with personal := false, linked := false}
def ready (s : State) (resources debt : Bool) : Prop :=
  s.personal ∧ (s.linked → (resources = false ∧ debt = false))

theorem witness :
    let s : State := ⟨true,true,true⟩
    ¬ ready s true false ∧ ready s false false ∧
    closeCloud s ≠ closeBoth s ∧ (closeBoth s).ordinary = true := by
  simp [ready, closeCloud, closeBoth]

theorem asymmetric (s : State) : closeCloud s ≠ closeBoth s ↔ s.personal = true := by
  cases s
  simp [closeCloud, closeBoth]

-- VC allows a fresh independent registration. VD requires completion for relinking.
def relink (age : Nat) (complete : Bool) : Prop := 45 ≤ age ∧ complete

theorem reopening : ¬ relink 44 false ∧ ¬ relink 45 false ∧ relink 45 true := by
  unfold relink
  decide

-- Expose the blocker before confirming an irreversible request.
theorem repair (s : State) (active : s.personal = true) (r d : Bool) :
    ¬ ready s r d ↔ s.linked = true ∧ (r = true ∨ d = true) := by
  unfold ready
  grind

end CloudLink

namespace QuietBill

-- VC quiet period. Failure exits it in one reading, leaves a lock in the other.
inductive Stage where
  | quiet | failed | cleared | filed | closed
  deriving DecidableEq

def tick (age : Nat) (late : Bool) : Stage :=
  if late then .failed else if age < 45 then .quiet else .closed

def step (locked otherPayment : Bool) : Stage → Stage
  | .failed => if !locked || otherPayment then .cleared else .failed
  | .cleared => .filed
  | s => s

def run (l a : Bool) : Nat → Stage
  | 0 => .failed
  | n + 1 => step l a (run l a n)

theorem witness : tick 44 false = .quiet ∧ tick 45 false = .closed ∧
    tick 12 true = .failed ∧ run false false 2 = .filed ∧ run true false 2 = .failed := by
  decide

theorem stuck (n : Nat) : run true false n = .failed := by
  induction n with
  | zero => rfl
  | succ n ih => simp [run, ih, step]

-- Fixed lock, no external intervention. Reachability, not an eventual guarantee.
theorem repair (l a : Bool) :
    (∃ n, run l a n = .filed) ↔ l = false ∨ a = true := by
  constructor
  · rintro ⟨n,h⟩
    cases l <;> cases a <;> simp_all [stuck]
  · intro h
    exact ⟨2, by cases l <;> cases a <;> simp_all [run, step]⟩

-- VD: only Doubao login for this linked account. A separate failed bill
-- recovery may be needed even after the cloud-side lock has lifted.
theorem dependency (cloudLogin identityLive alternative : Bool) :
    (∃ n, run (!(cloudLogin && identityLive)) alternative n = .filed) ↔
    (cloudLogin = true ∧ identityLive = true) ∨ alternative = true := by
  rw [repair]
  simp

theorem lostIdentity : ¬ (∃ n, run (!(true && false)) false n = .filed) ∧
    (∃ n, run (!(true && false)) true n = .filed) := by
  simp [repair]

end QuietBill

namespace ExitBalance

-- VE §2. Snapshot just before initiation. Other requirements held satisfied.
def eligible (unused debt deal : Bool) : Prop :=
  deal ∨ (unused = false ∧ debt = false)
def forfeited (unused filed : Bool) : Prop := unused ∧ filed

theorem witness : ¬ eligible true false false ∧ forfeited true true ∧
    eligible true false true ∧ ¬ eligible false true false := by
  simp [eligible, forfeited]

theorem gap (u d a f : Bool) :
    (¬ eligible u d a ∧ forfeited u f) ↔ u = true ∧ f = true ∧ a = false := by
  unfold eligible forfeited
  grind

-- Under the ordinary no-deal reading, initiation and completion have
-- different consequences. Waiver on completion cannot fund a prior clearance.
theorem repair (u d f : Bool) :
    ¬ (forfeited u f ∧ eligible u d false) := by
  unfold forfeited eligible
  grind

-- Preflight with an explicit choice to release unused rights, never debt.
theorem preflight (u d consent : Bool) :
    eligible (u && !consent) d false ↔
    d = false ∧ (u = false ∨ consent = true) := by
  simp [eligible]; grind

end ExitBalance

namespace LoginScope

-- Q §1.4. Only the login rule and exceptions to default non-sync.
def web (inScope sameDevice sameBrowser : Bool) : Prop :=
  inScope ∧ sameDevice ∧ sameBrowser
def separate (consent linkedNeed accountNeed law : Bool) : Prop :=
  consent = false ∧ linkedNeed = false ∧ accountNeed = false ∧ law = false

theorem witness : web true true true ∧ separate false false false false ∧
    ¬ separate false true false false ∧ ¬ web true true false := by
  simp [web, separate]

-- Given a common login, any subset can still have separate data by default.
theorem independent (protectedData : Nat → Bool) :
    ∃ consent : Nat → Bool, ∀ i, web true true true ∧
      (separate (consent i) false false false ↔ protectedData i = true) := by
  exact ⟨fun i => !(protectedData i), fun i => by simp [web, separate]⟩

-- Require a purpose for each exception. Lack of the default is not consent.
theorem repair (c n a l : Bool) :
    ¬ separate c n a l ↔ c = true ∨ n = true ∨ a = true ∨ l = true := by
  unfold separate
  grind

end LoginScope

namespace GuestHistory

-- AT §1. An event is classified by BOTH logins at creation.
inductive Origin where
  | device | virtualId | bound
  deriving DecidableEq

def lostAtLogin (o : Origin) : Prop := o = .device
def promised (wide : Bool) (o : Origin) : Prop :=
  o = .virtualId ∨ (wide ∧ o = .device)
-- Same records and same recovery channel assumed; no intervening export.
def coherent (wide : Bool) (o : Origin) : Prop :=
  ∃ available : Prop, (lostAtLogin o → ¬ available) ∧ (promised wide o → available)

theorem witness : ¬ coherent true .device ∧ coherent false .virtualId := by
  constructor
  · rintro ⟨_, no, yes⟩
    exact no rfl (yes (.inr ⟨rfl,rfl⟩))
  · exact ⟨True, by simp [lostAtLogin]⟩

theorem overlap (w : Bool) (o : Origin) :
    (lostAtLogin o ∧ promised w o) ↔ w = true ∧ o = .device := by
  cases o <;> simp [lostAtLogin, promised]

theorem repair (w : Bool) : (∀ o, coherent w o) ↔ w = false := by
  constructor
  · intro h
    cases w
    · rfl
    · exact False.elim (witness.1 (h .device))
  · rintro rfl o
    exact ⟨o = .virtualId, by cases o <;> simp [lostAtLogin, promised]⟩

end GuestHistory

namespace MemoryLag

-- One previously retained item; deletion time is zero, no new learning.
def available (onSwitch : Bool) (delay elapsed : Nat) : Prop :=
  onSwitch ∧ elapsed < delay

theorem witness : available true 3 1 ∧ ¬ available false 3 1 ∧
    ¬ available true 3 3 := by unfold available; decide

theorem noUniformBound (n : Nat) : ∃ lag, available true lag n ∧
    ∀ m, lag ≤ m → ¬ available true lag m := by
  refine ⟨n+1, ?_⟩
  simp [available]

-- A proposed completion receipt at t must cover every retained item.
theorem repair (lag : Nat → Nat) (t : Nat) :
    (∀ i m, t ≤ m → ¬ available true (lag i) m) ↔ ∀ i, lag i ≤ t := by
  simp [available]
  constructor
  · exact fun h i => h i t (by omega)
  · exact fun h i _ hm => Nat.le_trans (h i) hm

end MemoryLag

namespace MixedReply

-- MT §§4–6. Personal, authenticated, post-switch reply, no extra exclusions.
def blocked (strict : Bool) (sources : List Nat) (off : Nat → Prop) : Prop :=
  if strict then ∃ k ∈ sources, off k else ∀ k ∈ sources, off k

theorem witness :
    blocked true [0,1] (· = 1) ∧ ¬ blocked false [0,1] (· = 1) ∧
    blocked false [1] (· = 1) := by simp [blocked]

theorem split (xs : List Nat) (off : Nat → Prop) :
    (blocked true xs off ∧ ¬ blocked false xs off) ↔
    (∃ k ∈ xs, off k) ∧ (∃ j ∈ xs, ¬ off j) := by simp [blocked]

-- Proposed component-level filter removes all disabled sources unless a
-- specific feedback item is in scope. Never include logged-out data.
def keep (logged related : Bool) (xs : List Nat) (off : Nat → Prop) : Prop :=
  logged ∧ (related ∨ ¬ blocked true xs off)

theorem repair (xs ys : List Nat) (off : Nat → Prop) :
    keep true false (xs ++ ys) off ↔ keep true false xs off ∧ keep true false ys off := by
  simp [keep, blocked]
  grind

theorem exception : keep true true [1] (· = 1) ∧ ¬ keep false true [1] (· = 1) ∧
    ¬ keep true false [1] (· = 1) := by simp [keep, blocked]

end MixedReply

namespace ScreenScope

-- PE and MT. Assume the frame falls within both settings for comparison.
def localTest (captured ready device : Bool) : Prop := captured ∧ ready ∧ device
def both (captured ready device account : Bool) : Prop :=
  localTest captured ready device ∧ account

theorem witness : localTest true true true ∧ ¬ both true true true false ∧
    ¬ localTest false true true ∧ both true true true true := by
  simp [both, localTest]

theorem gap (c r d a : Bool) :
    (localTest c r d ∧ ¬ both c r d a) ↔ c = true ∧ r = true ∧ d = true ∧ a = false := by
  unfold both localTest
  grind

-- Separate an old frame from the capture of the next one.
theorem repair (ready device account : Bool) :
    ¬ both false ready device account ∧
    (both true ready device account ↔ ready = true ∧ device = true ∧ account = true) := by
  simp [both, localTest, and_assoc]

end ScreenScope

namespace EmbeddedOutput

-- AT §2 overrides general conditions. This test detects explicit blockers only.
def obstacle (embedded commercial published visible kept : Bool) : Prop :=
  (embedded ∧ commercial) ∨ (published ∧ visible = false) ∨ kept = false

theorem witness : obstacle true true true true true ∧
    ¬ obstacle false true true true true ∧ obstacle false false true false true ∧
    obstacle false false true true false := by simp [obstacle]

theorem originGap (c p v k : Bool) :
    (obstacle true c p v k ∧ ¬ obstacle false c p v k) ↔
    c = true ∧ (p = true → v = true) ∧ k = true := by
  unfold obstacle
  grind

-- A proposal for uncertain provenance, not a new contractual prohibition.
theorem repair (c p v k : Bool) :
    (∀ e, ¬ obstacle e c p v k) ↔ c = false ∧ (p = true → v = true) ∧ k = true := by
  simp [Bool.forall_bool, obstacle]

end EmbeddedOutput

namespace DestinationScope

-- X §3.9, H §3.3. Candidate deliveries and covered destinations for ONE work.
def safe (targets covered : Nat → Prop) : Prop := ∀ i, targets i → covered i
def possible (pool chosen : Nat → Prop) : Prop := ∀ i, chosen i → pool i

theorem witness :
    let pool := fun i : Nat => i = 0 ∨ i = 1
    let covered := fun i : Nat => i = 0
    possible pool covered ∧ safe covered covered ∧ ¬ safe pool covered := by
  simp [possible, safe]

theorem robust (p c : Nat → Prop) :
    (∀ s, possible p s → safe s c) ↔ safe p c := by
  constructor
  · exact fun h => h p (fun _ hi => hi)
  · exact fun h s sub i hi => h i (sub i hi)

-- Greatest safe subset under inclusion, even when the pool is infinite.
theorem repair (p c s : Nat → Prop) :
    (possible p s ∧ safe s c) ↔ possible (fun i => p i ∧ c i) s := by
  unfold possible safe
  grind

end DestinationScope

namespace PartnerRoute

-- Undated handbook 4,7,11,13,14. Already enrolled. No earnings guaranteed.
inductive Entry where
  | xigua | jianyingViaXigua | mini | douyinApp | studioDouyin | toutiao
  deriving DecidableEq

def route (e : Entry) (version : Nat) (syncX : Bool) : Prop :=
  e = .xigua ∨ e = .jianyingViaXigua ∨ e = .mini ∨
    (e = .douyinApp ∧ 1880 ≤ version ∧ syncX)

def base (e : Entry) (v : Nat) (x landscape original : Bool) (seconds : Nat) : Prop :=
  route e v x ∧ landscape ∧ original ∧ 60 ≤ seconds

def dy (eligible : Prop) (sync visible : Bool) : Prop := eligible ∧ sync ∧ visible

theorem witness : base .jianyingViaXigua 0 false true true 60 ∧
    ¬ base .toutiao 1880 true true true 60 ∧
    ¬ base .douyinApp 1880 false true true 60 ∧
    base .douyinApp 1880 true true true 60 ∧
    ¬ base .douyinApp 1879 true true true 60 ∧
    ¬ base .xigua 0 false true true 59 := by
  simp [base, route]

theorem boundary (v s : Nat) (x l o : Bool) :
    base .douyinApp v x l o s ↔
    1880 ≤ v ∧ x = true ∧ l = true ∧ o = true ∧ 60 ≤ s := by
  simp [base, route, and_assoc]

theorem repair (ok : Prop) (sync visible : Bool) :
    (ok ∧ ¬ dy ok sync visible) ↔ ok ∧ (sync = false ∨ visible = false) := by
  unfold dy
  grind

theorem optOut : ∃ ok : Prop, ok ∧ ¬ dy ok false true ∧ ¬ dy ok true false :=
  ⟨True, by simp [dy]⟩

end PartnerRoute

namespace RemovalPower

-- Z §3.8. Assume the necessity gate holds. The operator may choose a subset.
def residual (sent removed : Nat → Prop) (i : Nat) : Prop := sent i ∧ ¬ removed i
def permitted (sent action : Nat → Prop) : Prop := ∀ i, action i → sent i

theorem witness :
    let sent := fun i : Nat => i ≤ 1
    let partialAction := fun i : Nat => i = 0
    permitted sent partialAction ∧ residual sent partialAction 1 ∧
    permitted sent sent ∧ ¬ residual sent sent 1 := by
  simp [permitted, residual]

theorem gap (sent : Nat → Prop) :
    (∀ a, permitted sent a → ∀ i, ¬ residual sent a i) ↔ ¬ ∃ i, sent i := by
  constructor
  · rintro h ⟨i,hi⟩
    exact h (fun _ => False) (fun _ f => f.elim) i ⟨hi, id⟩
  · exact fun h _ _ i hr => h ⟨i, hr.1⟩

-- Receipts must attest to actual removal; mere dispatch is insufficient.
theorem repair (s a receipt : Nat → Prop) (sound : ∀ i, receipt i → a i)
    (complete : ∀ i, s i → receipt i) : ∀ i, ¬ residual s a i :=
  fun i h => h.2 (sound i (complete i h.1))

end RemovalPower

namespace FriendPaths

-- ZP §1.4.2. The second input below is an actual independent match, not
-- an assertion that the platform must use a contact book or profile.
def viaList (login me peer : Bool) : Prop := login ∧ me ∧ peer
def result (login me peer other : Bool) : Prop := viaList login me peer ∨ other

theorem witness : result true false true true ∧ ¬ result true false true false ∧
    result true true true false := by simp [result, viaList]

theorem identifiable (l m p : Bool) :
    (∀ a, result l m p a → a = true) ↔ ¬ viaList l m p := by
  simp [Bool.forall_bool, result]

theorem repair (l m p a : Bool) :
    ¬ result l m p a ↔ (l = false ∨ m = false ∨ p = false) ∧ a = false := by
  unfold result viaList
  grind

end FriendPaths

namespace InputRights

-- B §9.3 versus U §6.2. Fix one and the same third-party component.
structure Right where
  owns : Bool
  base : Bool
  delegate : Bool

def input (r : Right) : Prop := r.owns ∨ r.base
def stronger (r : Right) : Prop := r.owns ∨ (r.base ∧ r.delegate)
def reusable (xs : List Right) : Prop := ∀ r ∈ xs, stronger r

theorem witness :
    let own : Right := ⟨true,false,false⟩
    let song : Right := ⟨false,true,false⟩
    input song ∧ ¬ reusable [own,song] ∧ reusable [own,⟨false,true,true⟩] := by
  simp [input, reusable, stronger]

theorem gap (xs : List Right) (valid : ∀ r ∈ xs, input r) :
    ¬ reusable xs ↔ ∃ r ∈ xs, r.owns = false ∧ r.delegate = false := by
  unfold input at valid
  unfold reusable stronger
  grind

-- An additional rights check applies only where the same element survives.
theorem repair (xs ys : List Right) :
    reusable (xs ++ ys) ↔ reusable xs ∧ reusable ys := by
  simp only [reusable, List.mem_append]
  grind

end InputRights

end TermsWitness.Research.Phase2
