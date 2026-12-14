import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- @10527 · 内容权属
def paragraph_10527 : Clause :=
  clause 10527 "@10527" "10492d2ec602fbce" [
    express .user .duty .provider [.«保证原创或已获含转授权的许可», .«遵守所授许可»]
      { required := [.«提供内容»] },
    express .user .effect .provider [.«本人或原始权利人享有知识产权»]
      { required := [.«提供内容»],
        excluded := [.«违反法律法规»] }]

-- @10734 · 使用内容
def paragraph_10734 : Clause :=
  clause 10734 "@10734" "547305b996c699e5" [
    express .provider .possibility .user [.«提供改进服务使用内容», .«故障诊断安全审查客户支持使用内容»]
      { required := [.«提供内容»] }]
    (sources := [10527])

-- @10788 · 商标
def paragraph_10788 : Clause :=
  clause 10788 "@10788" "8fca10e684809204" [
    express .provider .possibility .user [.«使用商标及商业标识»]
      { required := [.«鼓励使用服务», .«合理必要»] }]

-- @10829 · 个人信息
def paragraph_10829 : Clause :=
  clause 10829 "@10829" "3503783dbb867579" [
    express .user .liability .provider [.«个人信息责任»]
      { required := [.«内容含个人信息»] },
    express .user .duty .provider [.«确认权利人或行为合法», .«依法处理个人信息»]
      { required := [.«内容含个人信息»] }]
    (needs := ["个人信息保护法"])

-- @10915 · 用户保证
def paragraph_10915 : Clause :=
  clause 10915 "@10915" "c2e9425873d38eb2" [
    express .user .duty .provider [.«保证原创或授权», .«保证不侵权», .«遵守法律法规», .«遵守本协议»]
      { required := [.«提供内容»] },
    express .user .ban .provider [.«导致服务生成侵权内容»],
    express .user .liability .provider [.«公司因内容产生的法律责任»]
      { required := [.«内容引起或相关»] }]

-- @11093 · 智能体权属
def paragraph_11093 : Clause :=
  clause 11093 "@11093" "1150a482d291c670" [
    express .user .effect .provider [.«享有智能体及其他软件»]
      { required := [.«通过服务创建»] },
    express .provider .effect .user [.«保留服务权利及利益»]]

-- @11160 · 发布许可
def paragraph_11160 : Clause :=
  clause 11160 "@11160" "fb0f8382686cb3a6" [
    express .user .permission .provider [.«第三方分发智能体», .«第三方发布智能体»],
    express .provider .permission .user [.«使用智能体»]
      { alternatives := [.«分发智能体», .«发布智能体»] },
    express .otherUser .permission .user [.«使用智能体»]
      { alternatives := [.«分发智能体», .«发布智能体»] },
    express .user .duty .provider [.«遵守本协议», .«遵守第三方平台协议», .«遵守法律法规», .«满足适用透明度要求»]
      { alternatives := [.«分发智能体», .«发布智能体»] }]
    (sources := [11093])
    (needs := ["第三方平台条件"])

-- 11.1 · 最终用户
def art11_1 : Clause :=
  clause 11331 "11.1" "6d5fc75ea990125c" [
    express .otherUser .effect .user [.«视为最终用户»]
      { alternatives := [.«访问智能体», .«使用智能体»] },
    express .provider .effect .user [.«与最终用户无直接关系»],
    express .provider .disclaimer .user [.«开发者处理最终用户信息»]]

-- 11.2 · 通知同意
def art11_2 : Clause :=
  clause 11427 "11.2" "7a0f9766fad7ecf6" [
    express .user .liability .provider [.«服务使用与智能体操作责任»]
      { alternatives := [.«使用», .«操作智能体»] },
    express .user .duty .otherUser [.«依法通知并获同意»]
      { alternatives := [.«使用», .«操作智能体»] },
    express .user .duty .otherUser [.«事前明确通知», .«事前取得必要同意»]
      { alternatives := [.«收集最终用户信息», .«使用最终用户信息»] },
    express .user .duty .otherUser [.«展示隐私政策或单独同意通知», .«准确说明收集使用及共享»]
      { required := [.«有最终用户»] }]
    (sources := [11331])

-- 11.3 · 应用运营
def art11_3 : Clause :=
  clause 11637 "11.3" "4dd7d398d57b5206" [
    express .provider .effect .user [.«提供构建运行环境»],
    express .user .duty .provider [.«遵守法律法规»]
      { required := [.«通过平台开发部署运营或提供服务»] }]

-- 11.3(1) · 行业准入
def art11_3_1 : Clause :=
  clause 11802 "11.3(1)" "cabdd3dfe076e521" [
    express .user .duty .provider [.«取得全部资质备案许可»]
      { required := [.«通过平台开发部署运营或提供服务», .«涉及特殊行业»] }]
    (sources := [11637])

-- 11.3(2) · 监管手续
def art11_3_2 : Clause :=
  clause 11845 "11.3(2)" "48aaa072cc9e7403" [
    express .user .duty .provider [.«完成法定算法备案安全评估标识上线等流程»]
      { required := [.«通过平台开发部署运营或提供服务», .«监管要求»] }]
    (sources := [11637])
    (needs := ["监管要求"])

-- 11.3(3) · 禁称认证
def art11_3_3 : Clause :=
  clause 11939 "11.3(3)" "12f7b2e2a9b1925d" [
    express .user .ban .otherUser [.«宣称输出获认证背书保证»]
      { required := [.«通过平台开发部署运营或提供服务»] }]
    (sources := [11637])

-- 11.3(4) · 年龄适配
def art11_3_4 : Clause :=
  clause 11984 "11.3(4)" "4c2508eb36d8e2e9" [
    express .user .duty .otherUser [.«适合最终用户年龄»]
      { required := [.«通过平台开发部署运营或提供服务», .«创建智能体»] },
    express .user .duty .otherUser [.«适合全年龄»]
      { required := [.«通过平台开发部署运营或提供服务», .«创建智能体», .«不清楚最终用户年龄»] },
    express .user .ban .otherUser [.«面向十三岁以下儿童»]
      { required := [.«通过平台开发部署运营或提供服务», .«创建智能体»] }]
    (sources := [11637])

-- 11.3(5) · 数据安全
def art11_3_5 : Clause :=
  clause 12074 "11.3(5)" "c59ed629030939d2" [
    express .user .duty .otherUser [.«保护最终用户数据»]
      { required := [.«通过平台开发部署运营或提供服务», .«有最终用户»] },
    express .user .liability .otherUser [.«最终用户数据责任»]
      { required := [.«通过平台开发部署运营或提供服务», .«有最终用户»] },
    express .user .duty .provider [.«及时通知平台», .«告知原因及补救预防措施»]
      { required := [.«通过平台开发部署运营或提供服务»],
        alternatives := [.«最终用户数据泄露», .«发生违约»] },
    express .user .duty .otherUser [.«及时响应行权»]
      { required := [.«通过平台开发部署运营或提供服务», .«最终用户依法行使个人信息或隐私权»] }]
    (sources := [11637])

-- 11.3(6) · 守法
def art11_3_6 : Clause :=
  clause 12180 "11.3(6)" "80bc29c33164da91" [
    express .user .duty .provider [.«遵守法律法规», .«要求最终用户守法»]
      { required := [.«通过平台开发部署运营或提供服务»] }]
    (sources := [11637])
    (needs := ["个人信息保护法"])

-- 11.3(7) · 分发审核
def art11_3_7 : Clause :=
  clause 12222 "11.3(7)" "cdb6bf40f49ff86e" [
    express .user .possibility .provider [.«需额外审核»]
      { required := [.«平台生成应用提交分发»] },
    express .user .duty .provider [.«满足分发要求»]
      { required := [.«平台生成应用提交分发», .«额外审核要求»] },
    express .user .liability .provider [.«渠道风险»]
      { required := [.«平台生成应用提交分发»] }]
    (sources := [11637])
    (needs := ["分发渠道要求"])

-- 11.3(8) · 其他审批
def art11_3_8 : Clause :=
  clause 12307 "11.3(8)" "04c9ee299bde1ab4" [
    express .user .duty .provider [.«完成其他适用监管流程»]
      { required := [.«通过平台开发部署运营或提供服务»] }]
    (sources := [11637])
    (needs := ["其他适用监管政策"])

-- 11.4 · 赔偿与辩护
def art11_4 : Clause :=
  clause 12348 "11.4" "bbcd805f6d4684cf" []
    (reason := "后两项索赔共同列举公司与关联方")

-- 11.4(1) · 产品索赔
def art11_4_1 : Clause :=
  clause 12403 "11.4(1)" "99d77493a667ab3c" [
    express .user .duty .provider [.«为公司及关联方赔偿辩护»]
      { required := [.«公司或关联方被索赔», .«开发部署发布运营内容所致»] }]
    (sources := [12348])

-- 11.4(2) · 使用索赔
def art11_4_2 : Clause :=
  clause 12442 "11.4(2)" "230ad500f1f500b3" [
    express .user .duty .provider [.«为公司及关联方赔偿辩护»]
      { required := [.«公司或关联方被索赔», .«最终用户使用操作产品服务所致»] },
    express .user .duty .provider [.«为人员赔偿辩护»]
      { required := [.«人员被索赔», .«最终用户使用操作产品服务所致»] }]
    (sources := [12348])

-- 11.4@12508 · 赔偿范围
def paragraph_12508 : Clause :=
  clause 12508 "11.4@12508" "df19775078386177" [
    express .user .duty .provider [.«赔偿公司关联方人员损失»]
      { required := [.«用户违法行为导致»],
        alternatives := [.«向第三方赔偿», .«国家机关处罚», .«其他经济损失», .«商誉损失»] }]

def content : List Clause := [
  paragraph_10527,
  paragraph_10734,
  paragraph_10788,
  paragraph_10829,
  paragraph_10915,
  paragraph_11093,
  paragraph_11160,
  art11_1,
  art11_2,
  art11_3,
  art11_3_1,
  art11_3_2,
  art11_3_3,
  art11_3_4,
  art11_3_5,
  art11_3_6,
  art11_3_7,
  art11_3_8,
  art11_4,
  art11_4_1,
  art11_4_2,
  paragraph_12508]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
