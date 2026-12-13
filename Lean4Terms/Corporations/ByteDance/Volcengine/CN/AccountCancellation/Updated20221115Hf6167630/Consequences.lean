import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
open Lean4Terms.Agreements

-- @2652 · 注销成功的用户后果
def paragraph_2652 : Clause :=
  clause 2652 "@2652" "91825bfb82758085" []
    (reason := "注销成功的用户后果")

-- 三(1) · 不能再登录
def paragraph_2683 : Clause :=
  clause 2683 "三(1)" "5a7c136885639a9a" [
    express .user .effect .provider [.«不能再登录»]
      { required := [.«已注销»] }]
    (sources := [2652])

-- 三(2) · 无法访问控制面板
def paragraph_2715 : Clause :=
  clause 2715 "三(2)" "354dc96929185848" [
    express .user .effect .provider [.«无法访问控制面板»]
      { required := [.«已注销»] }]
    (sources := [2652])

-- 三(3) · 无法执行账号权限操作
def paragraph_2738 : Clause :=
  clause 2738 "三(3)" "c7a5feb2ce954b8a" [
    express .user .effect .provider [.«无法执行账号权限操作»]
      { required := [.«已注销»] }]
    (sources := [2652])

-- 三(4) · 无法找回个人信息
def paragraph_2763 : Clause :=
  clause 2763 "三(4)" "0d2f61b7b161ae7c" [
    express .user .effect .provider [.«无法找回个人信息», .«无法找回交易记录», .«无法找回业务数据», .«无法找回历史信息»]
      { required := [.«已注销»] }]
    (sources := [2652])

-- @2799 · 注销成功的平台后果
def paragraph_2799 : Clause :=
  clause 2799 "@2799" "ea828bbfd0082546" []
    (reason := "注销成功的平台后果")

-- 三(1)@2819 · 继续收集
def paragraph_2819 : Clause :=
  clause 2819 "三(1)@2819" "7643e597f20210ad" [
    express .provider .ban .user [.«继续收集», .«继续存储», .«继续使用数据»]
      { required := [.«已注销»],
        excluded := [.«法律规范另定»] }]
    (sources := [2799])

-- 三(2)@2911 · 展示披露
def paragraph_2911 : Clause :=
  clause 2911 "三(2)@2911" "ec72a078aa315522" [
    express .provider .noDuty .user [.«展示披露», .«恢复找回», .«提供其他服务»]
      { required := [.«已注销»] }]
    (sources := [2799])

-- 4.1 · 适用中国法
def art4_1 : Clause :=
  clause 2970 "4.1" "0df457aadc61b8b8" [
    express .parties .effect .provider [.«适用中国法»],
    express .parties .effect .provider [.«冲突条款无约束»]
      { required := [.«抵触中国法»] }]

-- 4.2 · 友好协商
def art4_2 : Clause :=
  clause 3047 "4.2" "70390db944a12bda" [
    express .parties .duty .provider [.«友好协商»]
      { required := [.«争议»] },
    express .parties .permission .provider [.«海淀法院诉讼»]
      { required := [.«协商不成»] }]

-- 4.3 · 注销协议优先
def art4_3 : Clause :=
  clause 3111 "4.3" "8bdb191ddd7373ac" [
    express .provider .priority .user [.«注销协议优先»]
      { required := [.«先前约定或陈述冲突»] }
      (takesPriority := ["先前条款及平台陈述"])]
    (needs := ["先前条款及平台陈述"])

-- 4.3@3163 · 接受协议
def art4_3_3163 : Clause :=
  clause 3163 "4.3@3163" "b81fb103f410514f" [
    express .user .effect .provider [.«接受协议», .«进入注销流程»]
      { alternatives := [.«点击开始注销», .«开始注销», .«其他明示默示接受»] }]

def consequences : List Clause := [
    paragraph_2652,
    paragraph_2683,
    paragraph_2715,
    paragraph_2738,
    paragraph_2763,
    paragraph_2799,
    paragraph_2819,
    paragraph_2911,
    art4_1,
    art4_2,
    art4_3,
    art4_3_3163]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
