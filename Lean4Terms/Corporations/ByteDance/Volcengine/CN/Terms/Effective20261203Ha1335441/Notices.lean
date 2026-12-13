import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- 8.1 · 提供有效联系方式
def art8_1 : Clause :=
  clause 11098 "8.1" "04b05a3c17dda5ff" [
    express .user .duty .provider [.«提供有效联系方式»],
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变更»] },
    express .user .liability .provider [.«承担失联后果»]
      { required := [.«联系信息问题致失联»] }]

-- 8.2 · 发送业务等通知
def art8_2 : Clause :=
  clause 11218 "8.2" "d6ee520d083eedae" [
    express .provider .duty .user [.«发送业务等通知»],
    express .user .effect .provider [.«所留联系方式有效»],
    express .user .duty .provider [.«关注通知»]]

-- 8.2(1) · 公告即生效
def art8_2_1 : Clause :=
  clause 11447 "8.2(1)" "c54e69f5a52701f3" [
    express .provider .effect .user [.«公告即生效»]
      { required := [.«网页公告»],
        excluded := [.«另有说明»] }]
    (sources := [11218])

-- 8.2(2) · 视为送达
def art8_2_2 : Clause :=
  clause 11480 "8.2(2)" "f4b50ea1d57df2c5" [
    express .provider .effect .user [.«视为送达»]
      { required := [.«电子发送成功»] }]
    (sources := [11218])

-- 8.2(3) · 视为送达
def art8_2_3 : Clause :=
  clause 11536 "8.2(3)" "31cd193366c08a31" [
    express .provider .effect .user [.«视为送达»]
      { required := [.«纸质交邮后第三自然日»] }]
    (sources := [11218])

-- 8.3 · 发送验证及调研通知
def art8_3 : Clause :=
  clause 11570 "8.3" "77bafdb189aa51fd" [
    express .provider .possibility .user [.«发送验证及调研通知», .«发送商业信息»],
    express .user .permission .provider [.«短信退订», .«联系客服退订»]
      { required := [.«不愿接受商业信息»] }]

-- 8.4 · 联系客服
def art8_4 : Clause :=
  clause 11731 "8.4" "b3df0d41c101e632" [
    express .user .permission .provider [.«联系客服», .«工单联系», .«热线联系»]
      { alternatives := [.«疑问意见建议», .«认为侵权»] }]

-- 9.1 · 适用中国大陆法
def art9_1 : Clause :=
  clause 11846 "9.1" "b484b27ea2c688cf" [
    express .parties .effect .provider [.«适用中国大陆法»]]

-- 9.2 · 更新协议
def art9_2 : Clause :=
  clause 11907 "9.2" "69cabe58995b3f0a" [
    express .provider .possibility .user [.«更新协议»]
      { required := [.«政策技术功能等变化»] },
    express .provider .duty .user [.«发布更新», .«提示更新»]
      { required := [.«更新协议»] },
    express .user .effect .provider [.«接受更新»]
      { required := [.«更新后继续使用»] }]

-- 9.3 · 中文优先
def art9_3 : Clause :=
  clause 12017 "9.3" "51cbad718cfb4ef1" [
    express .provider .priority .user [.«中文优先»]
      { required := [.«语言版本不一致»] }
      (takesPriority := ["其他语言版本"])]
    (needs := ["其他语言版本"])

-- 9.3@12078 · 历史版本索引
def art9_3_12078 : Clause :=
  clause 12078 "9.3@12078" "7382b53807e77a9e" []
    (reason := "历史版本索引")

-- @12086 · 历史版本索引
def paragraph_12086 : Clause :=
  clause 12086 "@12086" "b95561dc9fa7ca2c" []
    (reason := "历史版本索引")

-- @12106 · 历史版本索引
def paragraph_12106 : Clause :=
  clause 12106 "@12106" "6b79d977fe876f17" []
    (reason := "历史版本索引")

-- @12126 · 历史版本索引
def paragraph_12126 : Clause :=
  clause 12126 "@12126" "5a9b84be88f2c136" []
    (reason := "历史版本索引")

def notices : List Clause := [
    art8_1,
    art8_2,
    art8_2_1,
    art8_2_2,
    art8_2_3,
    art8_3,
    art8_4,
    art9_1,
    art9_2,
    art9_3,
    art9_3_12078,
    paragraph_12086,
    paragraph_12106,
    paragraph_12126]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
