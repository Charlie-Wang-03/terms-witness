import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- @8928 · 保护用户信息
def paragraph_8928 : Clause :=
  clause 8928 "@8928" "6258aa4b6428f412" [
    express .provider .duty .user [.«保护用户信息»]]
    (needs := ["隐私政策@VY"])

-- 5.1 · 展示平台标识
def art5_1 : Clause :=
  clause 8986 "5.1" "1d7f92fa46597a73" [
    express .user .ban .provider [.«展示平台标识», .«使用平台标识», .«披露平台合作关系»]
      { excluded := [.«公司书面同意»] }]

-- 5.2 · 平台及关联方享有内容及软件产权
def art5_2 : Clause :=
  clause 9282 "5.2" "c36d864a1b9eedf3" [
    express .provider .effect .user [.«平台及关联方享有内容及软件产权»],
    express .anyone .ban .provider [.«擅用官网内容», .«监视官网内容», .«复制官网内容», .«传播官网内容», .«镜像官网内容», .«下载官网内容»]
      { excluded := [.«平台许可»] }]

-- 5.3 · 提交书面权利通知
def art5_3 : Clause :=
  clause 9519 "5.3" "89e310efa523451f" [
    express .anyone .permission .provider [.«提交书面权利通知»]
      { required := [.«认为侵权»] },
    express .provider .duty .user [.«尽快依法处理»]
      { required := [.«收到合格知识产权通知»] }]

-- 5.4 · 用户或原权利人享有上传内容产权
def art5_4 : Clause :=
  clause 9660 "5.4" "ce4e2ba6d55c7338" [
    express .user .effect .provider [.«用户或原权利人享有上传内容产权»],
    express .user .duty .provider [.«具有原创或合法授权»]
      { alternatives := [.«发布内容», .«上传内容»] },
    express .user .ban .provider [.«侵犯第三方权利»]]

-- 5.5 · 使用客户名称
def art5_5 : Clause :=
  clause 9777 "5.5" "bd7c1f130ce2a4bf" [
    express .provider .permission .user [.«使用客户名称», .«使用客户商标», .«使用客户标识»]
      { required := [.«营销推广», .«仅表明客户或合作关系»] }]

-- 6.1 · 调查
def art6_1 : Clause :=
  clause 9853 "6.1" "1172ff1212812cca" [
    express .provider .power .user [.«调查», .«警示», .«停止传输», .«删除内容», .«限制账号功能», .«冻结账号», .«永久关闭账号», .«法律行动», .«公告处理结果», .«决定恢复账号»]
      { required := [.«违反协议»] },
    express .provider .power .user [.«保存记录», .«报告主管部门», .«配合调查»]
      { required := [.«涉嫌违法»] },
    express .provider .power .user [.«不返还内容»]
      { required := [.«已删除内容»] }]

-- 6.2 · 全额赔偿
def art6_2 : Clause :=
  clause 10040 "6.2" "d80c4022c6e56b5d" [
    express .user .duty .provider [.«全额赔偿»]
      { required := [.«违法违规致平台或关联方赔偿或受罚»] }]

def rights : List Clause := [
    paragraph_8928,
    art5_1,
    art5_2,
    art5_3,
    art5_4,
    art5_5,
    art6_1,
    art6_2]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
