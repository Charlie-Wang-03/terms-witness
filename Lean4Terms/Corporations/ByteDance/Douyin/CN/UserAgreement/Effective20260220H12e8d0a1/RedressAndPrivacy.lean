import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 6.1 · 举报受理
def art6_1 : Clause :=
  clause 6627 "6.1" "f8cfc1fb0ed241cb" [
    express .provider .duty .user [.«提供举报渠道»],
    express .user .permission .provider [.«投诉», .«举报»]
      { required := [.«按公示制度», .«发现违规»] },
    express .provider .duty .user [.«及时受理», .«及时处理»]
      { required := [.«收到举报»] }]
    (needs := ["投诉举报制度"])

-- 6.2 · 侵权通知及反向申诉
def art6_2 : Clause :=
  clause 6724 "6.2" "c2cf1c7184553775" [
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«发现侵权»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起通知»] },
    express .provider .duty .user [.«依法及时处理侵权投诉»]
      { required := [.«收到侵权通知»] },
    express .user .duty .provider [.«提交反通知», .«提交权利证据»]
      { required := [.«遭投诉且被处理», .«不认可处理»] },
    express .provider .duty .user [.«依法及时处理申诉»]
      { required := [.«收到反通知»] }]
    (needs := ["侵权投诉指引"])

-- 7.1 · 违规处置与不恢复
def art7_1 : Clause :=
  clause 6940 "7.1" "62a6acda998010ed" [
    express .provider .power .user [.«警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制部分功能»,
        .«限制全部功能», .«终止服务», .«永久关闭账号», .«其他法定处置»]
      { alternatives := [.«违反协议», .«违反平台规则»] },
    express .user .liability .provider [.«承担处置后果»]
      { required := [.«因违约处置»] },
    express .provider .power .user [.«拒绝恢复»]
      { alternatives := [.«内容被删除», .«信息被删除»] }]

-- 7.2 · 活动作弊和奖励追回
def art7_2 : Clause :=
  clause 7131 "7.2" "b751427b5b155fb1" [
    express .provider .power .user [.«限制资格», .«取消资格», .«取消奖励», .«撤回奖励»]
      { required := [.«活动作弊»] },
    express .provider .power .user [.«要求退奖或等值现金»]
      { required := [.«活动作弊», .«已领奖»] }]

-- 7.3 · 结果公开和协助调查
def art7_3 : Clause :=
  clause 7219 "7.3" "855eda03a54111aa" [
    express .provider .power .user [.«公告结果», .«决定恢复»]
      { required := [.«已处置»] },
    express .provider .duty .user [.«保存记录»]
      { required := [.«涉嫌违法»] },
    express .provider .power .authority [.«依法报告», .«协助调查»]
      { required := [.«涉嫌违法»] }]

-- 7.4 · 侵权及损失追偿
def art7_4 : Clause :=
  clause 7305 "7.4" "1d2b5d9844bf43bf" [
    express .provider .duty .user [.«尊重合法权益», .«保护合法权益»],
    express .provider .power .user [.«依法采取必要措施»]
      { required := [.«侵权引起维权»] },
    express .user .duty .provider [.«全额赔偿损失»]
      { required := [.«用户行为所致»],
        alternatives := [.«导致赔偿», .«导致处罚», .«经济损失», .«商誉损失»] }]

-- 8.1 · 保护目标
def art8_1 : Clause :=
  clause 7497 "8.1" "572f7e1f0fea5503" [
    express .parties .effort .provider [.«保护个人信息»]]

-- 8.2 · 信息保护和技术支持
def art8_2 : Clause :=
  clause 7519 "8.2" "cc2e59108766593f" [
    express .provider .possibility .user [.«请求个人信息»]
      { required := [.«服务支持»] }]

-- 8.3 · 必要处理与拒绝的功能影响
def art8_3 : Clause :=
  clause 7589 "8.3" "ca5e65f0712998a2" [
    express .provider .duty .user [.«处理相关信息»]
      { required := [.«开启或使用»],
        alternatives := [.«实现所选功能», .«法律要求»] },
    express .user .permission .provider [.«拒绝处理»]
      { excluded := [.«基本功能必需», .«法律必需»] },
    express .provider .possibility .user [.«无法提供对应功能»]
      { required := [.«拒绝处理»] }]

-- 8.4 · 推荐控制
def art8_4 : Clause :=
  clause 7712 "8.4" "1a8f2875cd6b7af5" [
    express .provider .possibility .user [.«个性推荐»],
    express .provider .effort .user [.«优化推荐»],
    express .provider .duty .user [.«保障推荐选择», .«保障推荐控制»]
      { required := [.«个性推荐»] }]

-- 8.5 · 数据主体权利与保护措施
def art8_5 : Clause :=
  clause 7780 "8.5" "1e3c1efa001cdbcd" [
    express .user .permission .provider [.«浏览信息», .«修改信息», .«删除个人信息», .«撤回授权»]
      { required := [.«法律范围»] },
    express .provider .duty .user [.«保护个人信息权», .«采取匹配安全措施»]
      { required := [.«处理个人信息»] },
    express .user .claim .provider [.«依法保护浏览权», .«依法保护修改权», .«依法保护删除权», .«依法保护撤回权»]
      { required := [.«法律范围»] }]

-- 8.6 · 隐私政策
def art8_6 : Clause :=
  clause 7861 "8.6" "2e4e4c9aa21e3e27" []
    (needs := ["隐私政策@I"]) (reason := "隐私政策为外部规则来源")

-- 9.1 · 商业信息展示
def art9_1 : Clause :=
  clause 7902 "9.1" "fea25baaeae86449" [
    express .provider .possibility .user [.«推送信息», .«发布广告»]
      { required := [.«使用»] },
    express .provider .permission .user [.«任意页面展示广告», .«展示商品推广», .«展示其他商业信息»]]

-- 9.2 · 交易损失与必要协助
def art9_2 : Clause :=
  clause 8011 "9.2" "49ed0587a02d31f9" [
    express .provider .duty .user [.«依法履行广告义务»]
      { required := [.«广告»] },
    express .user .advice .provider [.«审查广告保证»]
      { required := [.«广告»] },
    express .user .liability .provider [.«承担广告交易后果»]
      { required := [.«依广告交易或受损»],
        excluded := [.«法律另定»] },
    express .provider .duty .user [.«提供必要消费维权协助»]
      { required := [.«消费维权需要»] }]

def redressAndPrivacy : List Clause := [
  art6_1, art6_2, art7_1, art7_2, art7_3,
  art7_4, art8_1, art8_2, art8_3, art8_4,
  art8_5, art8_6, art9_1, art9_2]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
