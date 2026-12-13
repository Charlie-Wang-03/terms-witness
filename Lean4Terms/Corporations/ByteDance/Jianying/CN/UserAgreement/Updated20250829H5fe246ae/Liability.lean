import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 15.1 · 按现状提供服务
def art15_1 : Clause :=
  clause 13411 "15.1" "dd787acf4b54285d" [
    express .provider .effect .user [.«按现状提供服务»]]

-- 15.1(1) · 保证满足需求
def art15_1_1 : Clause :=
  clause 13478 "15.1(1)" "7d7338bdaec9023f" [
    express .provider .disclaimer .user [.«保证满足需求»]]
    (sources := [13411])

-- 15.1(2) · 保证连续即时安全无错
def art15_1_2 : Clause :=
  clause 13533 "15.1(2)" "1fff5a557885fae5" [
    express .provider .disclaimer .user [.«保证连续即时安全无错», .«保证永久可用»]]
    (sources := [13411])

-- 15.1(3) · 保证修正全部缺陷
def art15_1_3 : Clause :=
  clause 13571 "15.1(3)" "bd8e4453f317cb73" [
    express .provider .disclaimer .user [.«保证修正全部缺陷»]]
    (sources := [13411])

-- 15.1(4) · 保证使用无风险
def art15_1_4 : Clause :=
  clause 13595 "15.1(4)" "d5e81a3c02541df7" [
    express .provider .disclaimer .user [.«保证使用无风险»]]
    (sources := [13411])

-- 15.2 · 保障连贯及安全
def art15_2 : Clause :=
  clause 13621 "15.2" "25509f693abe8844" [
    express .provider .effort .user [.«保障连贯及安全»]]

-- 15.2(1) · 中断损失
def art15_2_1 : Clause :=
  clause 13723 "15.2(1)" "e3f5fd479aaf6826" [
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«法律允许», .«不可抗力致损»] }]
    (sources := [13621])

-- 15.2(2) · 中断损失
def art15_2_2 : Clause :=
  clause 13777 "15.2(2)" "89e625b6341addee" [
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«法律允许», .«不可控原因致损»] }]
    (sources := [13621])

-- 15.2(3) · 中断损失
def art15_2_3 : Clause :=
  clause 13827 "15.2(3)" "3fe7b7409c8b072f" [
    express .provider .disclaimer .user [.«中断损失»]
      { required := [.«法律允许», .«维护致损»] },
    express .provider .effort .user [.«事前通知»]
      { required := [.«维护»] }]
    (sources := [13621])

-- 15.3 · 谨慎甄别财产信息
def art15_3 : Clause :=
  clause 13883 "15.3" "6ac7cc781e69db3f" [
    express .user .advice .provider [.«谨慎甄别财产信息»],
    express .provider .disclaimer .user [.«直接间接连带惩罚赔偿»]
      { required := [.«财产信息致损»],
        excluded := [.«法律另有规定»] }]

-- 15.4 · 审核违规内容
def art15_4 : Clause :=
  clause 13992 "15.4" "b341ddd48fbe287f" [
    express .provider .power .user [.«审核违规内容», .«处理违规内容»],
    express .provider .noDuty .user [.«审核违规内容», .«处理违规内容»],
    express .provider .disclaimer .user [.«保证及时发现处理»]]

-- 15.5 · 依法判断
def art15_5 : Clause :=
  clause 14072 "15.5" "2992785e8f20c7a5" [
    express .provider .effort .user [.«依法判断»],
    express .provider .disclaimer .user [.«保证与机关判断一致»]]

-- 15.6 · 非发行地区合法适当
def art15_6 : Clause :=
  clause 14168 "15.6" "5e0268d738b23be0" [
    express .provider .disclaimer .user [.«非发行地区合法适当»]
      { excluded := [.«另有约定或承诺»] },
    express .user .duty .provider [.«遵守当地规范»]
      { required := [.«非发行地区使用»] },
    express .user .liability .provider [.«承担当地风险»]
      { required := [.«非发行地区使用»] }]

-- 15.7 · 间接后果惩罚偶然特殊刑罚损害
def art15_7 : Clause :=
  clause 14299 "15.7" "57fa456f8aab6b09" [
    express .provider .disclaimer .user [.«间接后果惩罚偶然特殊刑罚损害»]
      { excluded := [.«法律另有规定»] },
    express .provider .effect .user [.«责任限于使用期间支付费用»]
      { excluded := [.«法律另有规定»] }]

-- 16.1 · 客户端及官网发布更新
def art16_1 : Clause :=
  clause 14460 "16.1" "860f7fe063553e51" [
    express .provider .duty .user [.«客户端及官网发布更新», .«生效前提示»]
      { required := [.«更新协议»] },
    express .user .effect .provider [.«接受更新»]
      { required := [.«更新后继续使用»] },
    express .user .duty .provider [.«立即停止登录或使用»]
      { required := [.«不同意更新»] }]

-- 16.2 · 多渠道通知
def art16_2 : Clause :=
  clause 14721 "16.2" "9eeea1c7ec6ed808" [
    express .provider .possibility .user [.«多渠道通知»],
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变更»] },
    express .user .duty .provider [.«保持可联系», .«及时查阅通知»]]

-- 17.1 · 适用中国法
def art17_1 : Clause :=
  clause 14863 "17.1" "a42d9ce3242dcf97" [
    express .parties .effect .provider [.«适用中国法»],
    express .parties .effect .provider [.«其他条款继续有效», .«合法范围内依原意重释»]
      { required := [.«部分条款无效»] }]

-- 17.2 · 协商解决
def art17_2 : Clause :=
  clause 14993 "17.2" "e5822e39821d16ef" [
    express .parties .effort .provider [.«协商解决»]
      { required := [.«发生争议»] },
    express .parties .duty .provider [.«提交北京海淀有管辖权法院»]
      { required := [.«协商不成»] }]

-- 17.3 · 标题不影响解释
def art17_3 : Clause :=
  clause 15081 "17.3" "29a54608d4837109" [
    express .parties .effect .provider [.«标题不影响解释»]]

-- 17.4 · 主体独立
def art17_4 : Clause :=
  clause 15122 "17.4" "c294705381dffb38" [
    express .parties .effect .provider [.«主体独立», .«不构成担保», .«不构成代理合伙合营雇佣»]]

def liability : List Clause := [
    art15_1,
    art15_1_1,
    art15_1_2,
    art15_1_3,
    art15_1_4,
    art15_2,
    art15_2_1,
    art15_2_2,
    art15_2_3,
    art15_3,
    art15_4,
    art15_5,
    art15_6,
    art15_7,
    art16_1,
    art16_2,
    art17_1,
    art17_2,
    art17_3,
    art17_4]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
