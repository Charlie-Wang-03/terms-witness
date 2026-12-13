import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 13.1 · 使用前提与功能限制
def art13_1 : Clause :=
  clause 10273 "13.1" "91c720c15f4e105e" [
    express .minor .duty .provider [.«受监护指导», .«阅读协议», .«取得监护同意»]
      { required := [.«未成年»] },
    express .guardian .permission .provider [.«通知平台处理»]
      { required := [.«未成年»],
        excluded := [.«监护同意»] },
    express .provider .power .user [.«限制功能»]
      { required := [.«未成年»],
        excluded := [.«监护同意»] }]

-- 13.2 · 含未成年人信息的发布
def art13_2 : Clause :=
  clause 10405 "13.2" "6ad7e5055e14660f" [
    express .user .advice .provider [.«保护个人信息»]
      { required := [.«填写未成年人信息»] },
    express .user .advice .provider [.«谨慎发布未成年人素材»]
      { required := [.«含未成年人素材»] },
    express .user .duty .provider [.«取得展示同意», .«允许平台依约使用处理»]
      { required := [.«含未成年人素材», .«发布»] },
    express .provider .power .user [.«处理侵权内容», .«视情通知»]
      { required := [.«侵害未成年人权益»],
        alternatives := [.«收到权利人通知», .«其他保护考虑»] }]

-- 13.3 · 未成年人模式及启用
def art13_3 : Clause :=
  clause 10587 "13.3" "7dd60dccfe124b99" [
    express .provider .duty .minor [.«提供未成年模式»]
      { required := [.«未成年»] },
    express .guardian .advice .provider [.«启用未成年模式»]
      { required := [.«未成年»] },
    express .guardian .duty .provider [.«启用未成年模式»]
      { required := [.«不满十四岁»] }]

-- 13.4 · 防沉迷和共同保护
def art13_4 : Clause :=
  clause 10662 "13.4" "dd238c11214f83ec" [
    express .provider .effort .minor [.«保护身心健康»]
      { required := [.«未成年»] },
    express .guardian .duty .minor [.«监护», .«关注安全», .«引导合理使用»]
      { required := [.«未成年»] },
    express .minor .duty .provider [.«受监护指导», .«合理使用», .«培养习惯», .«避免沉迷»]
      { required := [.«未成年»] }]

-- 13.5 · 青少年公约
def art13_5 : Clause :=
  clause 10795 "13.5" "a0b6f9baae0be5ba" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年»] }]
    (needs := ["青少年公约"])

-- 13.5(1) · 学习和不良信息
def art13_5_1 : Clause :=
  clause 10824 "13.5(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«在线学习»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«浏览不良信息»]
      { required := [.«青少年»] }]
    (sources := [10795])

-- 13.5(2) · 诚信交流
def art13_5_2 : Clause :=
  clause 10844 "13.5(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«诚信友好»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«侮辱», .«欺骗»]
      { required := [.«青少年»] }]
    (sources := [10795])

-- 13.5(3) · 自我保护
def art13_5_3 : Clause :=
  clause 10864 "13.5(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«随意会见网友»]
      { required := [.«青少年»] }]
    (sources := [10795])

-- 13.5(4) · 网络秩序
def art13_5_4 : Clause :=
  clause 10884 "13.5(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护安全»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«破坏秩序»]
      { required := [.«青少年»] }]
    (sources := [10795])

-- 13.5(5) · 使用节制
def art13_5_5 : Clause :=
  clause 10904 "13.5(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«促进身心健康»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«沉迷网络»]
      { required := [.«青少年»] }]
    (sources := [10795])

-- 13.6 · 监护人的注意事项
def art13_6 : Clause :=
  clause 10924 "13.6" "20182e5935445079" [] (reason := "监护人特别提示引导语")

-- 13.6(1) · 监督和注册同意推定
def art13_6_1 : Clause :=
  clause 10937 "13.6(1)" "a24e6f7b172d36c4" [
    express .guardian .duty .minor [.«指导注册使用», .«监督注册使用»]
      { required := [.«未成年»] },
    express .provider .power .user [.«推定监护同意»]
      { required := [.«未成年», .«申请注册»] }]
    (sources := [10924])

-- 13.6(2) · 支付设备与凭证保管
def art13_6_2 : Clause :=
  clause 11010 "13.6(2)" "34f9f27bf3c03c75" [
    express .guardian .duty .minor [.«保管支付设备», .«保管支付账户», .«保管支付密码»]
      { required := [.«未成年»] }]
    (sources := [10924])

-- 13.6@11105 · 未成年人保护反馈
def art13_6_11105 : Clause :=
  clause 11105 "13.6@11105" "c96c8e6b7f4fdbe1" [
    express .user .permission .provider [.«客户端反馈», .«邮件反馈»]
      { required := [.«未成年人保护疑问»] }]

def minors : List Clause := [
  art13_1, art13_2, art13_3, art13_4, art13_5,
  art13_5_1, art13_5_2, art13_5_3, art13_5_4, art13_5_5,
  art13_6, art13_6_1, art13_6_2, art13_6_11105]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
