import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 8.1 · 违规处置与不恢复
def art8_1 : Clause :=
  clause 10008 "8.1" "8243c26ce3565973" [
    express .provider .power .user [.«警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制部分功能», .«限制全部功能», .«终止服务», .«永久关闭账号», .«其他法定处置»]
      { alternatives := [.«违反协议», .«违反平台规则»] },
    express .user .liability .provider [.«承担处置后果»]
      { required := [.«因违约处置»] },
    express .provider .power .user [.«拒绝恢复»]
      { alternatives := [.«内容被删除», .«信息被删除»] },
    express .provider .power .user [.«独立判断», .«不通知处置», .«按情节决定措施及期限»]
      { alternatives := [.«违反协议», .«违反平台规则»] },
    express .provider .noDuty .user [.«退还已付费用»]
      { required := [.«因违约处置», .«已付款»] },
    express .provider .effect .user [.«已付费用视为违约金»]
      { required := [.«因违约处置», .«已付款»] },
    express .provider .power .user [.«其他法律途径追索»]
      { required := [.«因违约处置», .«违约金不足弥补损失»] }]

-- 8.2 · 活动作弊和奖励追回
def art8_2 : Clause :=
  clause 10314 "8.2" "718d02e1ce60d0d0" [
    express .provider .power .user [.«限制资格», .«取消资格», .«取消奖励», .«撤回奖励»]
      { required := [.«活动作弊»] },
    express .provider .power .user [.«要求退奖或等值现金»]
      { required := [.«活动作弊», .«已领奖»] }]

-- 8.3 · 结果公开和协助调查
def art8_3 : Clause :=
  clause 10406 "8.3" "e3f7c2594965ec40" [
    express .provider .power .user [.«公告结果», .«决定恢复»]
      { required := [.«已处置»] },
    express .provider .duty .user [.«保存记录»]
      { required := [.«涉嫌违法»] },
    express .provider .power .authority [.«依法报告», .«协助调查»]
      { required := [.«涉嫌违法»] }]

-- 8.4 · 侵权处置
def art8_4 : Clause :=
  clause 10492 "8.4" "46e0f609225b0ab9" [
    express .provider .duty .user [.«尊重合法权益», .«保护合法权益»],
    express .provider .power .user [.«移除涉嫌侵权内容»]
      { required := [.«用户侵权», .«引起第三方维权», .«收到权利方或相关方通知»] },
    express .user .duty .provider [.«自行处理第三方索赔»]
      { required := [.«第三方主张权利»] },
    express .user .liability .provider [.«第三方索赔全部责任»]
      { required := [.«第三方主张权利»] }]

-- 8.5 · 违约责任
def art8_5 : Clause :=
  clause 10659 "8.5" "d7a841d25c158fa0" [
    express .user .liability .provider [.«违约引发责任»]
      { alternatives := [.«违约引起投诉或诉讼», .«违约引起政治公共事件»] },
    express .user .duty .provider [.«全额赔偿损失»]
      { required := [.«用户违法或违约导致»],
        alternatives := [.«造成平台损失», .«导致处罚»] }]

def enforcement : List Clause := [
  art8_1,
  art8_2,
  art8_3,
  art8_4,
  art8_5]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
