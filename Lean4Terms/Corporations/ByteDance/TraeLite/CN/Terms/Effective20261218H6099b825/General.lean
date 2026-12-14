import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 19.1 · 法律适用
def art19_1 : Clause :=
  clause 17793 "19.1" "7a7d4ee533484f1a" [
    express .parties .effect .user [.«适用中国法»],
    express .parties .duty .user [.«合法范围内尽量依原目的解释»]
      { required := [.«抵触中国法致无效或不可执行»] },
    express .parties .effect .user [.«其他条款继续有效»]
      { required := [.«抵触中国法致无效或不可执行»] }]

-- 19.1@17939 · 管辖
def paragraph_17939 : Clause :=
  clause 17939 "19.1@17939" "7d6d894fb00e49c5" [
    express .parties .effect .user [.«签订地北京海淀»],
    express .parties .effort .user [.«友好协商»]
      { required := [.«争议»] },
    express .parties .duty .user [.«签订地法院诉讼»]
      { required := [.«争议», .«协商不成»] }]

-- 19.2 · 开源许可
def art19_2 : Clause :=
  clause 18018 "19.2" "d3741296c25df181" [
    express .provider .effect .user [.«包含开源或其他许可软件»],
    express .provider .possibility .user [.«许可条款覆盖部分协议»],
    express .user .advice .provider [.«阅读许可证声明及开源声明»]]
    (needs := ["许可证声明", "开源软件声明"])

-- 19.3 · 完整协议
def art19_3 : Clause :=
  clause 18099 "19.3" "548ee0289ab85e2c" [
    express .parties .effect .user [.«纳入现有未来及修订文件», .«替代先前协议», .«约束双方及继受人»]]
    (needs := ["相关公约政策指南文件"])

-- 19.4 · 转让
def art19_4 : Clause :=
  clause 18225 "19.4" "38e21a4fe3e49b80" [
    express .user .ban .provider [.«转让协议»],
    express .provider .ban .user [.«转让协议»]
      { excluded := [.«向关联公司转让», .«并购或实质全部资产出售»] },
    express .provider .permission .user [.«转让协议», .«转让协议权利义务»]
      { alternatives := [.«向关联公司转让», .«并购或实质全部资产出售»] }]

-- 19.5 · 运营变更
def art19_5 : Clause :=
  clause 18311 "19.5" "18aa76d811af3e35" [
    express .provider .power .user [.«单方指定运营方»]
      { required := [.«服务或运营需要»] },
    express .provider .possibility .user [.«由关联控制继承或认可公司提供»],
    express .user .effect .provider [.«视为关系受协议约束»]
      { required := [.«接受指定方服务»] }]

-- 19.6 · 年龄确认
def art19_6 : Clause :=
  clause 18468 "19.6" "03aca79ead918f83" [
    express .user .effect .provider [.«确认已满十八岁»]
      { required := [.«使用»] },
    express .minor .duty .provider [.«监护人陪同阅读理解», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 19.7 · 不放弃
def art19_7 : Clause :=
  clause 18583 "19.7" "81528aa03b441ea6" [
    express .provider .effect .user [.«不构成放弃»]
      { required := [.«未坚持或执行条款»] }]

-- 19.8 · 安全
def art19_8 : Clause :=
  clause 18629 "19.8" "152a4bf7f0b17af3" [
    express .provider .disclaimer .user [.«安全无错无病毒»],
    express .user .duty .provider [.«合理适当安全措施», .«配置访问环境», .«使用自有防病毒软件»]]

-- 19.9 · 可分割性
def art19_9 : Clause :=
  clause 18740 "19.9" "5564c045db7789f4" [
    express .parties .effect .user [.«删除无效规定», .«其他条款继续有效»]
      { required := [.«法院认定无效»] }]

-- 19.10 · 标题
def art19_10 : Clause :=
  clause 18819 "19.10" "c3f1e31061dd86bf" [
    express .parties .effect .user [.«标题不影响含义解释»]]

-- 19.11 · 主体
def art19_11 : Clause :=
  clause 18862 "19.11" "93e74365274a2fd2" [
    express .parties .effect .user [.«主体独立», .«不构成代理合伙合营雇佣»],
    express .provider .disclaimer .user [.«明示或默示担保»]]

def general : List Clause := [
  art19_1,
  paragraph_17939,
  art19_2,
  art19_3,
  art19_4,
  art19_5,
  art19_6,
  art19_7,
  art19_8,
  art19_9,
  art19_10,
  art19_11]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
