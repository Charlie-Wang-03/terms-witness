import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 5.3 · 工具影响
def art5_3 : Clause :=
  clause 6331 "5.3" "c77fe501f039c5eb" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具影响», .«自动接入», .«自动收集», .«自动处理信息»] (ways := [.direct, .allow, .assist])]

-- 5.4 · 系统网络安全
def art5_4 : Clause :=
  clause 6432 "5.4" "f94a0920fc0b2d09" [
    express .user .ban .provider [.«危害服务系统安全», .«危害网络安全»] (ways := [.direct, .allow, .assist])]

-- 5.4(1) · 非法侵入
def art5_4_1 : Clause :=
  clause 6504 "5.4(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(2) · 提供专用入侵工具
def art5_4_2 : Clause :=
  clause 6541 "5.4(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供专用入侵工具», .«提供专用干扰工具», .«提供专用窃取工具»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(3) · 技术支持
def art5_4_3 : Clause :=
  clause 6594 "5.4(3)" "d40456750081f7a8" [
    express .user .ban .provider [.«技术支持», .«广告推广», .«支付结算», .«提供其他帮助»]
      { required := [.«明知他人危害网络安全»] } (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(4) · 使用未经许可数据
def art5_4_4 : Clause :=
  clause 6638 "5.4(4)" "879b912b7984352a" [
    express .user .ban .provider [.«使用未经许可数据», .«进入未许可服务器», .«进入未许可账号»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(5) · 删除存储信息
def art5_4_5 : Clause :=
  clause 6666 "5.4(5)" "3c56f2fcd4e0a4c6" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«擅入公共网络或他人系统»] } (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(6) · 企图探测弱点
def art5_4_6 : Clause :=
  clause 6705 "5.4(6)" "76645d5cf984eb23" [
    express .user .ban .provider [.«企图探测弱点», .«企图扫描弱点», .«企图测试弱点», .«实施其他网络破坏»]
      { excluded := [.«另有探测许可»] } (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(7) · 企图干涉运行
def art5_4_7 : Clause :=
  clause 6752 "5.4(7)" "fd229c0cce82f9f5" [
    express .user .ban .provider [.«企图干涉运行», .«企图破坏运行», .«故意传播恶意程序», .«故意传播病毒», .«其他干扰信息服务»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(8) · 伪造全部或部分包名称
def art5_4_8 : Clause :=
  clause 6809 "5.4(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造全部或部分包名称»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(9) · 反向工程
def art5_4_9 : Clause :=
  clause 6832 "5.4(9)" "08c28f376f8be879" [
    express .user .ban .provider [.«反向工程», .«拆卸», .«反向汇编», .«反编译», .«编译软件», .«试图发现本服务或第三方源码组件技术算法模型»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(10) · 恶意注册
def art5_4_10 : Clause :=
  clause 6909 "5.4(10)" "d83cfc0d9a5d25cd" [
    express .user .ban .provider [.«恶意注册», .«频繁恶意注册», .«批量恶意注册»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(11) · 出租租赁服务
def art5_4_11 : Clause :=
  clause 6941 "5.4(11)" "40548b238713d85c" [
    express .user .ban .provider [.«出租租赁服务», .«分发许可服务», .«转让出售服务», .«改编软件», .«复制软件», .«传播软件», .«垂直搜索», .«镜像», .«交易软件»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(12) · 冒充他人
def art5_4_12 : Clause :=
  clause 6999 "5.4(12)" "3b9009eb98e9b0d3" [
    express .user .ban .provider [.«冒充他人», .«取得访问权»]
      { excluded := [.«已授权»] } (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(13) · 假冒或企图假冒平台个人实体
def art5_4_13 : Clause :=
  clause 7029 "5.4(13)" "e245e988218286ae" [
    express .user .ban .provider [.«假冒或企图假冒平台个人实体»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(14) · 提供有害材料
def art5_4_14 : Clause :=
  clause 7066 "5.4(14)" "2711aee0309ba71c" [
    express .user .ban .provider [.«提供有害材料», .«用智能体生成有害材料»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(15) · 自动使用服务
def art5_4_15 : Clause :=
  clause 7123 "5.4(15)" "693d9dc23f0823e8" [
    express .user .ban .provider [.«自动使用服务», .«自动访问第三方服务», .«不合理负载», .«超出速率限制»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(16) · 自动或手动访问服务
def art5_4_16 : Clause :=
  clause 7197 "5.4(16)" "be1453c37736e37f" [
    express .user .ban .provider [.«自动或手动访问服务», .«获取服务部分内容», .«复制服务部分内容», .«监控服务», .«获取或试图获取材料»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(17) · 非法获取或企图获取未授权访问
def art5_4_17 : Clause :=
  clause 7303 "5.4(17)" "2ea72788f34e742b" [
    express .user .ban .provider [.«非法获取或企图获取未授权访问», .«绕过限制», .«破坏损坏服务»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

-- 5.4(18) · 干扰或企图干扰连接系统
def art5_4_18 : Clause :=
  clause 7396 "5.4(18)" "54646269876011d1" [
    express .user .ban .provider [.«干扰或企图干扰连接系统», .«违反连接系统政策程序»] (ways := [.direct, .allow, .assist])]
    (sources := [6432])

def security : List Clause := [
  art5_3,
  art5_4,
  art5_4_1,
  art5_4_2,
  art5_4_3,
  art5_4_4,
  art5_4_5,
  art5_4_6,
  art5_4_7,
  art5_4_8,
  art5_4_9,
  art5_4_10,
  art5_4_11,
  art5_4_12,
  art5_4_13,
  art5_4_14,
  art5_4_15,
  art5_4_16,
  art5_4_17,
  art5_4_18]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
