import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- @54 · 服务引入
def paragraph_54 : Clause :=
  clause 54 "@54" "32f9075ec7577c5d" [] (reason := "问候语不产生独立权项")

-- @62 · 主体及关联版本
def paragraph_62 : Clause :=
  clause 62 "@62" "dd511a10354f0f2d" [
    express .provider .effect .user [.«关联客户端与官网», .«接口服务», .«音视频直播互动搜索»]]

-- 1.1 · 适用行为与规则并入
def art1_1 : Clause :=
  clause 389 "1.1" "0c4e2856bc2bf09e" [
    express .user .effect .provider [.«下载安装打开属于使用», .«注册登录属于使用»],
    express .provider .priority .user [.«机构协议优先»]
      { required := [.«企业机构账号»] }
      (takesPriority := ["企业机构账号协议"]),
    express .provider .effect .user [.«平台规则并入», .«同等效力»]
      { required := [.«相关平台规则»] },
    express .provider .duty .user [.«提供或单独通知平台规则»]
      { required := [.«提供对应服务»],
        alternatives := [.«新增平台规则», .«修改平台规则»] }]
    (needs := ["企业机构账号协议", "平台规则集合"])

-- 1.2 · 阅读与注意提示
def art1_2 : Clause :=
  clause 679 "1.2" "eb00c7f2f04c5a1e" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .effect .user [.«已加粗重要条件»],
    express .minor .duty .provider [.«监护陪同阅读», .«取得监护同意»]
      { required := [.«未成年»] }]

-- 1.3 · 使用视为接受
def art1_3 : Clause :=
  clause 874 "1.3" "fd5d70e114a0a8f8" [
    express .user .effect .provider [.«推定阅读», .«推定理解», .«推定同意主协议»]
      { required := [.«使用»] },
    express .user .permission .provider [.«不使用»]
      { required := [.«不同意»] }]

-- 1.4 · 转交运营
def art1_4 : Clause :=
  clause 945 "1.4" "519852b5cfc788c3" [
    express .provider .power .user [.«委托其他提供方»]
      { required := [.«运营需要»] },
    express .user .duty .provider [.«阅读对应页面规则»]
      { required := [.«使用他方服务»] },
    express .user .effect .provider [.«与提供方关系受约束»]
      { required := [.«接受他方服务»] },
    express .provider .duty .external [.«要求他方保护用户»]
      { required := [.«交由他方运营»] }]
    (needs := ["委托服务页面规则"])

-- 1.5 · 解释与联系
def art1_5 : Clause :=
  clause 1132 "1.5" "9b67f267b3480a0c" [
    express .user .permission .provider [.«客户端反馈», .«官网反馈», .«邮件反馈»]
      { alternatives := [.«疑问», .«意见»] }]

-- 2.1 · 获取渠道
def art2_1 : Clause :=
  clause 1223 "2.1" "91e32a5e0c8021bc" [
    express .user .permission .provider [.«官网访问», .«授权市场下载»],
    express .user .permission .provider [.«接口使用»]
      { required := [.«授权平台»] },
    express .provider .possibility .user [.«厂商预装»],
    express .provider .disclaimer .user [.«官方版本», .«正常使用»]
      { required := [.«非正规渠道»] },
    express .provider .disclaimer .user [.«非官方损失赔偿»]
      { required := [.«非官方版本导致损失»],
        excluded := [.«法律另定»] }]

-- 2.2 · 终端和接入费用
def art2_2 : Clause :=
  clause 1478 "2.2" "f95046a7ce01bdb2" [
    express .user .duty .provider [.«准备终端»],
    express .user .duty .provider [.«终端联网»]
      { required := [.«完整功能»] },
    express .user .liability .provider [.«承担网络费用»]]

-- 2.3 · 终端版本匹配
def art2_3 : Clause :=
  clause 1549 "2.3" "a07d8730f6dc44f8" [
    express .user .duty .provider [.«获取匹配的官方版本»]]

-- 2.4 · 基础软件授权
def art2_4 : Clause :=
  clause 1603 "2.4" "4e5a9f967a2ed62e" [
    express .user .permission .provider [.«使用软件»]
      { required := [.«个人用途», .«合法使用»],
        excluded := [.«商业用途», .«许可已撤销»] },
    express .provider .power .user [.«撤销软件许可»],
    express .provider .effect .user [.«非独占许可», .«保留未授予权利»],
    express .user .ban .provider [.«转让软件许可»],
    express .user .ban .provider [.«改编软件», .«复制软件», .«传播软件», .«爬取软件», .«垂直搜索»,
        .«镜像软件», .«交易软件», .«其他未经授权使用»]
      { excluded := [.«事先明示书面授权»] }]

-- 2.5 · 更新与停止旧版本
def art2_5 : Clause :=
  clause 1735 "2.5" "8425ea06449ac455" [
    express .provider .possibility .user [.«更新软件», .«变更服务», .«暂停服务», .«终止服务», .«新增服务»]
      { alternatives := [.«体验需要», .«运营需要», .«安全需要», .«合规需要»] },
    express .user .permission .provider [.«更新软件», .«不更新软件»],
    express .provider .possibility .user [.«限制部分功能»]
      { required := [.«不更新»] },
    express .provider .possibility .user [.«提醒更新»],
    express .user .permission .provider [.«卸载»]
      { required := [.«不愿使用新版»] }]

def serviceAndSoftware : List Clause := [
  paragraph_54, paragraph_62, art1_1, art1_2, art1_3,
  art1_4, art1_5, art2_1, art2_2, art2_3,
  art2_4, art2_5]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
