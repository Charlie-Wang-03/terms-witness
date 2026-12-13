import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 13.1 · 监护人陪同阅读
def art13_1 : Clause :=
  clause 14568 "13.1" "1467a2922d8fc36b" [
    express .minor .duty .provider [.«监护人陪同阅读», .«取得监护人同意»],
    express .guardian .permission .provider [.«通知平台处理»]
      { excluded := [.«监护人同意»] },
    express .provider .power .user [.«限制账号功能»]
      { excluded := [.«监护人同意»] }]

-- 13.2 · 谨慎发布未成年人内容
def art13_2 : Clause :=
  clause 14716 "13.2" "6ad7e5055e14660f" [
    express .user .advice .provider [.«谨慎发布未成年人内容»],
    express .user .duty .provider [.«取得权利人同意并允许平台处理»]
      { required := [.«展示未成年人肖像声音»] },
    express .provider .power .user [.«处理相关内容», .«通知用户»]
      { required := [.«侵害未成年人»],
        alternatives := [.«收到权利人通知», .«保护需要»] }]

-- 13.3 · 监护
def art13_3 : Clause :=
  clause 14898 "13.3" "78f195a915ccd610" [
    express .guardian .duty .minor [.«监护», .«关注安全», .«引导合理使用»],
    express .minor .duty .provider [.«合理上网», .«避免沉迷»]]

-- 13.4 · 遵守青少年网络文明公约
def art13_4 : Clause :=
  clause 15031 "13.4" "6677b4e8b6ee2d10" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»]]
    (needs := ["青少年网络文明公约"])

-- 13.4(1) · 网上学习
def art13_4_1 : Clause :=
  clause 15060 "13.4(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«网上学习»],
    express .minor .ban .provider [.«浏览不良信息»]]
    (sources := [15031])

-- 13.4(2) · 友好交流
def art13_4_2 : Clause :=
  clause 15080 "13.4(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«友好交流»],
    express .minor .ban .provider [.«侮辱», .«欺诈»]]
    (sources := [15031])

-- 13.4(3) · 增强自护
def art13_4_3 : Clause :=
  clause 15100 "13.4(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»],
    express .minor .ban .provider [.«随意约见网友»]]
    (sources := [15031])

-- 13.4(4) · 维护网络安全
def art13_4_4 : Clause :=
  clause 15120 "13.4(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护网络安全»],
    express .minor .ban .provider [.«破坏网络秩序»]]
    (sources := [15031])

-- 13.4(5) · 维护身心健康
def art13_4_5 : Clause :=
  clause 15140 "13.4(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«维护身心健康»],
    express .minor .ban .provider [.«沉迷网络»]]
    (sources := [15031])

-- 13.5 · 监护人提示引导
def art13_5 : Clause :=
  clause 15160 "13.5" "4411b09bb7765698" []
    (reason := "监护人提示引导")

-- 13.5(1) · 指导注册使用
def art13_5_1 : Clause :=
  clause 15173 "13.5(1)" "b773ce6df5dd41c6" [
    express .guardian .duty .minor [.«指导注册使用», .«监督注册使用»],
    express .provider .power .user [.«推定监护人同意»]
      { required := [.«未成年人申请注册»] }]

-- 13.5(2) · 妥善保管支付凭证
def art13_5_2 : Clause :=
  clause 15248 "13.5(2)" "29f47b1e35b3ed2f" [
    express .guardian .duty .provider [.«妥善保管支付凭证»]]

-- 14.1 · 适用中国法
def art14_1 : Clause :=
  clause 15352 "14.1" "9ef0229ffacbf809" [
    express .parties .effect .provider [.«适用中国法»],
    express .parties .effect .provider [.«其他条款继续有效», .«合法范围内依原意重释»]
      { required := [.«部分条款无效»] }]

-- 14.2 · 标题不影响解释
def art14_2 : Clause :=
  clause 15476 "14.2" "e747f727ffd3ff27" [
    express .parties .effect .provider [.«标题不影响解释»]]

-- 14.3 · 主体独立
def art14_3 : Clause :=
  clause 15517 "14.3" "339f54ac00c9848f" [
    express .parties .effect .provider [.«主体独立», .«不构成担保», .«不构成代理合伙合营雇佣»]]

-- 14.4 · 其他条款继续有效
def art14_4 : Clause :=
  clause 15590 "14.4" "014202beddf47ee1" [
    express .parties .effect .provider [.«其他条款继续有效»]
      { alternatives := [.«部分条款无效», .«部分条款不可执行»] }]

def minors : List Clause := [
    art13_1,
    art13_2,
    art13_3,
    art13_4,
    art13_4_1,
    art13_4_2,
    art13_4_3,
    art13_4_4,
    art13_4_5,
    art13_5,
    art13_5_1,
    art13_5_2,
    art14_1,
    art14_2,
    art14_3,
    art14_4]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
