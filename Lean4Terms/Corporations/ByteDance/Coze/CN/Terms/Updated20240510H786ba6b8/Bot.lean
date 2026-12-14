import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- @12178 · 机器人权属
def paragraph_12178 : Clause :=
  clause 12178 "@12178" "6e1d52a53830072a" [
    express .user .effect .provider [.«享有机器人及其他软件»]
      { required := [.«通过服务创建»] },
    express .provider .effect .user [.«保留服务权利及利益»]]

-- @12257 · 发布许可
def paragraph_12257 : Clause :=
  clause 12257 "@12257" "7939582d36af670c" [
    express .user .permission .provider [.«第三方分发机器人», .«第三方发布机器人»],
    express .provider .permission .user [.«使用机器人»]
      { alternatives := [.«分发机器人», .«发布机器人»] },
    express .otherUser .permission .user [.«使用机器人»]
      { alternatives := [.«分发机器人», .«发布机器人»] },
    express .user .duty .provider [.«遵守本协议», .«遵守第三方平台协议», .«遵守法律法规», .«满足适用透明度要求»]
      { alternatives := [.«分发机器人», .«发布机器人»] }]
    (sources := [12178])
    (needs := ["第三方平台条件"])

-- @12454 · 最终用户
def paragraph_12454 : Clause :=
  clause 12454 "@12454" "ace968b695aa78f9" [
    express .otherUser .effect .user [.«视为最终用户»]
      { alternatives := [.«访问机器人», .«使用机器人»] },
    express .provider .effect .user [.«与最终用户无直接关系»],
    express .provider .disclaimer .user [.«开发者处理最终用户信息»]]

-- @12550 · 通知同意
def paragraph_12550 : Clause :=
  clause 12550 "@12550" "bda3965d4795fbe9" [
    express .user .liability .provider [.«服务使用与机器人操作责任»]
      { alternatives := [.«使用», .«操作机器人»] },
    express .user .duty .otherUser [.«依法通知并获同意»]
      { alternatives := [.«使用», .«操作机器人»] },
    express .user .duty .otherUser [.«事前明确通知», .«事前取得必要同意»]
      { alternatives := [.«收集最终用户信息», .«使用最终用户信息»] },
    express .user .duty .otherUser [.«展示隐私政策或单独同意通知», .«准确说明收集使用及共享»]
      { required := [.«有最终用户»] }]
    (sources := [12454])

-- @12759 · 年龄适配
def paragraph_12759 : Clause :=
  clause 12759 "@12759" "7fe2b1f525a2b32b" [
    express .user .duty .otherUser [.«适合最终用户年龄»]
      { required := [.«创建机器人»] },
    express .user .duty .otherUser [.«适合全年龄»]
      { required := [.«创建机器人», .«不清楚最终用户年龄»] }]
    (sources := [12454])

-- @12832 · 儿童限制
def paragraph_12832 : Clause :=
  clause 12832 "@12832" "ca4ac6063fc8508b" [
    express .user .ban .otherUser [.«面向十三岁以下儿童»]
      { required := [.«创建机器人»] }]
    (sources := [12454])

-- @12862 · 数据保护
def paragraph_12862 : Clause :=
  clause 12862 "@12862" "5fc3bcc94378109a" [
    express .user .duty .otherUser [.«保护最终用户数据»]
      { required := [.«有最终用户»] },
    express .user .liability .otherUser [.«最终用户数据责任»]
      { required := [.«有最终用户»] },
    express .user .duty .provider [.«及时通知平台», .«告知原因及补救预防措施»]
      { alternatives := [.«最终用户数据泄露», .«发生违约»] }]

-- @12932 · 行权响应
def paragraph_12932 : Clause :=
  clause 12932 "@12932" "0b87c7f2d77b3dec" [
    express .user .duty .otherUser [.«及时响应行权»]
      { required := [.«最终用户依法行使个人信息或隐私权»] }]

-- @12966 · 合规及损失
def paragraph_12966 : Clause :=
  clause 12966 "@12966" "f68c71a209ba663f" [
    express .user .duty .provider [.«遵守法律法规», .«要求最终用户守法»],
    express .user .liability .provider [.«使用服务致人身财产损失»]
      { required := [.«使用致损»] }]
    (needs := ["个人信息保护法"])

-- @13033 · 赔偿与辩护
def paragraph_13033 : Clause :=
  clause 13033 "@13033" "8cea0a1f178f2fa2" []
    (reason := "下列两类索赔的共同受益人为公司与关联方")

-- 12(1) · 插件索赔
def art12_1 : Clause :=
  clause 13085 "12(1)" "09c42ab9a3632306" [
    express .user .duty .provider [.«为公司及关联方赔偿辩护»]
      { required := [.«公司或关联方被索赔»],
        alternatives := [.«开发插件所致», .«部署插件所致», .«使用插件所致»] }]
    (sources := [13033])

-- 12(2) · 机器人索赔
def art12_2 : Clause :=
  clause 13103 "12(2)" "6886aaa710f0213d" [
    express .user .duty .provider [.«为公司及关联方赔偿辩护»]
      { required := [.«公司或关联方被索赔»],
        alternatives := [.«最终用户使用机器人所致», .«最终用户操作所致»] },
    express .user .duty .provider [.«为人员赔偿辩护»]
      { required := [.«人员被索赔»],
        alternatives := [.«最终用户使用机器人所致», .«最终用户操作所致»] }]
    (sources := [13033])

-- @13174 · 赔偿范围
def paragraph_13174 : Clause :=
  clause 13174 "@13174" "7bd62781ae017bab" [
    express .user .duty .provider [.«赔偿公司关联方及人员全部损失»]
      { required := [.«用户行为导致»],
        alternatives := [.«向第三方赔偿», .«国家机关处罚», .«其他经济损失», .«商誉损失»] }]

def bot : List Clause := [
  paragraph_12178,
  paragraph_12257,
  paragraph_12454,
  paragraph_12550,
  paragraph_12759,
  paragraph_12832,
  paragraph_12862,
  paragraph_12932,
  paragraph_12966,
  paragraph_13033,
  art12_1,
  art12_2,
  paragraph_13174]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
