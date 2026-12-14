import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- @29 · 欢迎语
def paragraph_29 : Clause :=
  clause 29 "@29" "d7caef3ca534c443" []
    (reason := "问候不设置额外门槛")

-- @49 · 主体和服务范围
def paragraph_49 : Clause :=
  clause 49 "@49" "d62add2a0db25f37" [
    express .provider .effect .user [.«客户端及关联版本», .«网页及小程序», .«第三方SDK与API», .«创新终端», .«个性化推荐», .«发布信息», .«交互检索»]]

-- @248 · 协议与平台规范
def paragraph_248 : Clause :=
  clause 248 "@248" "c33648cb74e13843" [
    express .parties .effect .user [.«下载安装注册登录皆属使用»],
    express .provider .effect .user [.«纳入平台规范»]
      { required := [.«规范正式发布»] },
    express .user .duty .provider [.«遵守平台规范»]
      { required := [.«规范正式发布»] }]
    (needs := ["AI服务使用须知", "网盘服务协议", "平台规范与通知"])

-- @478 · 阅读提示
def paragraph_478 : Clause :=
  clause 478 "@478" "277864f913721e4a" [
    express .user .duty .provider [.«阅读理解协议», .«重点阅读重要条款»]
      { required := [.«开始使用前»] },
    express .provider .duty .user [.«重点免责加粗提示»],
    express .minor .duty .provider [.«监护人陪读», .«征得法定监护人同意»]
      { required := [.«未成年», .«使用前»] }]

-- @684 · 接受与停止
def paragraph_684 : Clause :=
  clause 684 "@684" "fa47d02259c0a968" [
    express .provider .effect .user [.«不能提供完整服务»]
      { required := [.«不同意»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«不同意»] },
    express .user .effect .provider [.«视为已理解», .«视为接受约束»]
      { alternatives := [.«自主同意», .«使用»] }]

-- @785 · 意见反馈
def paragraph_785 : Clause :=
  clause 785 "@785" "92a7e7b11424115e" [
    express .user .permission .provider [.«客户端反馈», .«官网首页反馈»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- 2.1 · 接入与来源
def art2_1 : Clause :=
  clause 891 "2.1" "a8a3d83db0175331" [
    express .user .permission .provider [.«厂商预装», .«授权市场获取», .«网页及小程序接入», .«SDK或API接入», .«创新形态接入»],
    express .provider .disclaimer .user [.«保证正常使用»]
      { excluded := [.«官方来源», .«授权渠道»] },
    express .provider .disclaimer .user [.«非官方版本损失»]
      { required := [.«非官方来源致损»],
        excluded := [.«法律明确另定»] }]
    (needs := ["授权渠道"])

-- 2.2 · 版本选择
def art2_2 : Clause :=
  clause 1132 "2.2" "047ea514e927d877" [
    express .provider .possibility .user [.«提供多端版本»],
    express .user .duty .provider [.«按设备获取适配版本», .«按设备下载安装»],
    express .user .permission .provider [.«自行卸载»]
      { required := [.«不再使用»] }]

-- 2.3 · 软件更新
def art2_3 : Clause :=
  clause 1225 "2.3" "e70f1bda4358fd1b" [
    express .provider .duty .user [.«不定期提供更新或变更»],
    express .user .permission .provider [.«选择更新», .«关闭自动更新»],
    express .provider .possibility .user [.«直接全部或部分更新»]
      { alternatives := [.«安全保障目的», .«服务提升目的»] },
    express .provider .duty .user [.«适当提示更新»]
      { required := [.«关闭自动更新», .«提示可行»] },
    express .user .permission .provider [.«接受更新»]
      { required := [.«关闭自动更新»] },
    express .user .effect .provider [.«部分功能受限或失效»]
      { required := [.«选择不更新»] }]

-- 2.4 · 未经授权使用
def art2_4 : Clause :=
  clause 1496 "2.4" "f064cb14299e82e4" [
    express .user .ban .provider [.«未经授权访问使用», .«改编软件», .«复制软件», .«传播软件», .«垂直搜索», .«镜像», .«交易软件»]
      { excluded := [.«事先明示书面授权»] }]

-- 2.5 · 终端与费用
def art2_5 : Clause :=
  clause 1577 "2.5" "1ca4c7be77a0b6d3" [
    express .user .duty .provider [.«自行备妥终端», .«承担必要费用»]
      { required := [.«使用»] },
    express .user .possibility .provider [.«需要联网»]
      { required := [.«使用全部功能»] }]

-- 2.6 · 软件许可
def art2_6 : Clause :=
  clause 1686 "2.6" "467ab655bf107958" [
    express .user .permission .provider [.«使用软件与服务»]
      { required := [.«个人使用», .«合法使用»],
        excluded := [.«商业使用», .«许可已撤销»] },
    express .provider .effect .user [.«许可不可转让», .«许可非独占», .«保留未授权权利»],
    express .provider .power .user [.«撤销软件许可»],
    express .user .duty .provider [.«另取公司书面许可»]
      { required := [.«拟行使未明示授权权利»] },
    express .provider .effect .user [.«不构成弃权»]
      { required := [.«未行使权利»] }]

-- 2.7 · 游客和实名
def art2_7 : Clause :=
  clause 1814 "2.7" "d7ee1519188906ef" [
    express .user .permission .provider [.«游客使用»]
      { excluded := [.«已注册»] },
    express .user .possibility .provider [.«部分功能受限»]
      { excluded := [.«已注册»] },
    express .user .duty .provider [.«完成实名», .«登录账号»]
      { alternatives := [.«需实名功能», .«发布», .«评论»] }]
    (needs := ["实名适用规范"])

def formation : List Clause := [
  paragraph_29,
  paragraph_49,
  paragraph_248,
  paragraph_478,
  paragraph_684,
  paragraph_785,
  art2_1,
  art2_2,
  art2_3,
  art2_4,
  art2_5,
  art2_6,
  art2_7]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
