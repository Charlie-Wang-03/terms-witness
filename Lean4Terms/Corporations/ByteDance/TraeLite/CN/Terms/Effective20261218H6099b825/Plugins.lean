import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 6.1 · 插件审核
def art6_1 : Clause :=
  clause 9626 "6.1" "22e0f971e59dc005" [
    express .provider .noDuty .user [.«审核插件», .«审核插件内容»]]

-- 6.1(1) · 测试审核
def art6_1_1 : Clause :=
  clause 9662 "6.1(1)" "3d94e62da17b9d2c" [
    express .provider .power .user [.«审核插件», .«测试插件»]]
    (sources := [9626])

-- 6.1(2) · 插件移除
def art6_1_2 : Clause :=
  clause 9687 "6.1(2)" "556e03bf5e4ebb79" [
    express .provider .power .user [.«移除或拒绝显示插件内容»]
      { required := [.«违反协议»] },
    express .provider .power .user [.«随时排除插件», .«随时删除插件»],
    express .user .duty .provider [.«信息准确及时完整»]
      { required := [.«提供信息»] }]
    (sources := [9626])

-- 6.2 · 请求处理
def art6_2 : Clause :=
  clause 9777 "6.2" "90beb1df0dcca33e" [
    express .provider .possibility .user [.«传输含用户信息的插件请求»]
      { required := [.«接口交互»] },
    express .provider .priority .user [.«单独协议优先»]
      { required := [.«管理插件请求信息的单独协议»] } (takesPriority := ["插件请求信息处理协议"])]
    (needs := ["插件请求信息处理协议"])

-- 6.2(1) · 法律合规
def art6_2_1 : Clause :=
  clause 9892 "6.2(1)" "bfab80fe585fd109" [
    express .user .duty .provider [.«遵守法律法规»]
      { required := [.«插件请求»],
        excluded := [.«管理插件请求信息的单独协议»] }]
    (sources := [9777])

-- 6.2(2) · 必要范围
def art6_2_2 : Clause :=
  clause 9907 "6.2(2)" "fea89717c1e49cfc" [
    express .user .duty .provider [.«必要范围回应执行»]
      { required := [.«插件请求»],
        excluded := [.«管理插件请求信息的单独协议»] },
    express .provider .disclaimer .user [.«接口收到的内容信息»]
      { required := [.«用户或其他插件发送至接口»] }]
    (sources := [9777])

-- @9985 · 服务权利
def paragraph_9985 : Clause :=
  clause 9985 "@9985" "9015ad4268c057d9" [
    express .provider .effect .user [.«保留服务知识产权及其他合法权利», .«生成知识产权除外»]]

-- @10091 · 访问许可
def paragraph_10091 : Clause :=
  clause 10091 "@10091" "ea65bb012314f978" [
    express .user .permission .provider [.«访问服务», .«使用服务»]
      { required := [.«守约», .«个人目的», .«非商业目的»],
        excluded := [.«许可已撤销»] },
    express .provider .effect .user [.«许可非独占»],
    express .user .ban .provider [.«转让服务许可», .«再许可服务»],
    express .provider .power .user [.«随时终止许可»]
      { required := [.«书面通知»],
        excluded := [.«法律禁止或限制»] }]

-- @10211 · 权利保留
def paragraph_10211 : Clause :=
  clause 10211 "@10211" "974932968ddf5a18" [
    express .provider .effect .user [.«保留未授予权利»],
    express .user .duty .provider [.«另获书面许可»]
      { required := [.«行使未明示权利»] }]

-- @10252 · 输出权利
def paragraph_10252 : Clause :=
  clause 10252 "@10252" "fe7a28645a4f88c9" [
    express .provider .effect .user [.«不主张模型输出权利»]]

-- @10287 · 特定功能
def paragraph_10287 : Clause :=
  clause 10287 "@10287" "b1be7b6f7872eee0" [
    express .provider .duty .user [.«制定专用条款»]
      { required := [.«使用特定功能»] },
    express .parties .effect .user [.«专用条款并入»]
      { required := [.«使用特定功能»] },
    express .user .duty .provider [.«事前阅读充分理解»]
      { required := [.«拟使用特定功能»] },
    express .user .duty .provider [.«遵守专用条款»]
      { required := [.«使用特定功能»] }]
    (needs := ["个人订阅协议@LP", "团队订阅协议", "付费技能服务协议", "创作者技能服务协议", "模板服务条款", "创作者模板服务条款", "云盘使用须知@CD"])

def plugins : List Clause := [
  art6_1,
  art6_1_1,
  art6_1_2,
  art6_2,
  art6_2_1,
  art6_2_2,
  paragraph_9985,
  paragraph_10091,
  paragraph_10211,
  paragraph_10252,
  paragraph_10287]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
