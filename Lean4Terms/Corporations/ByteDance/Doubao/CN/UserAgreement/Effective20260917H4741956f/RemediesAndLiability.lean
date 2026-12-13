import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 10.1 · 处置与不恢复
def art10_1 : Clause :=
  clause 10606 "10.1" "6c12c8e387d248ff" [
    express .provider .power .user [.«独立判断», .«警示», .«拒绝发布», .«停止传输», .«删除内容», .«删除评论»,
        .«短期禁发», .«限制全部功能», .«终止服务», .«公告结果», .«决定恢复»]
      { alternatives := [.«违反协议», .«违反其他服务条款»] },
    express .provider .disclaimer .user [.«功能不可用责任»]
      { required := [.«因违约处置»] },
    express .provider .duty .user [.«保存记录»]
      { required := [.«涉嫌违法»] },
    express .provider .power .authority [.«依法报告», .«协助调查», .«报案»]
      { required := [.«涉嫌违法»] },
    express .provider .power .user [.«拒绝恢复»]
      { required := [.«内容被删除»] }]

-- 10.2 · 第三方主张及损失负担
def art10_2 : Clause :=
  clause 10862 "10.2" "748b519666b00458" [
    express .user .duty .provider [.«自行处理索赔»]
      { required := [.«违约导致索赔»] },
    express .user .liability .provider [.«承担索赔责任»]
      { required := [.«违约导致索赔»] },
    express .user .duty .group [.«全额赔偿损失»]
      { required := [.«用户违法侵权或违约»],
        alternatives := [.«导致赔偿», .«导致处罚»] }]

-- 10.3 · 侵权处理与追偿
def art10_3 : Clause :=
  clause 11009 "10.3" "0b0b7c71193a0140" [
    express .provider .duty .user [.«尊重合法权益», .«保护合法权益»],
    express .user .duty .provider [.«确保不侵权»]
      { required := [.«内容操作»] },
    express .provider .power .user [.«移除涉嫌侵权内容»]
      { required := [.«涉嫌侵权», .«收到权利或相关方通知»] },
    express .user .duty .provider [.«自行处理索赔»]
      { required := [.«第三方权利主张»] },
    express .user .liability .provider [.«承担索赔责任»]
      { required := [.«第三方权利主张»] },
    express .user .duty .group [.«全额赔偿损失»]
      { required := [.«侵权导致损失»] }]

-- 11.1 · 担保排除总则
def art11_1 : Clause :=
  clause 11305 "11.1" "51e6573e8061ed7e" [] (reason := "不保证的引导语由下列四项承接")

-- 11.1.1 · 适合特定用户
def art11_1_1 : Clause :=
  clause 11355 "11.1.1" "0a169feba2ad41c1" [
    express .provider .disclaimer .user [.«满足需求»]]
    (sources := [11305])

-- 11.1.2 · 不受干扰及稳定可靠
def art11_1_2 : Clause :=
  clause 11383 "11.1.2" "2f839b2237252425" [
    express .provider .disclaimer .user [.«运行无干扰», .«及时性», .«安全性», .«可靠性», .«无错误»]]
    (sources := [11305])

-- 11.1.3 · 获得的产品和服务符合预期
def art11_1_3 : Clause :=
  clause 11421 "11.1.3" "e3d322676dd848ca" [
    express .provider .disclaimer .user [.«符合预期»]]
    (sources := [11305])

-- 11.1.4 · 错误均会改正
def art11_1_4 : Clause :=
  clause 11458 "11.1.4" "c6a5aed6d3c00509" [
    express .provider .disclaimer .user [.«全部纠错»]]
    (sources := [11305])

-- 11.2 · 涉财信息和损害
def art11_2 : Clause :=
  clause 11487 "11.2" "d41e7420c84dd8d6" [
    express .user .advice .provider [.«谨慎判断»]
      { required := [.«涉财密码或广告»] },
    express .provider .disclaimer .user [.«财产等相关损害赔偿»]
      { required := [.«因涉财密码或广告损失»] }]

-- 11.3 · 不可控制事件
def art11_3 : Clause :=
  clause 11606 "11.3" "9723bef40cb1d1c4" [
    express .provider .effect .user [.«不可抗力定义»]
      { required := [.«不可预见», .«不可克服», .«不可避免»] },
    express .provider .effort .user [.«及时修复»]
      { required := [.«不可抗力»] },
    express .provider .disclaimer .user [.«不可抗力损失»]
      { required := [.«不可抗力», .«导致中断或损失», .«法律范围»] }]

-- 11.4 · 内容处置与发现义务
def art11_4 : Clause :=
  clause 11783 "11.4" "72ed6ccf9e03255d" [
    express .provider .power .user [.«处理违规内容»]
      { required := [.«违规内容»] },
    express .provider .noDuty .user [.«主动处置»],
    express .provider .disclaimer .user [.«及时发现», .«及时处理»]]

-- 11.5 · 一般担保与风险分配
def art11_5 : Clause :=
  clause 11849 "11.5" "c71abdde4d4a668e" [
    express .provider .disclaimer .user [.«明示担保», .«默示担保», .«适销性», .«特定用途»],
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] }]

-- 11.6 · 判断差异与行为后果
def art11_6 : Clause :=
  clause 11940 "11.6" "a3b71e2540ba7fc4" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«与机关判断一致»],
    express .user .liability .provider [.«承担判断后果»]
      { required := [.«判断产生后果»] }]

-- 11.7 · 赔偿范围与上限
def art11_7 : Clause :=
  clause 12063 "11.7" "3866a1c13fc2d7a6" [
    express .group .disclaimer .user [.«直接损害», .«间接损害», .«后果损害», .«惩罚损害», .«偶发损害»,
        .«特别损害»]
      { required := [.«损失»] },
    express .provider .effect .user [.«赔偿以已付费用为限»]
      { required := [.«赔偿责任»],
        excluded := [.«法律另定»] }]

def remediesAndLiability : List Clause := [
  art10_1, art10_2, art10_3, art11_1, art11_1_1,
  art11_1_2, art11_1_3, art11_1_4, art11_2, art11_3,
  art11_4, art11_5, art11_6, art11_7]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
