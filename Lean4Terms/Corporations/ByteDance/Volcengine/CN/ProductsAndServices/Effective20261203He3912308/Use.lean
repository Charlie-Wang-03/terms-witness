import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 4.1 · 限期或限额免费试用
def art4_1 : Clause :=
  clause 4528 "4.1" "044e9f279eb39ecd" [
    express .provider .possibility .user [.«限期或限额免费试用»],
    express .user .noDuty .provider [.«支付费用»]
      { required := [.«免费范围内»] },
    express .provider .duty .user [.«提前公布收费规则»]
      { required := [.«改为收费»] },
    express .user .duty .provider [.«按有效标准支付»]
      { required := [.«收费期开始», .«继续使用»] }]

-- 4.2 · 提供技术支撑
def art4_2 : Clause :=
  clause 4718 "4.2" "ac70e7a22332bc85" [
    express .provider .duty .user [.«提供技术支撑»]
      { required := [.«试用期间»] },
    express .provider .disclaimer .user [.«可用性», .«可靠性»]
      { required := [.«试用期间»] },
    express .provider .effect .user [.«适用服务等级»]
      { required := [.«正式版开通»],
        excluded := [.«另有约定»] }]
    (needs := ["服务等级协议"])

-- 5.1 · 使用服务
def art5_1 : Clause :=
  clause 4826 "5.1" "222011a2f0b9f4dd" [
    express .user .permission .provider [.«使用服务»]
      { required := [.«双方约定范围»] },
    express .user .claim .provider [.«技术支持», .«售后服务»]
      { required := [.«授权或服务期间»] },
    express .provider .duty .user [.«提供服务», .«技术支持», .«售后服务»]
      { required := [.«授权或服务期间»] }]

-- 5.2 · 依规接入
def art5_2 : Clause :=
  clause 4893 "5.2" "c3361a6d54e277e5" [
    express .user .duty .provider [.«依规接入», .«依规使用»]
      { required := [.«使用服务»] },
    express .provider .disclaimer .user [.«正常使用», .«损失赔偿»]
      { required := [.«非授权第三方取得»] }]

-- 5.3 · 遵守开源许可
def art5_3 : Clause :=
  clause 4995 "5.3" "6266f5c5a4ab104a" [
    express .user .duty .provider [.«遵守开源许可»]
      { required := [.«含第三方开源组件»] }]
    (needs := ["开源许可"])

-- 5.4 · 遵守人工智能规则
def art5_4 : Clause :=
  clause 5122 "5.4" "1867b73b4833d143" [
    express .user .duty .provider [.«遵守人工智能规则»]
      { required := [.«使用AI服务»] }]
    (needs := ["AI服务规则及免责声明", "专用条款"])

-- 5.5 · 遵守产品及计费规则
def art5_5 : Clause :=
  clause 5247 "5.5" "72863d843ed4a68f" [
    express .user .duty .provider [.«遵守产品及计费规则»]
      { required := [.«使用服务»] },
    express .user .ban .provider [.«超约使用», .«超授权使用», .«超合理边界使用»],
    express .provider .power .user [.«限制服务», .«暂停服务», .«要求整改», .«收费»]
      { alternatives := [.«超范围使用», .«违反服务规则»] },
    express .user .liability .provider [.«承担超范围后果»]
      { alternatives := [.«超范围使用», .«违反服务规则»] }]
    (needs := ["服务规则"])

-- 5.6 · 提前通知
def art5_6 : Clause :=
  clause 5392 "5.6" "78050465f3f990ff" [
    express .user .duty .provider [.«提前通知», .«配合必要措施»]
      { required := [.«可能影响稳定或调度»] },
    express .provider .disclaimer .user [.«未通知配合导致损失»]
      { required := [.«未依规通知配合»] }]

-- 5.7 · 提供防护监控等功能
def art5_7 : Clause :=
  clause 5507 "5.7" "1486bcb7368b765b" [
    express .provider .possibility .user [.«提供防护监控等功能»],
    express .provider .possibility .user [.«兼容性受限或误差»]
      { required := [.«使用防护功能»] },
    express .user .duty .provider [.«及时停用功能», .«联系技术支持»]
      { alternatives := [.«异常», .«错误», .«不兼容»] }]

-- 5.8 · 对抗产品机制
def art5_8 : Clause :=
  clause 5647 "5.8" "8da04bd2ecd01366" [
    express .user .ban .provider [.«对抗产品机制», .«对抗技术措施», .«对抗安全或计费规则»],
    express .provider .power .user [.«限制服务», .«中止服务», .«终止服务», .«取消优惠», .«追缴费用», .«要求担责»]
      { required := [.«不当对抗»] }]

-- 5.9 · 第三方服务
def art5_9 : Clause :=
  clause 5821 "5.9" "a7a5143494912445" [
    express .provider .disclaimer .user [.«第三方服务»]
      { required := [.«涉及第三方»] },
    express .user .duty .provider [.«自行评估», .«审阅第三方规则»]
      { required := [.«涉及第三方»] },
    express .user .effect .provider [.«接受第三方规则»]
      { required := [.«使用第三方产品»] },
    express .user .duty .provider [.«与第三方解决»]
      { required := [.«第三方争议»] },
    express .provider .permission .user [.«必要协助»]
      { required := [.«第三方争议»] },
    express .provider .disclaimer .user [.«第三方争议责任»]
      { required := [.«第三方争议»] }]
    (needs := ["第三方规则"])

-- 5.10 · 伙伴原因受限
def art5_10 : Clause :=
  clause 6162 "5.10" "935d3a21ad3f096a" [
    express .provider .disclaimer .user [.«伙伴原因受限»]
      { required := [.«伙伴原因暂停»] },
    express .provider .effort .user [.«协助协商»]
      { required := [.«伙伴原因暂停»] }]

-- 5.11 · 确保关联方遵约
def art5_11 : Clause :=
  clause 6282 "5.11" "c2d0adeefe7577c8" [
    express .organization .duty .provider [.«确保关联方遵约», .«自行解决授权纠纷»]
      { required := [.«授权关联方»] },
    express .organization .liability .provider [.«连带责任»]
      { required := [.«授权关联方», .«关联方违约»] },
    express .provider .effect .user [.«实名决定控制及权益»]]
    (needs := ["实名规则@VI"])

def use : List Clause := [
    art4_1,
    art4_2,
    art5_1,
    art5_2,
    art5_3,
    art5_4,
    art5_5,
    art5_6,
    art5_7,
    art5_8,
    art5_9,
    art5_10,
    art5_11]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
