import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 17.1 · 使用条件
def art17_1 : Clause :=
  clause 16944 "17.1" "6823017afe5c551a" [
    express .minor .duty .provider [.«监护指导下阅读并同意», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 17.2 · 个人信息
def art17_2 : Clause :=
  clause 17014 "17.2" "efa45770d4a2e89f" [
    express .minor .advice .provider [.«谨慎保护个人信息»]
      { required := [.«未成年», .«填写个人信息»] },
    express .minor .duty .provider [.«取得监护人同意», .«在监护人指导下正确使用»]
      { required := [.«未成年», .«使用»] }]

-- 17.3 · 违约责任
def art17_3 : Clause :=
  clause 17099 "17.3" "73d5f84a16b3a61f" [
    express .minor .liability .provider [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] },
    express .guardian .liability .user [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] }]

-- 17.4 · 特别提示
def art17_4 : Clause :=
  clause 17169 "17.4" "a1487327132eee6a" []
    (reason := "分项引导")

-- 17.4(1) · 合理使用
def art17_4_1 : Clause :=
  clause 17186 "17.4(1)" "74442ac161fe55ce" [
    express .minor .duty .provider [.«监督指导下合理使用网络», .«避免沉迷», .«养成良好习惯»]
      { required := [.«青少年使用»] }]
    (sources := [17169])

-- 17.4(2) · 发布素材
def art17_4_2 : Clause :=
  clause 17253 "17.4(2)" "42bb4cdb7c5767a1" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年使用»] },
    express .user .advice .provider [.«遵守法律法规», .«慎发未成年人素材»],
    express .user .effect .provider [.«视为已获权利人同意»]
      { required := [.«发布未成年人素材»] },
    express .provider .permission .user [.«使用处理未成年人素材»]
      { required := [.«发布未成年人素材»] }]
    (sources := [17169])
    (needs := ["全国青少年网络文明公约"])

-- @17415 · 连续服务
def paragraph_17415 : Clause :=
  clause 17415 "@17415" "f0a3d0a49e76ddd0" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«保障连续性及安全性»],
    express .provider .possibility .user [.«服务中断不可用或损失»]
      { alternatives := [.«不可抗力», .«网络原因», .«第三方服务瑕疵», .«第三方网站», .«其他技术风险»] }]

-- @17569 · 服务调整
def paragraph_17569 : Clause :=
  clause 17569 "@17569" "41deab21fc91800f" [
    express .provider .power .user [.«决定功能范围», .«修改服务», .«中断服务», .«暂停服务», .«终止服务»]
      { alternatives := [.«整体运营需要», .«平台安全需要»] }]

-- @17638 · 终止
def paragraph_17638 : Clause :=
  clause 17638 "@17638" "b650ff20cce5fed7" [
    express .user .permission .provider [.«随时停用»],
    express .provider .power .user [.«终止服务», .«终止条款»],
    express .provider .noDuty .user [.«通知终止»],
    express .parties .effect .user [.«协议自动终止»]
      { alternatives := [.«平台终止账号», .«用户删除账号»] }]

-- @17720 · 存续
def paragraph_17720 : Clause :=
  clause 17720 "@17720" "8137fa96b04c7e90" [
    express .parties .effect .user [.«已授权利及许可存续»]
      { required := [.«协议终止»] },
    express .parties .effect .user [.«其他约定存续»]
      { required := [.«协议终止», .«性质可存续»] }]

def minorAndExit : List Clause := [
  art17_1,
  art17_2,
  art17_3,
  art17_4,
  art17_4_1,
  art17_4_2,
  paragraph_17415,
  paragraph_17569,
  paragraph_17638,
  paragraph_17720]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
