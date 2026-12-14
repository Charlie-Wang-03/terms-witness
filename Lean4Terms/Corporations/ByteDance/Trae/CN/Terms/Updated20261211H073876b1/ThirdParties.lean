import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- @9287 · 第三方服务
def paragraph_9287 : Clause :=
  clause 9287 "@9287" "5448a07f50932efb" [
    express .provider .possibility .user [.«包含第三方服务»],
    express .external .effect .user [.«提供第三方服务»]
      { required := [.«第三方服务»] },
    express .user .duty .external [.«遵守第三方条款»]
      { required := [.«使用第三方服务»] },
    express .external .possibility .user [.«拒绝输出»]
      { required := [.«第三方服务»],
        alternatives := [.«输入有害», .«输入不当»] },
    express .user .effect .provider [.«直接争议»]
      { required := [.«因使用服务与第三方争议»] }]
    (needs := ["第三方服务协议"])

-- @9514 · 数据处理
def paragraph_9514 : Clause :=
  clause 9514 "@9514" "8d97d8dfb4ee25ba" [
    express .external .effect .user [.«依第三方协议处理最终用户数据»]
      { required := [.«第三方协议适用»] }]
    (sources := [9287])
    (needs := ["第三方服务协议"])

-- @9546 · 审核
def paragraph_9546 : Clause :=
  clause 9546 "@9546" "dafe5dd7518cfd86" [
    express .provider .noDuty .user [.«预筛监控审查编辑第三方内容服务»]
      { excluded := [.«法定强制义务»] },
    express .provider .disclaimer .user [.«第三方服务或内容责任»]]
    (sources := [9287])
    (needs := ["强制义务"])

-- @9642 · 侵权投诉
def paragraph_9642 : Clause :=
  clause 9642 "@9642" "167d5a476f4c7577" [
    express .user .advice .provider [.«邮件投诉»]
      { required := [.«发现平台内容侵权»] }]

-- @9702 · 书面通知
def paragraph_9702 : Clause :=
  clause 9702 "@9702" "88480fae83545d9b" []
    (reason := "后列投诉必填信息")

-- @9718 · 投诉主体
def paragraph_9718 : Clause :=
  clause 9718 "@9718" "966d7c63fef1b910" [
    express .user .duty .provider [.«提供权利人信息及证明»]
      { required := [.«书面投诉»] }]
    (sources := [9702])

-- @9734 · 投诉对象
def paragraph_9734 : Clause :=
  clause 9734 "@9734" "46cc48ce2dd114b5" [
    express .user .duty .provider [.«提供材料描述及位置»]
      { required := [.«书面投诉»] }]
    (sources := [9702])

-- @9769 · 权利类型
def paragraph_9769 : Clause :=
  clause 9769 "@9769" "87e3ae7420032bcb" [
    express .user .duty .provider [.«说明权利类型»]
      { required := [.«书面投诉»] }]
    (sources := [9702])

-- @9784 · 初步证明
def paragraph_9784 : Clause :=
  clause 9784 "@9784" "4f5a6566bb243580" [
    express .user .duty .provider [.«提交初步侵权证据»]
      { required := [.«书面投诉»] }]
    (sources := [9702])

-- @9797 · 联系方式
def paragraph_9797 : Clause :=
  clause 9797 "@9797" "3560f227b51bf0a0" [
    express .user .duty .provider [.«提供地址电话邮件及证明»]
      { required := [.«书面投诉»] }]
    (sources := [9702])

-- @9830 · 投诉保证
def paragraph_9830 : Clause :=
  clause 9830 "@9830" "253446c49a4b2e36" [
    express .user .duty .provider [.«保证材料真实有效合法»]
      { required := [.«投诉»] },
    express .user .liability .provider [.«被投诉方及服务全部损失和法律责任»]
      { required := [.«投诉致处置损失»] }]
    (sources := [9702])

-- @9915 · 反馈
def paragraph_9915 : Clause :=
  clause 9915 "@9915" "3dd47a9f0f134196" [
    express .user .permission .provider [.«反馈输出问题»]
      { required := [.«发现输出问题»] }]

def thirdParties : List Clause := [
  paragraph_9287,
  paragraph_9514,
  paragraph_9546,
  paragraph_9642,
  paragraph_9702,
  paragraph_9718,
  paragraph_9734,
  paragraph_9769,
  paragraph_9784,
  paragraph_9797,
  paragraph_9830,
  paragraph_9915]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
