import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office

open Lean4Terms.Domains.Portfolio

-- FP01–02. Parameterize the particular consequence of a status synchronization.
def statusLoss (id : Login) (applied losesSession : Bool) :=
  forPrincipal id (applied && losesSession)

def officeMirror (id : Login) (specified : Bool) := forPrincipal id specified

end Lean4Terms.Corporations.ByteDance.Feishu.CN.Privacy.Effective20261125H75f9b4ff.Office
