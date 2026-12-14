import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Formation
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Conduct
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Security
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Content
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.EndUser
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Fees
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.ThirdParties
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.Enforcement
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.MinorAndExit
import Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1.General

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "trae-terms-cn-073876b1d9f1aaf9"
  operator := "北京春田知韵科技有限公司及/或关联方"
  clauses := [
    formation,
    conduct,
    security,
    content,
    endUser,
    fees,
    thirdParties,
    enforcement,
    minorAndExit,
    general].flatten

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
