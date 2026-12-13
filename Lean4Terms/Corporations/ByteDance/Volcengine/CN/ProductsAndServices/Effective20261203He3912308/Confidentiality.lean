import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 8.1 · 保密范围含技术商业财务及交易谈判事实
def art8_1 : Clause :=
  clause 8436 "8.1" "c62996067770989c" [
    express .parties .effect .provider [.«保密范围含技术商业财务及交易谈判事实»]
      { required := [.«签约或履约知悉»] }]

-- 8.2 · 保守秘密
def art8_2 : Clause :=
  clause 8606 "8.2" "9a366801080a8aad" [
    express .parties .duty .provider [.«保守秘密», .«限制接触人员», .«要求员工保密»]
      { required := [.«获悉保密信息»] },
    express .parties .ban .provider [.«对外泄露», .«对外披露», .«对外转让»]
      { required := [.«获悉保密信息»],
        excluded := [.«法定监管强制», .«合理内部及顾问知悉»] }]
    (sources := [8436])

-- 8.3 · 防止泄密
def art8_3 : Clause :=
  clause 8763 "8.3" "e8d75bbca351a439" [
    express .parties .effort .provider [.«防止泄密»]
      { required := [.«获悉保密信息»] },
    express .provider .permission .user [.«提及客户关系»]]
    (sources := [8436, 8606])

-- 8.4 · 合作合理减损
def art8_4 : Clause :=
  clause 8852 "8.4" "e3e896b1ed967506" [
    express .parties .duty .provider [.«合作合理减损»]
      { required := [.«保密信息泄露»] },
    express .parties .duty .provider [.«全额赔偿损失»]
      { required := [.«违反保密义务», .«致对方损失»] }]

-- 9.1 · 遵守贸易管制
def art9_1 : Clause :=
  clause 8941 "9.1" "2375161bd733d9f0" [
    express .parties .duty .provider [.«遵守贸易管制»]
      { required := [.«合作中»] },
    express .user .ban .provider [.«受限用途»]]

-- 9.2 · 协同解决或协商解除
def art9_2 : Clause :=
  clause 9055 "9.2" "090913c7a7bf20a3" [
    express .parties .duty .provider [.«协同解决或协商解除»]
      { required := [.«贸易合规阻碍履行»] }]

-- 9.3 · 停止履行相关义务
def art9_3 : Clause :=
  clause 9122 "9.3" "e8f99903f5281d3c" [
    express .parties .power .provider [.«停止履行相关义务»]
      { required := [.«对方违规导致继续履行违法»] },
    express .parties .duty .provider [.«全额赔偿损失»]
      { required := [.«自身贸易违规», .«对方受损»] }]

def confidentiality : List Clause := [
    art8_1,
    art8_2,
    art8_3,
    art8_4,
    art9_1,
    art9_2,
    art9_3]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
