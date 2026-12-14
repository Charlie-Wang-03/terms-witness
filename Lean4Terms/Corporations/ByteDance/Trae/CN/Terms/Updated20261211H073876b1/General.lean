import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- 17.1 · 法律适用
def art17_1 : Clause :=
  clause 12761 "17.1" "a2daa6423f7b7099" [
    express .parties .effect .user [.«适用中国法»],
    express .parties .duty .user [.«合法范围内尽量依原目的解释»]
      { required := [.«抵触中国法致无效或不可执行»] },
    express .parties .effect .user [.«其他条款继续有效»]
      { required := [.«抵触中国法致无效或不可执行»] }]

-- 17.1@12908 · 管辖
def paragraph_12908 : Clause :=
  clause 12908 "17.1@12908" "7d6d894fb00e49c5" [
    express .parties .effect .user [.«签订地北京海淀»],
    express .parties .effort .user [.«友好协商»]
      { required := [.«争议»] },
    express .parties .duty .user [.«签订地法院诉讼»]
      { required := [.«争议», .«协商不成»] }]

-- 17.2 · 完整协议
def art17_2 : Clause :=
  clause 12987 "17.2" "3d200e12e84500fe" [
    express .parties .effect .user [.«纳入现有未来及修订文件», .«替代先前协议», .«约束双方及继受人»]]
    (needs := ["相关公约政策指南文件"])

-- 17.3 · 转让
def art17_3 : Clause :=
  clause 13113 "17.3" "fe3f8e2b8fa5cbb6" [
    express .user .ban .provider [.«转让协议»],
    express .provider .ban .user [.«转让协议»]
      { excluded := [.«向关联公司转让», .«并购或实质全部资产出售»] },
    express .provider .permission .user [.«转让协议», .«转让协议权利义务»]
      { alternatives := [.«向关联公司转让», .«并购或实质全部资产出售»] }]

-- 17.4 · 运营变更
def art17_4 : Clause :=
  clause 13202 "17.4" "3c5c51b7618efea1" [
    express .provider .power .user [.«单方指定运营方»]
      { required := [.«服务或运营需要»] },
    express .provider .possibility .user [.«由关联控制继承或认可公司提供»],
    express .user .effect .provider [.«视为关系受协议约束»]
      { required := [.«接受指定方服务»] }]

-- 17.5 · 年龄确认
def art17_5 : Clause :=
  clause 13359 "17.5" "d3d2ad313241ff30" [
    express .user .effect .provider [.«确认已满十八岁»]
      { required := [.«使用»] },
    express .minor .duty .provider [.«监护人陪同阅读理解», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 17.6 · 不放弃
def art17_6 : Clause :=
  clause 13474 "17.6" "26a1b62af35a8541" [
    express .provider .effect .user [.«不构成放弃»]
      { required := [.«未坚持或执行条款»] }]

-- 17.7 · 安全
def art17_7 : Clause :=
  clause 13520 "17.7" "04f358ae00597387" [
    express .provider .disclaimer .user [.«安全无错无病毒»],
    express .user .duty .provider [.«合理适当安全措施», .«配置访问环境», .«使用自有防病毒软件»]]

-- 17.8 · 可分割性
def art17_8 : Clause :=
  clause 13631 "17.8" "52094a78f5ac728f" [
    express .parties .effect .user [.«删除无效规定», .«其他条款继续有效»]
      { required := [.«法院认定无效»] }]

-- 17.9 · 标题
def art17_9 : Clause :=
  clause 13710 "17.9" "878379405b4bc53a" [
    express .parties .effect .user [.«标题不影响含义解释»]]

-- 17.10 · 主体
def art17_10 : Clause :=
  clause 13752 "17.10" "50fb49f548649bca" [
    express .parties .effect .user [.«主体独立», .«不构成代理合伙合营雇佣»],
    express .provider .disclaimer .user [.«明示或默示担保»]]

def general : List Clause := [
  art17_1,
  paragraph_12908,
  art17_2,
  art17_3,
  art17_4,
  art17_5,
  art17_6,
  art17_7,
  art17_8,
  art17_9,
  art17_10]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
