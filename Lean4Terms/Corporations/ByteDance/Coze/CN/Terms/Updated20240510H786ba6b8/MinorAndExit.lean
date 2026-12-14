import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 18.1 · 使用条件
def art18_1 : Clause :=
  clause 16023 "18.1" "8c80ef71747f363a" [
    express .minor .duty .provider [.«监护指导下阅读并同意», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 18.2 · 个人信息
def art18_2 : Clause :=
  clause 16093 "18.2" "b99c255c9757916b" [
    express .minor .advice .provider [.«谨慎保护个人信息»]
      { required := [.«未成年», .«填写个人信息»] },
    express .minor .duty .provider [.«取得监护人同意», .«在监护人指导下正确使用»]
      { required := [.«未成年», .«使用»] }]

-- 18.3 · 违约责任
def art18_3 : Clause :=
  clause 16178 "18.3" "4d92a1ebe8435712" [
    express .minor .liability .provider [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] },
    express .guardian .liability .user [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] }]

-- 18.4 · 特别提示
def art18_4 : Clause :=
  clause 16248 "18.4" "b588e74ee8e75603" []
    (reason := "分项引导")

-- 18.4(1) · 合理使用
def art18_4_1 : Clause :=
  clause 16265 "18.4(1)" "74442ac161fe55ce" [
    express .minor .duty .provider [.«监督指导下合理使用网络», .«避免沉迷», .«养成良好习惯»]
      { required := [.«青少年使用»] }]
    (sources := [16248])

-- 18.4(2) · 发布素材
def art18_4_2 : Clause :=
  clause 16332 "18.4(2)" "42bb4cdb7c5767a1" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年使用»] },
    express .user .advice .provider [.«遵守法律法规», .«慎发未成年人素材»],
    express .user .effect .provider [.«视为已获权利人同意»]
      { required := [.«发布未成年人素材»] },
    express .provider .permission .user [.«使用处理未成年人素材»]
      { required := [.«发布未成年人素材»] }]
    (sources := [16248])
    (needs := ["全国青少年网络文明公约"])

-- @16495 · 连续服务
def paragraph_16495 : Clause :=
  clause 16495 "@16495" "f0a3d0a49e76ddd0" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«保障连续性及安全性»],
    express .provider .possibility .user [.«服务中断不可用或损失»]
      { alternatives := [.«不可抗力», .«网络原因», .«第三方服务瑕疵», .«第三方网站», .«其他技术风险»] }]

-- @16649 · 服务调整
def paragraph_16649 : Clause :=
  clause 16649 "@16649" "41deab21fc91800f" [
    express .provider .power .user [.«决定功能范围», .«修改服务», .«中断服务», .«暂停服务», .«终止服务»]
      { alternatives := [.«整体运营需要», .«平台安全需要»] }]

-- @16718 · 终止
def paragraph_16718 : Clause :=
  clause 16718 "@16718" "740d7e2eba28258d" [
    express .user .permission .provider [.«随时停用»],
    express .provider .power .user [.«终止服务», .«终止条款»],
    express .provider .noDuty .user [.«通知终止»],
    express .parties .effect .user [.«协议自动终止»]
      { alternatives := [.«平台终止账号», .«用户删除账号»] }]

-- @16800 · 存续
def paragraph_16800 : Clause :=
  clause 16800 "@16800" "8137fa96b04c7e90" [
    express .parties .effect .user [.«已授权利及许可存续»]
      { required := [.«协议终止»] },
    express .parties .effect .user [.«其他约定存续»]
      { required := [.«协议终止», .«性质可存续»] }]

def minorAndExit : List Clause := [
  art18_1,
  art18_2,
  art18_3,
  art18_4,
  art18_4_1,
  art18_4_2,
  paragraph_16495,
  paragraph_16649,
  paragraph_16718,
  paragraph_16800]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
