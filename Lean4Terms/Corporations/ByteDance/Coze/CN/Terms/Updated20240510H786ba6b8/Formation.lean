import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- @0 · 页面名称
def paragraph_0 : Clause :=
  clause 0 "@0" "709ef6065f3011d6" []
    (reason := "页首标题")

-- @5 · 协议标题
def paragraph_5 : Clause :=
  clause 5 "@5" "709ef6065f3011d6" []
    (reason := "重复标题")

-- @174 · 欢迎语
def paragraph_174 : Clause :=
  clause 174 "@174" "a0a28c87543723a2" []
    (reason := "不单独设置权项")

-- @185 · 主体与服务
def paragraph_185 : Clause :=
  clause 185 "@185" "87c9597aedd50bf0" [
    express .user .permission .provider [.«创建机器人», .«创建应用或软件»],
    express .provider .effect .user [.«网页应用及接口», .«创新形态接入»]]

-- @361 · 访问约束
def paragraph_361 : Clause :=
  clause 361 "@361" "a6961dfd1bcd5f93" [
    express .parties .effect .user [.«注册登录属于使用», .«涵盖模型工具文档等服务»]]

-- @479 · 重要提示
def paragraph_479 : Clause :=
  clause 479 "@479" "ac006706d68a06a2" [
    express .user .duty .provider [.«事前阅读», .«理解条款», .«重点阅读限制»],
    express .provider .duty .user [.«重点免责加粗提示»]]

-- @593 · 同意及拒绝
def paragraph_593 : Clause :=
  clause 593 "@593" "17c96ae65bfc8d40" [
    express .provider .effect .user [.«不能提供完整服务»]
      { required := [.«不同意»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«不同意»] },
    express .user .effect .provider [.«视为已理解», .«接受主协议及其他规则»]
      { alternatives := [.«自主同意», .«使用»] },
    express .provider .possibility .user [.«发布指南政策程序»],
    express .provider .effect .user [.«平台规则并入»]
      { required := [.«规范正式发布»] },
    express .user .ban .provider [.«访问服务», .«使用服务»]
      { required := [.«不同意本协议及相关规则»] }]
    (needs := ["隐私政策", "数据处理协议", "使用须知", "其他操作规则"])

-- @811 · 反馈
def paragraph_811 : Clause :=
  clause 811 "@811" "49832852c3318f09" [
    express .user .permission .provider [.«端内反馈投诉»]
      { alternatives := [.«疑问», .«意见», .«建议»] }]

-- @850 · 服务升级
def paragraph_850 : Clause :=
  clause 850 "@850" "00251355cc98a07b" [
    express .provider .duty .user [.«不定期提供更新或变更»]
      { alternatives := [.«体验需要», .«安全需要»] },
    express .provider .duty .user [.«适当提示更新»]
      { required := [.«更新或变更», .«提示可行»] }]

-- @947 · 停用与限制
def paragraph_947 : Clause :=
  clause 947 "@947" "ecd1cb2f140a4d93" [
    express .user .permission .provider [.«随时停用»],
    express .provider .possibility .user [.«随时停供», .«新增限制»]]

-- @1005 · 终端接入
def paragraph_1005 : Clause :=
  clause 1005 "@1005" "3a4e1b6b89ea1b97" [
    express .user .duty .provider [.«准备终端», .«承担必要费用»]
      { required := [.«使用»] },
    express .user .effect .provider [.«视为使用»]
      { required := [.«终端访问»] },
    express .user .possibility .provider [.«需要联网»]
      { required := [.«完整功能»] }]

-- @1128 · 缔约确认
def paragraph_1128 : Clause :=
  clause 1128 "@1128" "da6555f25ec92280" [
    express .user .effect .provider [.«确认有缔约权», .«表示同意遵守»]
      { alternatives := [.«访问», .«使用»] }]

-- @1188 · 代表实体
def paragraph_1188 : Clause :=
  clause 1188 "@1188" "f685e0849aed7923" []
    (reason := "下列三项均须代表企业或实体同意或使用")

-- 2(1) · 主体扩大
def art2_1 : Clause :=
  clause 1218 "2(1)" "9779f78f2ec491a6" [
    express .organization .effect .provider [.«用户包括代表及实体»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [1188])

-- 2(2) · 代表声明
def art2_2 : Clause :=
  clause 1236 "2(2)" "7b456690e0583e68" [
    express .user .duty .provider [.«保证获得授权», .«代表实体同意»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] }]
    (sources := [1188])

-- 2(3) · 法律财务责任
def art2_3 : Clause :=
  clause 1292 "2(3)" "fcd877fba219052b" [
    express .organization .liability .provider [.«代表接受使用的法律财务责任»]
      { required := [.«代表实体»],
        alternatives := [.«自主同意», .«使用»] },
    express .organization .liability .provider [.«关联人员账号访问使用责任»]
      { required := [.«代表实体», .«实体关联人员访问使用账号»] },
    express .user .permission .provider [.«接受协议»]
      { alternatives := [.«自主同意», .«使用»] },
    express .provider .effect .user [.«视为接受约束»]
      { required := [.«接受后»],
        alternatives := [.«访问», .«使用»] }]
    (sources := [1188])

-- @1446 · 条款更新
def paragraph_1446 : Clause :=
  clause 1446 "@1446" "17f14d0e43eb2df2" [
    express .provider .power .user [.«随时自行修改条款»]
      { alternatives := [.«提升服务需要», .«法规政策变化», .«技术功能变化等»] },
    express .provider .effort .user [.«商业合理通知»]
      { required := [.«重大变更»] },
    express .user .duty .provider [.«定期查看条款»],
    express .provider .duty .user [.«更新顶部日期反映生效日»]
      { required := [.«协议更新»] },
    express .user .effect .provider [.«视为接受修订»]
      { required := [.«新版生效后»],
        alternatives := [.«继续访问», .«继续使用»] },
    express .user .duty .provider [.«停止访问», .«停止使用»]
      { required := [.«不同意新条款»] },
    express .user .permission .provider [.«查阅新版»]]

def formation : List Clause := [
  paragraph_0,
  paragraph_5,
  paragraph_174,
  paragraph_185,
  paragraph_361,
  paragraph_479,
  paragraph_593,
  paragraph_811,
  paragraph_850,
  paragraph_947,
  paragraph_1005,
  paragraph_1128,
  paragraph_1188,
  art2_1,
  art2_2,
  art2_3,
  paragraph_1446]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
