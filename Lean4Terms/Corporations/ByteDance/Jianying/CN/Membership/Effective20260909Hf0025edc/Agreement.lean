import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Scope
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Membership
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Storage
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Payment
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Use
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Termination
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Rights
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Minors
import Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc.Renewal

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "jianying-membership-cn-f0025edc93636c55"
  operator := "深圳市脸萌科技有限公司及／或其关联方"
  clauses := [
    scope,
    membership,
    storage,
    payment,
    use,
    termination,
    rights,
    minors,
    renewal].flatten

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
