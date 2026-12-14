import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Formation
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Account
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Information
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Security
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Publication
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.ComplaintsAndAds
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Rights
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Enforcement
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Services
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Minors
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.Liability
import Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a.TerminationAndNotice

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

def agreement : Agreement where
  version := "hongguo-cn-5a39740aa90fb4a0"
  operator := "北京笔墨留香科技有限公司及其关联方"
  clauses := [
    formation,
    account,
    information,
    security,
    publication,
    complaintsAndAds,
    rights,
    enforcement,
    services,
    minors,
    liability,
    terminationAndNotice].flatten

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
