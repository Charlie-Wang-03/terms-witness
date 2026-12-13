import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 10.1 · 产品知识产权归平台
def art10_1 : Clause :=
  clause 11921 "10.1" "801847a6daee7497" [
    express .provider .effect .user [.«产品知识产权归平台»]
      { excluded := [.«他人法定权利»] },
    express .user .ban .provider [.«商业使用», .«逆向工程», .«反编译», .«反汇编», .«破解或尝试破解», .«爬取», .«存储», .«缓存», .«下载», .«镜像», .«开发同类产品»]
      { excluded := [.«协议另有约定», .«公司事先书面同意»] }
      (ways := [.direct, .assist, .allow]),
    express .user .liability .provider [.«承担全部损失»]
      { required := [.«违规使用致损»] }]

-- 10.2 · 公司内容持权或获许可
def art10_2 : Clause :=
  clause 12375 "10.2" "43a02f216c675599" [
    express .provider .effect .user [.«公司内容持权或获许可»],
    express .external .effect .provider [.«创作者享有自供内容权利»],
    express .user .ban .provider [.«超范围使用内容», .«超范围处分内容»],
    express .user .liability .provider [.«承担全部损失»]
      { required := [.«超范围致损»] }]
    (needs := ["付费服务使用规则"])

-- 10.3 · 承担公司内容合规责任
def art10_3 : Clause :=
  clause 12645 "10.3" "985a811264355868" [
    express .provider .liability .user [.«承担公司内容合规责任»],
    express .external .liability .provider [.«承担创作者内容合规责任»],
    express .user .permission .provider [.«投诉»]
      { alternatives := [.«创作者内容违规», .«创作者纠纷»] },
    express .provider .effort .user [.«协助解决纠纷»]
      { required := [.«创作者纠纷»] },
    express .provider .disclaimer .user [.«创作者纠纷责任»]
      { required := [.«创作者纠纷»] }]

-- 10.4 · 免费展示
def art10_4 : Clause :=
  clause 12878 "10.4" "b7793fdeb171e558" [
    express .provider .permission .user [.«免费展示», .«储存», .«发布», .«复制», .«使用上传内容»]
      { required := [.«上传», .«服务必要范围»] }]

-- 11.1 · 追究不法分子
def art11_1 : Clause :=
  clause 13028 "11.1" "b006d74d92d8f351" [
    express .provider .noDuty .user [.«追究不法分子», .«代为赔偿»]
      { required := [.«支付欺诈»] },
    express .provider .duty .user [.«提供帮助»]
      { required := [.«支付欺诈», .«法律允许»] },
    express .provider .effect .user [.«帮助不作担责依据»]]

-- 11.2 · 赔偿损失
def art11_2 : Clause :=
  clause 13243 "11.2" "c0207d07320209c9" [
    express .provider .disclaimer .user [.«赔偿损失», .«退还已付费用»]
      { required := [.«不可控等风险致中断或数据损失»] },
    express .provider .effort .user [.«事前通知»]
      { required := [.«不可控等风险致中断或数据损失»] }]

-- 11.3 · 尽快恢复
def art11_3 : Clause :=
  clause 13458 "11.3" "8aabe0ea93f1e8c7" [
    express .provider .duty .user [.«尽快恢复», .«据实补偿»]
      { required := [.«公司过错致中断或不可用»] },
    express .provider .effort .user [.«保障用户权益»]
      { required := [.«公司过错致中断或不可用»] }]

-- 11.4 · 承担服务错误损失
def art11_4 : Clause :=
  clause 13578 "11.4" "5cfc1e2882b97976" [
    express .user .liability .provider [.«承担服务错误损失»]
      { required := [.«用户原因致服务失败或错误»] },
    express .provider .disclaimer .user [.«服务错误损失»]
      { required := [.«用户原因致服务失败或错误»] }]

-- 11.4(1) · 用户原因致服务失败或错误
def art11_4_1 : Clause :=
  clause 13651 "11.4(1)" "2ba7547a0d957a0b" [
    express .user .effect .provider [.«用户原因致服务失败或错误»]
      { required := [.«账号失效丢失封停致错误»] }]
    (sources := [13578])

-- 11.4(2) · 用户原因致服务失败或错误
def art11_4_2 : Clause :=
  clause 13672 "11.4(2)" "fff0327e00d1ca89" [
    express .user .effect .provider [.«用户原因致服务失败或错误»]
      { required := [.«绑定支付账户致错误»] }]
    (sources := [13578])

-- 11.4(3) · 用户原因致服务失败或错误
def art11_4_3 : Clause :=
  clause 13740 "11.4(3)" "582fdda8f4845da9" [
    express .user .effect .provider [.«用户原因致服务失败或错误»]
      { required := [.«告知他人密码致损»] }]
    (sources := [13578])

-- 11.4(4) · 用户原因致服务失败或错误
def art11_4_4 : Clause :=
  clause 13770 "11.4(4)" "b1cd9f54ea179403" [
    express .user .effect .provider [.«用户原因致服务失败或错误»]
      { required := [.«故意或重大过失致损»] }]
    (sources := [13578])

-- 11.5 · 同意遵守第三方协议
def art11_5 : Clause :=
  clause 13795 "11.5" "584c447df4ebf4ec" [
    express .user .duty .provider [.«同意遵守第三方协议»]
      { required := [.«第三方支付»] },
    express .user .duty .provider [.«与第三方解决»]
      { required := [.«第三方争议»] },
    express .provider .disclaimer .user [.«第三方服务争议»]
      { required := [.«第三方争议»] }]
    (needs := ["第三方协议"])

-- 11.6 · 调整付费权益
def art11_6 : Clause :=
  clause 13919 "11.6" "1bdeed41357cd424" [
    express .provider .possibility .user [.«调整付费权益», .«停止付费服务»]
      { required := [.«运营市场政策等变化»] },
    express .provider .effort .user [.«保障用户权益»]]

-- 11.7 · 付费服务保证范围引导
def art11_7 : Clause :=
  clause 14052 "11.7" "06672da0d92ac4ee" []
    (reason := "付费服务保证范围引导")

-- 11.7(1) · 保证满足需求
def art11_7_1 : Clause :=
  clause 14110 "11.7(1)" "55e7fd06299bf193" [
    express .provider .disclaimer .user [.«保证满足需求»]]
    (sources := [14052])

-- 11.7(2) · 保证连续即时安全无错
def art11_7_2 : Clause :=
  clause 14150 "11.7(2)" "4a64235beb129afb" [
    express .provider .disclaimer .user [.«保证连续即时安全无错»]]
    (sources := [14052])

-- 11.7(3) · 保证及时修正全部错误
def art11_7_3 : Clause :=
  clause 14199 "11.7(3)" "a36d2fce77cdee72" [
    express .provider .disclaimer .user [.«保证及时修正全部错误»]]
    (sources := [14052])

-- 11.7@14234 · 充分考虑合理意见
def art11_7_14234 : Clause :=
  clause 14234 "11.7@14234" "efc46d68a7edd228" [
    express .provider .duty .user [.«充分考虑合理意见», .«持续优化»]]

-- 12.1 · 反馈
def art12_1 : Clause :=
  clause 14314 "12.1" "97500ed3b8763576" [
    express .user .permission .provider [.«反馈», .«咨询客服», .«热线联系»]
      { required := [.«疑问意见建议»] },
    express .provider .duty .user [.«及时响应处理»]
      { required := [.«收到咨询投诉»] }]

-- 12.2 · 提供必要争议信息
def art12_2 : Clause :=
  clause 14421 "12.2" "e14ca110cf5b3d4b" [
    express .provider .power .user [.«提供必要争议信息»]
      { alternatives := [.«被投诉», .«拟投诉»] },
    express .user .duty .provider [.«确保材料真实合法有效»]
      { required := [.«提交投诉材料»] }]

def rights : List Clause := [
    art10_1,
    art10_2,
    art10_3,
    art10_4,
    art11_1,
    art11_2,
    art11_3,
    art11_4,
    art11_4_1,
    art11_4_2,
    art11_4_3,
    art11_4_4,
    art11_5,
    art11_6,
    art11_7,
    art11_7_1,
    art11_7_2,
    art11_7_3,
    art11_7_14234,
    art12_1,
    art12_2]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
