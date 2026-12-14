import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Formation
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Output
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Conduct
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Security
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Automation
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Plugins
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Content
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.ThirdParties
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.Enforcement
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.MinorAndExit
import Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825.General

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "traelite-terms-cn-6099b825de9f8177"
  operator := "北京春田知韵科技有限公司及/或关联方"
  clauses := [
    formation,
    output,
    conduct,
    security,
    automation,
    plugins,
    content,
    thirdParties,
    enforcement,
    minorAndExit,
    general].flatten

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
