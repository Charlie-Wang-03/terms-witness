import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
open Lean4Terms.Agreements

-- @0 · 页面名称
def paragraph_0 : Clause :=
  clause 0 "@0" "facf1cf63e47b61a" []
    (reason := "重复题名")

-- @53 · 服务引入
def paragraph_53 : Clause :=
  clause 53 "@53" "c70833d991a9e18e" []
    (reason := "问候语不产生独立权项")

-- @63 · 产品及主体
def paragraph_63 : Clause :=
  clause 63 "@63" "a7df02be41a9d642" [
    express .provider .effect .user [.«关联客户端与官网», .«接口服务», .«音视频直播互动搜索», .«含鲜时光等关联版本»]]

-- 1.1 · 使用与并入
def art1_1 : Clause :=
  clause 295 "1.1" "c03f2c3816eecd27" [
    express .user .effect .provider [.«下载安装打开属于使用», .«注册登录属于使用»],
    express .provider .effect .user [.«平台规则并入», .«同等效力»]
      { required := [.«相关平台规则»] }]
    (needs := ["平台规则集合"])

-- 1.2 · 阅读提示
def art1_2 : Clause :=
  clause 484 "1.2" "6a452339352e7d65" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .duty .user [.«重点免责加粗提示»],
    express .minor .duty .provider [.«监护陪同阅读», .«取得监护同意»]
      { required := [.«未成年»] }]

-- 1.3 · 使用视为接受
def art1_3 : Clause :=
  clause 683 "1.3" "ecb7ff420fb25203" [
    express .user .effect .provider [.«推定阅读», .«推定理解», .«推定同意主协议»]
      { required := [.«使用»] },
    express .user .permission .provider [.«不使用»]
      { required := [.«不同意»] }]

-- 1.4 · 转交运营
def art1_4 : Clause :=
  clause 762 "1.4" "eb7764238c0f902e" [
    express .provider .power .user [.«委托其他提供方»]
      { required := [.«运营需要»] },
    express .user .duty .provider [.«阅读对应页面规则»]
      { required := [.«使用他方服务»] },
    express .user .effect .provider [.«与提供方关系受约束»]
      { required := [.«接受他方服务»] },
    express .provider .duty .external [.«要求他方保护用户»]
      { required := [.«交由他方运营»] }]
    (needs := ["委托服务页面规则"])

-- 1.5 · 意见反馈
def art1_5 : Clause :=
  clause 954 "1.5" "ecb13fac1a3c5aa1" [
    express .user .permission .provider [.«客户端反馈», .«官网反馈»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- 2.1 · 获取渠道
def art2_1 : Clause :=
  clause 1029 "2.1" "884353e8e64d6e33" [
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
  clause 1316 "2.2" "b57af81ad1794fb5" [
    express .user .duty .provider [.«准备终端»],
    express .user .duty .provider [.«终端联网»]
      { required := [.«完整功能»] },
    express .user .liability .provider [.«承担网络费用»]]

-- 2.3 · 终端版本匹配
def art2_3 : Clause :=
  clause 1395 "2.3" "ca6e35ca15b0d682" [
    express .user .duty .provider [.«获取匹配的官方版本»]]

-- 2.4 · 基础软件授权
def art2_4 : Clause :=
  clause 1454 "2.4" "064fc13dfeccd265" [
    express .user .permission .provider [.«使用软件»]
      { required := [.«个人用途», .«合法使用»],
        excluded := [.«商业用途», .«许可已撤销»] },
    express .provider .power .user [.«撤销软件许可»],
    express .provider .effect .user [.«非独占许可», .«保留未授予权利»],
    express .user .ban .provider [.«转让软件许可»],
    express .user .ban .provider [.«改编软件», .«复制软件», .«传播软件», .«爬取软件», .«垂直搜索», .«镜像软件», .«交易软件», .«其他未经授权使用»]
      { excluded := [.«事先明示书面授权»] }]

-- 2.5 · 更新与停止旧版本
def art2_5 : Clause :=
  clause 1594 "2.5" "989776334dc42657" [
    express .provider .possibility .user [.«更新软件», .«变更服务», .«暂停服务», .«终止服务», .«新增服务»]
      { alternatives := [.«体验需要», .«运营需要», .«安全需要», .«合规需要»] },
    express .user .permission .provider [.«更新软件», .«不更新软件»],
    express .provider .possibility .user [.«限制部分功能»]
      { required := [.«不更新»] },
    express .provider .possibility .user [.«提醒更新»],
    express .user .permission .provider [.«卸载»]
      { required := [.«不愿使用新版»] }]

def formation : List Clause := [
  paragraph_0,
  paragraph_53,
  paragraph_63,
  art1_1,
  art1_2,
  art1_3,
  art1_4,
  art1_5,
  art2_1,
  art2_2,
  art2_3,
  art2_4,
  art2_5]

end Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
