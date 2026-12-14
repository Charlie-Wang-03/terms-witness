import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 12.1 · 第三方服务
def art12_1 : Clause :=
  clause 12600 "12.1" "91f1a4b86ea63088" [
    express .provider .possibility .user [.«包含第三方服务»],
    express .external .effect .user [.«提供第三方服务»]
      { required := [.«第三方服务»] },
    express .user .duty .external [.«遵守第三方条款»]
      { required := [.«使用第三方服务»] },
    express .user .effect .provider [.«直接争议»]
      { required := [.«因使用服务与第三方争议»] }]
    (needs := ["第三方服务协议"])

-- 12.2 · 数据处理
def art12_2 : Clause :=
  clause 12747 "12.2" "db0741a742613c3d" [
    express .user .duty .external [.«遵守第三方条款»]
      { alternatives := [.«使用第三方插件», .«使用第三方接口»] },
    express .external .effect .user [.«依第三方协议处理最终用户数据»]
      { alternatives := [.«使用第三方插件», .«使用第三方接口»] },
    express .provider .priority .user [.«第三方协议优先»]
      { required := [.«与轻量版数据处理协议冲突»],
        alternatives := [.«使用第三方插件», .«使用第三方接口»] } (takesPriority := ["第三方协议与轻量版数据处理协议"])]
    (needs := ["第三方协议与轻量版数据处理协议"])

-- 12.3 · 自动操作
def art12_3 : Clause :=
  clause 12880 "12.3" "29369505d23d4888" [
    express .user .duty .external [.«遵守第三方协议隐私政策及规则»]
      { required := [.«使用第三方服务»] },
    express .external .possibility .user [.«限制阻断或处罚»]
      { alternatives := [.«违反第三方平台规则», .«自动操作被发现且不允许»] },
    express .provider .disclaimer .user [.«第三方处罚后果»]
      { required := [.«第三方平台处罚»] },
    express .user .liability .provider [.«第三方处罚损失»]
      { required := [.«第三方平台处罚»] }]
    (needs := ["第三方协议及规则"])

-- 12.4 · 自定义接入
def art12_4 : Clause :=
  clause 13194 "12.4" "c1da08c908307be0" [
    express .external .effect .user [.«提供第三方服务»]
      { required := [.«自行接入第三方»] }]

-- 12.4.1 · 第三方条件
def art12_4_1 : Clause :=
  clause 13284 "12.4.1" "99e61e2af89f0453" [
    express .user .duty .external [.«遵守第三方条款»]
      { required := [.«自行接入第三方»] }]
    (sources := [13194])
    (needs := ["第三方服务协议"])

-- 12.4.2 · 服务保证
def art12_4_2 : Clause :=
  clause 13334 "12.4.2" "f653114239c1c80e" [
    express .provider .effect .user [.«仅提供基础技术接入»]
      { required := [.«自行接入第三方»] },
    express .provider .disclaimer .user [.«功能输出合法性稳定性及安全担保», .«第三方使用后果»]
      { required := [.«自行接入第三方»] },
    express .user .duty .provider [.«确保来源合法内容合规场景合法»]
      { required := [.«自行接入第三方»] },
    express .user .liability .provider [.«自行解决并承担接入使用责任»]
      { required := [.«接入使用引发纠纷索赔处罚或损失»] },
    express .user .duty .provider [.«赔偿平台损失»]
      { required := [.«接入使用引发纠纷索赔处罚或损失», .«给平台造成损失»] }]
    (sources := [13194])

-- 12.4.3 · 归属与审计
def art12_4_3 : Clause :=
  clause 13584 "12.4.3" "3cdd3a18875b0074" [
    express .provider .duty .user [.«提供基础防护», .«记录接入及操作审计日志»]
      { required := [.«自行接入第三方»] },
    express .user .duty .provider [.«保管访问凭证», .«漏洞修复权限管控监测防范»]
      { required := [.«自行接入第三方»] },
    express .user .effect .provider [.«视为用户自身行为»]
      { required := [.«自行接入第三方», .«第三方逻辑自动触发»] },
    express .user .liability .provider [.«自行解决并承担安全责任»]
      { required := [.«接入或第三方缺陷配置操作引发纠纷索赔处罚或损失»] },
    express .user .duty .provider [.«赔偿平台损失»]
      { required := [.«接入或第三方缺陷配置操作引发纠纷索赔处罚或损失», .«给平台造成损失»] }]
    (sources := [13194])

-- @13824 · 侵权投诉
def paragraph_13824 : Clause :=
  clause 13824 "@13824" "d975774f2f43e57f" [
    express .user .advice .provider [.«邮件投诉»]
      { required := [.«发现平台内容侵权»] }]

-- @13886 · 书面通知
def paragraph_13886 : Clause :=
  clause 13886 "@13886" "88480fae83545d9b" []
    (reason := "后列投诉必填信息")

-- @13902 · 投诉主体
def paragraph_13902 : Clause :=
  clause 13902 "@13902" "966d7c63fef1b910" [
    express .user .duty .provider [.«提供权利人信息及证明»]
      { required := [.«书面投诉»] }]
    (sources := [13886])

-- @13918 · 投诉对象
def paragraph_13918 : Clause :=
  clause 13918 "@13918" "46cc48ce2dd114b5" [
    express .user .duty .provider [.«提供材料描述及位置»]
      { required := [.«书面投诉»] }]
    (sources := [13886])

-- @13953 · 权利类型
def paragraph_13953 : Clause :=
  clause 13953 "@13953" "87e3ae7420032bcb" [
    express .user .duty .provider [.«说明权利类型»]
      { required := [.«书面投诉»] }]
    (sources := [13886])

-- @13968 · 初步证明
def paragraph_13968 : Clause :=
  clause 13968 "@13968" "4f5a6566bb243580" [
    express .user .duty .provider [.«提交初步侵权证据»]
      { required := [.«书面投诉»] }]
    (sources := [13886])

-- @13981 · 联系方式
def paragraph_13981 : Clause :=
  clause 13981 "@13981" "3560f227b51bf0a0" [
    express .user .duty .provider [.«提供地址电话邮件及证明»]
      { required := [.«书面投诉»] }]
    (sources := [13886])

-- @14014 · 投诉保证
def paragraph_14014 : Clause :=
  clause 14014 "@14014" "253446c49a4b2e36" [
    express .user .duty .provider [.«保证材料真实有效合法»]
      { required := [.«投诉»] },
    express .user .liability .provider [.«被投诉方及服务全部损失和法律责任»]
      { required := [.«投诉致处置损失»] }]
    (sources := [13886])

-- @14099 · 输出反馈
def paragraph_14099 : Clause :=
  clause 14099 "@14099" "37adac26dfd14cb5" [
    express .provider .effort .user [.«采取安全措施过滤不当内容»],
    express .user .permission .provider [.«反馈输出问题»]
      { required := [.«发现输出问题»] }]

def thirdParties : List Clause := [
  art12_1,
  art12_2,
  art12_3,
  art12_4,
  art12_4_1,
  art12_4_2,
  art12_4_3,
  paragraph_13824,
  paragraph_13886,
  paragraph_13902,
  paragraph_13918,
  paragraph_13953,
  paragraph_13968,
  paragraph_13981,
  paragraph_14014,
  paragraph_14099]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
