import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Scope
import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.License
import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Restrictions
import Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa.Termination

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "jianying-assets-cn-f33f7ffa70f05537"
  operator := "深圳市脸萌科技有限公司及其关联方"
  clauses := [
    scope,
    license,
    restrictions,
    termination].flatten

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
