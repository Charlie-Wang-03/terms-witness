import research.repair.Jianying
import research.repair.Epic

namespace Repair
open Lean Scoped

def summarize (n : Norm) := n.document ++ " " ++ n.locator ++ " " ++ reprStr n.kind

def pairs (ps : List (Norm × Norm)) : Json :=
  toJson (ps.map fun (a,b) ↦ [summarize a, summarize b])

def compareRows (b next : Book) : Json :=
  Json.mkObj [("old", pairs (scan b.rows)), ("new", pairs (scan next.rows)),
    ("removed", pairs (removed b next)), ("introduced", pairs (introduced b next)),
    ("grantAfter", toJson (reprStr next.grant.state)),
    ("restrictionAfter", toJson (reprStr next.restriction.state)),
    ("changed", toJson (decide (b.rows ≠ next.rows))),
    ("targetBefore", toJson b.target), ("targetAfter", toJson next.target),
    ("decisionBefore", toJson (reprStr b.decision)), ("decisionAfter", toJson (reprStr next.decision))]

def changes (b : Book) (e : Edit) : Json := compareRows b (applyEdit b e)

def report {α : Type} [Repr α] (tests : List α) (model : α → Book) : Json :=
  let rows := tests.map model
  let labels := fun fs : List Field ↦ fs.map fun f ↦ reprStr f
  let candidates := (branches fields).map fun fs ↦
    let fail := rows.findIdx? fun b ↦ !(screen b fs)
    Json.mkObj [("fields", toJson (labels fs)), ("firstFailure", toJson fail),
      ("counterexample", (rows.find? fun b ↦ !(screen b fs)).map
        (fun b ↦ changes b (.exceptWhen fs)) |>.getD Json.null)]
  let samples := tests.map fun x ↦
    let b := model x
    Json.mkObj [("input", toJson (reprStr x)), ("exact", changes b (.exceptWhen fields)),
      ("priority", compareRows b (respectPriority b)), ("broad", changes b .replaceWithGrant), ("labelOnly", changes b (.exceptWhen [.label])),
      ("silence", changes b .silenceGrant)]
  Json.mkObj [("candidates", toJson candidates), ("retained", toJson ((shortlist rows).map labels)),
    ("samples", toJson samples)]

#eval IO.println ("RESULT " ++ (Json.mkObj [
  ("Jianying", report Jianying.tests Jianying.book),
  ("Epic", report Epic.tests Epic.book)]).compress)

end Repair
