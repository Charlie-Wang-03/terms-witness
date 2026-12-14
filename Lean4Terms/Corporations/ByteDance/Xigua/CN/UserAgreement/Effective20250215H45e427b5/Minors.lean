import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
open Lean4Terms.Agreements

-- 13.1 · 使用前提与功能限制
def art13_1 : Clause :=
  clause 10150 "13.1" "275c813f9c983b1a" [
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
  clause 10286 "13.2" "6ad7e5055e14660f" [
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
  clause 10468 "13.3" "9f7d6574d7be569c" [
    express .provider .duty .minor [.«提供未成年模式»]
      { required := [.«未成年»] },
    express .guardian .advice .provider [.«启用未成年模式»]
      { required := [.«未成年»] },
    express .guardian .duty .provider [.«启用未成年模式»]
      { required := [.«不满十四岁», .«使用»] }]

-- 13.4 · 防沉迷和共同保护
def art13_4 : Clause :=
  clause 10551 "13.4" "dd238c11214f83ec" [
    express .provider .effort .minor [.«保护身心健康»]
      { required := [.«未成年»] },
    express .guardian .duty .minor [.«监护», .«关注安全», .«引导合理使用»]
      { required := [.«未成年»] },
    express .minor .duty .provider [.«受监护指导», .«合理使用», .«培养习惯», .«避免沉迷»]
      { required := [.«未成年»] }]

-- 13.5 · 青少年公约
def art13_5 : Clause :=
  clause 10684 "13.5" "a0b6f9baae0be5ba" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年»] }]
    (needs := ["青少年公约"])

-- 13.5(1) · 学习和不良信息
def art13_5_1 : Clause :=
  clause 10713 "13.5(1)" "a707b73ff2cb5a98" [
    express .minor .duty .provider [.«在线学习»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«浏览不良信息»]
      { required := [.«青少年»] }]
    (sources := [10684])

-- 13.5(2) · 诚信交流
def art13_5_2 : Clause :=
  clause 10735 "13.5(2)" "a9058a6ea2b4dcba" [
    express .minor .duty .provider [.«诚信友好»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«侮辱», .«欺骗»]
      { required := [.«青少年»] }]
    (sources := [10684])

-- 13.5(3) · 自我保护
def art13_5_3 : Clause :=
  clause 10757 "13.5(3)" "4c70ab08d3d5d798" [
    express .minor .duty .provider [.«增强自护»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«随意会见网友»]
      { required := [.«青少年»] }]
    (sources := [10684])

-- 13.5(4) · 网络秩序
def art13_5_4 : Clause :=
  clause 10779 "13.5(4)" "eb61c0aa0e3c7c60" [
    express .minor .duty .provider [.«维护安全»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«破坏秩序»]
      { required := [.«青少年»] }]
    (sources := [10684])

-- 13.5(5) · 使用节制
def art13_5_5 : Clause :=
  clause 10801 "13.5(5)" "0edde0ac34ce9304" [
    express .minor .duty .provider [.«促进身心健康»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«沉迷网络»]
      { required := [.«青少年»] }]
    (sources := [10684])

-- 13.6 · 监护人的注意事项
def art13_6 : Clause :=
  clause 10823 "13.6" "20182e5935445079" []
    (reason := "监护人特别提示引导语")

-- 13.6.1 · 监督和注册同意推定
def art13_6_1 : Clause :=
  clause 10836 "13.6.1" "79a1d04fb47f4fcc" [
    express .guardian .duty .minor [.«指导注册使用», .«监督注册使用»]
      { required := [.«未成年»] },
    express .provider .power .user [.«推定监护同意»]
      { required := [.«未成年», .«申请注册»] }]
    (sources := [10823])

-- 13.6.2 · 支付设备与凭证保管
def art13_6_2 : Clause :=
  clause 10921 "13.6.2" "449523ccb76266a7" [
    express .guardian .duty .minor [.«保管支付设备», .«保管支付账户», .«保管支付密码»]
      { required := [.«未成年»] }]
    (sources := [10823])

-- 13.6.2@11028 · 未成年人反馈
def paragraph_11028 : Clause :=
  clause 11028 "13.6.2@11028" "506adc5e74167b31" [
    express .user .permission .provider [.«客户端反馈», .«官网反馈»]
      { required := [.«未成年人保护疑问»] }]

def minors : List Clause := [
  art13_1,
  art13_2,
  art13_3,
  art13_4,
  art13_5,
  art13_5_1,
  art13_5_2,
  art13_5_3,
  art13_5_4,
  art13_5_5,
  art13_6,
  art13_6_1,
  art13_6_2,
  paragraph_11028]

end Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
