import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- @47 · 服务及主体
def paragraph_47 : Clause :=
  clause 47 "@47" "7f874e709142f204" [
    express .provider .effect .user [.«个人与组织服务», .«网页与客户端及插件», .«小程序与接口服务»],
    express .user .effect .provider [.«注册登录属于使用»]]

-- @328 · 阅读与重点提示
def paragraph_328 : Clause :=
  clause 328 "@328" "eea37dae589dd782" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .duty .user [.«加粗重要条件»]]

-- @447 · 使用行为与接受
def paragraph_447 : Clause :=
  clause 447 "@447" "aa80231ed895262c" [
    express .user .permission .provider [.«停止使用»]
      { required := [.«不同意»] },
    express .provider .possibility .user [.«无法提供完整服务»]
      { required := [.«不同意»] },
    express .user .effect .provider [.«推定理解», .«推定同意主协议», .«接受相关规则»]
      { alternatives := [.«自主同意», .«使用»] }]
    (needs := ["隐私政策@G", "算法和模型备案说明"])

-- @596 · 反馈渠道
def paragraph_596 : Clause :=
  clause 596 "@596" "880b646a1e2cee6f" [
    express .user .permission .provider [.«反馈联系»]
      { alternatives := [.«疑问», .«意见»] }]

-- 2.1 · 受众与服务能力
def art2_1 : Clause :=
  clause 649 "2.1" "006b704ff409088a" [
    express .provider .effect .user [.«成人为主要对象», .«模型辅助服务»],
    express .minor .duty .provider [.«监护陪同阅读», .«理解条款», .«取得监护同意»]
      { required := [.«未成年»] }]

-- 2.2 · 输出用途
def art2_2 : Clause :=
  clause 789 "2.2" "9c388717ae5f0109" [
    express .user .ban .provider [.«专业建议用途», .«商用输出», .«其他非参考用途»]
      { required := [.«生成输出»] },
    express .user .effect .provider [.«输出仅供参考»]
      { required := [.«生成输出»] }]

-- 2.2.1 · 重大影响判断
def art2_2_1 : Clause :=
  clause 839 "2.2.1" "1384be52f0ba5ad1" [
    express .user .advice .provider [.«咨询专业人员»]
      { required := [.«生成输出», .«重大影响»] },
    express .user .ban .provider [.«依据输出行动», .«依据输出不行动»]
      { required := [.«生成输出», .«重大影响»] }]

-- 2.2.2 · 联网检索与归因
def art2_2_2 : Clause :=
  clause 942 "2.2.2" "e012f9b9fd9b3cc3" [
    express .provider .duty .user [.«检索公开来源», .«整合回复», .«展示来源及内容»]
      { alternatives := [.«识别检索意图», .«主动搜索»] },
    express .provider .effect .user [.«来源由第三方提供», .«非平台立场»]
      { required := [.«检索回复»] },
    express .provider .disclaimer .user [.«来源真实», .«来源准确», .«来源可靠»]
      { required := [.«检索回复»] },
    express .user .advice .provider [.«使用前核实»]
      { required := [.«检索回复»] }]

-- 2.2.3 · 依赖输出的后果
def art2_2_3 : Clause :=
  clause 1257 "2.2.3" "64b0d7d8cfff4649" [
    express .user .liability .provider [.«承担依赖输出后果»]
      { required := [.«依赖输出»] },
    express .user .liability .provider [.«承担商用风险»]
      { required := [.«商用输出»] },
    express .user .duty .provider [.«理性认识模型», .«合法使用»]]

-- 2.3 · 健康信息用途
def art2_3 : Clause :=
  clause 1398 "2.3" "18f6e412dcbe5aed" [
    express .provider .disclaimer .user [.«医疗准确», .«医疗完整», .«医疗功能», .«医疗后果赔偿»]
      { required := [.«健康咨询»] },
    express .provider .effect .user [.«非人工医疗意见», .«非处方», .«非诊断», .«不提供治疗», .«不提供急救»]
      { required := [.«健康咨询»] },
    express .user .ban .provider [.«直接据此医疗处置»]
      { required := [.«健康咨询»] },
    express .user .duty .provider [.«咨询医生», .«遵指导决策»]
      { required := [.«需要诊疗»] },
    express .user .advice .provider [.«及时就医»]
      { alternatives := [.«身体不适», .«医疗疑问»] }]

-- 2.4 · 文件管理
def art2_4 : Clause :=
  clause 1898 "2.4" "5ce150b1260b19e0" [
    express .provider .duty .user [.«自动存云盘»]
      { alternatives := [.«生成文件», .«对话上传文件»] },
    express .provider .ban .user [.«主动编辑»]
      { required := [.«云盘文件»] },
    express .user .permission .provider [.«删除云盘文件»]
      { required := [.«云盘文件»] },
    express .user .duty .provider [.«确保合法», .«确保不侵权»]
      { alternatives := [.«上传云盘», .«存储云盘», .«分享云盘»] },
    express .user .liability .provider [.«承担云盘行为责任»]
      { alternatives := [.«上传云盘», .«存储云盘», .«分享云盘»] }]
    (needs := ["云盘使用须知"])

-- 2.5 · 工作任务与指令
def art2_5 : Clause :=
  clause 2195 "2.5" "13c51534c8587af4" [
    express .user .effect .provider [.«推定本人发起», .«完整书面任务授权», .«授权不可撤销»]
      { alternatives := [.«发送任务», .«调用本机自动化», .«调用浏览器自动化»] },
    express .user .duty .provider [.«指令清晰», .«指令无歧义», .«指令合法合规»]
      { required := [.«发送任务»] },
    express .provider .duty .user [.«自主理解», .«规划步骤», .«执行指令»]
      { required := [.«发送任务»] },
    express .provider .disclaimer .user [.«任务明示担保», .«任务默示担保»]
      { required := [.«工作任务»] },
    express .user .liability .provider [.«承担任务授权后果»]
      { required := [.«任务授权»] }]
    (needs := ["任务功能须知@GA"])

-- 2.5@2444 · 高风险动作确认
def art2_5_2444 : Clause :=
  clause 2444 "2.5@2444" "38dadbaf2d4f16de" [
    express .provider .duty .user [.«设置人工确认»]
      { required := [.«高风险任务»] },
    express .user .duty .provider [.«知悉风险», .«核对授权范围»]
      { required := [.«触发确认», .«需人工操作»] }]
    (sources := [2195])

-- 2.5@2566 · 外部技能和文件
def art2_5_2566 : Clause :=
  clause 2566 "2.5@2566" "810523f4037a927a" [
    express .user .duty .provider [.«遵守第三方协议», .«遵守第三方隐私政策», .«遵守开源许可»]
      { alternatives := [.«使用第三方服务», .«技能文件包含第三方服务»] },
    express .provider .disclaimer .user [.«第三方资质», .«第三方算法合规», .«第三方内容安全», .«第三方稳定性»]
      { alternatives := [.«使用第三方服务», .«技能文件包含第三方服务»] }]
    (sources := [2195])
    (needs := ["第三方产品服务规则", "第三方隐私条款", "第三方开源条件"])

-- 2.6 · 特定功能协议
def art2_6 : Clause :=
  clause 2706 "2.6" "4b32046cd1ac751d" [
    express .user .duty .provider [.«阅读专项», .«理解专项»]
      { required := [.«使用专项», .«存在专项协议»] },
    express .provider .priority .user [.«专项优先»]
      { required := [.«使用专项», .«存在专项协议», .«同一事项冲突»] }
      (takesPriority := ["AI分身须知", "AI云盘须知", "其他具体功能协议"])]
    (needs := ["AI分身须知", "AI云盘须知", "其他具体功能协议"])

-- 2.7 · 更新与通知
def art2_7 : Clause :=
  clause 2841 "2.7" "30ce652bcefed629" [
    express .provider .possibility .user [.«更新软件», .«变更服务»]
      { alternatives := [.«体验需要», .«安全需要»] },
    express .provider .duty .user [.«适当提示»]
      { required := [.«更新服务», .«提示可行»] }]

-- 2.8 · 停止使用或限缩服务
def art2_8 : Clause :=
  clause 2948 "2.8" "fec55243ed20cbb9" [
    express .user .permission .provider [.«停止使用»],
    express .provider .power .user [.«停止服务», .«新设限制», .«增加限制»]]

-- 2.9 · 未获授权使用
def art2_9 : Clause :=
  clause 3020 "2.9" "c693957476289986" [
    express .user .ban .provider [.«改编软件», .«复制软件», .«传播软件», .«垂直搜索», .«镜像软件»,
        .«交易软件», .«其他未经授权使用»]
      { excluded := [.«事先明示书面授权»] }]

-- 2.10 · 终端及接入成本
def art2_10 : Clause :=
  clause 3096 "2.10" "56ba71b98ce92f56" [
    express .user .duty .provider [.«准备终端»],
    express .user .effect .provider [.«视为使用»]
      { required := [.«终端访问»] },
    express .user .possibility .provider [.«联网需求»]
      { required := [.«完整功能»] },
    express .user .liability .provider [.«承担终端费用», .«承担网络费用»]]

-- 2.11 · 软件使用权
def art2_11 : Clause :=
  clause 3238 "2.11" "155fba2fd056efb5" [
    express .user .permission .provider [.«使用软件»]
      { required := [.«个人用途», .«合法使用»],
        excluded := [.«商业用途», .«许可已撤销»] },
    express .provider .power .user [.«撤销软件许可»],
    express .provider .effect .user [.«非独占许可», .«保留未授予权利»],
    express .user .ban .provider [.«转让软件许可»],
    express .user .duty .provider [.«另取书面许可»]
      { required := [.«行使保留权利»] },
    express .provider .effect .user [.«不行使非放弃»]
      { required := [.«未行使»] }]

-- 2.12 · 输出质量与反馈
def art2_12 : Clause :=
  clause 3362 "2.12" "e42b95887e200fdc" [
    express .provider .effort .user [.«过滤不当输出»],
    express .user .permission .provider [.«反馈输出问题»]
      { required := [.«输出有误»] }]

-- 2.13 · 支付与提现
def art2_13 : Clause :=
  clause 3500 "2.13" "64eef28def8bd2fc" [
    express .user .permission .provider [.«第三方支付», .«绑定银行卡支付», .«提现»],
    express .provider .effect .user [.«支付由合格第三方提供»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«遵守支付方条款», .«遵守金融机构条款»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«阅读抖音支付条款», .«遵守抖音支付条款»]
      { required := [.«抖音支付»] },
    express .user .effect .external [.«与支付方确定条件»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议", "金融机构规则", "抖音支付协议"])

def serviceAndSoftware : List Clause := [
  paragraph_47, paragraph_328, paragraph_447, paragraph_596, art2_1,
  art2_2, art2_2_1, art2_2_2, art2_2_3, art2_3,
  art2_4, art2_5, art2_5_2444, art2_5_2566, art2_6,
  art2_7, art2_8, art2_9, art2_10, art2_11,
  art2_12, art2_13]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
