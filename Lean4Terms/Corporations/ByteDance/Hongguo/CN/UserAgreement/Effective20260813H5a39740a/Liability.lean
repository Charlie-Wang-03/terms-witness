import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 12.1 · 不担保事项
def art12_1 : Clause :=
  clause 12757 "12.1" "244fc4af7eb5fad7" [
    express .provider .effect .user [.«现状提供»]]

-- 12.1(1) · 特定用途及预期
def art12_1_1 : Clause :=
  clause 12827 "12.1(1)" "5d03e27c8afec0d1" [
    express .provider .disclaimer .user [.«满足需求», .«特定用途», .«符合预期»]]
    (sources := [12757])

-- 12.1(2) · 服务质量
def art12_1_2 : Clause :=
  clause 12888 "12.1(2)" "8b0edb5ea7cd83e0" [
    express .provider .disclaimer .user [.«运行无干扰», .«及时性», .«安全性», .«可靠性», .«无错误»]]
    (sources := [12757])

-- 12.1(3) · 全部错误修复
def art12_1_3 : Clause :=
  clause 12923 "12.1(3)" "4dc06ef9dc62260e" [
    express .provider .disclaimer .user [.«全部纠错»]]
    (sources := [12757])

-- 12.1(4) · 使用风险为零
def art12_1_4 : Clause :=
  clause 12953 "12.1(4)" "91af15318bedc2bf" [
    express .provider .disclaimer .user [.«零风险»]]
    (sources := [12757])

-- 12.2 · 免责范围
def art12_2 : Clause :=
  clause 12983 "12.2" "40ad820418c39943" []
    (reason := "下列情形须导致暂停中止终止或直接间接损失且在法律范围内")

-- 12.2(1) · 不可抗力因素
def art12_2_1 : Clause :=
  clause 13073 "12.2(1)" "ab889cc1a44ca044" [
    express .provider .disclaimer .user [.«不可抗力损失»]
      { required := [.«不可抗力», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(2) · 外部不可控因素
def art12_2_2 : Clause :=
  clause 13127 "12.2(2)" "09bd352075fb4f74" [
    express .provider .disclaimer .user [.«外部不可控损失»]
      { required := [.«不可控因素», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(3) · 维护和提前告知
def art12_2_3 : Clause :=
  clause 13176 "12.2(3)" "1a725ae03b443136" [
    express .provider .disclaimer .user [.«维护损失»]
      { required := [.«检修维护升级», .«导致中断或损失», .«法律范围»] },
    express .provider .effort .user [.«提前通知»]
      { required := [.«检修维护升级»] }]
    (sources := [12983])

-- 12.2(4) · 设备故障
def art12_2_4 : Clause :=
  clause 13236 "12.2(4)" "826439410124b9a9" [
    express .provider .disclaimer .user [.«设备故障损失»]
      { required := [.«用户端设备通信故障», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(5) · 使用方式
def art12_2_5 : Clause :=
  clause 13285 "12.2(5)" "0f556a3678aef599" [
    express .provider .disclaimer .user [.«操作及使用风险»]
      { required := [.«导致中断或损失», .«法律范围»],
        alternatives := [.«操作不当», .«未经授权方式»] }]
    (sources := [12983])

-- 12.2(6) · 再传播
def art12_2_6 : Clause :=
  clause 13319 "12.2(6)" "1f500ea7080bf7ae" [
    express .provider .disclaimer .user [.«再传播风险»]
      { required := [.«他人转发分享», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(7) · 网络不稳
def art12_2_7 : Clause :=
  clause 13354 "12.2(7)" "1377228634152b32" [
    express .provider .disclaimer .user [.«网络不稳风险»]
      { required := [.«网络信号不稳等», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(8) · 版本不兼容
def art12_2_8 : Clause :=
  clause 13399 "12.2(8)" "9ea3ea26270f2fda" [
    express .provider .disclaimer .user [.«版本不兼容损失»]
      { required := [.«设备系统版本不匹配», .«导致中断或损失», .«法律范围»] }]
    (sources := [12983])

-- 12.2(9) · 其他不可控
def art12_2_9 : Clause :=
  clause 13437 "12.2(9)" "4b362bd0b3fd4fee" [
    express .provider .disclaimer .user [.«其他不可控损失»]
      { required := [.«导致中断或损失», .«法律范围»],
        alternatives := [.«不可控因素», .«不能合理预见»] }]
    (sources := [12983])

-- 12.3 · 涉财信息和损害
def art12_3 : Clause :=
  clause 13460 "12.3" "5cf72ce65d79e074" [
    express .user .advice .provider [.«谨慎判断»]
      { required := [.«涉财密码或广告»] },
    express .provider .disclaimer .user [.«财产等相关损害赔偿»]
      { required := [.«因涉财密码或广告损失»],
        excluded := [.«法律另定»] }]

-- 12.4 · 处置权限与主动发现
def art12_4 : Clause :=
  clause 13588 "12.4" "c71fe0e88e24956d" [
    express .provider .power .user [.«审核内容», .«处理违规内容»]
      { required := [.«违规内容»] },
    express .provider .noDuty .user [.«主动处置»],
    express .provider .disclaimer .user [.«及时发现», .«及时处理»]]

-- 12.5 · 平台判断与有权机关判断差异
def art12_5 : Clause :=
  clause 13668 "12.5" "bdcdd196be0b6cc0" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«与机关判断一致»]]

-- 12.6 · 发布地域与使用风险
def art12_6 : Clause :=
  clause 13764 "12.6" "07b4e6a0d0ff7d17" [
    express .provider .disclaimer .user [.«当地合法性», .«适当性»]
      { required := [.«非官方发布地区»],
        excluded := [.«明确另约»] },
    express .user .effect .provider [.«主动选择当地使用»]
      { required := [.«非官方发布地区»] },
    express .user .duty .provider [.«遵守当地法»]
      { required := [.«非官方发布地区»] },
    express .user .liability .provider [.«当地使用风险»]
      { required := [.«非官方发布地区»] }]

-- 12.7 · 损害范围和责任上限
def art12_7 : Clause :=
  clause 13911 "12.7" "aa734e27ad032907" [
    express .provider .disclaimer .user [.«间接损害», .«后果损害», .«惩罚损害», .«偶发损害», .«特别损害», .«刑罚性损害»]
      { required := [.«损失»],
        excluded := [.«法律另定»] },
    express .provider .effect .user [.«赔偿以已付费用为限»]
      { required := [.«赔偿责任»],
        excluded := [.«法律另定»] }]

def liability : List Clause := [
  art12_1,
  art12_1_1,
  art12_1_2,
  art12_1_3,
  art12_1_4,
  art12_2,
  art12_2_1,
  art12_2_2,
  art12_2_3,
  art12_2_4,
  art12_2_5,
  art12_2_6,
  art12_2_7,
  art12_2_8,
  art12_2_9,
  art12_3,
  art12_4,
  art12_5,
  art12_6,
  art12_7]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
