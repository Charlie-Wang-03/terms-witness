import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- @10536 · 平台保留
def paragraph_10536 : Clause :=
  clause 10536 "@10536" "50515da6568f371c" [
    express .provider .effect .user [.«保留服务权利及利益», .«许可方保留服务权利», .«输出知识产权除外»],
    express .provider .effect .user [.«享有开发运营数据信息权利»]
      { required := [.«法律允许»] }]

-- @10666 · 访问许可
def paragraph_10666 : Clause :=
  clause 10666 "@10666" "ea65bb012314f978" [
    express .user .permission .provider [.«访问服务», .«使用服务»]
      { required := [.«守约», .«个人目的», .«非商业目的»],
        excluded := [.«许可已撤销»] },
    express .provider .effect .user [.«许可非独占»],
    express .user .ban .provider [.«转让服务许可», .«再许可服务»],
    express .provider .power .user [.«随时终止许可»]
      { required := [.«书面通知»],
        excluded := [.«法律禁止或限制»] }]

-- @10786 · 权利保留
def paragraph_10786 : Clause :=
  clause 10786 "@10786" "7b27e1642ea822b5" [
    express .provider .effect .user [.«保留未授予权利»],
    express .provider .effect .user [.«不构成放弃»]
      { required := [.«未行使权利»] },
    express .user .duty .provider [.«另获书面许可»]
      { required := [.«行使未明示权利»] }]

-- @10858 · 输出权利
def paragraph_10858 : Clause :=
  clause 10858 "@10858" "fe7a28645a4f88c9" [
    express .provider .effect .user [.«不主张模型输出权利»]]

-- @10895 · 内容权属
def paragraph_10895 : Clause :=
  clause 10895 "@10895" "98a308810f70b7a3" [
    express .user .duty .provider [.«保证原创或已获含转授权的许可», .«遵守所授许可»]
      { required := [.«提供内容»] },
    express .user .effect .provider [.«本人或原始权利人享有知识产权»]
      { required := [.«提供内容»],
        excluded := [.«违反法律法规»] }]

-- @11110 · 存储
def paragraph_11110 : Clause :=
  clause 11110 "@11110" "9a8d93eccf22e8d7" [
    express .provider .noDuty .user [.«存储内容», .«维护内容», .«提供内容副本»],
    express .user .possibility .provider [.«丢失内容», .«内容无法恢复»]
      { required := [.«使用»] },
    express .user .liability .provider [.«内容全部责任»]
      { required := [.«提供内容»] }]

-- @11179 · 多方许可
def paragraph_11179 : Clause :=
  clause 11179 "@11179" "82699b6a18816fa9" [
    express .provider .permission .user [.«永久全球免费不可撤销多层再许可转让内容», .«复制翻译汇编传播改编衍生表演展示», .«跨端使用内容», .«开发改进产品使用内容», .«自行或许可第三方宣传研究使用内容»]
      { required := [.«提供内容»] },
    express .external .permission .user [.«永久全球免费不可撤销多层再许可转让内容», .«复制翻译汇编传播改编衍生表演展示»]
      { required := [.«提供内容», .«关联公司或第三方伙伴»] },
    express .otherUser .permission .user [.«永久全球免费不可撤销多层再许可转让内容», .«复制翻译汇编传播改编衍生表演展示»]
      { required := [.«提供内容»] },
    express .provider .permission .user [.«跨端使用输出», .«开发改进产品使用输出», .«自行或许可第三方宣传研究使用输出»]
      { required := [.«生成输出»] }]
    (sources := [10895])

-- @11530 · 品牌素材
def paragraph_11530 : Clause :=
  clause 11530 "@11530" "ea86f5e89609f78a" [
    express .provider .permission .user [.«使用复制展示标志及推广素材»]
      { required := [.«植入自有或获许可标志素材»] },
    express .user .ban .provider [.«向平台主张品牌权利»]
      { required := [.«植入自有或获许可标志素材»] },
    express .user .duty .provider [.«确保有权许可», .«确保平台使用不侵权»]
      { required := [.«植入自有或获许可标志素材»] }]
    (sources := [11179])

-- @11716 · 平台维权
def paragraph_11716 : Clause :=
  clause 11716 "@11716" "c3b312c6bc7466a2" [
    express .provider .permission .user [.«自行或委托第三方维权», .«监测发函诉讼仲裁调解和解»]
      { required := [.«提供内容»] },
    express .provider .power .user [.«独立决定并实施维权»]
      { required := [.«提供内容»] }]

-- @11821 · 用户保证
def paragraph_11821 : Clause :=
  clause 11821 "@11821" "75f7e6a3db4cea19" [
    express .user .duty .provider [.«保证原创或授权», .«保证不侵权», .«遵守法律法规», .«遵守本协议»]
      { required := [.«提供内容»] },
    express .user .liability .provider [.«公司因内容产生的法律责任»]
      { required := [.«内容引起或相关»] }]

-- @11926 · 隐私放弃
def paragraph_11926 : Clause :=
  clause 11926 "@11926" "ac4d1565e062ce86" [
    express .user .effect .provider [.«放弃内容相关隐私及类似权利»]
      { required := [.«提供内容»] },
    express .user .ban .provider [.«就此维权»]
      { required := [.«提供内容»] }]

-- @11989 · 保密与披露
def paragraph_11989 : Clause :=
  clause 11989 "@11989" "44cf1ebce9adf430" [
    express .user .ban .provider [.«提供保密信息»],
    express .provider .noDuty .user [.«保密用户内容»],
    express .provider .possibility .user [.«披露用户内容»]
      { alternatives := [.«法律合规需要», .«履约需要», .«防止欺诈», .«修复安全技术问题»] }]

-- @12073 · 个人信息
def paragraph_12073 : Clause :=
  clause 12073 "@12073" "3503783dbb867579" [
    express .user .liability .provider [.«个人信息责任»]
      { required := [.«内容含个人信息»] },
    express .user .duty .provider [.«确认权利人或行为合法», .«依法处理个人信息»]
      { required := [.«内容含个人信息»] }]
    (needs := ["个人信息保护法"])

def rights : List Clause := [
  paragraph_10536,
  paragraph_10666,
  paragraph_10786,
  paragraph_10858,
  paragraph_10895,
  paragraph_11110,
  paragraph_11179,
  paragraph_11530,
  paragraph_11716,
  paragraph_11821,
  paragraph_11926,
  paragraph_11989,
  paragraph_12073]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
