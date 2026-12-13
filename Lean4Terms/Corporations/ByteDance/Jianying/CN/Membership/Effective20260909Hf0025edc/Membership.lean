import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
open Lean4Terms.Agreements

-- 4.1 · 会员服务引导
def art4_1 : Clause :=
  clause 2726 "4.1" "099cac0cb1958722" []
    (reason := "会员服务引导")

-- 4.1@2737 · 调整会员类别名称权益
def art4_1_2737 : Clause :=
  clause 2737 "4.1@2737" "f7276d10d34e9c92" [
    express .provider .power .user [.«调整会员类别名称权益»]
      { required := [.«实际需要»] },
    express .provider .duty .user [.«通知调整»]
      { required := [.«调整会员类别名称权益»] }]

-- 4.1.1 · 会员权益引导
def art4_1_1 : Clause :=
  clause 2855 "4.1.1" "3103570e10382a6a" []
    (reason := "会员权益引导")

-- 4.1.1(1) · 获得基础权益
def art4_1_1_1 : Clause :=
  clause 2866 "4.1.1(1)" "42aa120a84ebca33" [
    express .user .effect .provider [.«获得基础权益»]
      { required := [.«开通VIP»] },
    express .user .permission .provider [.«免费解锁素材模板»]
      { required := [.«开通VIP», .«界面包含»],
        excluded := [.«版权单付模板»] },
    express .user .duty .provider [.«单次付费»]
      { required := [.«开通VIP», .«解锁版权单付模板»] }]
    (needs := ["购买界面"])

-- 4.1.1(2) · 获得基础权益
def art4_1_1_2 : Clause :=
  clause 3020 "4.1.1(2)" "592760a6f79bd6d7" [
    express .user .effect .provider [.«获得基础权益», .«获得高级权益»]
      { required := [.«开通SVIP»] }]
    (needs := ["购买界面"])

-- 4.1.1(3) · 获得基础权益
def art4_1_1_3 : Clause :=
  clause 3190 "4.1.1(3)" "3fbf2cba21cb4318" [
    express .user .effect .provider [.«获得基础权益», .«获得高级权益», .«获得旗舰权益»]
      { required := [.«开通Ultra»] }]
    (needs := ["购买界面"])

-- 4.1.2 · 会员使用规则引导
def art4_1_2 : Clause :=
  clause 3323 "4.1.2" "35b698840e4ec565" []
    (reason := "会员使用规则引导")

-- 4.1.2(1) · 开通会员
def art4_1_2_1 : Clause :=
  clause 3334 "4.1.2(1)" "936650a5bb4297a0" [
    express .user .effect .provider [.«开通会员», .«获得对应权益»]
      { required := [.«完成会员操作», .«确认支付成功»] }]
    (needs := ["购买界面"])

-- 4.1.2(2) · 登录会员账号
def art4_1_2_2 : Clause :=
  clause 3546 "4.1.2(2)" "a928c0ff9ad231e7" [
    express .user .duty .provider [.«登录会员账号»]
      { required := [.«使用会员服务»] }]
    (needs := ["主协议@U"])

-- 4.1.2(3) · 限制登录设备数
def art4_1_2_3 : Clause :=
  clause 3622 "4.1.2(3)" "538a132f4a98992c" [
    express .provider .effect .user [.«限制登录设备数», .«限制同时在线数»]
      { required := [.«会员账号»] },
    express .provider .power .user [.«限制登录», .«限制使用», .«中断服务», .«终止服务»]
      { required := [.«会员账号», .«超出设备限制»] }]

-- 4.1.2(4) · 阅读云空间与AI付费规则
def art4_1_2_4 : Clause :=
  clause 3721 "4.1.2(4)" "f128502b5a6bc5de" [
    express .user .advice .provider [.«阅读云空间与AI付费规则»]
      { required := [.«开通会员»] }]
    (needs := ["AI功能付费服务协议"])

-- 4.1.2(5) · 恢复普通账号
def art4_1_2_5 : Clause :=
  clause 3893 "4.1.2(5)" "ee210d23a1e2e6ad" [
    express .user .effect .provider [.«恢复普通账号», .«丧失会员权益»]
      { required := [.«会员到期»],
        excluded := [.«续费», .«另购会员»] },
    express .user .effect .provider [.«恢复免费容量»]
      { required := [.«会员转普通»],
        excluded := [.«购买云盘扩容»] },
    express .provider .ban .user [.«自动清理超额数据»]
      { required := [.«会员转普通», .«超出免费容量»],
        excluded := [.«购买云盘扩容»] },
    express .user .effect .provider [.«无法继续上传»]
      { required := [.«会员转普通»],
        excluded := [.«购买云盘扩容», .«有富余容量»] }]

-- 4.1.2(6) · 连续包月
def art4_1_2_6 : Clause :=
  clause 4155 "4.1.2(6)" "3ff2b99d0fbb6ae9" [
    express .user .permission .provider [.«连续包月», .«连续包年»]
      { required := [.«会员服务»] },
    express .provider .possibility .user [.«调整续费类型»]
      { required := [.«业务需求变化»] }]
    (needs := ["购买界面"])

-- 4.1.2(7) · 查询付费权益
def art4_1_2_7 : Clause :=
  clause 4319 "4.1.2(7)" "437b8f3c487b9de0" [
    express .user .permission .provider [.«查询付费权益»]
      { required := [.«开通会员», .«已登录»] }]

-- 4.1.3 · 旧会员过渡引导
def art4_1_3 : Clause :=
  clause 4440 "4.1.3" "7eef2e6e72b9b236" []
    (reason := "旧会员过渡引导")

-- 4.1.3(1) · 赠送高级体验
def art4_1_3_1 : Clause :=
  clause 4463 "4.1.3(1)" "d86ab12e248845a6" [
    express .provider .duty .user [.«赠送高级体验», .«公示或通知»]
      { required := [.«存量VIP»] },
    express .provider .power .user [.«决定体验时间»]
      { required := [.«存量VIP»] },
    express .user .effect .provider [.«体验不超过剩余期限», .«体验最长三个月»]
      { required := [.«存量VIP»] },
    express .user .permission .provider [.«咨询客服»]
      { required := [.«存量VIP»] }]
    (needs := ["升级通知"])

-- 4.1.3(2) · 告知权益区别
def art4_1_3_2 : Clause :=
  clause 4880 "4.1.3(2)" "c75f5e160f279124" [
    express .provider .duty .user [.«告知权益区别»]
      { required := [.«保护期届满»] },
    express .user .permission .provider [.«选择是否升级»]
      { required := [.«保护期届满»] }]

-- 4.1.3@4970 · 高级会员优先生效
def art4_1_3_4970 : Clause :=
  clause 4970 "4.1.3@4970" "3fb00a7e8dedbb8f" [
    express .user .effect .provider [.«高级会员优先生效»]
      { required := [.«已付高级会员费»] },
    express .user .effect .provider [.«保留旧会员资格»]
      { required := [.«存量VIP», .«已付高级会员费»] },
    express .user .effect .provider [.«按新权益恢复剩余期»]
      { required := [.«保留旧会员资格», .«高级会员结束»] },
    express .provider .duty .user [.«提示说明权益变更»]
      { required := [.«存量VIP», .«已付高级会员费»] }]
    (sources := [4880])
    (needs := ["产品页面"])

-- 4.1.3@5253 · 保留剩余期
def art4_1_3_5253 : Clause :=
  clause 5253 "4.1.3@5253" "42dccd01ca5c35cb" [
    express .user .effect .provider [.«保留剩余期», .«适用新版权益»]
      { required := [.«存量VIP», .«拒绝升级»] },
    express .provider .duty .user [.«提示说明权益变更»]
      { required := [.«存量VIP», .«拒绝升级»] }]
    (sources := [4880])

-- 4.1.3(3) · 阅读理解权益变化
def art4_1_3_3 : Clause :=
  clause 5414 "4.1.3(3)" "409dbdccb8b4f310" [
    express .user .duty .provider [.«阅读理解权益变化»]
      { required := [.«会员转换»] },
    express .user .permission .provider [.«咨询客服»]
      { required := [.«升级疑问»] }]

def membership : List Clause := [
    art4_1,
    art4_1_2737,
    art4_1_1,
    art4_1_1_1,
    art4_1_1_2,
    art4_1_1_3,
    art4_1_2,
    art4_1_2_1,
    art4_1_2_2,
    art4_1_2_3,
    art4_1_2_4,
    art4_1_2_5,
    art4_1_2_6,
    art4_1_2_7,
    art4_1_3,
    art4_1_3_1,
    art4_1_3_2,
    art4_1_3_4970,
    art4_1_3_5253,
    art4_1_3_3]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.Membership.Effective20260909Hf0025edc
