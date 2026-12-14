import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 3.1 · 保护目标
def art3_1 : Clause :=
  clause 4544 "3.1" "becb8a88e899bff7" [
    express .parties .effort .user [.«保护个人信息»],
    express .provider .possibility .user [.«请求个人信息»]
      { required := [.«服务支持»] }]

-- 3.2 · 必要处理与拒绝的功能影响
def art3_2 : Clause :=
  clause 4636 "3.2" "c780870bc5e5e207" [
    express .provider .duty .user [.«处理相关信息»]
      { required := [.«开启或使用»],
        alternatives := [.«实现所选功能», .«法律要求»] },
    express .user .permission .provider [.«拒绝处理»]
      { excluded := [.«基本功能必需», .«法律必需»] },
    express .provider .possibility .user [.«无法提供对应功能»]
      { required := [.«拒绝处理»] }]

-- 3.3 · 推荐控制
def art3_3 : Clause :=
  clause 4767 "3.3" "3301fa1f10836d4f" [
    express .provider .possibility .user [.«个性推荐»],
    express .provider .effort .user [.«优化推荐»],
    express .provider .duty .user [.«保障推荐选择», .«保障推荐控制»]
      { required := [.«个性推荐»] }]

-- 3.4 · 数据主体权利与保护措施
def art3_4 : Clause :=
  clause 4835 "3.4" "448618e434d82a4a" [
    express .user .permission .provider [.«浏览信息», .«修改信息», .«删除个人信息», .«撤回授权»]
      { required := [.«法律范围»] },
    express .provider .duty .user [.«保护个人信息权», .«采取匹配安全措施»]
      { required := [.«处理个人信息»] },
    express .user .claim .provider [.«依法保护浏览权», .«依法保护修改权», .«依法保护删除权», .«依法保护撤回权»]
      { required := [.«法律范围»] }]

-- 3.5 · 隐私政策
def art3_5 : Clause :=
  clause 4925 "3.5" "1707c3368a28819e" []
    (needs := ["隐私政策"])
    (reason := "待依法核对隐私政策版本")

def information : List Clause := [
  art3_1,
  art3_2,
  art3_3,
  art3_4,
  art3_5]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
