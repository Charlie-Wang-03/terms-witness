import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 20.1 · 法律适用
def art20_1 : Clause :=
  clause 16874 "20.1" "b8b64487d75a3c18" [
    express .parties .effect .user [.«适用中国法»],
    express .parties .duty .user [.«合法范围内尽量依原目的解释»]
      { required := [.«抵触中国法致无效或不可执行»] },
    express .parties .effect .user [.«其他条款继续有效»]
      { required := [.«抵触中国法致无效或不可执行»] }]

-- 20.1@17021 · 管辖
def paragraph_17021 : Clause :=
  clause 17021 "20.1@17021" "7d6d894fb00e49c5" [
    express .parties .effect .user [.«签订地北京海淀»],
    express .parties .effort .user [.«友好协商»]
      { required := [.«争议»] },
    express .parties .duty .user [.«签订地法院诉讼»]
      { required := [.«争议», .«协商不成»] }]

-- 20.2 · 开源许可
def art20_2 : Clause :=
  clause 17100 "20.2" "43663cedafb5e5cd" [
    express .provider .effect .user [.«包含开源或其他许可软件»],
    express .provider .possibility .user [.«许可条款覆盖部分协议»],
    express .user .advice .provider [.«阅读许可证声明»]]
    (needs := ["许可证声明"])

-- 20.3 · 完整协议
def art20_3 : Clause :=
  clause 17176 "20.3" "83b1024c90b72fd7" [
    express .parties .effect .user [.«纳入现有未来及修订文件», .«替代先前协议», .«约束双方及继受人»]]
    (needs := ["相关公约政策指南文件"])

-- 20.4 · 转让
def art20_4 : Clause :=
  clause 17302 "20.4" "fd9d34d65f727956" [
    express .user .ban .provider [.«转让协议»],
    express .provider .ban .user [.«转让协议»]
      { excluded := [.«向关联公司转让», .«并购或实质全部资产出售»] },
    express .provider .permission .user [.«转让协议», .«转让协议权利义务»]
      { alternatives := [.«向关联公司转让», .«并购或实质全部资产出售»] }]

-- 20.5 · 运营变更
def art20_5 : Clause :=
  clause 17391 "20.5" "2e9d343a4e2581ce" [
    express .provider .power .user [.«单方指定运营方»]
      { required := [.«服务或运营需要»] },
    express .provider .possibility .user [.«由关联控制继承或认可公司提供»],
    express .user .effect .provider [.«视为关系受协议约束»]
      { required := [.«接受指定方服务»] }]

-- 20.6 · 年龄确认
def art20_6 : Clause :=
  clause 17548 "20.6" "55ebdcade6ecfb6c" [
    express .user .effect .provider [.«确认已满十八岁»]
      { required := [.«使用»] },
    express .minor .duty .provider [.«监护人陪同阅读理解», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 20.7 · 不放弃
def art20_7 : Clause :=
  clause 17663 "20.7" "706c77910a1d8eb7" [
    express .provider .effect .user [.«不构成放弃»]
      { required := [.«未坚持或执行条款»] }]

-- 20.8 · 安全
def art20_8 : Clause :=
  clause 17710 "20.8" "4569d3e744e3ef0e" [
    express .provider .disclaimer .user [.«安全无错无病毒»],
    express .user .duty .provider [.«合理适当安全措施», .«配置访问环境», .«使用自有防病毒软件»]]

-- 20.9 · 可分割性
def art20_9 : Clause :=
  clause 17821 "20.9" "7e75d57560ddaace" [
    express .parties .effect .user [.«删除无效规定», .«其他条款继续有效»]
      { required := [.«法院认定无效»] }]

-- 20.10 · 标题
def art20_10 : Clause :=
  clause 17901 "20.10" "a007f7269baf45fb" [
    express .parties .effect .user [.«标题不影响含义解释»]]

-- 20.11 · 主体
def art20_11 : Clause :=
  clause 17944 "20.11" "b3a0f4c2bfde8e58" [
    express .parties .effect .user [.«主体独立», .«不构成代理合伙合营雇佣»],
    express .provider .disclaimer .user [.«明示或默示担保»]]

def general : List Clause := [
  art20_1,
  paragraph_17021,
  art20_2,
  art20_3,
  art20_4,
  art20_5,
  art20_6,
  art20_7,
  art20_8,
  art20_9,
  art20_10,
  art20_11]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
