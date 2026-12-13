import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
open Lean4Terms.Agreements

-- @789 · 账号注销协议题名
def paragraph_789 : Clause :=
  clause 789 "@789" "f0830ec1fb37f661" []
    (reason := "账号注销协议题名")

-- @803 · 解除服务条款与关闭账号的双方约定
def paragraph_803 : Clause :=
  clause 803 "@803" "5ad77ec4aa3aa960" [
    express .parties .effect .provider [.«解除服务条款与关闭账号的双方约定»]]
    (needs := ["服务条款@VT"])

-- @900 · 阅读协议
def paragraph_900 : Clause :=
  clause 900 "@900" "405796cfc3f794e9" [
    express .user .duty .provider [.«阅读协议»]
      { required := [.«申请注销前»] },
    express .user .advice .provider [.«咨询平台»]
      { required := [.«疑问»] }]

-- @963 · 注销不可逆
def paragraph_963 : Clause :=
  clause 963 "@963" "2c131a8d5002243b" [
    express .user .effect .provider [.«注销不可逆»]
      { required := [.«已注销»] }]

-- @989 · 自行备份
def paragraph_989 : Clause :=
  clause 989 "@989" "aac918270cfd7184" [
    express .user .advice .provider [.«自行备份»]
      { required := [.«申请注销前»] },
    express .user .duty .provider [.«确认服务处理完毕»]
      { required := [.«申请注销前»] }]

-- @1039 · 删除或匿名化等处理
def paragraph_1039 : Clause :=
  clause 1039 "@1039" "5356887a15c1121d" [
    express .provider .duty .user [.«删除或匿名化等处理»]
      { required := [.«已注销»],
        excluded := [.«法律规范另定»] }]

-- @1082 · 不能再登录
def paragraph_1082 : Clause :=
  clause 1082 "@1082" "191260905893d2ff" [
    express .user .effect .provider [.«不能再登录»]
      { required := [.«已注销»] },
    express .user .effect .provider [.«不能找回信息»]
      { required := [.«已注销»],
        excluded := [.«已授权提供第三方»] }]

-- @1170 · 承担注销前行为责任
def paragraph_1170 : Clause :=
  clause 1170 "@1170" "e69905c19290d6c4" [
    express .user .liability .provider [.«承担注销前行为责任»]
      { required := [.«已注销», .«注销前行为»] }]

-- @1206 · 核实注销目的
def paragraph_1206 : Clause :=
  clause 1206 "@1206" "efdc9eaa8d91b1d1" [
    express .user .duty .provider [.«核实注销目的», .«接受协议»]
      { required := [.«开始注销前»] }]

-- @1265 · 主动关闭本人合法账号至未注册状态
def paragraph_1265 : Clause :=
  clause 1265 "@1265" "1582db5ca07be921" [
    express .user .effect .provider [.«主动关闭本人合法账号至未注册状态»]
      { required := [.«申请注销»] }]

-- @1373 · 依系统指引办理
def paragraph_1373 : Clause :=
  clause 1373 "@1373" "577aa504862cbba2" [
    express .user .duty .provider [.«依系统指引办理»]
      { required := [.«申请注销»] }]
    (needs := ["注销指引@VH", "实际系统提示"])

-- @1425 · 核查注销条件
def paragraph_1425 : Clause :=
  clause 1425 "@1425" "435cb9818969d238" [
    express .provider .duty .user [.«核查注销条件»]
      { required := [.«申请注销»] },
    express .provider .ban .user [.«完成注销»]
      { excluded := [.«核查通过»] }]

-- @1514 · 事先准备
def paragraph_1514 : Clause :=
  clause 1514 "@1514" "c1d907e4dcbb8bf6" [
    express .user .duty .provider [.«事先准备», .«确认全部条件»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]

-- @1571 · 结清未履行合同
def paragraph_1571 : Clause :=
  clause 1571 "@1571" "0da7aaa3965b7733" [
    express .user .duty .provider [.«结清未履行合同», .«结束生效订单», .«结束服务项目», .«处理申请中业务»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]
    (sources := [1514])

-- @1610 · 清偿欠款
def paragraph_1610 : Clause :=
  clause 1610 "@1610" "efad644af7a40a01" [
    express .user .duty .provider [.«清偿欠款», .«结清欠票», .«结清待付费用», .«清空余额», .«处置代金券», .«处置未用服务», .«解决服务争议»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] },
    express .user .effect .provider [.«推定放弃未用权益», .«未用权益失效», .«无法恢复未用权益»]
      { required := [.«开始注销», .«存在未用权益»] }]
    (sources := [1514])

-- @1800 · 迁出并备份数据
def paragraph_1800 : Clause :=
  clause 1800 "@1800" "54f91808a231aa60" [
    express .user .duty .provider [.«迁出并备份数据»]
      { required := [.«申请注销前»],
        excluded := [.«放弃全部数据权利», .«另行协商一致»] },
    express .user .duty .provider [.«删除全部密钥»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]
    (sources := [1514])

-- @1860 · 解除第三方绑定
def paragraph_1860 : Clause :=
  clause 1860 "@1860" "3b6f0a4a476ba95a" [
    express .user .duty .provider [.«解除第三方绑定»]
      { required := [.«申请注销前»],
        excluded := [.«确信无不利影响», .«另行协商一致»] }]
    (sources := [1514])

-- @1931 · 解除生态伙伴关系
def paragraph_1931 : Clause :=
  clause 1931 "@1931" "66fb41f06c6a010e" [
    express .user .duty .provider [.«解除生态伙伴关系», .«解除组织管理关系»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]
    (sources := [1514])

-- @1962 · 解决投诉争议
def paragraph_1962 : Clause :=
  clause 1962 "@1962" "0f69a1d71e2163e4" [
    express .user .duty .provider [.«解决投诉争议»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]
    (sources := [1514])

-- @1988 · 规避纠纷
def paragraph_1988 : Clause :=
  clause 1988 "@1988" "558045df0ff17157" [
    express .user .ban .provider [.«规避纠纷», .«规避监管», .«规避法律»]
      { required := [.«申请注销»] }]
    (sources := [1514])

-- @2051 · 履行剩余法定义务
def paragraph_2051 : Clause :=
  clause 2051 "@2051" "b60a8364ba026e54" [
    express .user .duty .provider [.«履行剩余法定义务»]
      { required := [.«申请注销前»] }]
    (sources := [1514])

-- @2084 · 处理其他权益事项
def paragraph_2084 : Clause :=
  clause 2084 "@2084" "fdf0e4cd3abf066f" [
    express .user .duty .provider [.«处理其他权益事项»]
      { required := [.«申请注销前»],
        excluded := [.«另行协商一致»] }]
    (sources := [1514])

-- @2107 · 驳回申请
def paragraph_2107 : Clause :=
  clause 2107 "@2107" "a70d792ffc771365" [
    express .provider .duty .user [.«驳回申请», .«通知核查结果»]
      { required := [.«核查未通过»] },
    express .user .effect .provider [.«注销程序终止»]
      { required := [.«核查未通过»] },
    express .user .duty .provider [.«按原因整改», .«重新申请注销»]
      { required := [.«被驳回», .«仍需注销»] },
    express .user .liability .provider [.«承担注销损失»]
      { required := [.«注销致损»] }]
    (sources := [1425, 1514])

-- @2253 · 静默期标题
def paragraph_2253 : Clause :=
  clause 2253 "@2253" "c1b63faf007cf37d" []
    (reason := "静默期标题")

-- @2259 · 静默期限生效
def paragraph_2259 : Clause :=
  clause 2259 "@2259" "ff7742f144c10213" [
    express .provider .effect .user [.«静默期限生效»]
      { required := [.«已设静默期»],
        alternatives := [.«网站公告», .«已提示»] }]
    (needs := ["静默期公告"])

-- @2322 · 使用服务
def paragraph_2322 : Clause :=
  clause 2322 "@2322" "b6a607d80026e36e" [
    express .user .ban .provider [.«使用服务»]
      { required := [.«静默期»] },
    express .user .effect .provider [.«暂停不计入服务等级», .«不能享受服务等级权利»]
      { required := [.«静默期»] }]
    (needs := ["服务等级协议"])

-- @2386 · 删除内容
def paragraph_2386 : Clause :=
  clause 2386 "@2386" "e5d01aea9b3d02b5" [
    express .provider .duty .user [.«删除内容»]
      { required := [.«静默期»],
        excluded := [.«协议另定», .«法律规范另定», .«机关要求»] },
    express .provider .effect .user [.«不再展示披露», .«不再恢复找回»]
      { required := [.«静默期»],
        excluded := [.«协议另定», .«法律规范另定», .«机关要求»] }]

-- @2470 · 依法核实原身份
def paragraph_2470 : Clause :=
  clause 2470 "@2470" "e84ec8264f16711b" [
    express .provider .duty .user [.«依法核实原身份»]
      { required := [.«已注销»],
        alternatives := [.«主管机关要求», .«其他合法场景»] },
    express .provider .possibility .user [.«核验申请人身份»]
      { required := [.«申请注销»] }]
    (needs := ["认证页面"])

-- @2560 · 无需另行同意终止注销
def paragraph_2560 : Clause :=
  clause 2560 "@2560" "66a5508995b32ac8" [
    express .provider .power .user [.«无需另行同意终止注销»]
      { required := [.«注销中»],
        alternatives := [.«被投诉», .«被调查», .«诉讼中», .«仲裁中»] }]

def exit : List Clause := [
    paragraph_789,
    paragraph_803,
    paragraph_900,
    paragraph_963,
    paragraph_989,
    paragraph_1039,
    paragraph_1082,
    paragraph_1170,
    paragraph_1206,
    paragraph_1265,
    paragraph_1373,
    paragraph_1425,
    paragraph_1514,
    paragraph_1571,
    paragraph_1610,
    paragraph_1800,
    paragraph_1860,
    paragraph_1931,
    paragraph_1962,
    paragraph_1988,
    paragraph_2051,
    paragraph_2084,
    paragraph_2107,
    paragraph_2253,
    paragraph_2259,
    paragraph_2322,
    paragraph_2386,
    paragraph_2470,
    paragraph_2560]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.AccountCancellation.Updated20221115Hf6167630
