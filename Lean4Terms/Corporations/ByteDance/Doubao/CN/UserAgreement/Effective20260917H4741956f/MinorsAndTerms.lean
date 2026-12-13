import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 12.1 · 未成年使用前提
def art12_1 : Clause :=
  clause 12279 "12.1" "49b2e0a56a9eee66" [
    express .minor .duty .provider [.«受监护指导», .«取得监护同意», .«阅读并同意»]
      { required := [.«未成年»] }]

-- 12.2 · 未成年个人信息保护
def art12_2 : Clause :=
  clause 12349 "12.2" "f70fa2308c85f99b" [
    express .minor .advice .provider [.«保护个人信息»]
      { required := [.«未成年», .«填写个人信息»] },
    express .minor .duty .provider [.«在监护同意指导下使用»]
      { required := [.«未成年»] }]

-- 12.3 · 监护人与相关责任
def art12_3 : Clause :=
  clause 12434 "12.3" "a1092cba57c43f51" [
    express .minor .liability .provider [.«依法承担违规责任»]
      { required := [.«未成年», .«违反协议或法律»] },
    express .guardian .liability .provider [.«依法承担违规责任»]
      { required := [.«未成年», .«违反协议或法律»] }]

-- 12.4 · 青少年特别提示
def art12_4 : Clause :=
  clause 12504 "12.4" "31268b527a110fc7" [] (reason := "青少年提示引导语")

-- 12.4.1 · 青少年上网习惯
def art12_4_1 : Clause :=
  clause 12521 "12.4.1" "04853530274e8180" [
    express .minor .duty .provider [.«受监护指导», .«合理使用», .«培养习惯», .«避免沉迷»]
      { required := [.«未成年»] }]

-- 12.4.2 · 青少年公约
def art12_4_2 : Clause :=
  clause 12592 "12.4.2" "d5b1ee3577e8d9c9" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年»] }]
    (needs := ["青少年公约"])

-- 12.4.2(1) · 学习与不良信息
def art12_4_2_1 : Clause :=
  clause 12623 "12.4.2(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«在线学习»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«浏览不良信息»]
      { required := [.«青少年»] }]
    (sources := [12592])

-- 12.4.2(2) · 诚信互动
def art12_4_2_2 : Clause :=
  clause 12643 "12.4.2(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«诚信友好»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«侮辱», .«欺骗»]
      { required := [.«青少年»] }]
    (sources := [12592])

-- 12.4.2(3) · 自我保护
def art12_4_2_3 : Clause :=
  clause 12663 "12.4.2(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«随意会见网友»]
      { required := [.«青少年»] }]
    (sources := [12592])

-- 12.4.2(4) · 网络秩序
def art12_4_2_4 : Clause :=
  clause 12683 "12.4.2(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护安全»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«破坏秩序»]
      { required := [.«青少年»] }]
    (sources := [12592])

-- 12.4.2(5) · 使用节制
def art12_4_2_5 : Clause :=
  clause 12703 "12.4.2(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«促进身心健康»]
      { required := [.«青少年»] },
    express .minor .ban .provider [.«沉迷网络»]
      { required := [.«青少年»] }]
    (sources := [12592])

-- 12.5 · 发布涉及未成年人的素材
def art12_5 : Clause :=
  clause 12723 "12.5" "0865d334748b8e9c" [
    express .user .advice .provider [.«谨慎发布未成年人素材»]
      { required := [.«含未成年人素材»] },
    express .user .duty .provider [.«遵守法律»]
      { required := [.«含未成年人素材»] },
    express .user .effect .provider [.«推定已获展示同意»]
      { required := [.«含未成年人素材», .«发布»] },
    express .provider .permission .user [.«使用未成年人内容», .«处理未成年人内容»]
      { required := [.«含未成年人素材», .«发布»] }]

-- @12856 · 开源及其他许可
def paragraph_12856 : Clause :=
  clause 12856 "@12856" "7d15a1d8e8af9c7d" [
    express .user .duty .provider [.«阅读具体许可证»]
      { required := [.«涉及许可组件»] },
    express .provider .priority .user [.«组件许可优先»]
      { required := [.«涉及许可组件», .«明示覆盖»] }
      (takesPriority := ["Android 开源声明", "iOS 开源声明", "鸿蒙开源声明", "桌面开源声明"])]
    (needs := ["Android 开源声明", "iOS 开源声明", "鸿蒙开源声明", "桌面开源声明"])

-- 14.1 · 法律选择与可分性
def art14_1 : Clause :=
  clause 12988 "14.1" "1818e4626982d777" [
    express .provider .effect .user [.«适用中国法»],
    express .provider .effect .user [.«合法近原意解释», .«其他条款继续有效»]
      { required := [.«法律冲突导致无效或不可执行»] }]

-- 14.2 · 争议与管辖
def art14_2 : Clause :=
  clause 13124 "14.2" "1b5dffeae77423a9" [
    express .provider .effect .user [.«签订地海淀»],
    express .parties .effort .provider [.«友好协商»]
      { required := [.«发生争议»] },
    express .parties .duty .provider [.«海淀法院诉讼»]
      { required := [.«发生争议», .«协商失败»] }]

-- 14.3 · 修订通知与继续使用
def art14_3 : Clause :=
  clause 13208 "14.3" "aa9d2d458ba3fec9" [
    express .provider .possibility .user [.«修订条款»]
      { required := [.«修订需要»] },
    express .provider .effect .user [.«并入修订»]
      { required := [.«修订»] },
    express .user .permission .provider [.«查阅新版»]
      { required := [.«修订»] },
    express .user .effect .provider [.«推定接受修订»]
      { required := [.«修订»],
        alternatives := [.«继续登录», .«继续使用»] },
    express .user .duty .provider [.«立即停止登录», .«立即停止使用»]
      { required := [.«修订», .«反对修订»] }]

-- 14.4 · 运营主体与服务安排
def art14_4 : Clause :=
  clause 13425 "14.4" "5875c5719c41c50a" [
    express .provider .power .user [.«指定后续运营方»]
      { required := [.«运营需要»] },
    express .provider .possibility .user [.«交由他方提供服务»],
    express .user .effect .provider [.«与提供方关系受约束»]
      { required := [.«知晓且接受他方服务»] }]

-- 14.5 · 标题解释限制
def art14_5 : Clause :=
  clause 13582 "14.5" "493cbb9ae7002b87" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 14.6 · 独立主体及关系排除
def art14_6 : Clause :=
  clause 13624 "14.6" "c5b5520a62b3f085" [
    express .provider .effect .user [.«双方独立», .«不构成代理», .«不构成合伙», .«不构成合营», .«不构成雇佣»],
    express .provider .disclaimer .user [.«明示担保», .«默示担保»]]

def minorsAndTerms : List Clause := [
  art12_1, art12_2, art12_3, art12_4, art12_4_1,
  art12_4_2, art12_4_2_1, art12_4_2_2, art12_4_2_3, art12_4_2_4,
  art12_4_2_5, art12_5, paragraph_12856, art14_1, art14_2,
  art14_3, art14_4, art14_5, art14_6]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
