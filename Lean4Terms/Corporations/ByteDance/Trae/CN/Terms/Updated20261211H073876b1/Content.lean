import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- @6428 · 服务权利
def paragraph_6428 : Clause :=
  clause 6428 "@6428" "9015ad4268c057d9" [
    express .provider .effect .user [.«保留服务知识产权及其他合法权利», .«生成知识产权除外»]]

-- @6534 · 访问许可
def paragraph_6534 : Clause :=
  clause 6534 "@6534" "85a7f3c99e6894eb" [
    express .user .permission .provider [.«访问服务», .«使用服务»]
      { required := [.«守约»],
        excluded := [.«许可已撤销»] },
    express .provider .effect .user [.«许可非独占»],
    express .user .ban .provider [.«转让服务许可», .«再许可服务»],
    express .provider .power .user [.«随时终止许可»]
      { required := [.«书面通知»],
        excluded := [.«法律禁止或限制»] }]

-- @6644 · 权利保留
def paragraph_6644 : Clause :=
  clause 6644 "@6644" "9dbe502e7b78d533" [
    express .provider .effect .user [.«保留未授予权利»],
    express .user .duty .provider [.«另获书面许可»]
      { required := [.«行使未明示权利»] }]

-- @6687 · 输出权利
def paragraph_6687 : Clause :=
  clause 6687 "@6687" "fe7a28645a4f88c9" [
    express .provider .effect .user [.«不主张模型输出权利»]]

-- @6722 · 输入与输出
def paragraph_6722 : Clause :=
  clause 6722 "@6722" "323e7ecfe988b626" [
    express .user .permission .provider [.«提供代码或信息», .«接收输出»],
    express .user .effect .provider [.«输入输出均为用户内容»]]

-- @6847 · 保留权利
def paragraph_6847 : Clause :=
  clause 6847 "@6847" "2c7e3c8cd0fd6010" [
    express .user .duty .provider [.«保证原创或已获含转授权的许可», .«保证合法不侵权不悖公序良俗», .«遵守所授许可»]
      { required := [.«提供输入»] },
    express .user .effect .provider [.«本人或原始权利人享有输入知识产权»]
      { required := [.«提供输入»],
        excluded := [.«违反法律法规»] },
    express .provider .effect .user [.«不主张输出所有权»],
    express .provider .effect .user [.«保留已有权利»]
      { alternatives := [.«输入含平台权利内容», .«输出含平台权利内容»] }]
    (sources := [6722])

-- @7173 · 使用范围
def paragraph_7173 : Clause :=
  clause 7173 "@7173" "a1374130e7c8e2b2" [
    express .provider .possibility .user [.«提供维护开发改进服务使用内容», .«依法履约使用内容», .«训练优化模型使用内容», .«保障安全使用内容»]
      { required := [.«用户内容»] },
    express .user .permission .provider [.«依指引限制使用内容»]]
    (sources := [6722])
    (needs := ["内容使用限制指引"])

-- @7260 · 代码库存储
def paragraph_7260 : Clause :=
  clause 7260 "@7260" "031ae8bb5c9de68f" []
    (reason := "按功能区分见下列两段")

-- @7283 · 本地处理
def paragraph_7283 : Clause :=
  clause 7283 "@7283" "6f54ee27387639fd" [
    express .provider .ban .user [.«索引嵌入计算以外使用代码库», .«存储实际代码库文件»]
      { required := [.«主要本地运行»] },
    express .provider .duty .user [.«永久删除全部明文代码», .«仅保留嵌入和相关元数据»]
      { required := [.«主要本地运行», .«处理完成»] }]
    (sources := [7260, 7173])

-- @7397 · 云端处理
def paragraph_7397 : Clause :=
  clause 7397 "@7397" "4939154d45636c7c" [
    express .user .effect .provider [.«同意传输代码库并存至服务器»]
      { alternatives := [.«网页端访问», .«使用非本地处理功能»] },
    express .provider .effect .user [.«为服务及云任务运行»]
      { alternatives := [.«网页端访问», .«使用非本地处理功能»] }]
    (sources := [7260])

-- @7487 · 披露
def paragraph_7487 : Clause :=
  clause 7487 "@7487" "e333e0d51593f62e" [
    express .provider .effort .user [.«保护隐私及内容»],
    express .provider .possibility .user [.«披露用户内容»]
      { required := [.«必要», .«最小影响范围»],
        alternatives := [.«法律合规需要», .«执行协议», .«保护平台安全健康»] },
    express .provider .duty .user [.«限于必要及最小影响»]
      { required := [.«披露内容»] }]

-- @7592 · 自动操作
def paragraph_7592 : Clause :=
  clause 7592 "@7592" "10ef2906d00b5d97" [
    express .provider .permission .user [.«助理自主理解规划调用执行环境代操作»]
      { required := [.«依据用户指令»],
        alternatives := [.«发送任务指令», .«调用自动化权限»] },
    express .user .effect .provider [.«视为本人发起授权行为»]
      { required := [.«依据用户指令», .«助理执行»],
        alternatives := [.«发送任务指令», .«调用自动化权限»] },
    express .user .duty .provider [.«指令清晰合法», .«确保操作合法符合第三方条款», .«配置权限及范围», .«监控重要操作»]
      { alternatives := [.«发送任务指令», .«调用自动化权限»] },
    express .provider .possibility .user [.«理解或执行偏离预期»]
      { required := [.«助理执行»] },
    express .provider .disclaimer .user [.«执行担保»],
    express .user .liability .provider [.«授权法律后果»]
      { required := [.«授权助理»] }]
    (needs := ["第三方服务条款", "TRAE个人助理使用须知"])

-- @7907 · 用户担保
def paragraph_7907 : Clause :=
  clause 7907 "@7907" "e034812e8eb08dd5" [
    express .user .duty .provider [.«保证不侵权», .«遵守法律法规», .«遵守本协议»]
      { required := [.«用户内容»] },
    express .user .liability .provider [.«个人信息责任»]
      { required := [.«内容含个人信息»] },
    express .user .liability .provider [.«公司因内容产生的法律责任»]
      { required := [.«内容引起或相关»] }]
    (sources := [6722])

-- @7998 · 出口合规
def paragraph_7998 : Clause :=
  clause 7998 "@7998" "dd0c2e25205725b4" [
    express .user .duty .provider [.«确保发送接收使用遵守出口管制»]
      { required := [.«内容受出口管制»] }]
    (sources := [6722])
    (needs := ["适用出口管制规范"])

def content : List Clause := [
  paragraph_6428,
  paragraph_6534,
  paragraph_6644,
  paragraph_6687,
  paragraph_6722,
  paragraph_6847,
  paragraph_7173,
  paragraph_7260,
  paragraph_7283,
  paragraph_7397,
  paragraph_7487,
  paragraph_7592,
  paragraph_7907,
  paragraph_7998]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
