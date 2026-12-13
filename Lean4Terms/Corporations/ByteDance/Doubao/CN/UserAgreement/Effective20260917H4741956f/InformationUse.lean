import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 6.1 · 书面许可前的使用限制
def art6_1 : Clause :=
  clause 7109 "6.1" "558961eb02f2178b" [] (reason := "列举共用的书面许可例外和行为方式由各子项继承")

-- 6.1(1) · 商业性读取和复制
def art6_1_1 : Clause :=
  clause 7169 "6.1(1)" "bcec21b9ea483a05" [
    express .userOrThird .ban .provider [.«复制内容», .«读取内容», .«采用内容»]
      { required := [.«商业用途»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [7109])

-- 6.1(2) · 加工后站外展示
def art6_1_2 : Clause :=
  clause 7221 "6.1(2)" "da5e9bac1cff0bf9" [
    express .userOrThird .ban .provider [.«站外展示»]
      { required := [.«擅自编辑或编排»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [7109])

-- 6.1(3) · 流量数据干预
def art6_1_3 : Clause :=
  clause 7272 "6.1(3)" "5c4231da48dcb487" [
    express .userOrThird .ban .provider [.«流量引导», .«流量转移», .«流量劫持»]
      { required := [.«识别手段», .«不利影响»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [7109])

-- 6.1(4) · 其他非法利用
def art6_1_4 : Clause :=
  clause 7348 "6.1(4)" "2ebaf0aa99e964cc" [
    express .userOrThird .ban .provider [.«非法获取内容», .«非法使用内容»]
      { excluded := [.«书面许可»] }
      (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [7109])

-- 6.2 · 非授权获取和权属标记改动
def art6_2 : Clause :=
  clause 7378 "6.2" "f0c7041f1b781a7c" [
    express .userOrThird .ban .provider [.«盗取内容», .«删除权管信息», .«隐匿权管信息», .«改变权管信息», .«删除权属声明»,
        .«隐匿权属声明», .«改变权属声明»]
      { excluded := [.«书面许可»] }]

-- 6.3 · 已有书面许可后的附加约束
def art6_3 : Clause :=
  clause 7600 "6.3" "9d6b83b0a8a01f0b" [] (reason := "获得书面许可之后分享及转发的共用条件")

-- 6.3(1) · 二次披露
def art6_3_1 : Clause :=
  clause 7655 "6.3(1)" "0373225b7d50d8b3" [
    express .userOrThird .ban .provider [.«向第三人公示数据», .«向第三人提供数据», .«泄露数据»]
      { required := [.«取得数据», .«书面许可», .«分享或转发»],
        excluded := [.«事先书面同意»] }]
    (sources := [7600])

-- 6.3(2) · 修改源页面
def art6_3_2 : Clause :=
  clause 7712 "6.3(2)" "5283ab1e2275421e" [
    express .userOrThird .ban .provider [.«改动源页», .«妨碍源页展示»]
      { required := [.«书面许可», .«分享或转发»] }]
    (sources := [7600])

-- 6.3(3) · 防止第三人非授权取得
def art6_3_3 : Clause :=
  clause 7815 "6.3(3)" "d74ad8370ef384cb" [
    express .userOrThird .duty .provider [.«防止第三方非法获取»]
      { required := [.«书面许可», .«分享或转发»] }]
    (sources := [7600])

-- 6.3(4) · 超出许可目的
def art6_3_4 : Clause :=
  clause 7888 "6.3(4)" "91d4846a8ebc5db6" [
    express .userOrThird .ban .provider [.«超出许可用途»]
      { required := [.«书面许可», .«分享或转发»] },
    express .userOrThird .ban .provider [.«销售数据», .«商用数据», .«泄露数据», .«向第三人提供数据», .«允许第三人使用数据»]
      { required := [.«书面许可», .«分享或转发»] } (reading := .independentBans),
    express .userOrThird .ban .provider [.«销售数据», .«商用数据», .«泄露数据», .«向第三人提供数据», .«允许第三人使用数据»]
      { required := [.«书面许可», .«分享或转发», .«超出许可用途»] } (reading := .purposeLimited)]
    (sources := [7600])

-- 6.3(5) · 向第三人分享的其他标准
def art6_3_5 : Clause :=
  clause 7957 "6.3(5)" "4a1b6103239f86dd" [
    express .userOrThird .duty .provider [.«遵守额外分享规范»]
      { required := [.«向第三人分享», .«书面许可», .«分享或转发»] }]
    (sources := [7600])
    (needs := ["分享补充规范"])

-- 6.4 · AI标识设置与用户保留
def art6_4 : Clause :=
  clause 8010 "6.4" "e59eece5c980e930" [
    express .provider .power .user [.«添加显式标识», .«添加元数据标识»]
      { required := [.«生成输出», .«法律要求»] },
    express .user .duty .provider [.«学习标识要求»],
    express .user .ban .provider [.«制作违法信息», .«发布违法信息», .«传播违法信息»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识»]
      { required := [.«新技术生成»],
        alternatives := [.«发布», .«传播»] },
    express .user .ban .provider [.«删除标识», .«篡改标识», .«伪造标识», .«误导性修改标识»]
      { required := [.«平台已标识»] }]

def informationUse : List Clause := [
  art6_1, art6_1_1, art6_1_2, art6_1_3, art6_1_4,
  art6_2, art6_3, art6_3_1, art6_3_2, art6_3_3,
  art6_3_4, art6_3_5, art6_4]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
