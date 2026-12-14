import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- @14225 · 处置
def paragraph_14225 : Clause :=
  clause 14225 "@14225" "a03a83f472fe371f" [
    express .provider .power .user [.«预先警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制账号功能», .«终止服务», .«永久关闭账号», .«其他法定措施»]
      { required := [.«违约»] },
    express .user .liability .provider [.«承担处置不利后果»]
      { required := [.«违约», .«处置致不利后果»] },
    express .provider .power .user [.«不恢复内容»]
      { required := [.«内容被删除»] }]

-- @14405 · 作弊
def paragraph_14405 : Clause :=
  clause 14405 "@14405" "4708ce448bf62314" [
    express .provider .power .user [.«限制活动资格», .«取消活动资格», .«撤销奖励»]
      { required := [.«不正当或作弊参与活动»] },
    express .provider .power .user [.«要求退奖品或等值现金»]
      { required := [.«不正当或作弊参与活动», .«已领奖»] }]

-- @14488 · 记录及恢复
def paragraph_14488 : Clause :=
  clause 14488 "@14488" "b7c6dbb7bcb410e9" [
    express .provider .power .user [.«公告处理结果», .«决定是否恢复账号»]
      { required := [.«账号处置»] },
    express .provider .duty .user [.«保存有关记录»]
      { required := [.«涉嫌违法犯罪»] },
    express .provider .permission .authority [.«依法报告», .«配合调查»]
      { required := [.«涉嫌违法犯罪»] }]

-- @14570 · 第三方主张
def paragraph_14570 : Clause :=
  clause 14570 "@14570" "b8be7ed3f2f159da" [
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

-- 16.1 · 风险
def art16_1 : Clause :=
  clause 14798 "16.1" "625283f1417ce8b1" [
    express .provider .possibility .user [.«服务受影响或干扰»]]

-- 16.1(1) · 需求
def art16_1_1 : Clause :=
  clause 14848 "16.1(1)" "da30ad7be42666f6" [
    express .provider .disclaimer .user [.«保证符合需求»]]
    (sources := [14798])

-- 16.1(2) · 服务质量
def art16_1_2 : Clause :=
  clause 14872 "16.1(2)" "79e7acfbd18c34d3" [
    express .provider .disclaimer .user [.«保证及时安全可靠无误», .«保证不受干扰», .«保证材料符合期望»]]
    (sources := [14798])

-- 16.1(3) · 纠错
def art16_1_3 : Clause :=
  clause 14935 "16.1(3)" "08b60b42d7237196" [
    express .provider .disclaimer .user [.«保证纠正所有错误»]]
    (sources := [14798])

-- 16.2 · 财产风险
def art16_2 : Clause :=
  clause 14960 "16.2" "fda52f6040e4da9e" [
    express .user .advice .provider [.«谨慎自判»]
      { alternatives := [.«涉财产信息», .«账号密码信息», .«广告推广信息»] },
    express .provider .disclaimer .user [.«相关直接间接等损失»]
      { required := [.«因相关财产密码推广信息受损»] }]

-- 16.3 · 识别限制
def art16_3 : Clause :=
  clause 15079 "16.3" "89330ef1b507fcfd" [
    express .external .possibility .user [.«设置第三方风控»],
    express .provider .disclaimer .user [.«保证识别全部重要操作»],
    express .provider .disclaimer .user [.«财产数据账号或第三方纠纷赔偿»]
      { required := [.«发生列明损害»],
        alternatives := [.«授权执行导致», .«触发风控导致», .«未审慎确认导致», .«发现执行错误未及时终止导致», .«绕过机制导致»] }]
    (sources := [7645])

-- 16.4 · 命令行
def art16_4 : Clause :=
  clause 15305 "16.4" "baaf3eb2cfbacea8" [
    express .user .effect .provider [.«视为本人真实意思及操作»]
      { alternatives := [.«命令行本人指令», .«获授权或配置的自动调用»] },
    express .user .liability .provider [.«全部后果及费用»]
      { alternatives := [.«命令行本人指令», .«获授权或配置的自动调用»] },
    express .provider .ban .user [.«超出授权主动执行第三方指令»]
      { required := [.«使用命令行»] },
    express .user .duty .provider [.«确保运行环境安全»]
      { required := [.«使用命令行»] },
    express .user .liability .provider [.«第三方指令及后果»]
      { required := [.«命令行环境执行第三方指令»] },
    express .provider .disclaimer .user [.«第三方指令及后果»]
      { required := [.«命令行环境执行第三方指令»] },
    express .provider .possibility .user [.«生成存储访问凭证»]
      { required := [.«安装命令行», .«授权登录»] },
    express .user .permission .provider [.«查阅并授权调用凭证»]
      { required := [.«持有命令行凭证»] },
    express .user .duty .provider [.«保管访问凭证»]
      { required := [.«持有命令行凭证»] },
    express .provider .disclaimer .user [.«凭证盗用»]
      { required := [.«调用设备配置或代码等导致盗用»] }]

-- 16.5 · 意图偏差
def art16_5 : Clause :=
  clause 15755 "16.5" "72e2e838e4ff8308" [
    express .provider .disclaimer .user [.«指令理解完全准确», .«执行完全符合预期»],
    express .provider .disclaimer .user [.«执行损失赔偿»]
      { required := [.«非平台重大过错因素导致失败或偏离»] }]

-- 16.6 · 不可抗力
def art16_6 : Clause :=
  clause 15893 "16.6" "1b70b1751f605e86" [
    express .provider .effort .user [.«第一时间修复»]
      { required := [.«不可抗力»] },
    express .provider .disclaimer .user [.«不可抗力服务中止终止或损失»]
      { required := [.«不可抗力致损或停服», .«法律允许»] }]

-- 16.7 · 服务中断
def art16_7 : Clause :=
  clause 16070 "16.7" "5591d562c43f9afc" [
    express .provider .duty .user [.«及时配合解决»]
      { required := [.«列举原因致中断»] },
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«列举原因致中断», .«中断致损»] }]

-- 16.7(1) · 不可抗力
def art16_7_1 : Clause :=
  clause 16149 "16.7(1)" "4d79492c5a73f6df" [
    express .provider .effect .user [.«列举中断事由»]
      { required := [.«不可抗力致中断»],
        excluded := [.«内部劳资纠纷»] }]
    (sources := [16070])

-- 16.7(2) · 基础运营商
def art16_7_2 : Clause :=
  clause 16225 "16.7(2)" "bcbc8e17c4f65e65" [
    express .provider .effect .user [.«列举中断事由»]
      { required := [.«运营商原因致中断»] }]
    (sources := [16070])

-- 16.7(3) · 安全事故
def art16_7_3 : Clause :=
  clause 16294 "16.7(3)" "dfc0ae001a25fdfa" [
    express .provider .effect .user [.«列举中断事由»]
      { required := [.«安全事故致中断»] }]
    (sources := [16070])

-- 16.7(4) · 非约定方式
def art16_7_4 : Clause :=
  clause 16330 "16.7(4)" "78d1da2f388761a2" [
    express .provider .effect .user [.«列举中断事由»]
      { required := [.«未按约定方式使用致中断»] }]
    (sources := [16070])
    (needs := ["适用协议"])

-- 16.7(5) · 操作或设备
def art16_7_5 : Clause :=
  clause 16370 "16.7(5)" "43c640938571d918" [
    express .provider .effect .user [.«列举中断事由»]
      { alternatives := [.«操作不当致中断», .«设备资源故障致中断»] }]
    (sources := [16070])

-- 16.7(6) · 其他原因
def art16_7_6 : Clause :=
  clause 16418 "16.7(6)" "fae78d956eb867b6" [
    express .provider .effect .user [.«列举中断事由»]
      { alternatives := [.«非平台过错致中断», .«不可控致中断», .«无法合理预见致中断»] }]
    (sources := [16070])

-- 16.8 · 违规处理
def art16_8 : Clause :=
  clause 16451 "16.8" "8df01977511c7819" [
    express .provider .power .user [.«处理违法违规内容»]
      { required := [.«违法违规内容»] },
    express .provider .noDuty .user [.«处理违法违规内容»],
    express .provider .disclaimer .user [.«保证及时发现或处置»]]

-- 16.9 · 担保
def art16_9 : Clause :=
  clause 16517 "16.9" "2d74c60d8dc52666" [
    express .provider .disclaimer .user [.«明示或默示担保», .«适销性和特定用途适用»],
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] }]

-- 16.10 · 判断差异
def art16_10 : Clause :=
  clause 16608 "16.10" "cde21343beb9cca8" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«保证判断与司法行政一致»],
    express .user .liability .provider [.«判断差异后果»]
      { required := [.«判断不一致致损»] }]

-- 16.11 · 赔偿上限
def art16_11 : Clause :=
  clause 16732 "16.11" "d241b05e0da8394a" [
    express .provider .disclaimer .user [.«各类损害赔偿»],
    express .external .disclaimer .user [.«各类损害赔偿»]
      { required := [.«关联方或许可方»] },
    express .provider .effect .user [.«责任限于使用期间实付费用»]
      { excluded := [.«法律另有明确规定»] }]
    (needs := ["法定责任例外"])

def enforcement : List Clause := [
  paragraph_14225,
  paragraph_14405,
  paragraph_14488,
  paragraph_14570,
  art16_1,
  art16_1_1,
  art16_1_2,
  art16_1_3,
  art16_2,
  art16_3,
  art16_4,
  art16_5,
  art16_6,
  art16_7,
  art16_7_1,
  art16_7_2,
  art16_7_3,
  art16_7_4,
  art16_7_5,
  art16_7_6,
  art16_8,
  art16_9,
  art16_10,
  art16_11]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
