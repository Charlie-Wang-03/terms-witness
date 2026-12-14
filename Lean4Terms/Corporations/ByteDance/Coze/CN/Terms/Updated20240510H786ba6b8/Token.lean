import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- @9253 · 适用范围
def paragraph_9253 : Clause :=
  clause 9253 "@9253" "4d4397cfc87331bc" [
    express .user .effect .provider [.«受Token条款约束»]
      { alternatives := [.«购买Token», .«获取Token», .«使用Token»] },
    express .provider .possibility .user [.«提供预付Token», .«提供促销Token»],
    express .user .effect .provider [.«不能抵相关交易税»]
      { required := [.«促销Token»] },
    express .user .effect .provider [.«适用支付条款»]
      { alternatives := [.«购买Token», .«用Token购买服务»] }]
    (sources := [8490, 8941])

-- @9478 · 期限及兑换
def paragraph_9478 : Clause :=
  clause 9478 "@9478" "d81957cf31427b51" [
    express .user .ban .provider [.«第三方平台使用Token», .«购买第三方商品服务», .«转让Token», .«兑换货币信用礼卡或现金», .«非指定服务消费Token»],
    express .provider .power .user [.«变更或限制Token购买范围»],
    express .user .effect .provider [.«Token无货币价值», .«Token非财产», .«Token不可退款»],
    express .provider .effect .user [.«服务销售最终确定»],
    express .user .effect .provider [.«自购买或发行起一年内有效»]
      { required := [.«未消耗Token»],
        excluded := [.«购买时另有说明»] },
    express .provider .possibility .user [.«附额外条件»]
      { required := [.«促销Token»] },
    express .provider .duty .user [.«提供促销条件»]
      { required := [.«优惠延长», .«促销附加条款»] }]
    (needs := ["购买时说明", "促销条件"])

-- @9770 · 调查与转让
def paragraph_9770 : Clause :=
  clause 9770 "@9770" "4d888cd42db71bda" [
    express .provider .power .user [.«限制持有量», .«限制购买或接收Token»],
    express .provider .power .user [.«撤销废除Token»]
      { alternatives := [.«认定欺诈获取使用», .«认定违法违规获取使用»] },
    express .provider .power .user [.«限制账号内全部Token»]
      { required := [.«怀疑违法违规取得或使用服务或Token»],
        alternatives := [.«调查未完成», .«法律要求限制»] },
    express .user .ban .provider [.«转让Token», .«交换Token», .«出售Token», .«交易Token», .«赠与Token», .«转移Token»],
    express .provider .possibility .user [.«取消Token», .«终止访问不退款», .«立即暂停或终止账号»]
      { required := [.«尝试处分Token»] }]

-- @10149 · 余额核验
def paragraph_10149 : Clause :=
  clause 10149 "@10149" "39a90184bb2a3288" [
    express .user .permission .provider [.«查余额»],
    express .user .duty .provider [.«确保增扣正确»],
    express .provider .effect .user [.«余额非支付工具»],
    express .provider .effect .user [.«不承认转移销售赠送交易尝试»],
    express .provider .possibility .user [.«取消Token», .«终止访问不退款», .«立即暂停或终止账号»]
      { required := [.«尝试转移销售赠送交易»] }]
    (sources := [9770])

-- @10343 · 变更与停用
def paragraph_10343 : Clause :=
  clause 10343 "@10343" "d1da301167423004" [
    express .provider .power .user [.«暂停服务», .«终止服务», .«暂停余额», .«终止余额»]
      { required := [.«法律允许», .«依协议处置»] },
    express .provider .power .user [.«网站发布更新», .«邮件更新»],
    express .provider .effect .user [.«立即生效»]
      { required := [.«网站发布更新»] },
    express .provider .effect .user [.«依邮件生效»]
      { required := [.«邮件通知»] },
    express .user .effect .provider [.«接受更新»]
      { required := [.«条款修改后»],
        alternatives := [.«获取Token», .«使用Token»] }]
    (sources := [1446])
    (needs := ["变更通知"])

def token : List Clause := [
  paragraph_9253,
  paragraph_9478,
  paragraph_9770,
  paragraph_10149,
  paragraph_10343]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
