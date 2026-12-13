import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 3.1 · 个人凭证与对话
def art3_1 : Clause :=
  clause 3728 "3.1" "744f52a768b8128d" [
    express .user .advice .provider [.«登录后对话»]
      { required := [.«个人版»] },
    express .provider .duty .user [.«提供注册渠道»]
      { required := [.«个人版»] },
    express .user .permission .provider [.«设置账号»]
      { required := [.«个人版», .«字符合法»] },
    express .user .permission .provider [.«设置密码»]
      { required := [.«个人版», .«密码安全»] }]
    (needs := ["账号须知@DB"])

-- 3.2 · 企业身份与凭证
def art3_2 : Clause :=
  clause 3852 "3.2" "e6a3dd093ce56b48" [
    express .provider .effect .user [.«企业功能以开放为界»]
      { required := [.«企业版»] },
    express .user .duty .provider [.«飞书登录或飞书内使用»]
      { required := [.«企业版»] },
    express .user .permission .provider [.«飞书登录客户端», .«飞书内使用»]
      { required := [.«企业版»] },
    express .organization .power .user [.«加入成员», .«删除成员», .«调整权限», .«限制服务»]
      { required := [.«企业版»] }]
    (needs := ["企业账号须知"])

-- @4140 · 信息保护规则
def paragraph_4140 : Clause :=
  clause 4140 "@4140" "fbc25e532c4b1c58" [
    express .provider .effect .user [.«可识别数据属个人信息»],
    express .provider .possibility .user [.«请求个人信息»]
      { required := [.«服务支持»] },
    express .user .permission .provider [.«浏览信息», .«查阅信息», .«复制个人信息», .«更正信息», .«修改信息»,
        .«补充信息», .«删除个人信息», .«撤回授权»]
      { required := [.«法律范围»] },
    express .provider .duty .user [.«保护个人信息权», .«采取匹配安全措施»]
      { required := [.«处理个人信息»] },
    express .user .claim .provider [.«依法保护浏览权», .«依法保护查阅权», .«依法保护复制权», .«依法保护更正权»,
        .«依法保护修改权», .«依法保护补充权», .«依法保护删除权», .«依法保护撤回权»]
      { required := [.«法律范围»] }]
    (needs := ["隐私政策@G"])

def identityAndPrivacy : List Clause := [
  art3_1, art3_2, paragraph_4140]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
