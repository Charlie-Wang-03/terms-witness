import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 11.1 · 使用前提与功能限制
def art11_1 : Clause :=
  clause 11771 "11.1" "9128e4707c431405" [
    express .minor .duty .provider [.«受监护指导», .«阅读协议», .«取得监护同意»]
      { required := [.«未成年»] },
    express .guardian .permission .provider [.«通知平台处理»]
      { required := [.«未成年»],
        excluded := [.«监护同意»] },
    express .provider .power .user [.«限制功能»]
      { required := [.«未成年»],
        excluded := [.«监护同意»] }]

-- 11.2 · 含未成年人信息的发布
def art11_2 : Clause :=
  clause 11907 "11.2" "3509060a7224233f" [
    express .user .advice .provider [.«保护个人信息»]
      { required := [.«填写未成年人信息»] },
    express .user .advice .provider [.«谨慎发布未成年人素材»]
      { required := [.«含未成年人素材»] },
    express .user .duty .provider [.«取得展示同意», .«允许平台依约使用处理»]
      { required := [.«含未成年人素材», .«发布»] },
    express .provider .power .user [.«处理侵权内容», .«视情通知»]
      { required := [.«侵害未成年人权益»],
        alternatives := [.«收到权利人通知», .«其他保护考虑»] },
    express .minor .advice .provider [.«监护指导下正确使用»]
      { required := [.«未成年»] }]

-- 11.3 · 责任
def art11_3 : Clause :=
  clause 12109 "11.3" "83326a821247a805" [
    express .minor .liability .provider [.«依法承担全部责任»]
      { required := [.«未成年用户违法或违约»] },
    express .guardian .liability .user [.«依法承担全部责任»]
      { required := [.«未成年用户违法或违约»] }]

-- 11.4 · 青少年模式
def art11_4 : Clause :=
  clause 12165 "11.4" "b1667325512bd28c" [
    express .provider .duty .minor [.«提供青少年模式»]
      { required := [.«未成年»] },
    express .guardian .advice .user [.«启用青少年模式»]
      { required := [.«未成年»] },
    express .guardian .duty .user [.«启用青少年模式»]
      { required := [.«不满十四岁», .«使用»] }]

-- 11.5 · 防沉迷和共同保护
def art11_5 : Clause :=
  clause 12245 "11.5" "df3d34a756f63d82" [
    express .provider .effort .minor [.«保护身心健康»]
      { required := [.«未成年»] },
    express .guardian .duty .minor [.«监护», .«关注安全», .«引导合理使用»]
      { required := [.«未成年»] },
    express .minor .duty .provider [.«受监护指导», .«合理使用», .«培养习惯», .«避免沉迷»]
      { required := [.«未成年»] }]

-- 11.6 · 青少年公约
def art11_6 : Clause :=
  clause 12378 "11.6" "92266d85b985e3d5" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年»] }]
    (needs := ["青少年公约"])

-- 11.6(1) · 学习和不良信息
def art11_6_1 : Clause :=
  clause 12407 "11.6(1)" "2f8328de21b7d475" [
    express .minor .duty .provider [.«在线学习»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«浏览不良信息»]
      { required := [.«青少年»] }]
    (sources := [12378])

-- 11.6(2) · 诚信交流
def art11_6_2 : Clause :=
  clause 12427 "11.6(2)" "3c941c45ec257ad3" [
    express .minor .duty .provider [.«诚信友好»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«侮辱», .«欺骗»]
      { required := [.«青少年»] }]
    (sources := [12378])

-- 11.6(3) · 自我保护
def art11_6_3 : Clause :=
  clause 12447 "11.6(3)" "4d56cf533c78a9cd" [
    express .minor .duty .provider [.«增强自护»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«随意会见网友»]
      { required := [.«青少年»] }]
    (sources := [12378])

-- 11.6(4) · 网络秩序
def art11_6_4 : Clause :=
  clause 12467 "11.6(4)" "453429dae02a46d9" [
    express .minor .duty .provider [.«维护安全»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«破坏秩序»]
      { required := [.«青少年»] }]
    (sources := [12378])

-- 11.6(5) · 使用节制
def art11_6_5 : Clause :=
  clause 12487 "11.6(5)" "11606b945d9ddf52" [
    express .minor .duty .provider [.«促进身心健康»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«沉迷网络»]
      { required := [.«青少年»] }]
    (sources := [12378])

-- 11.7 · 监护人的注意事项
def art11_7 : Clause :=
  clause 12507 "11.7" "e4a42498948eb654" []
    (reason := "监护人特别提示引导语")

-- 11.7.1 · 监督和注册同意推定
def art11_7_1 : Clause :=
  clause 12520 "11.7.1" "d3b63937201e53e1" [
    express .guardian .duty .minor [.«指导注册使用», .«监督注册使用»]
      { required := [.«未成年»] },
    express .provider .power .user [.«推定监护同意»]
      { required := [.«未成年», .«申请注册»] }]
    (sources := [12507])

-- 11.7.2 · 消费推定
def art11_7_2 : Clause :=
  clause 12602 "11.7.2" "d7f6f1db74bbc8d2" [
    express .guardian .duty .minor [.«保管支付设备», .«保管支付账户», .«保管支付密码»]
      { required := [.«未成年»] },
    express .provider .effect .guardian [.«有理由推定消费已同意»]
      { required := [.«未成年人消费»],
        excluded := [.«提供未经同意证据»] },
    express .provider .effect .guardian [.«有理由推定消费已同意»]
      { required := [.«未成年人消费»],
        excluded := [.«平台核实确认»] }]
    (sources := [12507])

def minors : List Clause := [
  art11_1,
  art11_2,
  art11_3,
  art11_4,
  art11_5,
  art11_6,
  art11_6_1,
  art11_6_2,
  art11_6_3,
  art11_6_4,
  art11_6_5,
  art11_7,
  art11_7_1,
  art11_7_2]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
