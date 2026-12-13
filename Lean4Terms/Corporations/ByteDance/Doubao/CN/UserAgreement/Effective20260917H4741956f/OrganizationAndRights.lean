import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 7.1 · 组织授权与身份丧失
def art7_1 : Clause :=
  clause 8331 "7.1" "d5057c9dd86ad2a8" [
    express .user .duty .provider [.«遵组织授权范围», .«遵守组织规则»]
      { required := [.«企业版»] },
    express .provider .power .user [.«删除身份内容», .«转移身份内容»]
      { required := [.«企业版», .«丧失成员身份», .«组织指示»] },
    express .organization .duty .user [.«说明组织政策», .«说明访问限制»]
      { required := [.«企业版»] },
    express .provider .disclaimer .user [.«组织说明责任»]
      { required := [.«企业版»] }]

-- 7.2 · 办公用途和企业合同
def art7_2 : Clause :=
  clause 8514 "7.2" "049dac97c4883a43" [
    express .provider .effect .user [.«职场工具», .«非个人消费»]
      { required := [.«企业版»] },
    express .user .advice .provider [.«避免上传隐私», .«避免发送隐私»]
      { required := [.«企业版»] },
    express .user .ban .provider [.«据输出作商业决策», .«专业建议用途»]
      { required := [.«企业版», .«生成输出»] },
    express .user .duty .provider [.«遵守组织信息规则»]
      { required := [.«企业版»] },
    express .user .advice .provider [.«立即停止使用», .«联系组织确认»]
      { required := [.«企业版», .«信息合规不确定»] },
    express .provider .priority .user [.«组织另约优先»]
      { required := [.«企业版», .«存在组织另约», .«同一事项冲突»] }
      (takesPriority := ["组织另约"])]
    (needs := ["企业场景隐私政策", "组织另约"])

-- 7.3 · 企业功能与违规后果
def art7_3 : Clause :=
  clause 8805 "7.3" "f6aef25d8c2215ec" [
    express .provider .effect .user [.«以实际功能为限»]
      { required := [.«企业版»] },
    express .user .duty .provider [.«遵守行为规范», .«遵守内容规范», .«遵守知识产权条款», .«知悉免责»]
      { required := [.«企业版»] },
    express .provider .power .user [.«违约处置»]
      { required := [.«企业版», .«违反协议»] }]

-- 7.4 · 飞书账号状态传播
def art7_4 : Clause :=
  clause 8999 "7.4" "770396f83cf4d78d" [
    express .provider .effect .user [.«飞书由北京飞书提供»],
    express .provider .possibility .user [.«部分或全部不可用»]
      { required := [.«企业版»],
        alternatives := [.«飞书冻结», .«飞书封禁», .«飞书注销»] }]

-- 8.1 · 现有条件和持续运营努力
def art8_1 : Clause :=
  clause 9112 "8.1" "d116878af21faa1f" [
    express .provider .effect .user [.«现状提供»],
    express .provider .effort .user [.«保持连续», .«保持安全»],
    express .provider .possibility .user [.«服务中断», .«服务不可用», .«相关损失»]
      { required := [.«风险事件»] }]

-- 8.2 · 修改、中止和终止
def art8_2 : Clause :=
  clause 9275 "8.2" "651e751af8e2e2f6" [
    express .provider .power .user [.«设置功能», .«确定范围», .«修改服务», .«中断服务», .«暂停服务»,
        .«终止服务»]
      { alternatives := [.«运营需要», .«安全需要»] }]

-- 9.1 · 输入及输出权利
def art9_1 : Clause :=
  clause 9355 "9.1" "6acb8e36340a7109" [
    express .user .permission .provider [.«提交输入», .«接收输出»]
      { required := [.«使用»] },
    express .user .effect .provider [.«输入权归用户或合法权利人»]
      { required := [.«提交输入», .«法律范围»] },
    express .provider .effect .user [.«不主张输出所有权»]
      { required := [.«生成输出»] },
    express .provider .effect .user [.«保留内含平台权益»]
      { required := [.«内含平台权益»],
        alternatives := [.«提交输入», .«生成输出»] }]

-- 9.2 · 个人内容的可转授使用
def art9_2 : Clause :=
  clause 9571 "9.2" "dda5b415b401f0bf" [
    express .user .effect .provider [.«保持原有权利»]
      { alternatives := [.«上传», .«发布»] },
    express .provider .permission .user [.«全球免费使用», .«转让内容许可», .«分许可», .«再许可», .«模型服务优化»,
        .«品牌宣传»]
      { required := [.«个人版», .«法律范围», .«用户内容»],
        alternatives := [.«上传», .«发布»] }]

-- 9.3 · 上游输入权利保证
def art9_3 : Clause :=
  clause 9769 "9.3" "98327ddf25f287f6" [
    express .user .duty .provider [.«具有原权或合法授权», .«确保合法», .«确保不侵权», .«尊重公序良俗»]
      { required := [.«提交输入»] }]

-- 9.4 · 平台内容权属与限制
def art9_4 : Clause :=
  clause 9882 "9.4" "a406a2bc25ae4fa3" [
    express .provider .effect .user [.«平台提供内容权益»]
      { required := [.«平台提供内容»],
        excluded := [.«输入输出特别规定»] },
    express .provider .effect .user [.«底层权利归平台或相应权利人»],
    express .anyone .ban .provider [.«擅用平台内容»]
      { required := [.«平台提供内容»],
        excluded := [.«平台许可»] }]

-- 9.5 · 商标及识别标记使用
def art9_5 : Clause :=
  clause 10097 "9.5" "c00a1542a0e0cbac" [
    express .user .ban .provider [.«擅用标识»],
    express .user .ban .provider [.«展示标识», .«使用标识», .«注册商标», .«注册域名», .«声称有权处理标识»]
      { excluded := [.«事先书面同意»] },
    express .user .liability .provider [.«承担标识损害»]
      { required := [.«违规使用标识», .«造成损失»] }]

-- 9.6 · 用户间复用与相似输出
def art9_6 : Clause :=
  clause 10326 "9.6" "535a27417ddd7ee4" [
    express .otherUser .possibility .user [.«复用创作», .«发布衍生内容», .«转发衍生内容», .«复制衍生内容», .«下载衍生内容»]
      { required := [.«已上传发布», .«功能支持»] },
    express .provider .possibility .user [.«生成相似结果»]
      { alternatives := [.«类似输入», .«公开素材被引用»] }]

-- 9.7 · 技术与产生数据的权利边界
def art9_7 : Clause :=
  clause 10527 "9.7" "3eda0aebb3777d13" [
    express .provider .duty .user [.«技术支持»],
    express .provider .effect .user [.«运营数据权»]
      { required := [.«法律范围»] }]

def organizationAndRights : List Clause := [
  art7_1, art7_2, art7_3, art7_4, art8_1,
  art8_2, art9_1, art9_2, art9_3, art9_4,
  art9_5, art9_6, art9_7]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
