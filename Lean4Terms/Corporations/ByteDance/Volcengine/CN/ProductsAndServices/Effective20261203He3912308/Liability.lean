import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 10.1 · 及时配合处理
def art10_1 : Clause :=
  clause 9234 "10.1" "dc29fa5d1583fbd2" [
    express .provider .duty .user [.«及时配合处理»]
      { required := [.«列明原因中断»] },
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«列明原因中断»] }]

-- 10.1(1) · 列明原因中断
def art10_1_1 : Clause :=
  clause 9315 "10.1(1)" "377526b270410e91" [
    express .provider .effect .user [.«列明原因中断»]
      { required := [.«不可抗力致中断»],
        excluded := [.«内部劳资纠纷»] }]
    (sources := [9234])

-- 10.1(2) · 列明原因中断
def art10_1_2 : Clause :=
  clause 9392 "10.1(2)" "dfa6d1871ea5a0be" [
    express .provider .effect .user [.«列明原因中断»]
      { required := [.«基础运营商致中断»] }]
    (sources := [9234])

-- 10.1(3) · 列明原因中断
def art10_1_3 : Clause :=
  clause 9462 "10.1(3)" "2d76937252a6c732" [
    express .provider .effect .user [.«列明原因中断»]
      { required := [.«网络安全事故致中断»] }]
    (sources := [9234])

-- 10.1(4) · 列明原因中断
def art10_1_4 : Clause :=
  clause 9499 "10.1(4)" "75ed27d4f351e016" [
    express .provider .effect .user [.«列明原因中断»]
      { required := [.«约定外使用致中断»] }]
    (sources := [9234])

-- 10.1(5) · 列明原因中断
def art10_1_5 : Clause :=
  clause 9525 "10.1(5)" "d9fe7889d9022910" [
    express .provider .effect .user [.«列明原因中断»]
      { alternatives := [.«误操作致中断», .«用户或第三方资源故障致中断»] }]
    (sources := [9234])

-- 10.1(6) · 列明原因中断
def art10_1_6 : Clause :=
  clause 9567 "10.1(6)" "aeb8f6a2b98a115a" [
    express .provider .effect .user [.«列明原因中断»]
      { alternatives := [.«非归责中断», .«不可控或不可预见中断»] }]
    (sources := [9234])

-- 10.2 · 无瑕疵
def art10_2 : Clause :=
  clause 9605 "10.2" "fd977d0665171053" [
    express .provider .disclaimer .user [.«无瑕疵»],
    express .provider .duty .user [.«持续改进»],
    express .provider .effort .user [.«服务连续性», .«服务安全性»]]

-- 10.2(1) · 不中断
def art10_2_1 : Clause :=
  clause 9723 "10.2(1)" "91fb9b15c9aa0df0" [
    express .provider .disclaimer .user [.«不中断», .«即时性», .«安全性», .«无错误»]]
    (sources := [9605])

-- 10.2(2) · 满足全部要求
def art10_2_2 : Clause :=
  clause 9752 "10.2(2)" "23be3f58ec51a9fc" [
    express .provider .disclaimer .user [.«满足全部要求»]]
    (sources := [9605])

-- 10.2(3) · 纠正全部缺陷
def art10_2_3 : Clause :=
  clause 9777 "10.2(3)" "9e3db61a023e8e7f" [
    express .provider .disclaimer .user [.«纠正全部缺陷»]]
    (sources := [9605])

-- 10.2(4) · 兼容其他环境
def art10_2_4 : Clause :=
  clause 9811 "10.2(4)" "4d456278f64f8ed0" [
    express .provider .disclaimer .user [.«兼容其他环境»]]
    (sources := [9605])

-- 10.2(5) · 免受安全事故影响
def art10_2_5 : Clause :=
  clause 9855 "10.2(5)" "95f1e5f235455ed4" [
    express .provider .disclaimer .user [.«免受安全事故影响»]]
    (sources := [9605])

-- 10.2(6) · 不可控或不可预见情况
def art10_2_6 : Clause :=
  clause 9894 "10.2(6)" "ee35dccf05d1692d" [
    express .provider .disclaimer .user [.«不可控或不可预见情况»]]
    (sources := [9605])

-- 10.3 · 受影响部分违约责任
def art10_3 : Clause :=
  clause 9918 "10.3" "78bc8c16f7d950dd" [
    express .parties .disclaimer .provider [.«受影响部分违约责任»]
      { required := [.«不可控事由导致违约»] },
    express .parties .effort .provider [.«及时通知»]
      { required := [.«不可控事由导致违约»] },
    express .parties .disclaimer .provider [.«终止违约责任»]
      { required := [.«主要义务受阻至少三十日», .«因此终止», .«终止语义成立»] }]
    (needs := ["不完整终止条件待核"])

-- 10.4 · 间接偶然特殊惩罚性损失
def art10_4 : Clause :=
  clause 10073 "10.4" "1b50bb9891a7d1c3" [
    express .parties .disclaimer .provider [.«间接偶然特殊惩罚性损失»]
      { excluded := [.«另有书面约定», .«违反数据保密或知识产权»] }]

-- 11.1 · 限制功能
def art11_1 : Clause :=
  clause 10204 "11.1" "741e10ab60e32d73" [
    express .provider .power .user [.«限制功能»]
      { required := [.«用户违约», .«合理必要»] },
    express .provider .power .user [.«暂停服务», .«中止服务», .«终止服务», .«终止协议», .«追究违约责任»]
      { required := [.«用户违约»] },
    express .user .duty .provider [.«自行处理索赔»]
      { required := [.«用户违约», .«第三方投诉索赔»] },
    express .user .liability .provider [.«承担索赔责任»]
      { required := [.«用户违约», .«第三方投诉索赔»] }]

-- 11.2 · 继续付款
def art11_2 : Clause :=
  clause 10373 "11.2" "f73a1b5399e305c9" [
    express .user .duty .provider [.«继续付款», .«每日支付未付费万分之五»]
      { required := [.«逾期付款»] },
    express .provider .power .user [.«单方解除»]
      { required := [.«逾期超过三十工作日»] }]

-- 11.3 · 全额赔偿损失
def art11_3 : Clause :=
  clause 10482 "11.3" "618e392eaff17018" [
    express .user .duty .provider [.«全额赔偿损失»]
      { required := [.«用户违约», .«公司损失»] }]

-- 11.4 · 减轻损失
def art11_4 : Clause :=
  clause 10607 "11.4" "0bd3b74e023a2ff8" [
    express .provider .effort .user [.«减轻损失»]
      { required := [.«用户经济损失»],
        alternatives := [.«平台违约», .«不符合强制标准», .«违规处理数据»] },
    express .provider .duty .user [.«赔偿经济损失»]
      { required := [.«用户经济损失», .«未合理减损»],
        alternatives := [.«平台违约», .«不符合强制标准», .«违规处理数据»] }]

-- 11.5 · 赔偿上限为确定损失前十二个月相关实收
def art11_5 : Clause :=
  clause 10719 "11.5" "38a18e9f64eeeeec" [
    express .provider .effect .user [.«赔偿上限为确定损失前十二个月相关实收»]
      { required := [.«赔偿责任»] }]

def liability : List Clause := [
    art10_1,
    art10_1_1,
    art10_1_2,
    art10_1_3,
    art10_1_4,
    art10_1_5,
    art10_1_6,
    art10_2,
    art10_2_1,
    art10_2_2,
    art10_2_3,
    art10_2_4,
    art10_2_5,
    art10_2_6,
    art10_3,
    art10_4,
    art11_1,
    art11_2,
    art11_3,
    art11_4,
    art11_5]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
