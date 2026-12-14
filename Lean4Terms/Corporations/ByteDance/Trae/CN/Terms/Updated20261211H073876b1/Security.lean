import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- 5.2 · 工具影响
def art5_2 : Clause :=
  clause 5024 "5.2" "df6b86eb2a349f11" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具影响», .«自动接入», .«自动收集», .«自动处理信息»] (ways := [.direct, .allow, .assist])]

-- 5.3 · 系统网络安全
def art5_3 : Clause :=
  clause 5125 "5.3" "bdbd2cd3e19bd97f" [
    express .user .ban .provider [.«危害服务系统安全», .«危害网络安全»] (ways := [.direct, .allow, .assist])]

-- 5.3(1) · 非法侵入
def art5_3_1 : Clause :=
  clause 5196 "5.3(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(2) · 提供专用入侵工具
def art5_3_2 : Clause :=
  clause 5233 "5.3(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供专用入侵工具», .«提供专用干扰工具», .«提供专用窃取工具»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(3) · 技术支持
def art5_3_3 : Clause :=
  clause 5286 "5.3(3)" "d40456750081f7a8" [
    express .user .ban .provider [.«技术支持», .«广告推广», .«支付结算», .«提供其他帮助»]
      { required := [.«明知他人危害网络安全»] } (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(4) · 使用未经许可数据
def art5_3_4 : Clause :=
  clause 5330 "5.3(4)" "879b912b7984352a" [
    express .user .ban .provider [.«使用未经许可数据», .«进入未许可服务器», .«进入未许可账号»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(5) · 删除存储信息
def art5_3_5 : Clause :=
  clause 5358 "5.3(5)" "3c56f2fcd4e0a4c6" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«擅入公共网络或他人系统»] } (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(6) · 企图探测弱点
def art5_3_6 : Clause :=
  clause 5397 "5.3(6)" "1483295f4f34dc70" [
    express .user .ban .provider [.«企图探测弱点», .«企图扫描弱点», .«企图测试弱点», .«黑客行为或密码挖掘», .«实施其他网络破坏»]
      { excluded := [.«另有探测许可»] } (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(7) · 企图干涉运行
def art5_3_7 : Clause :=
  clause 5461 "5.3(7)" "673de6a67317c561" [
    express .user .ban .provider [.«企图干涉运行», .«企图破坏运行», .«试图生成有害软件或代码», .«可能干扰信息服务»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(8) · 伪造全部或部分包名称
def art5_3_8 : Clause :=
  clause 5536 "5.3(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造全部或部分包名称»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(9) · 反向工程
def art5_3_9 : Clause :=
  clause 5559 "5.3(9)" "08c28f376f8be879" [
    express .user .ban .provider [.«反向工程», .«拆卸», .«反向汇编», .«反编译», .«编译软件», .«试图发现本服务或第三方源码组件技术算法模型»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(10) · 恶意注册
def art5_3_10 : Clause :=
  clause 5636 "5.3(10)" "d83cfc0d9a5d25cd" [
    express .user .ban .provider [.«恶意注册», .«频繁恶意注册», .«批量恶意注册»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(11) · 出租租赁服务
def art5_3_11 : Clause :=
  clause 5668 "5.3(11)" "40548b238713d85c" [
    express .user .ban .provider [.«出租租赁服务», .«分发许可服务», .«转让出售服务», .«改编软件», .«复制软件», .«传播软件», .«垂直搜索», .«镜像», .«交易软件»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(12) · 冒充他人
def art5_3_12 : Clause :=
  clause 5726 "5.3(12)" "3b9009eb98e9b0d3" [
    express .user .ban .provider [.«冒充他人», .«取得访问权»]
      { excluded := [.«已授权»] } (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(13) · 假冒或企图假冒平台个人实体
def art5_3_13 : Clause :=
  clause 5756 "5.3(13)" "e245e988218286ae" [
    express .user .ban .provider [.«假冒或企图假冒平台个人实体»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(13)@5793 · 提供有害材料
def paragraph_5793 : Clause :=
  clause 5793 "5.3(13)@5793" "ee745197f6ee5287" [
    express .user .ban .provider [.«提供有害材料», .«用内容生成有害材料»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(14) · 自动使用服务
def art5_3_14 : Clause :=
  clause 5845 "5.3(14)" "04805a03106603af" [
    express .user .ban .provider [.«自动使用服务», .«自动访问第三方服务», .«不合理负载», .«超出速率限制»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(15) · 自动或手动访问服务
def art5_3_15 : Clause :=
  clause 5918 "5.3(15)" "4d74e07f716cb468" [
    express .user .ban .provider [.«自动或手动访问服务», .«获取服务部分内容», .«复制服务部分内容», .«监控服务», .«获取或试图获取材料»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(16) · 非法获取或企图获取未授权访问
def art5_3_16 : Clause :=
  clause 6018 "5.3(16)" "e3f892bc67b3b537" [
    express .user .ban .provider [.«非法获取或企图获取未授权访问», .«绕过限制», .«破坏损坏服务»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.3(17) · 干扰或企图干扰连接系统
def art5_3_17 : Clause :=
  clause 6111 "5.3(17)" "2d98c9a7a446fbfb" [
    express .user .ban .provider [.«干扰或企图干扰连接系统», .«违反连接系统政策程序»] (ways := [.direct, .allow, .assist])]
    (sources := [5125])

-- 5.4 · 处置
def art5_4 : Clause :=
  clause 6162 "5.4" "bff5cbe9c1497cde" [
    express .user .duty .provider [.«遵守法律法规», .«遵守本协议»]
      { alternatives := [.«访问», .«使用»] },
    express .provider .power .user [.«独立判断», .«不通知处置», .«警示», .«限制功能», .«暂停服务», .«终止服务», .«追究法律责任»]
      { required := [.«平台认为违反法规及协议»] }]

-- 5.5 · 输出标识
def art5_5 : Clause :=
  clause 6285 "5.5" "20aafefd9d81da0e" [
    express .user .ban .provider [.«制作虚假信息», .«发布虚假信息», .«传播虚假信息»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识或提示»]
      { required := [.«新技术生成»],
        alternatives := [.«发布», .«传播»] },
    express .user .ban .provider [.«删除技术标识», .«误导性修改技术标识»]
      { required := [.«平台技术标识»] }]

def security : List Clause := [
  art5_2,
  art5_3,
  art5_3_1,
  art5_3_2,
  art5_3_3,
  art5_3_4,
  art5_3_5,
  art5_3_6,
  art5_3_7,
  art5_3_8,
  art5_3_9,
  art5_3_10,
  art5_3_11,
  art5_3_12,
  art5_3_13,
  paragraph_5793,
  art5_3_14,
  art5_3_15,
  art5_3_16,
  art5_3_17,
  art5_4,
  art5_5]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
