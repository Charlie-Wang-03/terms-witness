import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Formation
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Account
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Conduct
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.InformationUse
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.ServiceAndRights
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.Remedies
import Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4.MinorsAndLaw

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "toutiao-cn-25eb4da4a229f1e1"
  operator := "北京抖音信息服务有限公司及其关联方"
  clauses := [
    formation,
    account,
    conduct,
    informationUse,
    serviceAndRights,
    remedies,
    minorsAndLaw].flatten

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
