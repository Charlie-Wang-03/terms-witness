import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
open Lean4Terms.Agreements

-- 14.1 · 不担保事项
def art14_1 : Clause :=
  clause 11089 "14.1" "0edb63a9ed7d7216" [
    express .provider .effect .user [.«现状提供»]]

-- 14.1.1 · 特定用途及预期
def art14_1_1 : Clause :=
  clause 11160 "14.1.1" "d423a5013f5c585c" [
    express .provider .disclaimer .user [.«满足需求», .«特定用途», .«符合预期»]]
    (sources := [11089])

-- 14.1.2 · 运行可靠与信息安全
def art14_1_2 : Clause :=
  clause 11223 "14.1.2" "0b01a81cf9e9e7fe" [
    express .provider .disclaimer .user [.«运行无干扰», .«及时性», .«安全性», .«可靠性», .«无错误», .«永久可用»]]
    (sources := [11089])

-- 14.1.3 · 全部错误修复
def art14_1_3 : Clause :=
  clause 11269 "14.1.3" "19c068a51e941ee2" [
    express .provider .disclaimer .user [.«全部纠错»]]
    (sources := [11089])

-- 14.1.4 · 使用风险为零
def art14_1_4 : Clause :=
  clause 11301 "14.1.4" "8bfba3d02eebc9a3" [
    express .provider .disclaimer .user [.«零风险»]]
    (sources := [11089])

-- 14.2 · 服务中断和免责条件
def art14_2 : Clause :=
  clause 11335 "14.2" "c5c8a814088d4c95" [
    express .provider .effort .user [.«保持连续», .«保持安全»]]

-- 14.2.1 · 不可抗力因素
def art14_2_1 : Clause :=
  clause 11441 "14.2.1" "11b8fc75bfa42057" [
    express .provider .disclaimer .user [.«不可抗力损失»]
      { required := [.«不可抗力», .«导致中断或损失», .«法律范围»] }]
    (sources := [11335])

-- 14.2.2 · 外部不可控因素
def art14_2_2 : Clause :=
  clause 11499 "14.2.2" "6f809ef7032004d5" [
    express .provider .disclaimer .user [.«外部不可控损失»]
      { required := [.«不可控因素», .«导致中断或损失», .«法律范围»] }]
    (sources := [11335])

-- 14.2.3 · 维护和提前告知
def art14_2_3 : Clause :=
  clause 11553 "14.2.3" "eafe76a674dbc558" [
    express .provider .disclaimer .user [.«维护损失»]
      { required := [.«检修维护升级», .«导致中断或损失», .«法律范围»] },
    express .provider .effort .user [.«提前通知»]
      { required := [.«检修维护升级»] }]
    (sources := [11335])

-- 14.3 · 涉财信息和损害
def art14_3 : Clause :=
  clause 11617 "14.3" "5e51ac69a0582ee2" [
    express .user .advice .provider [.«谨慎判断»]
      { required := [.«涉财密码或广告»] },
    express .provider .disclaimer .user [.«财产等相关损害赔偿»]
      { required := [.«因涉财密码或广告损失»],
        excluded := [.«法律另定»] }]

-- 14.4 · 处置权限与主动发现
def art14_4 : Clause :=
  clause 11745 "14.4" "82ba9956e7816cd8" [
    express .provider .power .user [.«审核内容», .«处理违规内容»]
      { required := [.«违规内容»] },
    express .provider .noDuty .user [.«主动处置»],
    express .provider .disclaimer .user [.«及时发现», .«及时处理»]]

-- 14.5 · 平台判断与有权机关判断差异
def art14_5 : Clause :=
  clause 11825 "14.5" "fac58f431bedd4db" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«与机关判断一致»]]

-- 14.6 · 发布地域与使用风险
def art14_6 : Clause :=
  clause 11921 "14.6" "6c03f0672d9cb93f" [
    express .provider .disclaimer .user [.«当地合法性», .«适当性»]
      { required := [.«非官方发布地区»],
        excluded := [.«明确另约»] },
    express .user .effect .provider [.«主动选择当地使用»]
      { required := [.«非官方发布地区»] },
    express .user .duty .provider [.«遵守当地法»]
      { required := [.«非官方发布地区»] },
    express .user .liability .provider [.«当地使用风险»]
      { required := [.«非官方发布地区»] }]

-- 14.7 · 损害及上限
def art14_7 : Clause :=
  clause 12068 "14.7" "a60839bd4d511d13" [
    express .provider .disclaimer .user [.«间接损害», .«后果损害», .«惩罚损害», .«偶发损害», .«特别损害», .«刑罚性损害»]
      { required := [.«损失»] },
    express .provider .effect .user [.«赔偿以已付费用为限»]
      { required := [.«赔偿责任»],
        excluded := [.«法律另定»] }]

-- 15.1 · 变更与继续使用
def art15_1 : Clause :=
  clause 12224 "15.1" "00ea129b65478483" [
    express .provider .possibility .user [.«修订条款»]
      { required := [.«修订需要»] },
    express .provider .effect .user [.«并入修订»]
      { required := [.«修订»] },
    express .provider .duty .user [.«客户端发布更新», .«官网发布更新», .«生效前适当提醒»]
      { required := [.«修订»] },
    express .user .permission .provider [.«查阅新版»]
      { required := [.«修订»] },
    express .user .effect .provider [.«推定接受修订»]
      { required := [.«修订», .«继续使用»] },
    express .user .duty .provider [.«立即停止登录», .«立即停止使用»]
      { required := [.«修订», .«反对修订»] }]

-- 15.2 · 通知渠道及用户查阅
def art15_2 : Clause :=
  clause 12503 "15.2" "c8622ed49e786681" [
    express .provider .possibility .user [.«系统提示», .«弹窗», .«公告», .«站内信», .«电子邮件», .«短信»]
      { required := [.«通知»] },
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变动»] },
    express .user .duty .provider [.«保持可联系», .«及时查阅通知»]]

-- 16.1 · 准据法与可分性
def art16_1 : Clause :=
  clause 12649 "16.1" "627f10d952345771" [
    express .provider .effect .user [.«适用中国法»],
    express .provider .effect .user [.«合法近原意解释», .«其他条款继续有效»]
      { required := [.«法律冲突导致无效»] }]

-- 16.2 · 争议管辖
def art16_2 : Clause :=
  clause 12778 "16.2" "b8f64f279f602889" [
    express .provider .effect .user [.«签订地海淀»],
    express .parties .effort .provider [.«友好协商»]
      { required := [.«发生争议»] },
    express .parties .duty .provider [.«海淀法院诉讼»]
      { required := [.«发生争议», .«协商失败»] }]

-- 16.3 · 标题解释限制
def art16_3 : Clause :=
  clause 12866 "16.3" "b859d3bf3fc0c31c" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 16.4 · 主体独立与关系排除
def art16_4 : Clause :=
  clause 12907 "16.4" "7c4abddfb687a95d" [
    express .provider .effect .user [.«双方独立», .«不构成代理», .«不构成合伙», .«不构成合营», .«不构成雇佣»],
    express .provider .disclaimer .user [.«明示担保», .«默示担保»]]

def liabilityAndNotice : List Clause := [
  art14_1,
  art14_1_1,
  art14_1_2,
  art14_1_3,
  art14_1_4,
  art14_2,
  art14_2_1,
  art14_2_2,
  art14_2_3,
  art14_3,
  art14_4,
  art14_5,
  art14_6,
  art14_7,
  art15_1,
  art15_2,
  art16_1,
  art16_2,
  art16_3,
  art16_4]

end Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
