import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 14.1 · 监护人陪同阅读
def art14_1 : Clause :=
  clause 12573 "14.1" "95f2a3112df762be" [
    express .minor .duty .provider [.«监护人陪同阅读», .«取得监护人同意»],
    express .guardian .permission .provider [.«通知平台处理»]
      { excluded := [.«监护人同意»] },
    express .provider .power .user [.«限制账号功能»]
      { excluded := [.«监护人同意»] }]

-- 14.2 · 谨慎发布未成年人内容
def art14_2 : Clause :=
  clause 12705 "14.2" "d5f7d4c67b81ec27" [
    express .user .advice .provider [.«谨慎发布未成年人内容»],
    express .user .duty .provider [.«取得权利人同意并允许平台处理»]
      { required := [.«展示未成年人肖像声音»] },
    express .provider .power .user [.«处理相关内容», .«通知用户»]
      { required := [.«侵害未成年人»],
        alternatives := [.«收到权利人通知», .«保护需要»] }]

-- 14.3 · 监护
def art14_3 : Clause :=
  clause 12887 "14.3" "b64c3b7ccfe936aa" [
    express .guardian .duty .minor [.«监护», .«关注安全», .«引导合理使用»],
    express .minor .duty .provider [.«合理上网», .«避免沉迷»]]

-- 14.4 · 遵守青少年网络文明公约
def art14_4 : Clause :=
  clause 13020 "14.4" "fbf83d6919fceba2" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»]]
    (needs := ["青少年网络文明公约"])

-- 14.4(1) · 网上学习
def art14_4_1 : Clause :=
  clause 13049 "14.4(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«网上学习»],
    express .minor .ban .provider [.«浏览不良信息»]]
    (sources := [13020])

-- 14.4(2) · 友好交流
def art14_4_2 : Clause :=
  clause 13069 "14.4(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«友好交流»],
    express .minor .ban .provider [.«侮辱», .«欺诈»]]
    (sources := [13020])

-- 14.4(3) · 增强自护
def art14_4_3 : Clause :=
  clause 13089 "14.4(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»],
    express .minor .ban .provider [.«随意约见网友»]]
    (sources := [13020])

-- 14.4(4) · 维护网络安全
def art14_4_4 : Clause :=
  clause 13109 "14.4(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护网络安全»],
    express .minor .ban .provider [.«破坏网络秩序»]]
    (sources := [13020])

-- 14.4(5) · 维护身心健康
def art14_4_5 : Clause :=
  clause 13129 "14.4(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«维护身心健康»],
    express .minor .ban .provider [.«沉迷网络»]]
    (sources := [13020])

-- 14.5 · 监护人提示引导
def art14_5 : Clause :=
  clause 13149 "14.5" "c16820d467fb7762" []
    (reason := "监护人提示引导")

-- 14.5(1) · 指导注册使用
def art14_5_1 : Clause :=
  clause 13162 "14.5(1)" "7ef8b66535888a5c" [
    express .guardian .duty .minor [.«指导注册使用», .«监督注册使用»],
    express .provider .power .user [.«推定监护人同意»]
      { required := [.«未成年人申请注册»] }]

-- 14.5(2) · 妥善保管支付凭证
def art14_5_2 : Clause :=
  clause 13235 "14.5(2)" "9e4af0b5e58bccea" [
    express .guardian .duty .provider [.«妥善保管支付凭证»]]

-- 14.5@13330 · 反馈
def art14_5_13330 : Clause :=
  clause 13330 "14.5@13330" "afe003bc84ac9c98" [
    express .user .permission .provider [.«反馈», .«邮件联系»]
      { required := [.«未成年人保护问题»] }]

def minors : List Clause := [
    art14_1,
    art14_2,
    art14_3,
    art14_4,
    art14_4_1,
    art14_4_2,
    art14_4_3,
    art14_4_4,
    art14_4_5,
    art14_5,
    art14_5_1,
    art14_5_2,
    art14_5_13330]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
