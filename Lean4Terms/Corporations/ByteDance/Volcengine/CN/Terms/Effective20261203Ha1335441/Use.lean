import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- 2.1 · 自备终端
def art2_1 : Clause :=
  clause 4830 "2.1" "fb51e63f472b21fd" [
    express .user .duty .provider [.«自备终端»]
      { required := [.«使用服务»] },
    express .user .effect .provider [.«视为使用»]
      { required := [.«已登录», .«访问官网»] }]

-- 2.2 · 遵守产品服务协议
def art2_2 : Clause :=
  clause 4915 "2.2" "44c0ab59f9cac831" [
    express .user .duty .provider [.«遵守产品服务协议»]
      { required := [.«产品协议适用»] }]
    (needs := ["产品服务协议@VP"])

-- 2.3 · 取得经营资质
def art2_3 : Clause :=
  clause 4989 "2.3" "1adc10391ecb3e2e" [
    express .user .duty .provider [.«取得经营资质»]
      { required := [.«经营活动»] },
    express .provider .power .user [.«要求书面资质»]
      { required := [.«经营活动»] },
    express .provider .power .user [.«不予注册», .«限制服务», .«暂停服务», .«终止服务», .«注销账号», .«收回账号»]
      { required := [.«未及时提供资质»] },
    express .user .liability .provider [.«承担资质损失»]
      { required := [.«未及时提供资质»] }]

-- 2.4 · 中断服务
def art2_4 : Clause :=
  clause 5143 "2.4" "32f8ca8c612bb308" [
    express .provider .possibility .user [.«中断服务»]
      { required := [.«维护»] },
    express .provider .duty .user [.«至少提前二十四小时通知»]
      { required := [.«计划常规维护»] },
    express .provider .duty .user [.«事后及时通知»]
      { required := [.«非常规维护»] },
    express .provider .duty .user [.«至少提前三十天通知»]
      { required := [.«调整服务环境»] }]

-- 2.5 · 正确配置
def art2_5 : Clause :=
  clause 5378 "2.5" "067ed6bc83a65849" [
    express .user .duty .provider [.«正确配置», .«保护客户数据», .«备份客户数据», .«保障接入安全稳定有效»]
      { required := [.«使用服务»] },
    express .user .ban .provider [.«损害系统或数据»],
    express .user .liability .provider [.«承担安全问题责任»]
      { alternatives := [.«客户数据致问题», .«未依规使用致问题»] }]

-- 2.6 · 了解风险
def art2_6 : Clause :=
  clause 5637 "2.6" "6ba9a0e7de682e3f" [
    express .user .duty .provider [.«了解风险»]
      { required := [.«委托前»] },
    express .provider .possibility .user [.«接受操作委托»],
    express .provider .power .user [.«审核委托», .«要求补充说明», .«拒绝委托»]
      { required := [.«受委托»] },
    express .provider .permission .user [.«访问业务数据», .«使用业务数据», .«修改业务数据»]
      { required := [.«已接受委托», .«服务目的内»] },
    express .provider .ban .user [.«超出服务目的处理»]
      { required := [.«已接受委托»] },
    express .provider .disclaimer .user [.«按指示操作损失»]
      { required := [.«按客户指示»] }]

-- 2.7 · 关联方提供服务
def art2_7 : Clause :=
  clause 5892 "2.7" "e8fe8d247952bc26" [
    express .provider .possibility .user [.«关联方提供服务», .«开放必要访问»]
      { required := [.«提供服务必需»] },
    express .provider .duty .user [.«采取信息保护措施»]
      { required := [.«关联方参与»] }]

-- 2.8 · 评估第三方服务
def art2_8 : Clause :=
  clause 6005 "2.8" "a889f82693bd388a" [
    express .user .duty .provider [.«评估第三方服务», .«自行决定接受规则»]
      { required := [.«使用第三方产品»] },
    express .user .duty .provider [.«与第三方解决»]
      { required := [.«第三方争议»] }]
    (needs := ["第三方协议"])

-- 2.9 · 遵守开源许可
def art2_9 : Clause :=
  clause 6242 "2.9" "d78dbf0d1249fed0" [
    express .user .duty .provider [.«遵守开源许可»]
      { required := [.«使用第三方开源软件»] },
    express .user .permission .provider [.«下载参考代码», .«二次开发»]
      { required := [.«页面允许»] },
    express .user .duty .provider [.«标明权利人»]
      { required := [.«使用参考代码»] },
    express .provider .disclaimer .user [.«使用后果»]
      { required := [.«使用参考代码»] }]
    (needs := ["展示页面", "第三方开源许可"])

-- 2.10 · 提供AI服务
def art2_10 : Clause :=
  clause 6442 "2.10" "251c3e4adf7bc307" [
    express .provider .possibility .user [.«提供AI服务»],
    express .user .effect .provider [.«依专项规则界定AI服务»]
      { required := [.«使用AI服务»] }]
    (needs := ["AI服务规则及免责声明", "产品页面"])

def use : List Clause := [
    art2_1,
    art2_2,
    art2_3,
    art2_4,
    art2_5,
    art2_6,
    art2_7,
    art2_8,
    art2_9,
    art2_10]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
