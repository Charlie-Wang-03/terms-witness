import Lean4Terms.Domains.Portfolio

namespace Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access

open Lean4Terms.Domains.Portfolio

-- PU02. Only the account prerequisite, no guarantee of device availability.
def deviceGate (needsLogin active : Bool) := !needsLogin || active

end Lean4Terms.Corporations.ByteDance.PICO.CN.DeviceLicense.Effective20260421H17347be8.Access
