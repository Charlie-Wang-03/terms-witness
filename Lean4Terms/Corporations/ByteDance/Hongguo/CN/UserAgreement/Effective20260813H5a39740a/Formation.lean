import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- @37 · 欢迎语
def paragraph_37 : Clause :=
  clause 37 "@37" "4a44cd5458ea9fb4" []
    (reason := "问候不产生权项")

-- @57 · 产品范围
def paragraph_57 : Clause :=
  clause 57 "@57" "d3839259b8edd916" [
    express .provider .effect .user [.«红果与红果免费短剧同指», .«客户端及相关网站», .«短剧小说出版物推荐», .«信息发布交流搜索»]]

-- @268 · 行为和并入
def paragraph_268 : Clause :=
  clause 268 "@268" "7962677e8f6fcdc5" [
    express .user .effect .provider [.«下载安装打开属于使用», .«注册登录属于使用»],
    express .provider .effect .user [.«平台规则并入», .«同等效力»]
      { required := [.«相关平台规则»] },
    express .provider .duty .user [.«提供或单独通知平台规则»]
      { required := [.«提供对应服务»],
        alternatives := [.«新增平台规则», .«修改平台规则»] }]
    (needs := ["平台规则集合"])

-- @518 · 阅读与注意提示
def paragraph_518 : Clause :=
  clause 518 "@518" "50563f7b2cc9b1cf" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .effect .user [.«已加粗重要条件»],
    express .minor .duty .provider [.«监护陪同阅读», .«取得监护同意»]
      { required := [.«未成年»] }]

-- @733 · 使用视为接受
def paragraph_733 : Clause :=
  clause 733 "@733" "658ec032ef0eab4b" [
    express .user .effect .provider [.«推定阅读», .«推定理解», .«推定同意主协议»]
      { required := [.«使用»] },
    express .user .permission .provider [.«不使用»]
      { required := [.«不同意»] }]

-- @806 · 转交运营
def paragraph_806 : Clause :=
  clause 806 "@806" "fe95f00ebd0aebd2" [
    express .provider .power .user [.«委托其他提供方»]
      { required := [.«运营需要»] },
    express .user .duty .provider [.«阅读对应页面规则»]
      { required := [.«使用他方服务»] },
    express .user .effect .provider [.«与提供方关系受约束»]
      { required := [.«接受他方服务»] },
    express .provider .duty .external [.«要求他方保护用户»]
      { required := [.«交由他方运营»] }]
    (needs := ["委托服务页面规则"])

-- @993 · 联系渠道
def paragraph_993 : Clause :=
  clause 993 "@993" "91771c30fa3ad870" [
    express .user .permission .provider [.«客户端反馈», .«邮件反馈»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- 1.1 · 获取渠道
def art1_1 : Clause :=
  clause 1084 "1.1" "363e4a80edc035d0" [
    express .user .permission .provider [.«官网访问», .«授权市场下载»],
    express .user .permission .provider [.«接口使用»]
      { required := [.«授权平台»] },
    express .provider .possibility .user [.«厂商预装»],
    express .provider .disclaimer .user [.«官方版本», .«正常使用»]
      { required := [.«非正规渠道»] },
    express .provider .disclaimer .user [.«非官方损失赔偿»]
      { required := [.«非官方版本导致损失»],
        excluded := [.«法律另定»] }]

-- 1.2 · 终端和接入费用
def art1_2 : Clause :=
  clause 1371 "1.2" "bf689dceac93abbf" [
    express .user .duty .provider [.«准备终端»],
    express .user .duty .provider [.«终端联网»]
      { required := [.«完整功能»] },
    express .user .liability .provider [.«承担网络费用»]]

-- 1.3 · 版本适配
def art1_3 : Clause :=
  clause 1451 "1.3" "be4eab580bdea7a9" [
    express .provider .effect .user [.«提供多端版本»],
    express .user .duty .provider [.«按设备获取适配版本», .«按设备下载安装»],
    express .user .permission .provider [.«卸载»]
      { required := [.«不再使用»] }]

-- 1.4 · 更新与停止旧版本
def art1_4 : Clause :=
  clause 1552 "1.4" "d0d30d6d59d0e145" [
    express .provider .possibility .user [.«更新软件», .«变更服务», .«暂停服务», .«终止服务», .«新增服务»]
      { alternatives := [.«体验需要», .«运营需要», .«安全需要», .«合规需要»] },
    express .user .permission .provider [.«更新软件», .«不更新软件»],
    express .provider .possibility .user [.«限制部分功能»]
      { required := [.«不更新»] },
    express .provider .possibility .user [.«提醒更新»],
    express .user .permission .provider [.«卸载»]
      { required := [.«不愿使用新版»] }]

-- 1.5 · 收费调整
def art1_5 : Clause :=
  clause 1770 "1.5" "78edcc6ce98a3c53" [
    express .provider .power .user [.«决定是否收费», .«决定收费方式», .«决定资费标准»]
      { required := [.«运营策略»] },
    express .provider .power .user [.«随时调整资费»]
      { alternatives := [.«业务发展», .«法规政策变化»] },
    express .provider .effect .user [.«资费发布即生效», .«资费并入协议»]
      { required := [.«资费规则发布»] },
    express .provider .duty .user [.«服务页通知或公告»]
      { required := [.«资费规则发布»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«不同意资费»] },
    express .user .effect .provider [.«视为接受资费»]
      { required := [.«资费规则发布», .«继续使用相关服务»] }]
    (needs := ["资费页面"])

-- 1.6 · 基础软件授权
def art1_6 : Clause :=
  clause 1948 "1.6" "8ef213f9655b1eaa" [
    express .user .permission .provider [.«使用软件»]
      { required := [.«个人用途», .«合法使用»],
        excluded := [.«商业用途», .«许可已撤销»] },
    express .provider .power .user [.«撤销软件许可»],
    express .provider .effect .user [.«非独占许可», .«保留未授予权利»],
    express .user .ban .provider [.«转让软件许可»],
    express .user .ban .provider [.«改编软件», .«复制软件», .«传播软件», .«爬取软件», .«垂直搜索», .«镜像软件», .«交易软件», .«其他未经授权使用»]
      { excluded := [.«事先明示书面授权»] }]

-- 1.7 · 侵权通知
def art1_7 : Clause :=
  clause 2088 "1.7" "c5e0edabd95532aa" [
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«发现侵权»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起通知»] },
    express .provider .duty .user [.«依法及时处理侵权投诉»]
      { required := [.«收到侵权通知»] }]

def formation : List Clause := [
  paragraph_37,
  paragraph_57,
  paragraph_268,
  paragraph_518,
  paragraph_733,
  paragraph_806,
  paragraph_993,
  art1_1,
  art1_2,
  art1_3,
  art1_4,
  art1_5,
  art1_6,
  art1_7]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
