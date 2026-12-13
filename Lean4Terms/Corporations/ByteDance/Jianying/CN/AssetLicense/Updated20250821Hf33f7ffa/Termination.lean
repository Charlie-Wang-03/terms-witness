import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
open Lean4Terms.Agreements

-- 6.1 · 仅限本人账号使用
def art6_1 : Clause :=
  clause 5429 "6.1" "c72ba685dd366afc" [
    express .user .duty .provider [.«仅限本人账号使用», .«妥善保管账号»]
      { required := [.«使用素材»] },
    express .user .ban .provider [.«赠与账号», .«出借账号», .«出租账号», .«转让账号», .«售卖账号», .«授权他人使用账号»]
      { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停服务», .«立即终止服务»]
      { required := [.«合理认定非初始注册人»] },
    express .user .liability .provider [.«承担账号损失»]
      { required := [.«账号泄露遗失被盗»],
        excluded := [.«公司过错»] }]

-- 6.2 · 取消权益
def art6_2 : Clause :=
  clause 5647 "6.2" "dc00d04709d6b957" [
    express .provider .power .user [.«取消权益», .«停止权益»]
      { required := [.«不当使用素材»] },
    express .user .ban .provider [.«请求退款»]
      { required := [.«不当使用素材», .«已付费»] },
    express .user .liability .provider [.«承担不当使用后果»]
      { required := [.«不当使用素材»] },
    express .provider .power .user [.«追偿»]
      { required := [.«不当使用素材», .«公司损失»] }]

-- 6.2(1) · 不当使用素材
def art6_2_1 : Clause :=
  clause 5762 "6.2(1)" "ac128be48af0765a" [
    express .user .effect .provider [.«不当使用素材»]
      { alternatives := [.«盗取», .«利用漏洞», .«非授权来源», .«恶意破坏获益»] }]
    (sources := [5647])

-- 6.2(2) · 不当使用素材
def art6_2_2 : Clause :=
  clause 5913 "6.2(2)" "609c5788466397b2" [
    express .user .effect .provider [.«不当使用素材»]
      { alternatives := [.«利用服务盈利», .«非法获利», .«转移权益», .«出借权益»] }]
    (sources := [5647])

-- 6.2(3) · 不当使用素材
def art6_2_3 : Clause :=
  clause 5985 "6.2(3)" "0e50697ab1a562a1" [
    express .user .effect .provider [.«不当使用素材»]
      { alternatives := [.«非法改期限», .«非法改金额», .«非法改交易状态», .«非法使用付费素材»] }]
    (sources := [5647])

-- 6.2(4) · 不当使用素材
def art6_2_4 : Clause :=
  clause 6063 "6.2(4)" "d34a6c77b838f612" [
    express .user .effect .provider [.«不当使用素材»]
      { alternatives := [.«破坏保护措施», .«协助破坏»] }]
    (sources := [5647])

-- 6.2(5) · 合法依规使用
def art6_2_5 : Clause :=
  clause 6128 "6.2(5)" "fb96b63c0f9a81a3" [
    express .user .duty .provider [.«合法依规使用», .«不损害提供方»]
      { required := [.«使用素材»] },
    express .user .effect .provider [.«福利不受保护»]
      { required := [.«滥用获取福利»] }]
    (sources := [5647])

-- 6.2(6) · 不当使用素材
def art6_2_6 : Clause :=
  clause 6232 "6.2(6)" "a6cf721cef5d5970" [
    express .user .effect .provider [.«不当使用素材»]
      { required := [.«违反许可»] }]
    (sources := [5647])

-- 6.2(7) · 不当使用素材
def art6_2_7 : Clause :=
  clause 6289 "6.2(7)" "2a53b35f35d65a7b" [
    express .user .effect .provider [.«不当使用素材»]
      { alternatives := [.«违反法律», .«违反诚信», .«违反平台规则»] }]
    (sources := [5647])

-- 7.1 · 合理监测作品及账号
def art7_1 : Clause :=
  clause 6338 "7.1" "f1c9353e1867dc72" [
    express .provider .duty .user [.«合理监测作品及账号»]
      { required := [.«含素材»] },
    express .provider .power .user [.«不预告暂停账号», .«不预告终止账号», .«暂停服务», .«终止服务»]
      { required := [.«公司认定违约»] },
    express .user .permission .provider [.«反馈联系»]
      { required := [.«不认可处理»] }]
    (needs := ["未定位第1.8条"])

-- 7.2 · 立即暂停访问
def art7_2 : Clause :=
  clause 6583 "7.2" "053ba6bd0d36c110" [
    express .provider .power .user [.«立即暂停访问», .«暂停使用», .«暂停其他权益», .«依法追责»]
      { required := [.«素材违约侵权»] },
    express .provider .power .user [.«要求赔偿»]
      { required := [.«素材违约侵权», .«因此受损»] }]

-- 7.3 · 丧失作品权利
def art7_3 : Clause :=
  clause 6715 "7.3" "8bcb7d582f7916b5" [
    express .user .effect .provider [.«丧失作品权利»]
      { required := [.«违约或滥用导致账号终止»] },
    express .user .duty .provider [.«立即删除素材», .«立即删除作品»]
      { required := [.«违约或滥用导致账号终止»] }]

-- 7.4 · 终止协议
def art7_4 : Clause :=
  clause 6812 "7.4" "d1868a5da1357dca" [
    express .user .power .provider [.«终止协议»]
      { required := [.«已删除全部素材作品副本存档附件», .«已停止全部用途»] }]

-- 7.4(1) · 立即停止使用素材
def art7_4_1 : Clause :=
  clause 6897 "7.4(1)" "dbfd7a727f07bf17" [
    express .user .duty .provider [.«立即停止使用素材», .«立即停止使用作品»]
      { required := [.«协议终止»] }]
    (sources := [6812])

-- 7.4(2) · 立即销毁或删除素材
def art7_4_2 : Clause :=
  clause 6931 "7.4(2)" "c4ce0b1739134af1" [
    express .user .duty .provider [.«立即销毁或删除素材», .«立即销毁或删除作品附件», .«立即销毁或删除副本», .«立即销毁或删除存档»]
      { required := [.«协议终止»] }]
    (sources := [6812])

-- 7.4(3) · 书面确认履行
def art7_4_3 : Clause :=
  clause 6973 "7.4(3)" "e0c5545adab7fc9a" [
    express .user .duty .provider [.«书面确认履行»]
      { required := [.«协议终止», .«平台要求»] }]
    (sources := [6812])

-- 7.5 · 列举服务中止与终止情形
def art7_5 : Clause :=
  clause 7008 "7.5" "aa1c71193ff18081" []
    (reason := "列举服务中止与终止情形")

-- 7.5(1) · 中止服务
def art7_5_1 : Clause :=
  clause 7030 "7.5(1)" "90a1aaa4ae1f6bc8" [
    express .user .power .provider [.«中止服务», .«终止服务»]
      { required := [.«用户主动»] }]

-- 7.5(2) · 中止服务
def art7_5_2 : Clause :=
  clause 7043 "7.5(2)" "bf5865eebf1210a4" [
    express .provider .power .user [.«中止服务», .«终止服务»]
      { required := [.«用户违约»] }]

-- 7.5(3) · 中止服务
def art7_5_3 : Clause :=
  clause 7069 "7.5(3)" "922fb31e36e2c0fd" [
    express .provider .power .user [.«中止服务», .«终止服务»]
      { alternatives := [.«监管要求», .«不可抗力»] }]

-- 7.5(4) · 依法中止或终止
def art7_5_4 : Clause :=
  clause 7109 "7.5(4)" "c35eadad24482af7" [
    express .provider .duty .user [.«依法中止或终止»]
      { required := [.«法定终止条件»] }]

-- 7.6 · 无继续服务请求权
def art7_6 : Clause :=
  clause 7131 "7.6" "ee6595f5468ae5ce" [
    express .user .effect .provider [.«无继续服务请求权»]
      { required := [.«协议终止»] },
    express .parties .effect .provider [.«终止前权利义务保留»]
      { required := [.«协议终止»] },
    express .user .duty .provider [.«赔偿损失及费用»]
      { required := [.«用户原因», .«公司损失»],
        alternatives := [.«第三方索赔», .«行政处罚»] }]

-- 7.7 · 修订条款
def art7_7 : Clause :=
  clause 7249 "7.7" "b5f0f92d8558cdb0" [
    express .provider .power .user [.«修订条款»]
      { alternatives := [.«法律变化», .«业务变化», .«保护用户权益»] },
    express .provider .duty .user [.«依法公告»]
      { required := [.«修订»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«反对修订»] },
    express .user .effect .provider [.«推定接受修订»]
      { required := [.«修订生效», .«继续使用»] }]

-- @7464 · 立即停止使用
def paragraph_7464 : Clause :=
  clause 7464 "@7464" "b81a9a86225197ef" [
    express .user .duty .provider [.«立即停止使用», .«立即移除本地及存储内容», .«确保合作方同样移除», .«尽快邮件告知»]
      { required := [.«知悉潜在侵权»] }]

-- 9.1 · 按现状提供
def art9_1 : Clause :=
  clause 7674 "9.1" "7609c122ad58fc4d" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«服务连续性», .«服务安全性»],
    express .provider .disclaimer .user [.«预防全部风险»]]

-- 9.2 · 赔偿不超过中断期实收扣创作者部分
def art9_2 : Clause :=
  clause 7843 "9.2" "d0d6b9888448c146" [
    express .provider .effect .user [.«赔偿不超过中断期实收扣创作者部分»]
      { required := [.«公司原因»],
        alternatives := [.«异常中断», .«服务不可用»] }]

-- 10.1 · 遵守未成年人条款
def art10_1 : Clause :=
  clause 7963 "10.1" "8fb783e70b64b8d1" [
    express .minor .duty .provider [.«遵守未成年人条款»]
      { required := [.«未成年»] }]
    (needs := ["用户协议@U", "隐私政策@Y", "会员协议@F"])

-- 10.2 · 其余条款有效
def art10_2 : Clause :=
  clause 8059 "10.2" "0c12fb1787a29359" [
    express .parties .effect .provider [.«其余条款有效»]
      { required := [.«部分条款无效»] }]

-- 10.3 · 适用中国法
def art10_3 : Clause :=
  clause 8116 "10.3" "bef4a0ad13fe2d11" [
    express .parties .effect .provider [.«适用中国法»],
    express .parties .effect .provider [.«接近原意解释», .«其余条款有效»]
      { required := [.«抵触中国法»] }]

-- 10.4 · 签订地海淀
def art10_4 : Clause :=
  clause 8230 "10.4" "350744f43581fc66" [
    express .parties .effect .provider [.«签订地海淀»],
    express .parties .effort .provider [.«友好协商»]
      { required := [.«争议»] },
    express .parties .duty .provider [.«签订地诉讼»]
      { required := [.«协商不成»] }]

-- 10.5 · 素材协议优先
def art10_5 : Clause :=
  clause 8321 "10.5" "abeea36fd342341d" [
    express .provider .priority .user [.«素材协议优先»]
      { required := [.«同一事项冲突»] }
      (takesPriority := ["其他服务协议及规则"]),
    express .user .duty .provider [.«适用其他规则»]
      { required := [.«本协议未尽»] },
    express .parties .duty .provider [.«另行约定»]
      { required := [.«全部未约定»] }]
    (needs := ["其他服务协议及规则"])

def termination : List Clause := [
    art6_1,
    art6_2,
    art6_2_1,
    art6_2_2,
    art6_2_3,
    art6_2_4,
    art6_2_5,
    art6_2_6,
    art6_2_7,
    art7_1,
    art7_2,
    art7_3,
    art7_4,
    art7_4_1,
    art7_4_2,
    art7_4_3,
    art7_5,
    art7_5_1,
    art7_5_2,
    art7_5_3,
    art7_5_4,
    art7_6,
    art7_7,
    paragraph_7464,
    art9_1,
    art9_2,
    art10_1,
    art10_2,
    art10_3,
    art10_4,
    art10_5]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
