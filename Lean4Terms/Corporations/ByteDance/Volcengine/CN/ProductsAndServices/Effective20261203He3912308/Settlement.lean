import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 3.1 · 充值
def art3_1 : Clause :=
  clause 2644 "3.1" "524cd114bd73738c" [
    express .user .permission .provider [.«充值»]
      { required := [.«支持方式币种»] },
    express .user .duty .provider [.«预留到账时间»]
      { required := [.«线下支付»] },
    express .provider .duty .user [.«完成充值»]
      { required := [.«线下支付», .«核实到账»] },
    express .user .duty .provider [.«付款主体与注册或实名一致»]
      { required := [.«付款»] },
    express .user .liability .provider [.«承担主体不一致后果»]
      { required := [.«付款人不一致», .«产生后果»] }]

-- 3.2 · 列明或约定计费规则
def art3_2 : Clause :=
  clause 2809 "3.2" "c1ae9ced39bd6252" [
    express .provider .duty .user [.«列明或约定计费规则»],
    express .provider .effect .user [.«依系统记录计费», .«按当时有效标准计费»]]
    (needs := ["计费页面"])

-- 3.2@2898 · 自动扣收下期费用
def art3_2_2898 : Clause :=
  clause 2898 "3.2@2898" "052cedadcedab6a0" [
    express .provider .power .user [.«自动扣收下期费用»]
      { required := [.«支持续费», .«同意或开通续费»],
        excluded := [.«届满前依规取消»] }]
    (needs := ["续费规则", "页面提示"])

-- 3.3 · 另签信控协议
def art3_3 : Clause :=
  clause 3001 "3.3" "014348702cddf836" [
    express .user .duty .provider [.«另签信控协议», .«遵守信控规则»]
      { required := [.«申请信控»] },
    express .provider .priority .user [.«信控协议优先»]
      { required := [.«已签信控», .«结算冲突»] }
      (takesPriority := ["信控协议"]),
    express .provider .priority .user [.«平台确认同意最新版信控优先»]
      { required := [.«多份信控»],
        excluded := [.«另有约定»] }
      (takesPriority := ["信控协议"])]
    (needs := ["信控协议"])

-- 3.4 · 结算方式依订购确定
def art3_4 : Clause :=
  clause 3155 "3.4" "e43d9c77addcb450" [
    express .provider .effect .user [.«结算方式依订购确定»]]
    (needs := ["订单"])

-- 3.4(1) · 余额或支持方式下单
def art3_4_1 : Clause :=
  clause 3201 "3.4(1)" "e851aa1b8454ce4d" [
    express .user .permission .provider [.«余额或支持方式下单»]
      { required := [.«预付费»] },
    express .provider .effect .user [.«下单时扣款»]
      { required := [.«预付费», .«下单»] },
    express .provider .duty .user [.«开始提供服务»]
      { required := [.«预付费», .«足额支付», .«订购成功»] },
    express .provider .effect .user [.«不再支持继续使用»]
      { required := [.«预付费»],
        alternatives := [.«到期», .«资源用尽»] }]
    (sources := [3155])

-- 3.4(2) · 开始提供服务
def art3_4_2 : Clause :=
  clause 3326 "3.4(2)" "970fb006954f20b8" [
    express .provider .duty .user [.«开始提供服务»]
      { required := [.«后付费», .«已开通»] },
    express .provider .duty .user [.«按周期计量出账»]
      { required := [.«后付费», .«已发生用量»] },
    express .provider .duty .user [.«按账单扣余额»]
      { required := [.«后付费», .«已出账»] },
    express .provider .power .user [.«暂停服务»]
      { required := [.«后付费»],
        alternatives := [.«余额不足», .«余额为负»] }]
    (sources := [3155])

-- 3.5 · 调整计费
def art3_5 : Clause :=
  clause 3455 "3.5" "237f54cb37c0a097" [
    express .provider .possibility .user [.«调整计费»]
      { required := [.«服务期内»] },
    express .provider .effect .user [.«适用调整后计费»]
      { required := [.«公告生效后下单»] },
    express .user .duty .provider [.«立即停止使用»]
      { required := [.«反对调价»] },
    express .user .effect .provider [.«推定接受新价格»]
      { required := [.«已调价», .«继续使用»] }]
    (needs := ["调价公告"])

-- 3.6 · 推出优惠活动
def art3_6 : Clause :=
  clause 3644 "3.6" "7b05e7f69e77d4ca" [
    express .provider .possibility .user [.«推出优惠活动»]]

-- 3.6(1) · 优惠折价
def art3_6_1 : Clause :=
  clause 3720 "3.6(1)" "06211c5b81812699" [
    express .user .ban .provider [.«优惠折价», .«优惠兑现金», .«抵其他服务费»]
      { required := [.«享受优惠»] }]
    (sources := [3644])

-- 3.6(2) · 遵守优惠范围
def art3_6_2 : Clause :=
  clause 3765 "3.6(2)" "32f8aaeca6d1d8b4" [
    express .user .duty .provider [.«遵守优惠范围»]
      { required := [.«享受优惠»] },
    express .provider .effect .user [.«不自动扩及新增调整服务»]
      { required := [.«活动后变化»] }]
    (sources := [3644])
    (needs := ["活动页面", "订单", "书面约定"])

-- 3.6(3) · 恢复原价
def art3_6_3 : Clause :=
  clause 3906 "3.6(3)" "783b975397cef40e" [
    express .provider .power .user [.«恢复原价», .«收违约金», .«收退订退款手续费», .«作废优惠», .«要求返还优惠»]
      { required := [.«享受优惠»],
        alternatives := [.«擅自退订», .«未达使用承诺», .«其他不符条件»] }]
    (sources := [3644])

-- 3.6(4) · 叠加优惠
def art3_6_4 : Clause :=
  clause 4056 "3.6(4)" "eb4d3a63476535c4" [
    express .user .ban .provider [.«叠加优惠»]
      { excluded := [.«产品明确另定», .«书面另定»] }]
    (sources := [3644])

-- 3.6(5) · 优惠保密
def art3_6_5 : Clause :=
  clause 4117 "3.6(5)" "32989c072429bbd1" [
    express .user .duty .provider [.«优惠保密»]
      { required := [.«享受优惠»] },
    express .provider .power .user [.«取消优惠», .«暂停服务», .«终止服务»]
      { required := [.«违反优惠保密»] }]
    (sources := [3644])

-- 3.6(6) · 取消优惠
def art3_6_6 : Clause :=
  clause 4191 "3.6(6)" "d9cdb5af4a1ba5ed" [
    express .provider .power .user [.«取消优惠», .«重新核费»]
      { required := [.«违反协议或活动规则»] },
    express .provider .power .user [.«要求补差额»]
      { required := [.«违反协议或活动规则», .«已享优惠»] }]
    (sources := [3644])

-- 3.7 · 抵扣应付费
def art3_7 : Clause :=
  clause 4309 "3.7" "8ccf6e74cce62586" [
    express .user .ban .provider [.«抵扣应付费», .«抵销应付费»]
      { excluded := [.«公司书面同意»] },
    express .user .permission .provider [.«申请提现»]
      { required := [.«有充值余额», .«遵守提现规则»] },
    express .provider .duty .user [.«及时处理提现»]
      { required := [.«申请提现»] }]
    (needs := ["提现规则@VW"])

-- 3.8 · 足额支付
def art3_8 : Clause :=
  clause 4403 "3.8" "55823db91c8d4ab6" [
    express .user .duty .provider [.«足额支付»]
      { required := [.«已使用产生费用»] }]

-- 3.9 · 不支持退订
def art3_9 : Clause :=
  clause 4446 "3.9" "73234d130b59a0d7" [
    express .provider .effect .user [.«不支持退订», .«不支持退款»]
      { excluded := [.«法律规范另定», .«页面承诺», .«活动承诺», .«双方另约»] }]
    (needs := ["退订规则@VF", "活动页面"])

def settlement : List Clause := [
    art3_1,
    art3_2,
    art3_2_2898,
    art3_3,
    art3_4,
    art3_4_1,
    art3_4_2,
    art3_5,
    art3_6,
    art3_6_1,
    art3_6_2,
    art3_6_3,
    art3_6_4,
    art3_6_5,
    art3_6_6,
    art3_7,
    art3_8,
    art3_9]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
