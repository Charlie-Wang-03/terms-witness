import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 14.1 · 不担保事项
def art14_1 : Clause :=
  clause 11175 "14.1" "749393839cf7c206" [
    express .provider .effect .user [.«现状提供»]]

-- 14.1(1) · 特定用途及预期
def art14_1_1 : Clause :=
  clause 11242 "14.1(1)" "fba4d6ac9d2b7ac5" [
    express .provider .disclaimer .user [.«满足需求», .«特定用途», .«符合预期»]]
    (sources := [11175])

-- 14.1(2) · 运行可靠与信息安全
def art14_1_2 : Clause :=
  clause 11297 "14.1(2)" "694c8ca398b069c4" [
    express .provider .disclaimer .user [.«运行无干扰», .«及时性», .«安全性», .«可靠性», .«无错误», .«永久可用»]]
    (sources := [11175])

-- 14.1(3) · 全部错误修复
def art14_1_3 : Clause :=
  clause 11335 "14.1(3)" "6201776f876fd621" [
    express .provider .disclaimer .user [.«全部纠错»]]
    (sources := [11175])

-- 14.1(4) · 使用风险为零
def art14_1_4 : Clause :=
  clause 11359 "14.1(4)" "ac031721d09be698" [
    express .provider .disclaimer .user [.«零风险»]]
    (sources := [11175])

-- 14.2 · 服务中断和免责条件
def art14_2 : Clause :=
  clause 11385 "14.2" "2a156afc6eb727f5" [
    express .provider .effort .user [.«保持连续», .«保持安全»]]

-- 14.2(1) · 不可抗力因素
def art14_2_1 : Clause :=
  clause 11487 "14.2(1)" "e3f5fd479aaf6826" [
    express .provider .disclaimer .user [.«不可抗力损失»]
      { required := [.«不可抗力», .«导致中断或损失», .«法律范围»] }]
    (sources := [11385])

-- 14.2(2) · 外部不可控因素
def art14_2_2 : Clause :=
  clause 11541 "14.2(2)" "89e625b6341addee" [
    express .provider .disclaimer .user [.«外部不可控损失»]
      { required := [.«不可控因素», .«导致中断或损失», .«法律范围»] }]
    (sources := [11385])

-- 14.2(3) · 维护和提前告知
def art14_2_3 : Clause :=
  clause 11591 "14.2(3)" "b479fad91e54545d" [
    express .provider .disclaimer .user [.«维护损失»]
      { required := [.«检修维护升级», .«导致中断或损失», .«法律范围»] },
    express .provider .effort .user [.«提前通知»]
      { required := [.«检修维护升级»] }]
    (sources := [11385])

-- 14.3 · 涉财信息和损害
def art14_3 : Clause :=
  clause 11647 "14.3" "5e51ac69a0582ee2" [
    express .user .advice .provider [.«谨慎判断»]
      { required := [.«涉财密码或广告»] },
    express .provider .disclaimer .user [.«财产等相关损害赔偿»]
      { required := [.«因涉财密码或广告损失»],
        excluded := [.«法律另定»] }]

-- 14.4 · 处置权限与主动发现
def art14_4 : Clause :=
  clause 11775 "14.4" "82ba9956e7816cd8" [
    express .provider .power .user [.«审核内容», .«处理违规内容»]
      { required := [.«违规内容»] },
    express .provider .noDuty .user [.«主动处置»],
    express .provider .disclaimer .user [.«及时发现», .«及时处理»]]

-- 14.5 · 平台判断与有权机关判断差异
def art14_5 : Clause :=
  clause 11855 "14.5" "fac58f431bedd4db" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«与机关判断一致»]]

-- 14.6 · 发布地域与使用风险
def art14_6 : Clause :=
  clause 11951 "14.6" "af8dee383282027e" [
    express .provider .disclaimer .user [.«当地合法性», .«适当性»]
      { required := [.«非官方发布地区»],
        excluded := [.«明确另约»] },
    express .user .effect .provider [.«主动选择当地使用»]
      { required := [.«非官方发布地区»] },
    express .user .duty .provider [.«遵守当地法»]
      { required := [.«非官方发布地区»] },
    express .user .liability .provider [.«当地使用风险»]
      { required := [.«非官方发布地区»] }]

-- 14.7 · 损害范围和责任上限
def art14_7 : Clause :=
  clause 12082 "14.7" "2c03c296b4cb589e" [
    express .provider .disclaimer .user [.«间接损害», .«后果损害», .«惩罚损害», .«偶发损害», .«特别损害»]
      { required := [.«损失»],
        excluded := [.«法律另定»] },
    express .provider .effect .user [.«赔偿以已付费用为限»]
      { required := [.«赔偿责任»],
        excluded := [.«法律另定»] }]

-- 14.8 · AI输出的可靠性与用途
def art14_8 : Clause :=
  clause 12237 "14.8" "ee0e124fde03be1e" [
    express .provider .disclaimer .user [.«输出真实», .«输出完整», .«输出准确», .«输出及时», .«输出实用»]
      { required := [.«生成输出»] },
    express .provider .effect .user [.«非平台立场», .«非专业意见»]
      { required := [.«生成输出»] },
    express .user .effect .provider [.«输出仅供参考»]
      { required := [.«生成输出»] },
    express .user .ban .provider [.«依据输出行动», .«依据输出不行动»]
      { required := [.«生成输出»] },
    express .user .advice .provider [.«咨询专业人员»]
      { required := [.«生成输出», .«重大影响»] },
    express .user .duty .provider [.«审慎判断输出»]
      { required := [.«生成输出»] },
    express .user .liability .provider [.«使用输出风险与责任»]
      { required := [.«使用输出»] },
    express .provider .disclaimer .user [.«第三方内容责任», .«第三方服务责任»]
      { required := [.«输出含外链»] }]

-- 14.8@12545 · 过滤努力与反馈改进
def art14_8_12545 : Clause :=
  clause 12545 "14.8@12545" "15134fd4b19665e2" [
    express .provider .effort .user [.«过滤不当输出»],
    express .provider .disclaimer .user [.«零失误»],
    express .user .advice .provider [.«及时反馈»]
      { required := [.«输出有误»] },
    express .provider .duty .user [.«及时处理»]
      { required := [.«收到模型反馈»] },
    express .provider .duty .user [.«持续优化»]]
    (sources := [12237])

-- 14.8@12666 · 算法及模型备案材料
def art14_8_12666 : Clause :=
  clause 12666 "14.8@12666" "5021fc7a7f318942" [
    express .user .permission .provider [.«查阅备案»]
      { required := [.«需要备案信息»] }]
    (sources := [12237])
    (needs := ["算法和模型备案说明"])

-- 15.1 · 变更与继续使用
def art15_1 : Clause :=
  clause 12718 "15.1" "67f4b047023628b6" [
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
  clause 12977 "15.2" "6b992fbe3f7508d4" [
    express .provider .possibility .user [.«系统提示», .«弹窗», .«公告», .«站内信», .«电子邮件», .«短信»]
      { required := [.«通知»] },
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变动»] },
    express .user .duty .provider [.«保持可联系», .«及时查阅通知»]]

-- 16.1 · 准据法与可分性
def art16_1 : Clause :=
  clause 13119 "16.1" "19d1b53260f83f76" [
    express .provider .effect .user [.«适用中国法»],
    express .provider .effect .user [.«合法近原意解释», .«其他条款继续有效»]
      { required := [.«法律冲突导致无效»] }]

-- 16.2 · 争议管辖
def art16_2 : Clause :=
  clause 13249 "16.2" "b8f64f279f602889" [
    express .provider .effect .user [.«签订地海淀»],
    express .parties .effort .provider [.«友好协商»]
      { required := [.«发生争议»] },
    express .parties .duty .provider [.«海淀法院诉讼»]
      { required := [.«发生争议», .«协商失败»] }]

-- 16.3 · 标题解释限制
def art16_3 : Clause :=
  clause 13337 "16.3" "b859d3bf3fc0c31c" [
    express .provider .effect .user [.«标题不影响解释»]]

-- 16.4 · 主体独立与关系排除
def art16_4 : Clause :=
  clause 13378 "16.4" "7c4abddfb687a95d" [
    express .provider .effect .user [.«双方独立», .«不构成代理», .«不构成合伙», .«不构成合营», .«不构成雇佣»],
    express .provider .disclaimer .user [.«明示担保», .«默示担保»]]

def liabilityAndNotice : List Clause := [
  art14_1, art14_1_1, art14_1_2, art14_1_3, art14_1_4,
  art14_2, art14_2_1, art14_2_2, art14_2_3, art14_3,
  art14_4, art14_5, art14_6, art14_7, art14_8,
  art14_8_12545, art14_8_12666, art15_1, art15_2, art16_1,
  art16_2, art16_3, art16_4]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
