import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 13.1 · 未成年使用
def art13_1 : Clause :=
  clause 12215 "13.1" "03c82495ac493d8a" [
    express .minor .duty .provider [.«接受监护指导», .«获得监护人同意», .«阅读并同意协议»]
      { required := [.«未成年», .«使用前»] },
    express .provider .effect .user [.«提供未成年人模式»],
    express .provider .advice .guardian [.«推荐未成年人模式»]]

-- 13.2 · 未成年人信息
def art13_2 : Clause :=
  clause 12338 "13.2" "ba07d914367aeec4" [
    express .user .advice .provider [.«谨慎保护»]
      { alternatives := [.«填写未成年人信息», .«发布含未成年人信息»] },
    express .user .duty .provider [.«取得监护人同意»]
      { alternatives := [.«填写未成年人信息», .«发布含未成年人信息»] }]

-- 13.3 · 法定责任
def art13_3 : Clause :=
  clause 12415 "13.3" "7dc8d05267a1fe88" [
    express .minor .liability .provider [.«依法承担全部责任»]
      { required := [.«未成年用户违法或违约»] },
    express .guardian .liability .user [.«依法承担全部责任»]
      { required := [.«未成年用户违法或违约»] }]

-- 13.4 · 提示标题
def art13_4 : Clause :=
  clause 12485 "13.4" "7cc5ca861e52c182" []
    (reason := "下文专门约束青少年")

-- 13.4.1 · 上网习惯
def art13_4_1 : Clause :=
  clause 12502 "13.4.1" "0fee1a28d574665c" [
    express .minor .duty .provider [.«接受监护指导», .«合理学习网络», .«避免沉迷», .«养成良好习惯»]
      { required := [.«青少年使用»] }]
    (sources := [12485])

-- 13.4.2 · 网络文明
def art13_4_2 : Clause :=
  clause 12578 "13.4.2" "c631030f168699cd" [
    express .minor .duty .provider [.«遵守青年网络公约»]
      { required := [.«青少年使用»] }]
    (sources := [12485])
    (needs := ["全国青少年网络文明公约"])

-- 13.4.2(1) · 网上学习
def art13_4_2_1 : Clause :=
  clause 12609 "13.4.2(1)" "310ee11307810c96" [
    express .minor .duty .provider [.«网上学习»]
      { required := [.«青少年使用»] },
    express .minor .ban .provider [.«浏览不良信息»]
      { required := [.«青少年使用»] }]
    (sources := [12578])

-- 13.4.2(2) · 诚实友好交流
def art13_4_2_2 : Clause :=
  clause 12629 "13.4.2(2)" "f6d5869718fa0e06" [
    express .minor .duty .provider [.«诚实友好交流»]
      { required := [.«青少年使用»] },
    express .minor .ban .provider [.«侮辱欺诈他人»]
      { required := [.«青少年使用»] }]
    (sources := [12578])

-- 13.4.2(3) · 增强自护
def art13_4_2_3 : Clause :=
  clause 12649 "13.4.2(3)" "ad81ae8447cdac35" [
    express .minor .duty .provider [.«增强自护»]
      { required := [.«青少年使用»] },
    express .minor .ban .provider [.«随意约见网友»]
      { required := [.«青少年使用»] }]
    (sources := [12578])

-- 13.4.2(4) · 维护网络安全
def art13_4_2_4 : Clause :=
  clause 12669 "13.4.2(4)" "95bb1cff0dbb39ff" [
    express .minor .duty .provider [.«维护网络安全»]
      { required := [.«青少年使用»] },
    express .minor .ban .provider [.«破坏网络秩序»]
      { required := [.«青少年使用»] }]
    (sources := [12578])

-- 13.4.2(5) · 有益身心健康
def art13_4_2_5 : Clause :=
  clause 12689 "13.4.2(5)" "bc2fa151c9b165ce" [
    express .minor .duty .provider [.«有益身心健康»]
      { required := [.«青少年使用»] },
    express .minor .ban .provider [.«沉溺网络»]
      { required := [.«青少年使用»] }]
    (sources := [12578])

-- 13.5 · 未成年人素材
def art13_5 : Clause :=
  clause 12709 "13.5" "4838618f11c100d3" [
    express .user .duty .provider [.«遵守涉未成年人内容规范»],
    express .user .advice .provider [.«谨慎发布»]
      { required := [.«拟发布未成年人素材»] },
    express .user .effect .provider [.«视为获得权利人展示同意»]
      { required := [.«发布未成年人素材»] },
    express .provider .permission .user [.«依约使用处理涉未成年人内容»]
      { required := [.«发布未成年人素材»] }]
    (needs := ["涉未成年人内容管理规范"])

-- 14.1 · 法律及可分性
def art14_1 : Clause :=
  clause 12856 "14.1" "1818e4626982d777" [
    express .parties .effect .user [.«适用中国法»],
    express .parties .duty .user [.«合法范围尽量按原意解释适用»]
      { required := [.«抵触法律而无效或不可执行»] },
    express .parties .effect .user [.«其余条款继续有效»]
      { required := [.«抵触法律而无效或不可执行»] }]

-- 14.2 · 争议提交
def art14_2 : Clause :=
  clause 12992 "14.2" "f6e069812055cb31" [
    express .parties .effect .user [.«签订地北京海淀»],
    express .parties .effort .user [.«友好协商»]
      { required := [.«双方争议»] },
    express .parties .duty .user [.«签订地有管辖权法院诉讼»]
      { required := [.«双方争议», .«协商不成»] }]

-- 14.3 · 修订与通知
def art14_3 : Clause :=
  clause 13080 "14.3" "d05bd0d699514a83" [
    express .provider .effect .user [.«适时修订»]
      { alternatives := [.«提升服务需要», .«法律政策调整», .«技术功能变化等»] },
    express .provider .effect .user [.«修订纳入协议»]
      { required := [.«协议修订»] },
    express .provider .duty .user [.«端内发布新版»]
      { required := [.«协议更新»] },
    express .provider .duty .user [.«官网公告或适当提醒»]
      { required := [.«协议更新», .«提醒条件具备»] },
    express .user .permission .provider [.«官网首页查阅», .«软件设置查阅»],
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«协议更新», .«继续使用»] }]

-- 14.3@13307 · 异议与接受
def paragraph_13307 : Clause :=
  clause 13307 "14.3@13307" "b5930546e98bf3c2" [
    express .user .duty .provider [.«立即停止登录», .«立即停止使用»]
      { required := [.«对修订有异议»] },
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«协议更新»],
        alternatives := [.«继续登录», .«继续使用»] }]
    (sources := [13080])

-- 14.4 · 运营变更
def art14_4 : Clause :=
  clause 13389 "14.4" "cb9d59b248532a45" [
    express .provider .power .user [.«指定关联控制继承或认可第三方运营»]
      { required := [.«服务运营需要»] },
    express .provider .possibility .user [.«由其他指定公司提供特定服务»],
    express .user .effect .provider [.«相关权义亦受协议约束»]
      { required := [.«知晓且接受相关服务»] },
    express .provider .duty .user [.«要求第三方依法保护权益»]
      { required := [.«指定第三方提供服务»] }]

-- 14.5 · 标题效力
def art14_5 : Clause :=
  clause 13585 "14.5" "493cbb9ae7002b87" [
    express .parties .effect .user [.«标题不影响解释»]]

-- 14.6 · 双方独立
def art14_6 : Clause :=
  clause 13627 "14.6" "988f6c60a8cfd557" [
    express .parties .effect .user [.«主体独立», .«无代理», .«无合伙合营», .«无雇佣»],
    express .provider .disclaimer .user [.«明示或默示担保及条件»]]

def minorsAndLaw : List Clause := [
  art13_1,
  art13_2,
  art13_3,
  art13_4,
  art13_4_1,
  art13_4_2,
  art13_4_2_1,
  art13_4_2_2,
  art13_4_2_3,
  art13_4_2_4,
  art13_4_2_5,
  art13_5,
  art14_1,
  art14_2,
  art14_3,
  paragraph_13307,
  art14_4,
  art14_5,
  art14_6]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
