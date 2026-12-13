import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 4.2 · 云盘包权益引导
def art4_2 : Clause :=
  clause 5586 "4.2" "0bdaeab269154d45" []
    (reason := "云盘包权益引导")

-- 4.2.1 · 云盘包权益引导
def art4_2_1 : Clause :=
  clause 5596 "4.2.1" "8636a493d0923c3d" []
    (reason := "云盘包权益引导")

-- 4.2.1@5607 · 配置免费云空间
def art4_2_1_5607 : Clause :=
  clause 5607 "4.2.1@5607" "faf4652b18fed57e" [
    express .provider .duty .user [.«配置免费云空间»]
      { required := [.«普通账号»] },
    express .user .permission .provider [.«购买云盘扩容»]]
    (needs := ["产品页面"])

-- 4.2.1@5688 · 获得对应权益
def art4_2_1_5688 : Clause :=
  clause 5688 "4.2.1@5688" "77299b59d27f3cec" [
    express .user .effect .provider [.«获得对应权益»]
      { required := [.«开通云盘包»] }]
    (needs := ["购买界面"])

-- 4.2.1(1) · 获得套餐容量期限
def art4_2_1_1 : Clause :=
  clause 5734 "4.2.1(1)" "b54a273d9af6a386" [
    express .user .effect .provider [.«获得套餐容量期限»]
      { required := [.«开通云盘包»] }]
    (sources := [5688])

-- 4.2.1(2) · 大草稿上传
def art4_2_1_2 : Clause :=
  clause 5769 "4.2.1(2)" "a66267cecdbf69fe" [
    express .user .permission .provider [.«大草稿上传», .«大草稿备份»]
      { required := [.«开通云盘包»] }]
    (sources := [5688])

-- 4.2.1(3) · 跨端互通
def art4_2_1_3 : Clause :=
  clause 5784 "4.2.1(3)" "41ea4557d326f491" [
    express .user .permission .provider [.«跨端互通»]
      { required := [.«开通云盘包»] }]
    (sources := [5688])

-- 4.2.2 · 云盘包规则引导
def art4_2_2 : Clause :=
  clause 5834 "4.2.2" "754b99d27ada4fb6" []
    (reason := "云盘包规则引导")

-- 4.2.2(1) · 开通云盘包
def art4_2_2_1 : Clause :=
  clause 5845 "4.2.2(1)" "a1a0b6101f833777" [
    express .user .effect .provider [.«开通云盘包»]
      { required := [.«完成云盘购买操作», .«确认支付成功»] },
    express .user .effect .provider [.«受套餐期限文件限制»]
      { required := [.«开通云盘包»] }]
    (needs := ["购买界面"])

-- 4.2.2(2) · 仅提供存储空间
def art4_2_2_2 : Clause :=
  clause 5981 "4.2.2(2)" "c3a4c660c39c9845" [
    express .provider .effect .user [.«仅提供存储空间»]
      { required := [.«云盘包服务»] },
    express .provider .ban .user [.«上传用户云盘内容», .«提供用户云盘内容», .«修改云盘内容», .«编辑云盘内容»]
      { required := [.«云盘包服务»] },
    express .user .duty .provider [.«合法合规使用云盘»]
      { required := [.«使用云盘»] },
    express .user .liability .provider [.«承担提供使用责任»]
      { required := [.«使用云盘»] }]
    (needs := ["平台规则"])

-- 4.2.2(3) · 限制登录设备数
def art4_2_2_3 : Clause :=
  clause 6170 "4.2.2(3)" "adb2bc3939c0e17f" [
    express .provider .effect .user [.«限制登录设备数»]
      { required := [.«开通云盘包»] },
    express .provider .power .user [.«限制登录», .«限制使用», .«中断服务», .«终止服务»]
      { required := [.«开通云盘包», .«超出设备限制»] }]
    (needs := ["产品页面"])

-- 4.2.2(4) · 恢复免费容量
def art4_2_2_4 : Clause :=
  clause 6274 "4.2.2(4)" "58ab8fe2f6ea0cfc" [
    express .user .effect .provider [.«恢复免费容量»]
      { required := [.«云盘包到期», .«普通账号»],
        excluded := [.«续费», .«另购云盘包»] },
    express .user .effect .provider [.«降低容量»]
      { required := [.«云盘包到期», .«普通账号», .«续购降级»] },
    express .provider .ban .user [.«自动清理超额数据»]
      { required := [.«云盘包到期», .«普通账号», .«超出调整后容量»],
        alternatives := [.«无后续云盘包», .«续购降级»] },
    express .user .effect .provider [.«无法继续上传»]
      { required := [.«云盘包到期», .«普通账号»],
        excluded := [.«有富余容量»],
        alternatives := [.«无后续云盘包», .«续购降级»] }]

-- 4.2.2(5) · 连续包月
def art4_2_2_5 : Clause :=
  clause 6507 "4.2.2(5)" "56da4039688b5ffa" [
    express .user .permission .provider [.«连续包月», .«连续包季», .«连续包年»]
      { required := [.«云盘包服务»] },
    express .provider .possibility .user [.«调整续费类型»]
      { required := [.«业务需求变化», .«云盘包服务»] }]
    (needs := ["购买界面"])

-- 4.2.2(6) · 查询容量期限
def art4_2_2_6 : Clause :=
  clause 6660 "4.2.2(6)" "52786c6cfb75933a" [
    express .user .permission .provider [.«查询容量期限»]
      { required := [.«开通云盘包», .«已登录»] }]

def storage : List Clause := [
    art4_2,
    art4_2_1,
    art4_2_1_5607,
    art4_2_1_5688,
    art4_2_1_1,
    art4_2_1_2,
    art4_2_1_3,
    art4_2_2,
    art4_2_2_1,
    art4_2_2_2,
    art4_2_2_3,
    art4_2_2_4,
    art4_2_2_5,
    art4_2_2_6]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
