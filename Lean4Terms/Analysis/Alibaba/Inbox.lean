import Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Inbox

namespace Lean4Terms.Analysis.Alibaba.Inbox

open Lean4Terms.Corporations.Alibaba.Taobao.CN.ServiceAgreement.Effective20250902Ha381792e.Inbox

theorem witness : possible lost ∧ lost.recovered = true ∧ deemed lost ∧
    ¬ reachable lost ∧ ¬ revised lost := by decide

theorem repaired (t : Trace) (h : revised t) : deemed t ∧ reachable t := by
  unfold revised at h
  unfold reachable deemed
  grind

theorem fallback : revised { lost with outsideDelivered := true, outsideReadable := true } ∧
    revised { lost with recovered := false } := by decide

end Lean4Terms.Analysis.Alibaba.Inbox
