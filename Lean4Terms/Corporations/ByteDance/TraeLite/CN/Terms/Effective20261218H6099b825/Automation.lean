import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 5.5 · 指令授权
def art5_5 : Clause :=
  clause 7447 "5.5" "3689949cc838cbd7" [
    express .user .effect .provider [.«视为本人发起授权行为»]
      { alternatives := [.«直接向智能体发指令», .«使用浏览器或云设备并授权»] },
    express .provider .effect .user [.«依指令自主规划决策操作»]
      { required := [.«智能体执行»] },
    express .user .liability .provider [.«授权操作法律后果»]
      { required := [.«基于授权执行»] },
    express .user .duty .provider [.«审慎关注重要提示»]
      { required := [.«智能体执行»] },
    express .user .duty .provider [.«人工确认或终止任务»]
      { required := [.«智能体执行», .«有必要»] }]

-- 5.6 · 重要操作
def art5_6 : Clause :=
  clause 7645 "5.6" "1649d72252ae384b" [
    express .provider .duty .user [.«自动暂停任务»]
      { required := [.«使用智能体发指令», .«执行重要操作»] },
    express .user .duty .provider [.«额外确认或发现错误及时终止»]
      { required := [.«使用智能体发指令», .«执行重要操作»] }]
    (sources := [7447])

-- 5.6(1) · 财产资金
def art5_6_1 : Clause :=
  clause 7736 "5.6(1)" "f13cd89a20ea463e" [
    express .provider .effect .user [.«属于重要操作»]
      { alternatives := [.«资金转移», .«支付操作», .«虚拟资产交易转移»] }]
    (sources := [7645])

-- 5.6(2) · 身份和授权
def art5_6_2 : Clause :=
  clause 7837 "5.6(2)" "ed2db17dbb517b54" [
    express .provider .effect .user [.«属于重要操作»]
      { alternatives := [.«身份认证», .«账号登录操作», .«协议授权操作»] }]
    (sources := [7645])

-- 5.6(3) · 账号安全
def art5_6_3 : Clause :=
  clause 7924 "5.6(3)" "9876026ccfba4081" [
    express .provider .effect .user [.«属于重要操作»]
      { alternatives := [.«注册或注销», .«永久删除», .«修改账号安全设置»] }]
    (sources := [7645])

-- 5.6(4) · 系统权限
def art5_6_4 : Clause :=
  clause 7976 "5.6(4)" "ce1aa8d9f6e01a82" [
    express .provider .effect .user [.«属于重要操作»]
      { alternatives := [.«云设备高危操作», .«云设备敏感设置»] }]
    (sources := [7645])

-- 5.6@8024 · 手动确认
def paragraph_8024 : Clause :=
  clause 8024 "5.6@8024" "902bec803c36c49b" [
    express .user .duty .provider [.«核对意图金额范围风险»]
      { required := [.«触发暂停», .«要求输入点击或确认»] },
    express .user .effect .provider [.«视为本人真实意思»]
      { required := [.«完成手动确认»] }]
    (sources := [7645])

-- 5.7 · 合规处置
def art5_7 : Clause :=
  clause 8114 "5.7" "75531d7105673308" [
    express .user .duty .provider [.«遵守法律法规»]
      { alternatives := [.«访问», .«使用», .«创建使用智能体», .«创建使用插件接口», .«发布分发操作智能体插件接口»] },
    express .provider .power .user [.«独立判断», .«不通知处置», .«警示», .«限制功能», .«暂停终止智能体支持», .«暂停服务», .«终止服务», .«追究法律责任»]
      { alternatives := [.«平台认为违约», .«平台认为违法»] },
    express .provider .disclaimer .user [.«处置责任»]
      { required := [.«违约处置»] }]

-- 5.8 · 输出标识
def art5_8 : Clause :=
  clause 8314 "5.8" "03fe809a26f5722b" [
    express .user .ban .provider [.«制作虚假信息», .«发布虚假信息», .«传播虚假信息»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识或提示»]
      { required := [.«新技术生成»],
        alternatives := [.«发布», .«传播»] },
    express .user .ban .provider [.«删除技术标识», .«误导性修改技术标识»]
      { required := [.«平台技术标识»] }]

-- 5.9 · 生成标识
def art5_9 : Clause :=
  clause 8444 "5.9" "0da3f3f677b17615" [
    express .provider .power .user [.«添加显式标识», .«添加隐式标识»]
      { required := [.«本软件生成合成», .«法律法规要求»] },
    express .user .duty .provider [.«阅读理解标识规范»],
    express .user .ban .provider [.«制作虚假侵权信息», .«发布虚假侵权信息», .«传播虚假侵权信息»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识或提示»]
      { required := [.«新技术生成»],
        alternatives := [.«发布», .«传播»] },
    express .user .ban .provider [.«删除技术标识», .«篡改伪造技术标识», .«误导性修改技术标识»]
      { required := [.«平台技术标识»] }]
    (needs := ["标识管理规范"])

-- 5.10 · 无明水印
def art5_10 : Clause :=
  clause 8753 "5.10" "62219f73d4dfb49e" [
    express .provider .permission .user [.«提供无显式标识内容»]
      { required := [.«申请无标识», .«特定合法场景»] },
    express .user .permission .provider [.«设置无明水印»],
    express .provider .effect .user [.«不添加生成明水印», .«保留品牌水印»]
      { required := [.«开关持续开启», .«账号生成合成内容»] },
    express .user .duty .provider [.«主动声明», .«使用传播平台标识»]
      { required := [.«网络发布生成合成内容»] },
    express .user .liability .provider [.«未依法标识的混淆后果»]
      { required := [.«未依法显式标识», .«导致混淆误认»] }]
    (sources := [8444])

-- 5.11 · 第三方争议
def art5_11 : Clause :=
  clause 9091 "5.11" "67e12522259ef6b4" [
    express .user .liability .provider [.«活动全部后果»]
      { alternatives := [.«提供资料», .«应用制作生成», .«通过产品活动»] },
    express .provider .disclaimer .user [.«用户活动后果»],
    express .otherUser .effect .user [.«视为最终用户»]
      { alternatives := [.«访问用户内容», .«使用用户内容»] },
    express .user .duty .external [.«自行解决第三方争议»]
      { required := [.«使用致第三方争议»] },
    express .user .liability .provider [.«第三方争议责任»]
      { required := [.«使用致第三方争议»] },
    express .user .duty .provider [.«赔偿平台损失»]
      { required := [.«因第三方争议致损»] }]

-- 5.12 · 云盘
def art5_12 : Clause :=
  clause 9287 "5.12" "8c43bced16fa33f3" [
    express .provider .effect .user [.«提供云盘»],
    express .provider .effect .user [.«自动存入云盘»]
      { alternatives := [.«主动上传文件», .«开启互通文件夹内文件», .«按指令或配置产生中间文件», .«按指令或配置生成修改写入文件»] },
    express .user .duty .provider [.«保证合法不侵权»]
      { required := [.«云盘上传创建编辑删除存储或分享»] },
    express .user .liability .provider [.«云盘资料与行为责任»]
      { required := [.«云盘操作»] }]
    (needs := ["云盘使用须知@CD"])

def automation : List Clause := [
  art5_5,
  art5_6,
  art5_6_1,
  art5_6_2,
  art5_6_3,
  art5_6_4,
  paragraph_8024,
  art5_7,
  art5_8,
  art5_9,
  art5_10,
  art5_11,
  art5_12]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
