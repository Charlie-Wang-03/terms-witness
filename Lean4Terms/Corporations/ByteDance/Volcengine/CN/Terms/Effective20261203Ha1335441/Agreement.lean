import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Account
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Use
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Restrictions
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Rights
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Liability
import Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441.Notices

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "volcengine-terms-cn-a1335441f8fafb50"
  operator := "北京火山引擎科技有限公司"
  clauses := [
    account,
    use,
    restrictions,
    rights,
    liability,
    notices].flatten

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
