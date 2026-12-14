import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- @13277 · 第三方服务
def paragraph_13277 : Clause :=
  clause 13277 "@13277" "d1b7ca17d932715d" [
    express .provider .possibility .user [.«包含第三方服务»],
    express .external .effect .user [.«提供第三方服务»]
      { required := [.«第三方服务»] },
    express .user .duty .external [.«遵守第三方条款»]
      { required := [.«使用第三方服务»] },
    express .user .effect .provider [.«直接争议», .«放弃向公司索赔请求»]
      { required := [.«因使用服务与第三方争议»] }]
    (needs := ["第三方服务协议"])

-- @13508 · 数据处理
def paragraph_13508 : Clause :=
  clause 13508 "@13508" "69b2fdf0c2d15d72" [
    express .user .duty .external [.«遵守第三方条款»]
      { alternatives := [.«使用第三方插件», .«使用第三方接口»] },
    express .external .effect .user [.«依第三方协议处理最终用户数据»]
      { alternatives := [.«使用第三方插件», .«使用第三方接口»] },
    express .provider .priority .user [.«第三方协议优先»]
      { required := [.«与扣子数据处理协议冲突»],
        alternatives := [.«使用第三方插件», .«使用第三方接口»] } (takesPriority := ["第三方协议与扣子数据处理协议"])]
    (needs := ["第三方协议与扣子数据处理协议"])

-- @13622 · 拒绝输出
def paragraph_13622 : Clause :=
  clause 13622 "@13622" "e6c5632ca5aad1e5" [
    express .user .duty .external [.«遵守第三方条款»]
      { alternatives := [.«使用第三方插件», .«使用第三方接口»] },
    express .external .possibility .user [.«拒绝输出»]
      { required := [.«第三方服务»],
        alternatives := [.«输入非法», .«输入不当»] }]
    (needs := ["第三方服务协议"])

-- @13707 · 侵权投诉
def paragraph_13707 : Clause :=
  clause 13707 "@13707" "ed76226f84157a92" [
    express .user .advice .provider [.«邮件投诉»]
      { required := [.«发现平台内容侵权»] }]

-- @13764 · 书面通知
def paragraph_13764 : Clause :=
  clause 13764 "@13764" "88480fae83545d9b" []
    (reason := "后列投诉必填信息")

-- @13780 · 投诉主体
def paragraph_13780 : Clause :=
  clause 13780 "@13780" "966d7c63fef1b910" [
    express .user .duty .provider [.«提供权利人信息及证明»]
      { required := [.«书面投诉»] }]
    (sources := [13764])

-- @13796 · 投诉对象
def paragraph_13796 : Clause :=
  clause 13796 "@13796" "46cc48ce2dd114b5" [
    express .user .duty .provider [.«提供材料描述及位置»]
      { required := [.«书面投诉»] }]
    (sources := [13764])

-- @13831 · 权利类型
def paragraph_13831 : Clause :=
  clause 13831 "@13831" "87e3ae7420032bcb" [
    express .user .duty .provider [.«说明权利类型»]
      { required := [.«书面投诉»] }]
    (sources := [13764])

-- @13846 · 初步证明
def paragraph_13846 : Clause :=
  clause 13846 "@13846" "4f5a6566bb243580" [
    express .user .duty .provider [.«提交初步侵权证据»]
      { required := [.«书面投诉»] }]
    (sources := [13764])

-- @13859 · 联系方式
def paragraph_13859 : Clause :=
  clause 13859 "@13859" "3560f227b51bf0a0" [
    express .user .duty .provider [.«提供地址电话邮件及证明»]
      { required := [.«书面投诉»] }]
    (sources := [13764])

-- @13892 · 投诉保证
def paragraph_13892 : Clause :=
  clause 13892 "@13892" "253446c49a4b2e36" [
    express .user .duty .provider [.«保证材料真实有效合法»]
      { required := [.«投诉»] },
    express .user .liability .provider [.«被投诉方及服务全部损失和法律责任»]
      { required := [.«投诉致处置损失»] }]
    (sources := [13764])

-- 15.1 · 反馈
def art15_1 : Clause :=
  clause 13978 "15.1" "dfeabd9792b14fd6" [
    express .user .effect .provider [.«接受反馈条款»]
      { required := [.«发送反馈»] }]

-- 15.1@14123 · 回复返还
def paragraph_14123 : Clause :=
  clause 14123 "15.1@14123" "655f1feabd966d90" [
    express .provider .noDuty .user [.«回复反馈», .«返还全部或部分反馈»]
      { required := [.«发送反馈»] }]
    (sources := [13978])

-- 15.1(1) · 保密
def art15_1_1 : Clause :=
  clause 14162 "15.1(1)" "f3b2bccd88703959" [
    express .provider .noDuty .user [.«保密反馈», .«使用反馈», .«披露反馈»]
      { required := [.«发送反馈»] }]
    (sources := [13978])

-- 15.1(2) · 使用许可
def art15_1_2 : Clause :=
  clause 14222 "15.1(2)" "7ad853d1d01acc11" [
    express .provider .permission .user [.«永久全球不可撤销使用反馈及衍生物», .«复制分发修改创作衍生公开演出传播提供展示反馈»]
      { required := [.«发送反馈»] },
    express .provider .noDuty .user [.«付费», .«署名声明»]
      { required := [.«发送反馈»] }]
    (sources := [13978])

-- 15.2 · 输出反馈
def art15_2 : Clause :=
  clause 14350 "15.2" "ad1f4f4629020090" [
    express .provider .effort .user [.«采取安全措施过滤不当内容»],
    express .user .permission .provider [.«反馈输出问题»]
      { required := [.«发现输出问题»] }]

def thirdParties : List Clause := [
  paragraph_13277,
  paragraph_13508,
  paragraph_13622,
  paragraph_13707,
  paragraph_13764,
  paragraph_13780,
  paragraph_13796,
  paragraph_13831,
  paragraph_13846,
  paragraph_13859,
  paragraph_13892,
  art15_1,
  paragraph_14123,
  art15_1_1,
  art15_1_2,
  art15_2]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
