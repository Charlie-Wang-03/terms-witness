import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- 7.1 · 及时配合解决
def art7_1 : Clause :=
  clause 10152 "7.1" "d2058f40f78bdfb0" [
    express .provider .duty .user [.«及时配合解决»]
      { required := [.«约定中断»] },
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«约定中断»] }]

-- 7.1(1) · 约定中断
def art7_1_1 : Clause :=
  clause 10229 "7.1(1)" "0ee9c59f3360e811" [
    express .provider .effect .user [.«约定中断»]
      { required := [.«不可抗力致中断»],
        excluded := [.«内部劳资纠纷»] }]
    (sources := [10152])

-- 7.1(2) · 约定中断
def art7_1_2 : Clause :=
  clause 10306 "7.1(2)" "3d7e048ddf5c92d5" [
    express .provider .effect .user [.«约定中断»]
      { required := [.«基础运营商致中断»] }]
    (sources := [10152])

-- 7.1(3) · 约定中断
def art7_1_3 : Clause :=
  clause 10376 "7.1(3)" "b9f4929b5859ff8d" [
    express .provider .effect .user [.«约定中断»]
      { required := [.«网络安全事故致中断»] }]
    (sources := [10152])

-- 7.1(4) · 约定中断
def art7_1_4 : Clause :=
  clause 10413 "7.1(4)" "dd129dd3ffc051f9" [
    express .provider .effect .user [.«约定中断»]
      { required := [.«约定外使用致中断»] }]
    (sources := [10152])

-- 7.1(5) · 约定中断
def art7_1_5 : Clause :=
  clause 10451 "7.1(5)" "eb580a9bb2d5d258" [
    express .provider .effect .user [.«约定中断»]
      { alternatives := [.«操作不当致中断», .«用户资源故障致中断»] }]
    (sources := [10152])

-- 7.1(6) · 约定中断
def art7_1_6 : Clause :=
  clause 10493 "7.1(6)" "f7b39e4f1043c64f" [
    express .provider .effect .user [.«约定中断»]
      { alternatives := [.«不可归责中断», .«无法控制或预见中断»] }]
    (sources := [10152])

-- 7.2 · 按现状提供服务
def art7_2 : Clause :=
  clause 10527 "7.2" "23a7c739989a155a" [
    express .provider .effect .user [.«按现状提供服务»],
    express .provider .effort .user [.«保障连贯及安全»],
    express .provider .disclaimer .user [.«第三方产品问题»]]

-- 7.2(1) · 保证连续即时安全无错
def art7_2_1 : Clause :=
  clause 10659 "7.2(1)" "58784424e8da6af3" [
    express .provider .disclaimer .user [.«保证连续即时安全无错»]]
    (sources := [10527])

-- 7.2(2) · 保证满足需求
def art7_2_2 : Clause :=
  clause 10689 "7.2(2)" "35848a3fbc15df79" [
    express .provider .disclaimer .user [.«保证满足需求»]]
    (sources := [10527])

-- 7.2(3) · 保证修正全部缺陷
def art7_2_3 : Clause :=
  clause 10719 "7.2(3)" "83bc0ef0bd25274b" [
    express .provider .disclaimer .user [.«保证修正全部缺陷»]]
    (sources := [10527])

-- 7.2(4) · 保证兼容
def art7_2_4 : Clause :=
  clause 10745 "7.2(4)" "7fb5b474afc2f8ea" [
    express .provider .disclaimer .user [.«保证兼容»]]
    (sources := [10527])

-- 7.2(5) · 保证免受攻击
def art7_2_5 : Clause :=
  clause 10789 "7.2(5)" "cb947e2b376c0a89" [
    express .provider .disclaimer .user [.«保证免受攻击»]]
    (sources := [10527])

-- 7.2(6) · 保证其他不可控事项
def art7_2_6 : Clause :=
  clause 10817 "7.2(6)" "117d33f5e4bf0858" [
    express .provider .disclaimer .user [.«保证其他不可控事项»]]
    (sources := [10527])

-- 7.3 · 认可或证实转载
def art7_3 : Clause :=
  clause 10839 "7.3" "61171a3ae43f6f10" [
    express .provider .disclaimer .user [.«认可或证实转载», .«推荐链接», .«保证链接准确完整可靠»]]

-- 7.4 · 间接损失
def art7_4 : Clause :=
  clause 10975 "7.4" "4d2da107c018f187" [
    express .provider .disclaimer .user [.«间接损失», .«偶然损失», .«特殊损失», .«惩罚性损失»]
      { excluded := [.«另有书面约定»] }]

def liability : List Clause := [
    art7_1,
    art7_1_1,
    art7_1_2,
    art7_1_3,
    art7_1_4,
    art7_1_5,
    art7_1_6,
    art7_2,
    art7_2_1,
    art7_2_2,
    art7_2_3,
    art7_2_4,
    art7_2_5,
    art7_2_6,
    art7_3,
    art7_4]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
