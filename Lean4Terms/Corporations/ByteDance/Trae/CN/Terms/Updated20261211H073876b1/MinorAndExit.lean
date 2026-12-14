import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- 15.1 · 使用条件
def art15_1 : Clause :=
  clause 11912 "15.1" "189fc9b517204045" [
    express .minor .duty .provider [.«监护指导下阅读并同意», .«取得监护人同意»]
      { required := [.«未成年», .«拟使用»] }]

-- 15.2 · 个人信息
def art15_2 : Clause :=
  clause 11982 "15.2" "be00728e7fe5bb95" [
    express .minor .advice .provider [.«谨慎保护个人信息»]
      { required := [.«未成年», .«填写个人信息»] },
    express .minor .duty .provider [.«取得监护人同意», .«在监护人指导下正确使用»]
      { required := [.«未成年», .«使用»] }]

-- 15.3 · 违约责任
def art15_3 : Clause :=
  clause 12067 "15.3" "3f5b83b4ef360907" [
    express .minor .liability .provider [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] },
    express .guardian .liability .user [.«依法承担相关责任»]
      { required := [.«未成年»],
        alternatives := [.«违法», .«违约»] }]

-- 15.4 · 特别提示
def art15_4 : Clause :=
  clause 12137 "15.4" "f863daa1f7fb21bb" []
    (reason := "分项引导")

-- 15.4(1) · 合理使用
def art15_4_1 : Clause :=
  clause 12154 "15.4(1)" "74442ac161fe55ce" [
    express .minor .duty .provider [.«监督指导下合理使用网络», .«避免沉迷», .«养成良好习惯»]
      { required := [.«青少年使用»] }]
    (sources := [12137])

-- 15.4(2) · 发布素材
def art15_4_2 : Clause :=
  clause 12221 "15.4(2)" "42bb4cdb7c5767a1" [
    express .minor .duty .provider [.«遵守青少年公约»]
      { required := [.«青少年使用»] },
    express .user .advice .provider [.«遵守法律法规», .«慎发未成年人素材»],
    express .user .effect .provider [.«视为已获权利人同意»]
      { required := [.«发布未成年人素材»] },
    express .provider .permission .user [.«使用处理未成年人素材»]
      { required := [.«发布未成年人素材»] }]
    (sources := [12137])
    (needs := ["全国青少年网络文明公约"])

-- @12383 · 连续服务
def paragraph_12383 : Clause :=
  clause 12383 "@12383" "f0a3d0a49e76ddd0" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«保障连续性及安全性»],
    express .provider .possibility .user [.«服务中断不可用或损失»]
      { alternatives := [.«不可抗力», .«网络原因», .«第三方服务瑕疵», .«第三方网站», .«其他技术风险»] }]

-- @12537 · 服务调整
def paragraph_12537 : Clause :=
  clause 12537 "@12537" "41deab21fc91800f" [
    express .provider .power .user [.«决定功能范围», .«修改服务», .«中断服务», .«暂停服务», .«终止服务»]
      { alternatives := [.«整体运营需要», .«平台安全需要»] }]

-- @12606 · 终止
def paragraph_12606 : Clause :=
  clause 12606 "@12606" "740d7e2eba28258d" [
    express .user .permission .provider [.«随时停用»],
    express .provider .power .user [.«终止服务», .«终止条款»],
    express .provider .noDuty .user [.«通知终止»],
    express .parties .effect .user [.«协议自动终止»]
      { alternatives := [.«平台终止账号», .«用户删除账号»] }]

-- @12688 · 存续
def paragraph_12688 : Clause :=
  clause 12688 "@12688" "8137fa96b04c7e90" [
    express .parties .effect .user [.«已授权利及许可存续»]
      { required := [.«协议终止»] },
    express .parties .effect .user [.«其他约定存续»]
      { required := [.«协议终止», .«性质可存续»] }]

def minorAndExit : List Clause := [
  art15_1,
  art15_2,
  art15_3,
  art15_4,
  art15_4_1,
  art15_4_2,
  paragraph_12383,
  paragraph_12537,
  paragraph_12606,
  paragraph_12688]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
