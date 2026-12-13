import Lean4Terms.Foundations.Semantics

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.RemoteSessions.Observed20261213Hb53802ff.Session


-- TS01–02. No extension of the express repository assurance to unrelated inputs.
inductive Record where
  | code | configuration | chat | context | metric | independent
  deriving DecidableEq

def trainingExcluded (r : Record) := r == .code || r == .configuration

def expresslyErased (r : Record) :=
  r == .code || r == .chat || r == .context || r == .metric

end Lean4Terms.Corporations.ByteDance.Trae.CN.RemoteSessions.Observed20261213Hb53802ff.Session
