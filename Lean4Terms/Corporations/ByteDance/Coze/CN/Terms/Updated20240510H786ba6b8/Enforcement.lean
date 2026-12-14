import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 16.1 · 处置
def art16_1 : Clause :=
  clause 14477 "16.1" "3d47f2f775216fac" [
    express .provider .power .user [.«预先警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制账号功能», .«终止服务», .«永久关闭账号», .«其他法定措施»]
      { required := [.«处置残句条件成立»] },
    express .user .liability .provider [.«承担处置不利后果»]
      { required := [.«处置残句条件成立», .«处置致不利后果»] },
    express .provider .power .user [.«不恢复内容»]
      { required := [.«内容被删除»] }]
    (needs := ["处置条件残句"])

-- 16.2 · 作弊
def art16_2 : Clause :=
  clause 14659 "16.2" "8b2770bd04e99109" [
    express .provider .power .user [.«限制活动资格», .«取消活动资格», .«撤销奖励»]
      { required := [.«不正当或作弊参与活动»] },
    express .provider .power .user [.«要求退奖品或等值现金»]
      { required := [.«不正当或作弊参与活动», .«已领奖»] }]

-- 16.3 · 记录及恢复
def art16_3 : Clause :=
  clause 14747 "16.3" "ed1444f05abadfde" [
    express .provider .power .user [.«公告处理结果», .«决定是否恢复账号»]
      { required := [.«账号处置»] },
    express .provider .duty .user [.«保存有关记录»]
      { required := [.«涉嫌违法犯罪»] },
    express .provider .permission .authority [.«依法报告», .«配合调查»]
      { required := [.«涉嫌违法犯罪»] }]

-- 14.4 · 第三方主张
def art14_4 : Clause :=
  clause 14834 "14.4" "40adefe67178755e" [
    express .provider .duty .user [.«尊重并保护合法权益»],
    express .provider .power .user [.«采取必要措施»]
      { required := [.«侵犯第三方权利», .«引起投诉举报或维权»] },
    express .user .duty .provider [.«自行处理第三方主张»]
      { required := [.«第三方主张权利»] },
    express .user .liability .provider [.«第三方主张相关法律责任»]
      { required := [.«第三方主张权利»] },
    express .user .duty .provider [.«赔偿公司及关联方全部损失»]
      { required := [.«用户行为导致»],
        alternatives := [.«向第三方赔偿», .«国家机关处罚», .«其他经济损失», .«商誉损失»] }]

-- 17.1 · 风险
def art17_1 : Clause :=
  clause 15069 "17.1" "ff5d942a12a77108" [
    express .provider .possibility .user [.«服务受影响或干扰»]]

-- 17.1(1) · 需求
def art17_1_1 : Clause :=
  clause 15119 "17.1(1)" "da30ad7be42666f6" [
    express .provider .disclaimer .user [.«保证符合需求»]]
    (sources := [15069])

-- 17.1(2) · 服务质量
def art17_1_2 : Clause :=
  clause 15143 "17.1(2)" "79e7acfbd18c34d3" [
    express .provider .disclaimer .user [.«保证及时安全可靠无误», .«保证不受干扰», .«保证材料符合期望»]]
    (sources := [15069])

-- 17.1(3) · 纠错
def art17_1_3 : Clause :=
  clause 15206 "17.1(3)" "08b60b42d7237196" [
    express .provider .disclaimer .user [.«保证纠正所有错误»]]
    (sources := [15069])

-- 17.2 · 财产风险
def art17_2 : Clause :=
  clause 15231 "17.2" "7d5035799dab1eff" [
    express .user .advice .provider [.«谨慎自判»]
      { alternatives := [.«涉财产信息», .«账号密码信息», .«广告推广信息»] },
    express .provider .disclaimer .user [.«相关直接间接等损失»]
      { required := [.«因相关财产密码推广信息受损»] }]

-- 17.3 · 不可抗力
def art17_3 : Clause :=
  clause 15350 "17.3" "fcbe2b2731747f5d" [
    express .provider .effort .user [.«第一时间修复»]
      { required := [.«不可抗力»] },
    express .provider .disclaimer .user [.«不可抗力服务中止终止或损失»]
      { required := [.«不可抗力致损或停服», .«法律允许»] }]

-- 17.4 · 违规处理
def art17_4 : Clause :=
  clause 15527 "17.4" "65392a7fdb4d41f4" [
    express .provider .power .user [.«处理违法违规内容»]
      { required := [.«违法违规内容»] },
    express .provider .noDuty .user [.«处理违法违规内容»],
    express .provider .disclaimer .user [.«保证及时发现或处置»]]

-- 17.5 · 担保
def art17_5 : Clause :=
  clause 15593 "17.5" "fabc680d04abbee7" [
    express .provider .disclaimer .user [.«明示或默示担保», .«适销性和特定用途适用»],
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] }]

-- 17.6 · 判断差异
def art17_6 : Clause :=
  clause 15684 "17.6" "e4d2f2ee3f423457" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«保证判断与司法行政一致»],
    express .user .liability .provider [.«判断差异后果»]
      { required := [.«判断不一致致损»] }]

-- 17.7 · 赔偿上限
def art17_7 : Clause :=
  clause 15807 "17.7" "e2f305d9b49f4f14" [
    express .provider .disclaimer .user [.«各类损害赔偿»],
    express .external .disclaimer .user [.«各类损害赔偿»]
      { required := [.«关联方或许可方»] },
    express .provider .effect .user [.«责任限于使用期间实付费用»]
      { excluded := [.«法律另有明确规定»] }]
    (needs := ["法定责任例外"])

def enforcement : List Clause := [
  art16_1,
  art16_2,
  art16_3,
  art14_4,
  art17_1,
  art17_1_1,
  art17_1_2,
  art17_1_3,
  art17_2,
  art17_3,
  art17_4,
  art17_5,
  art17_6,
  art17_7]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
