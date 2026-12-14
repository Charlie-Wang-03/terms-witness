import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 6.1 · 未许可利用
def art6_1 : Clause :=
  clause 6932 "6.1" "b4e00564ad33c16f" []
    (reason := "下列各项继承书面许可例外与四种参与方式")

-- 6.1.1 · 商用利用
def art6_1_1 : Clause :=
  clause 6997 "6.1.1" "9c7ec2ee3394a8f3" [
    express .userOrThird .ban .provider [.«复制信息», .«读取信息», .«采用信息»]
      { required := [.«商业用途»],
        excluded := [.«公司书面许可»] } (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [6932])

-- 6.1.2 · 异地展示
def art6_1_2 : Clause :=
  clause 7057 "6.1.2" "15b60bb1e9e622ed" [
    express .userOrThird .ban .provider [.«源页外展示»]
      { alternatives := [.«擅自编辑», .«擅自整理», .«擅自编排»],
        excluded := [.«公司书面许可»] } (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [6932])

-- 6.1.3 · 流量引导
def art6_1_3 : Clause :=
  clause 7122 "6.1.3" "c264d5f8371be517" [
    express .userOrThird .ban .provider [.«流量阅读引导», .«转移流量阅读», .«劫持流量阅读», .«其他不利引流»]
      { required := [.«采用识别方法», .«造成不利影响»],
        excluded := [.«公司书面许可»] } (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [6932])

-- 6.1.4 · 其他非法利用
def art6_1_4 : Clause :=
  clause 7206 "6.1.4" "c00821dfb4dc4004" [
    express .userOrThird .ban .provider [.«其他非法获取信息», .«其他非法使用信息»]
      { excluded := [.«公司书面许可»] } (ways := [.direct, .authorize, .allow, .assist])]
    (sources := [6932])

-- 6.2 · 获取和权利管理
def art6_2 : Clause :=
  clause 7244 "6.2" "45839892186235ae" [
    express .userOrThird .ban .provider [.«直接获取信息», .«间接获取信息», .«删除权利管理信息», .«更改权利管理信息»]
      { excluded := [.«公司书面许可»] }]

-- 6.3 · 许可后分享
def art6_3 : Clause :=
  clause 7399 "6.3" "65963ca4e171314a" []
    (reason := "下列各项均以获得书面许可和分享转发等为前提")

-- 6.3.1 · 统计数据
def art6_3_1 : Clause :=
  clause 7459 "6.3.1" "5c090b32542fd057" [
    express .userOrThird .ban .provider [.«公示数据», .«向第三人提供数据», .«泄露数据»]
      { required := [.«公司书面许可», .«分享转发等», .«已获取相关统计数据»],
        excluded := [.«事先书面同意»] }]
    (sources := [7399])

-- 6.3.2 · 源页面保护
def art6_3_2 : Clause :=
  clause 7545 "6.3.2" "76c157b5978ef8aa" [
    express .userOrThird .ban .provider [.«改动源页», .«妨碍源页展示»]
      { required := [.«公司书面许可», .«分享转发等»] }]
    (sources := [7399])

-- 6.3.3 · 防抓取义务
def art6_3_3 : Clause :=
  clause 7673 "6.3.3" "9e2dde9947f9d442" [
    express .userOrThird .duty .provider [.«防范第三方非法获取»]
      { required := [.«公司书面许可», .«分享转发等»] }]
    (sources := [7399])

-- 6.3.4 · 许可用途
def art6_3_4 : Clause :=
  clause 7754 "6.3.4" "8f5e47848bee6369" [
    express .userOrThird .ban .provider [.«超目的使用»]
      { required := [.«公司书面许可», .«分享转发等», .«超出许可用途»] },
    express .userOrThird .ban .provider [.«销售数据», .«商用数据», .«泄露数据», .«向第三人提供数据», .«允许第三人使用数据»]
      { required := [.«公司书面许可», .«分享转发等»] } (reading := .independentBans),
    express .userOrThird .ban .provider [.«销售数据», .«商用数据», .«泄露数据», .«向第三人提供数据», .«允许第三人使用数据»]
      { required := [.«公司书面许可», .«分享转发等», .«超出许可用途»] } (reading := .purposeLimited)]
    (sources := [7399])

-- 6.3.5 · 其他标准
def art6_3_5 : Clause :=
  clause 7826 "6.3.5" "6b3081b51125ebf2" [
    express .userOrThird .duty .provider [.«遵守其他分享标准»]
      { required := [.«公司书面许可», .«向第三人»],
        alternatives := [.«分享», .«转发», .«复制»] }]
    (sources := [7399])
    (needs := ["其他分享标准"])

def informationUse : List Clause := [
  art6_1,
  art6_1_1,
  art6_1_2,
  art6_1_3,
  art6_1_4,
  art6_2,
  art6_3,
  art6_3_1,
  art6_3_2,
  art6_3_3,
  art6_3_4,
  art6_3_5]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
