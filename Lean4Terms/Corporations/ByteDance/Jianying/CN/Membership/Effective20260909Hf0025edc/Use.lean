import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 6.1 · 更新功能权益
def art6_1 : Clause :=
  clause 8493 "6.1" "50034d232025eaf1" [
    express .provider .possibility .user [.«更新功能权益», .«下线功能权益»]
      { required := [.«改善体验或完善服务»] },
    express .provider .effort .user [.«保障用户权益»]
      { required := [.«更新优化»] }]

-- 6.2 · 仅限本人账号使用
def art6_2 : Clause :=
  clause 8595 "6.2" "bd5767f166518ffa" [
    express .user .duty .provider [.«仅限本人账号使用»]
      { excluded := [.«游客购买会员»] },
    express .user .effect .provider [.«权益限购买设备»]
      { required := [.«游客购买会员»] },
    express .user .ban .provider [.«赠与账号», .«借用账号», .«出租账号», .«转让账号», .«售卖账号», .«授权他人使用账号», .«转让付费服务», .«许可他人使用已购权益»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停服务», .«立即终止服务»]
      { required := [.«合理认定非注册人»] },
    express .user .duty .provider [.«保持凭证安全»],
    express .user .liability .provider [.«承担账号损失»]
      { required := [.«泄漏遗失被盗»],
        excluded := [.«公司过错»] }]

-- 6.3 · 使用付费服务
def art6_3 : Clause :=
  clause 8870 "6.3" "2269daee721863f6" [
    express .user .permission .provider [.«使用付费服务»]
      { required := [.«已购», .«使用期限内»] },
    express .user .duty .provider [.«查阅使用规则»]
      { required := [.«购买时»] }]
    (needs := ["购买与权益页面"])

-- 6.4 · 通知用户
def art6_4 : Clause :=
  clause 9052 "6.4" "8c426b80d16c662e" [
    express .provider .duty .user [.«通知用户»]
      { required := [.«政策等变化致权益无法获取»] },
    express .provider .disclaimer .user [.«权益损失»]
      { required := [.«政策等变化致权益无法获取»] },
    express .user .permission .provider [.«联系客服»]
      { required := [.«有疑问»] }]

-- 6.5 · 取消付费权益
def art6_5 : Clause :=
  clause 9172 "6.5" "aae762579ec1be47" [
    express .provider .power .user [.«取消付费权益», .«采取管理措施»]
      { required := [.«违法不当开通使用»] },
    express .provider .effect .user [.«不予退费»]
      { required := [.«违法不当开通使用»] },
    express .user .liability .provider [.«承担不当使用责任»]
      { required := [.«违法不当开通使用»] },
    express .provider .power .user [.«追偿»]
      { required := [.«违法不当开通使用», .«导致公司损失»] },
    express .provider .power .user [.«要求退还收益»]
      { required := [.«违法不当开通使用», .«取得收益»] }]

-- 6.5(1) · 违法不当开通使用
def art6_5_1 : Clause :=
  clause 9353 "6.5(1)" "6fcd76c0c41ea5a0" [
    express .user .effect .provider [.«违法不当开通使用»]
      { alternatives := [.«盗窃», .«利用系统缺陷», .«非授权渠道取得», .«恶意利用破坏»] }]
    (sources := [9172])

-- 6.5(2) · 违法不当开通使用
def art6_5_2 : Clause :=
  clause 9486 "6.5(2)" "46e1d1ec8d30a433" [
    express .user .effect .provider [.«违法不当开通使用»]
      { required := [.«营利»],
        excluded := [.«单项服务允许商用»] },
    express .user .effect .provider [.«违法不当开通使用»]
      { alternatives := [.«非法获利», .«销售权益», .«转让权益», .«许可权益», .«转移权益», .«有偿出借权益»] }]
    (sources := [9172])

-- 6.5(3) · 违法不当开通使用
def art6_5_3 : Clause :=
  clause 9576 "6.5(3)" "a474abd644dd0203" [
    express .user .effect .provider [.«违法不当开通使用»]
      { alternatives := [.«非法修改记录», .«非法使用»] }]
    (sources := [9172])

-- 6.5(4) · 违法不当开通使用
def art6_5_4 : Clause :=
  clause 9646 "6.5(4)" "939d9b67baef9751" [
    express .user .effect .provider [.«违法不当开通使用»]
      { alternatives := [.«篡改安全措施», .«协助篡改安全措施»] }]
    (sources := [9172])

-- 6.5(5) · 违法不当开通使用
def art6_5_5 : Clause :=
  clause 9707 "6.5(5)" "39361bfd345fbef8" [
    express .user .effect .provider [.«违法不当开通使用»]
      { required := [.«付费服务侵权»] }]
    (sources := [9172])

-- 6.5(6) · 违法不当开通使用
def art6_5_6 : Clause :=
  clause 9752 "6.5(6)" "ff5861297f368a8a" [
    express .user .effect .provider [.«违法不当开通使用»]
      { required := [.«危害或涉嫌危害未成年人»] }]
    (sources := [9172])

-- 6.5(7) · 违法不当开通使用
def art6_5_7 : Clause :=
  clause 9780 "6.5(7)" "8b88345611db6593" [
    express .user .effect .provider [.«违法不当开通使用»]
      { alternatives := [.«违反法律», .«违反协议», .«违反平台规则»] }]
    (sources := [9172])
    (needs := ["平台规则"])

-- 6.6 · 确保不侵权
def art6_6 : Clause :=
  clause 9810 "6.6" "42d8e3aa828bc3d0" [
    express .user .duty .provider [.«确保不侵权»]
      { required := [.«上传»] },
    express .user .liability .provider [.«承担侵权责任»]
      { required := [.«上传侵权»] },
    express .provider .power .user [.«移除内容»]
      { required := [.«投诉核实»] },
    express .user .liability .provider [.«承担移除损失»]
      { required := [.«侵权移除致损»] },
    express .provider .power .user [.«追偿», .«采取管理措施»]
      { required := [.«上传侵权», .«导致公司损失»] }]
    (needs := ["平台规则"])

-- 6.7 · 自备终端
def art6_7 : Clause :=
  clause 10095 "6.7" "bec7dda5b44255d2" [
    express .user .duty .provider [.«自备终端», .«承担网络费用»]
      { required := [.«使用付费服务»] }]

-- 6.8 · 发送推荐福利活动
def art6_8 : Clause :=
  clause 10199 "6.8" "64f983a3b1f230ae" [
    express .provider .possibility .user [.«发送推荐福利活动»],
    express .user .permission .provider [.«关闭或退订»]
      { required := [.«不愿接受商业信息»] }]

-- 7.1 · 接触广告
def art7_1 : Clause :=
  clause 10320 "7.1" "6b602624f92062e6" [
    express .user .possibility .provider [.«接触广告»]
      { required := [.«使用服务»] }]

-- 7.2 · 按承诺减免广告
def art7_2 : Clause :=
  clause 10443 "7.2" "7648091a21bdadf3" [
    express .provider .duty .user [.«按承诺减免广告»]
      { required := [.«有减免承诺»] },
    express .provider .disclaimer .user [.«完全消除广告»],
    express .user .possibility .provider [.«无法关闭部分广告»]]

-- 7.3 · 履行广告义务
def art7_3 : Clause :=
  clause 10669 "7.3" "111bb3dd0adb346d" [
    express .provider .duty .user [.«履行广告义务»],
    express .provider .effort .user [.«降低广告影响»]]

def use : List Clause := [
    art6_1,
    art6_2,
    art6_3,
    art6_4,
    art6_5,
    art6_5_1,
    art6_5_2,
    art6_5_3,
    art6_5_4,
    art6_5_5,
    art6_5_6,
    art6_5_7,
    art6_6,
    art6_7,
    art6_8,
    art7_1,
    art7_2,
    art7_3]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
