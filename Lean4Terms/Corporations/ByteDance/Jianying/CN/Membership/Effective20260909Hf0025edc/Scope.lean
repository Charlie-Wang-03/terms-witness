import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- @0 · 标题与更新提示
def paragraph_0 : Clause :=
  clause 0 "@0" "9a12c0337d9a5114" []
    (reason := "标题与更新提示")

-- @58 · 标题与更新提示
def paragraph_58 : Clause :=
  clause 58 "@58" "a07e3507e953feeb" []
    (reason := "标题与更新提示")

-- @67 · 新增会员类别说明
def paragraph_67 : Clause :=
  clause 67 "@67" "0abefc3b73466846" []
    (reason := "新增会员类别说明")

-- @193 · 阅读协议
def paragraph_193 : Clause :=
  clause 193 "@193" "2b901098523934ac" [
    express .user .duty .provider [.«阅读协议», .«理解条款», .«遵守协议»]]

-- 1.1 · 附录纳入协议
def art1_1 : Clause :=
  clause 236 "1.1" "92993c2ef55f40cf" [
    express .parties .effect .provider [.«附录纳入协议»]]

-- 1.2 · 审慎阅读
def art1_2 : Clause :=
  clause 375 "1.2" "dbdfdf26a21730b6" [
    express .user .duty .provider [.«审慎阅读», .«理解条款»]
      { required := [.«申请开通前»] }]

-- 1.3 · 确认开通
def art1_3 : Clause :=
  clause 522 "1.3" "bd3d4b86feb0782d" [
    express .user .ban .provider [.«确认开通», .«使用付费服务»]
      { required := [.«不同意协议»] },
    express .user .effect .provider [.«接受协议»]
      { alternatives := [.«确认开通», .«使用付费服务»] }]

-- 1.4 · 遵守当地规范
def art1_4 : Clause :=
  clause 679 "1.4" "a1374642bbda90b0" [
    express .user .duty .provider [.«遵守当地规范»]
      { required := [.«大陆以外用户»] }]

-- 1.5 · 确认行为能力
def art1_5 : Clause :=
  clause 733 "1.5" "6faa7855d3642cdc" [
    express .user .duty .provider [.«确认行为能力»]
      { required := [.«使用付费服务»] },
    express .user .duty .provider [.«取得监护人同意»]
      { excluded := [.«具备相应行为能力»] }]

-- 2.1 · 付费产品分别开通
def art2_1 : Clause :=
  clause 962 "2.1" "1341d7190a150cfc" [
    express .user .effect .provider [.«付费产品分别开通»]
      { alternatives := [.«开通会员», .«开通云盘包»] }]

-- 2.2 · 排除付费权益
def art2_2 : Clause :=
  clause 1137 "2.2" "d738b55cb152cccf" [
    express .user .effect .provider [.«排除付费权益», .«不影响其他版本权益»]
      { required := [.«使用小程序»] }]
    (needs := ["小程序页面"])

-- 2.3 · 付费协议优先
def art2_3 : Clause :=
  clause 1270 "2.3" "870c158ca535d023" [
    express .provider .priority .user [.«付费协议优先»]
      { required := [.«付费服务», .«规则不一致»] }
      (takesPriority := ["主协议@U", "隐私政策@Y", "素材许可@H"]),
    express .parties .effect .provider [.«适用基础规则»]
      { required := [.«付费服务», .«本协议未规定»] }]
    (needs := ["主协议@U", "隐私政策@Y", "素材许可@H"])

-- 2.4 · 平台规则纳入协议
def art2_4 : Clause :=
  clause 1451 "2.4" "790477f60020121a" [
    express .parties .effect .provider [.«平台规则纳入协议», .«发布即生效»]
      { required := [.«付费规则正式发布»] }]
    (needs := ["付费规则"])

-- 3.1 · 平台及终端范围
def art3_1 : Clause :=
  clause 1570 "3.1" "470a0ddaf6c150b9" []
    (reason := "平台及终端范围")

-- 3.2 · 付费用户定义
def art3_2 : Clause :=
  clause 1855 "3.2" "f276395757801bea" []
    (reason := "付费用户定义")

-- 3.3 · 开通账号定义
def art3_3 : Clause :=
  clause 1913 "3.3" "bc851f8976514823" []
    (reason := "开通账号定义")

-- 3.4 · 会员账号定义
def art3_4 : Clause :=
  clause 1946 "3.4" "b092289c7003a3bc" []
    (reason := "会员账号定义")

-- 3.5 · 普通账号定义
def art3_5 : Clause :=
  clause 1975 "3.5" "2c5c05ce33aacf62" []
    (reason := "普通账号定义")

-- 3.6 · 创作者资格定义
def art3_6 : Clause :=
  clause 2002 "3.6" "119f1c501d130372" []
    (needs := ["创作者协议"])
    (reason := "创作者资格定义")

-- 3.7 · 云空间与云盘定义
def art3_7 : Clause :=
  clause 2097 "3.7" "d5674f56e535f527" []
    (reason := "云空间与云盘定义")

-- 3.8 · 按需选择素材
def art3_8 : Clause :=
  clause 2159 "3.8" "b5efabaafed7bcc7" [
    express .user .permission .provider [.«按需选择素材»]
      { required := [.«视频创作剪辑»] }]

-- 3.9 · 按需选择模板
def art3_9 : Clause :=
  clause 2289 "3.9" "2f0f07e95852b81b" [
    express .user .permission .provider [.«按需选择模板»]
      { alternatives := [.«剪同款», .«视频编辑»] }]

-- 3.10 · 查阅积分余额规则
def art3_10 : Clause :=
  clause 2369 "3.10" "c8b919f70bea39fb" [
    express .user .permission .provider [.«查阅积分余额规则»]]
    (needs := ["积分规则"])

-- 3.11 · 服务费为实付额
def art3_11 : Clause :=
  clause 2495 "3.11" "de950bf677a158b9" [
    express .user .effect .provider [.«服务费为实付额»]]
    (needs := ["产品页面"])

-- 3.12 · 权益有效期定义
def art3_12 : Clause :=
  clause 2542 "3.12" "574aedc82d2ff60e" []
    (reason := "权益有效期定义")

-- 3.13 · 平台规则集合
def art3_13 : Clause :=
  clause 2588 "3.13" "9f4110afd01cbe93" []
    (needs := ["主协议@U", "隐私政策@Y", "素材许可@H", "付费规则"])
    (reason := "平台规则集合")

def scope : List Clause := [
    paragraph_0,
    paragraph_58,
    paragraph_67,
    paragraph_193,
    art1_1,
    art1_2,
    art1_3,
    art1_4,
    art1_5,
    art2_1,
    art2_2,
    art2_3,
    art2_4,
    art3_1,
    art3_2,
    art3_3,
    art3_4,
    art3_5,
    art3_6,
    art3_7,
    art3_8,
    art3_9,
    art3_10,
    art3_11,
    art3_12,
    art3_13]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
