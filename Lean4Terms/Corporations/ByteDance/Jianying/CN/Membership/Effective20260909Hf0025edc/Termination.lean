import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 8.1 · 中止终止情形引导
def art8_1 : Clause :=
  clause 10721 "8.1" "d70eb9d20396233d" []
    (reason := "中止终止情形引导")

-- 8.1(1) · 付费服务中止或终止
def art8_1_1 : Clause :=
  clause 10748 "8.1(1)" "c61e7984392ae513" [
    express .user .effect .provider [.«付费服务中止或终止»]
      { alternatives := [.«主动中止终止», .«到期未续费», .«已注销»] }]
    (sources := [10721])

-- 8.1(2) · 付费服务中止或终止
def art8_1_2 : Clause :=
  clause 10802 "8.1(2)" "8d7379dafb46499a" [
    express .user .effect .provider [.«付费服务中止或终止»]
      { required := [.«违约致平台中止终止»] }]
    (sources := [10721])

-- 8.1(3) · 付费服务中止或终止
def art8_1_3 : Clause :=
  clause 10832 "8.1(3)" "18e6155297f62f5f" [
    express .user .effect .provider [.«付费服务中止或终止»]
      { required := [.«监管或不可抗力致中止终止»] }]
    (sources := [10721])

-- 8.1(4) · 付费服务中止或终止
def art8_1_4 : Clause :=
  clause 10876 "8.1(4)" "06325f0dfb1c29d1" [
    express .user .effect .provider [.«付费服务中止或终止»]
      { required := [.«其他法定中止终止»] }]
    (sources := [10721])

-- 8.2 · 确保收到特别通知
def art8_2 : Clause :=
  clause 10902 "8.2" "9cc08860222dfca6" [
    express .provider .power .user [.«确保收到特别通知»]
      { required := [.«付费服务中止或终止»] },
    express .provider .noDuty .user [.«确保收到特别通知»]
      { required := [.«付费服务中止或终止»] },
    express .user .permission .provider [.«联系客服»]
      { required := [.«无法正常使用»] }]

-- 8.3 · 后果共用中止终止条件
def art8_3 : Clause :=
  clause 10964 "8.3" "d659ebcd0ac098fd" []
    (sources := [10721])
    (reason := "后果共用中止终止条件")

-- 8.3.1 · 向用户及第三方承担责任
def art8_3_1 : Clause :=
  clause 10989 "8.3.1" "acc05387dbe50d66" [
    express .provider .disclaimer .user [.«向用户及第三方承担责任»]
      { required := [.«付费服务中止或终止»],
        excluded := [.«法定责任»] }]
    (sources := [10964])

-- 8.3.2 · 不予退费
def art8_3_2 : Clause :=
  clause 11024 "8.3.2" "e3bffccc73957ef0" [
    express .provider .effect .user [.«不予退费»]
      { required := [.«付费服务中止或终止»],
        excluded := [.«协议特别约定»] }]
    (sources := [10964])

-- 8.3.3 · 确保保留用户数据
def art8_3_3 : Clause :=
  clause 11052 "8.3.3" "5dac3096d0d8e460" [
    express .provider .power .user [.«确保保留用户数据»]
      { required := [.«付费服务中止或终止»] },
    express .provider .noDuty .user [.«确保保留用户数据»]
      { required := [.«付费服务中止或终止»] }]
    (sources := [10964])

-- 8.4 · 无权要求继续服务
def art8_4 : Clause :=
  clause 11091 "8.4" "7e915287bc4f1622" [
    express .user .effect .provider [.«无权要求继续服务», .«终止前权利义务存续»]
      { required := [.«付费服务终止»] },
    express .user .duty .provider [.«赔偿损失费用»]
      { required := [.«用户原因致平台被索赔处罚等»] }]

-- 9.1 · 承担第三方索赔
def art9_1 : Clause :=
  clause 11241 "9.1" "e266c8cfcc13b84c" [
    express .user .liability .provider [.«承担第三方索赔»]
      { required := [.«违规致索赔»] },
    express .user .duty .provider [.«赔偿损失费用»]
      { required := [.«违规致公司损失»] }]

-- 9.2 · 遵守法律
def art9_2 : Clause :=
  clause 11338 "9.2" "218738ca52745088" [
    express .user .duty .provider [.«遵守法律», .«遵守公序良俗»]
      { required := [.«使用付费服务»] },
    express .user .ban .provider [.«危害网络安全», .«危害国家安全», .«宣扬恐怖极端民族仇恨», .«传播暴力色情», .«传播扰序虚假信息», .«犯罪活动», .«侵犯他人权益»]
      { required := [.«使用付费服务»] },
    express .provider .power .user [.«采取管理措施»]
      { required := [.«发现付费违规»] }]

-- 9.2.1 · 警示
def art9_2_1 : Clause :=
  clause 11587 "9.2.1" "aec09383fe4a6b70" [
    express .provider .power .user [.«警示», .«要求整改»]
      { required := [.«发现付费违规»] }]
    (sources := [11338])

-- 9.2.2 · 拒绝开通
def art9_2_2 : Clause :=
  clause 11614 "9.2.2" "dccf86f27c763970" [
    express .provider .power .user [.«拒绝开通», .«无预警立即终止»]
      { required := [.«发现付费违规»] },
    express .provider .noDuty .user [.«退费»]
      { required := [.«发现付费违规», .«已立即终止»] }]
    (sources := [11338])

-- 9.2.3 · 限制账号功能
def art9_2_3 : Clause :=
  clause 11664 "9.2.3" "0ff7de42a6536b8f" [
    express .provider .power .user [.«限制账号功能», .«冻结全部或部分权限»]
      { required := [.«发现付费违规»] }]
    (sources := [11338])

-- 9.2.4 · 暂时冻结
def art9_2_4 : Clause :=
  clause 11694 "9.2.4" "4320f5e57b2e40b5" [
    express .provider .power .user [.«暂时冻结», .«永久封禁冻结»]
      { required := [.«发现付费违规»] }]
    (sources := [11338])

-- 9.2.5 · 限制购买使用
def art9_2_5 : Clause :=
  clause 11723 "9.2.5" "2590f69422838947" [
    express .provider .power .user [.«限制购买使用», .«禁止购买使用»]
      { required := [.«发现付费违规»] }]
    (sources := [11338])

-- 9.2.5@11754 · 要求赔偿
def art9_2_5_11754 : Clause :=
  clause 11754 "9.2.5@11754" "8aa65005f9301f32" [
    express .provider .power .user [.«要求赔偿»]
      { required := [.«用户行为致损»] }]
    (sources := [11338])

-- 9.3 · 保存账号信息
def art9_3 : Clause :=
  clause 11836 "9.3" "dc7a26092b8ca5b8" [
    express .provider .power .user [.«保存账号信息», .«报告主管部门»]
      { required := [.«违法违规犯罪»] }]

def termination : List Clause := [
    art8_1,
    art8_1_1,
    art8_1_2,
    art8_1_3,
    art8_1_4,
    art8_2,
    art8_3,
    art8_3_1,
    art8_3_2,
    art8_3_3,
    art8_4,
    art9_1,
    art9_2,
    art9_2_1,
    art9_2_2,
    art9_2_3,
    art9_2_4,
    art9_2_5,
    art9_2_5_11754,
    art9_3]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
