import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 7.1 · 现状供给
def art7_1 : Clause :=
  clause 7901 "7.1" "86de1591e252b618" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«尽力提供服务», .«确保连贯安全»],
    express .user .possibility .provider [.«服务中断», .«无法正常使用», .«其他损失»]
      { alternatives := [.«不可抗力», .«网络原因», .«第三方瑕疵», .«其他不可预见风险»] }]

-- 7.2 · 范围调整
def art7_2 : Clause :=
  clause 8074 "7.2" "1e56d1fcdef592fc" [
    express .provider .power .user [.«决定功能范围», .«修改服务», .«中断服务», .«中止服务», .«终止服务»]
      { alternatives := [.«整体运营需要», .«运营安全需要»] }]

-- 8.1 · 广告展示
def art8_1 : Clause :=
  clause 8162 "8.1" "02a9628b98842d85" [
    express .provider .possibility .user [.«相关信息推送», .«广告推广»]
      { required := [.«使用»] },
    express .provider .effect .user [.«展示自营及第三方推广信息»]
      { required := [.«使用»] }]

-- 8.2 · 程序化广告
def art8_2 : Clause :=
  clause 8295 "8.2" "cc330864153d1ca8" [
    express .provider .effect .user [.«偏好广告推送»]
      { required := [.«使用»],
        excluded := [.«关闭程序化广告»] },
    express .user .permission .provider [.«设置关闭程序化广告»],
    express .provider .effect .user [.«广告数量不变», .«相关性降低»]
      { required := [.«关闭程序化广告»] }]
    (needs := ["隐私政策@ZP"])

-- 8.3 · 标签与退订
def art8_3 : Clause :=
  clause 8414 "8.3" "ff5f898d529cd0ac" [
    express .user .permission .provider [.«查询广告标签», .«添加预制标签», .«删除广告标签», .«标记不感兴趣», .«回复TD退订营销短信»],
    express .provider .effect .user [.«减少此类广告»]
      { alternatives := [.«删除相关标签», .«标记不感兴趣»] },
    express .provider .effect .user [.«增加此类广告»]
      { required := [.«添加相关预制标签»] }]
    (needs := ["隐私政策@ZP"])

-- 8.4 · 广告责任
def art8_4 : Clause :=
  clause 8596 "8.4" "7da70250f41fc356" [
    express .provider .duty .user [.«履行广告推广义务»],
    express .user .duty .provider [.«自行判断广告真实可靠»],
    express .user .liability .provider [.«广告判断责任»]
      { required := [.«作出广告判断»] },
    express .user .liability .provider [.«广告交易损失»]
      { required := [.«广告交易或损害»],
        excluded := [.«法律明确另定»] },
    express .provider .disclaimer .user [.«广告交易损失»]
      { required := [.«广告交易或损害»],
        excluded := [.«法律明确另定»] },
    express .provider .duty .user [.«提供必要消费者协助»]
      { required := [.«依法需要协助»] }]

-- 9.1 · 自有权利
def art9_1 : Clause :=
  clause 8751 "9.1" "3152857695b774e4" [
    express .provider .effect .user [.«提供内容知识产权归公司», .«支撑软件知识产权归公司»]]

-- 9.2 · 作品权属
def art9_2 : Clause :=
  clause 8879 "9.2" "70954fb2924225d1" [
    express .user .duty .provider [.«具有原创或合法授权»]
      { required := [.«作品或内含组成部分»],
        alternatives := [.«上传», .«发布»] },
    express .user .effect .provider [.«权属用户或原作者»]
      { required := [.«上传», .«发布»] }]

-- 9.3 · 内容许可
def art9_3 : Clause :=
  clause 9031 "9.3" "c302856baf4179d7" [
    express .provider .effect .user [.«全球免费非独家可再许可»]
      { alternatives := [.«上传», .«发布», .«传播»] },
    express .provider .permission .user [.«复制内容», .«修改内容», .«改编内容», .«翻译内容», .«创作衍生品», .«传播内容», .«表演内容», .«展示内容», .«相关宣传推广营销», .«相关研究»]
      { alternatives := [.«上传», .«发布», .«传播»] } (ways := [.direct, .authorize])]

-- 9.4 · 维权授权
def art9_4 : Clause :=
  clause 9223 "9.4" "bc87350f544220a7" [
    express .provider .power .user [.«自行决定维权», .«自行实施维权», .«委托专业第三方维权», .«监测侵权», .«发函», .«诉讼或仲裁», .«调解», .«和解»]
      { required := [.«上传发布», .«用户享有知识产权», .«内容被侵权»] }]

-- 9.5 · 他人再创作
def art9_5 : Clause :=
  clause 9335 "9.5" "e78d299a001a5841" [
    express .otherUser .permission .user [.«创作发布时使用他人内容»]
      { required := [.«上传发布», .«功能允许再创作»] },
    express .otherUser .possibility .user [.«转发内容», .«复制内容», .«下载内容»]
      { required := [.«上传发布», .«相应功能开放»] },
    express .provider .duty .user [.«要求其他用户不侵权»]
      { required := [.«功能再利用»] },
    express .otherUser .ban .user [.«侵害用户权益»]
      { required := [.«功能再利用»] },
    express .user .permission .provider [.«侵权投诉»]
      { required := [.«其他用户侵权»] }]
    (needs := ["平台规则"])

-- 9.6 · 运营数据
def art9_6 : Clause :=
  clause 9532 "9.6" "d2bbfa3cc108a9ad" [
    express .provider .effect .user [.«提供技术支持»],
    express .provider .effect .user [.«运营开发数据权益»]
      { required := [.«法律允许»] }]

-- 9.7 · 标识保护
def art9_7 : Clause :=
  clause 9611 "9.7" "92a3ddf7855c5864" [
    express .user .ban .provider [.«私自使用公司标识»],
    express .user .ban .provider [.«展示公司标识», .«使用公司标识», .«注册标识商标», .«注册标识域名», .«明示暗示标识权限»]
      { excluded := [.«事先书面同意»] },
    express .user .liability .provider [.«标识侵权全部责任»]
      { required := [.«违规使用标识», .«造成公司或他人损失»] }]

def serviceAndRights : List Clause := [
  art7_1,
  art7_2,
  art8_1,
  art8_2,
  art8_3,
  art8_4,
  art9_1,
  art9_2,
  art9_3,
  art9_4,
  art9_5,
  art9_6,
  art9_7]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
