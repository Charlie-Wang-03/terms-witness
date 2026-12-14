import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- 13.1 · 处置
def art13_1 : Clause :=
  clause 10031 "13.1" "eaba3b4d57b87249" [
    express .provider .power .user [.«预先警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制账号功能», .«终止服务», .«永久关闭账号», .«其他法定措施»]
      { required := [.«违约»] },
    express .user .liability .provider [.«承担处置不利后果»]
      { required := [.«违约», .«处置致不利后果»] },
    express .provider .power .user [.«不恢复内容»]
      { required := [.«内容被删除»] }]

-- 13.2 · 作弊
def art13_2 : Clause :=
  clause 10215 "13.2" "6e99ace532dc337c" [
    express .provider .power .user [.«限制活动资格», .«取消活动资格», .«撤销奖励»]
      { required := [.«不正当或作弊参与活动»] },
    express .provider .power .user [.«要求退奖品或等值现金»]
      { required := [.«不正当或作弊参与活动», .«已领奖»] }]

-- 13.3 · 记录及恢复
def art13_3 : Clause :=
  clause 10303 "13.3" "4bcaa64503fcf271" [
    express .provider .power .user [.«公告处理结果», .«决定是否恢复账号»]
      { required := [.«账号处置»] },
    express .provider .duty .user [.«保存有关记录»]
      { required := [.«涉嫌违法犯罪»] },
    express .provider .permission .authority [.«依法报告», .«配合调查»]
      { required := [.«涉嫌违法犯罪»] }]

-- 13.4 · 第三方主张
def art13_4 : Clause :=
  clause 10390 "13.4" "b563fca234713a71" [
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

-- 14.1 · 风险
def art14_1 : Clause :=
  clause 10620 "14.1" "df6f2fbfef0874d1" [
    express .provider .possibility .user [.«服务受影响或干扰»]]

-- 14.1(1) · 需求
def art14_1_1 : Clause :=
  clause 10670 "14.1(1)" "da30ad7be42666f6" [
    express .provider .disclaimer .user [.«保证符合需求»]]
    (sources := [10620])

-- 14.1(2) · 服务质量
def art14_1_2 : Clause :=
  clause 10694 "14.1(2)" "79e7acfbd18c34d3" [
    express .provider .disclaimer .user [.«保证及时安全可靠无误», .«保证不受干扰», .«保证材料符合期望»]]
    (sources := [10620])

-- 14.1(3) · 纠错
def art14_1_3 : Clause :=
  clause 10757 "14.1(3)" "08b60b42d7237196" [
    express .provider .disclaimer .user [.«保证纠正所有错误»]]
    (sources := [10620])

-- 14.2 · 财产风险
def art14_2 : Clause :=
  clause 10782 "14.2" "1a377b5897a34a0d" [
    express .user .advice .provider [.«谨慎自判»]
      { alternatives := [.«涉财产信息», .«账号密码信息», .«广告推广信息»] },
    express .provider .disclaimer .user [.«相关直接间接等损失»]
      { required := [.«因相关财产密码推广信息受损»] }]

-- 14.3 · 不可抗力
def art14_3 : Clause :=
  clause 10901 "14.3" "050d7a504d80ee8e" [
    express .provider .effort .user [.«第一时间修复»]
      { required := [.«不可抗力»] },
    express .provider .disclaimer .user [.«不可抗力服务中止终止或损失»]
      { required := [.«不可抗力致损或停服», .«法律允许»] }]

-- 14.4 · 违规处理
def art14_4 : Clause :=
  clause 11078 "14.4" "01fbf8f800771795" [
    express .provider .power .user [.«处理违法违规内容»]
      { required := [.«违法违规内容»] },
    express .provider .noDuty .user [.«处理违法违规内容»],
    express .provider .disclaimer .user [.«保证及时发现或处置»]]

-- 14.5 · 担保
def art14_5 : Clause :=
  clause 11144 "14.5" "0e3dec1eb10e848e" [
    express .provider .disclaimer .user [.«明示或默示担保», .«适销性和特定用途适用»],
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] }]

-- 14.6 · 判断差异
def art14_6 : Clause :=
  clause 11235 "14.6" "0bc9a4c9f996e822" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«保证判断与司法行政一致»],
    express .user .liability .provider [.«判断差异后果»]
      { required := [.«判断不一致致损»] }]

-- 14.7 · 赔偿上限
def art14_7 : Clause :=
  clause 11358 "14.7" "b3bf3215dfc7e7f7" [
    express .provider .disclaimer .user [.«各类损害赔偿»],
    express .external .disclaimer .user [.«各类损害赔偿»]
      { required := [.«关联方或许可方»] },
    express .provider .effect .user [.«责任限于使用期间实付费用»]
      { excluded := [.«法律另有明确规定»] }]
    (needs := ["法定责任例外"])

-- 14.8 · 自动执行
def art14_8 : Clause :=
  clause 11562 "14.8" "4ee1e7e6a9943d9b" [
    express .provider .possibility .user [.«包含代执行功能»],
    express .provider .possibility .user [.«自动执行不经人工审核确认», .«执行错误或偏离预期»]
      { required := [.«代执行功能»] },
    express .provider .effect .user [.«按现状提供»]
      { required := [.«代执行功能»] },
    express .user .liability .provider [.«系统中断缺陷数据丢失安全等风险»]
      { alternatives := [.«启用代执行», .«使用代执行»] },
    express .user .liability .provider [.«全部操作与结果责任»]
      { required := [.«通过功能执行»] },
    express .user .duty .provider [.«实施防护», .«建立测试机制», .«建立监控机制»]
      { alternatives := [.«启用代执行», .«使用代执行»] }]

-- 14.9 · 模型风险
def art14_9 : Clause :=
  clause 11785 "14.9" "ca0441abf05e8350" [
    express .provider .possibility .user [.«内容不准错误重复», .«执行偏离预期», .«语言理解及复杂情境受限»],
    express .user .duty .provider [.«判断内容及执行是否符合需求»]
      { required := [.«使用»] },
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] }]

def enforcement : List Clause := [
  art13_1,
  art13_2,
  art13_3,
  art13_4,
  art14_1,
  art14_1_1,
  art14_1_2,
  art14_1_3,
  art14_2,
  art14_3,
  art14_4,
  art14_5,
  art14_6,
  art14_7,
  art14_8,
  art14_9]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
