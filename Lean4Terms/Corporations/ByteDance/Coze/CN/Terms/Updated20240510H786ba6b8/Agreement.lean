import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Formation
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Account
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Output
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Conduct
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Security
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.PluginAndFees
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Token
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Rights
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Bot
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.ThirdParties
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.Enforcement
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.MinorAndExit
import Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8.General

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "coze-terms-cn-786ba6b89d9d18b2"
  operator := "北京春田知韵科技有限公司及/或关联方"
  clauses := [
    formation,
    account,
    output,
    conduct,
    security,
    pluginAndFees,
    token,
    rights,
    bot,
    thirdParties,
    enforcement,
    minorAndExit,
    general].flatten

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
