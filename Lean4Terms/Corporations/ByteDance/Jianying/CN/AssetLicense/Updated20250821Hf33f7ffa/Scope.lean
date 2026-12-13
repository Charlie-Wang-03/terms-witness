import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
open Lean4Terms.Agreements

-- @0 · 协议题名
def paragraph_0 : Clause :=
  clause 0 "@0" "1dc90c7bdae3a84a" []
    (reason := "协议题名")

-- @13 · 协议题名
def paragraph_13 : Clause :=
  clause 13 "@13" "401118a272d624ef" []
    (reason := "协议题名")

-- @42 · 使用素材
def paragraph_42 : Clause :=
  clause 42 "@42" "59384cdd11de5891" [
    express .user .permission .provider [.«使用素材»]
      { required := [.«创作剪辑», .«遵守素材规则»] }]

-- 1.1 · 提供素材
def art1_1 : Clause :=
  clause 180 "1.1" "ed3f8f3709c746f1" [
    express .provider .effect .user [.«提供素材»],
    express .provider .power .user [.«取消素材许可», .«变更素材许可»]
      { required := [.«依法»] },
    express .provider .power .user [.«变更素材», .«替换素材», .«移除素材»]]

-- 1.2 · 遵守平台规则
def art1_2 : Clause :=
  clause 362 "1.2" "716afcdeea0ecfd6" [
    express .user .duty .provider [.«遵守平台规则»]
      { required := [.«使用素材»] },
    express .user .duty .provider [.«遵守会员协议»]
      { required := [.«使用付费素材»] }]
    (needs := ["用户协议@U", "隐私政策@Y", "会员协议@F"])

-- 1.3 · 阅读协议
def art1_3 : Clause :=
  clause 498 "1.3" "73d6e4d925513ede" [
    express .user .duty .provider [.«阅读协议», .«理解条款»]
      { required := [.«使用素材前»] },
    express .provider .duty .user [.«加粗重要条件»]]

-- 1.4 · 监护陪同阅读
def art1_4 : Clause :=
  clause 619 "1.4" "f0edf88ab3d8b625" [
    express .minor .duty .provider [.«监护陪同阅读», .«取得监护同意»]
      { required := [.«未成年»] }]

-- 1.5 · 遵守所属及所在地法
def art1_5 : Clause :=
  clause 691 "1.5" "02ecc9b844f5310e" [
    express .user .duty .provider [.«遵守所属及所在地法»]
      { required := [.«大陆以外用户»] }]

-- 1.6 · 接受协议
def art1_6 : Clause :=
  clause 771 "1.6" "f9eada2aa84e9b53" [
    express .user .effect .provider [.«接受协议», .«完成签署»]
      { required := [.«使用素材»] },
    express .user .ban .provider [.«使用素材»]
      { required := [.«不同意»] }]

-- 1.7 · 反馈联系
def art1_7 : Clause :=
  clause 889 "1.7" "7fb7973ac064e94f" [
    express .user .permission .provider [.«反馈联系»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- 1.7(1) · 客户端反馈
def art1_7_1 : Clause :=
  clause 939 "1.7(1)" "353f95a0f15251c6" [
    express .user .permission .provider [.«客户端反馈»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]
    (sources := [889])

-- 1.7(2) · 邮件反馈
def art1_7_2 : Clause :=
  clause 959 "1.7(2)" "0d4c8b3e798051b6" [
    express .user .permission .provider [.«邮件反馈»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]
    (sources := [889])

-- 2.1 · 覆盖客户端网页小程序及接口
def art2_1 : Clause :=
  clause 1007 "2.1" "383ffceae7dbcf1b" [
    express .provider .effect .user [.«覆盖客户端网页小程序及接口»],
    express .provider .power .user [.«调整小程序名称»]]

-- 2.2 · 使用素材
def art2_2 : Clause :=
  clause 1283 "2.2" "ef11033d0949f642" [
    express .user .permission .provider [.«使用素材»]
      { required := [.«创作剪辑», .«遵守平台规则»] },
    express .user .duty .provider [.«遵守付费特别约定»]
      { required := [.«使用付费素材»] }]
    (needs := ["用户协议@U", "会员协议@F", "付费页面"])

-- 2.3 · 标注来源
def art2_3 : Clause :=
  clause 1544 "2.3" "3d74ad484eb1ea81" [
    express .provider .duty .user [.«标注来源»]
      { required := [.«第三方素材»] }]

-- 2.4 · 创作者身份
def art2_4 : Clause :=
  clause 1625 "2.4" "3293f7afb7267563" [
    express .external .effect .user [.«创作者身份»]
      { required := [.«申请签约», .«享有权利», .«已接入或上传»] },
    express .provider .effect .user [.«展示认证»]
      { required := [.«创作者», .«已发布»] }]
    (needs := ["创作者服务协议"])

-- 2.5 · 素材商用标记
def art2_5 : Clause :=
  clause 1781 "2.5" "605b0b495db22acb" [
    express .provider .effect .user [.«素材商用标记»]
      { required := [.«特殊标记»] }]

def scope : List Clause := [
    paragraph_0,
    paragraph_13,
    paragraph_42,
    art1_1,
    art1_2,
    art1_3,
    art1_4,
    art1_5,
    art1_6,
    art1_7,
    art1_7_1,
    art1_7_2,
    art2_1,
    art2_2,
    art2_3,
    art2_4,
    art2_5]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
