import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 10.1 · 违约处置
def art10_1 : Clause :=
  clause 9864 "10.1" "3c5d0bbe642e4dae" [
    express .provider .power .user [.«自行判断处理», .«预先警示», .«拒绝发布», .«立即停传», .«删除内容评论», .«短期禁发», .«限制功能», .«终止服务», .«永久关闭账号», .«中止提现», .«公告处理结果», .«决定是否恢复账号»]
      { alternatives := [.«违反协议», .«违反其他服务条款»] },
    express .provider .disclaimer .user [.«处置所致使用或资产权益障碍»]
      { required := [.«违约处置致障碍»] },
    express .provider .duty .user [.«保存有关记录»]
      { alternatives := [.«涉嫌违法违规», .«涉嫌犯罪»] },
    express .provider .power .user [.«报告主管部门», .«配合调查», .«向公安报案»]
      { alternatives := [.«涉嫌违法违规», .«涉嫌犯罪»] },
    express .provider .power .user [.«不予恢复»]
      { alternatives := [.«内容已删除», .«用户信息已删除»] }]

-- 10.2 · 违约赔偿
def art10_2 : Clause :=
  clause 10151 "10.2" "748b519666b00458" [
    express .user .duty .provider [.«自行处理第三方索赔»]
      { required := [.«违约引起投诉或诉讼»] },
    express .user .liability .provider [.«第三方索赔全部责任»]
      { required := [.«违约引起投诉或诉讼»] },
    express .user .duty .provider [.«全额赔偿公司等损失»]
      { required := [.«违法侵权违约等导致»],
        alternatives := [.«公司等对外赔偿», .«公司等受处罚»] }]

-- 10.3 · 侵权处理
def art10_3 : Clause :=
  clause 10298 "10.3" "9fcfbb5aa86a4ef3" [
    express .provider .duty .user [.«尊重保护他人权益»],
    express .user .duty .provider [.«确保不侵犯第三方权益»]
      { required := [.«上传»] },
    express .provider .power .user [.«采取必要措施»]
      { required := [.«上传侵权», .«收到权利方或相关方有效通知»] },
    express .user .duty .provider [.«自行处理第三方索赔»]
      { required := [.«第三方主张权利»] },
    express .user .liability .provider [.«第三方索赔全部责任»]
      { required := [.«第三方主张权利»] },
    express .user .duty .provider [.«全额赔偿公司等损失»]
      { required := [.«用户侵权导致»],
        alternatives := [.«公司等承担赔偿责任», .«公司等受处罚», .«公司等其他损失»] }]

-- 11.1 · 风险承担
def art11_1 : Clause :=
  clause 10594 "11.1" "cfa5cfc040e9df03" [
    express .user .liability .provider [.«承担使用风险»]
      { required := [.«使用»] }]

-- 11.1.1 · 适用性
def art11_1_1 : Clause :=
  clause 10695 "11.1.1" "6149836b0e040ca3" [
    express .provider .disclaimer .user [.«完全适配»]]
    (sources := [10594])

-- 11.1.2 · 品质
def art11_1_2 : Clause :=
  clause 10728 "11.1.2" "26ee2b6087da50b4" [
    express .provider .disclaimer .user [.«无干扰», .«及时», .«安全», .«可靠», .«无错误», .«经公司取得材料符合期望»]]
    (sources := [10594])

-- 11.1.3 · 错误纠正
def art11_1_3 : Clause :=
  clause 10800 "11.1.3" "c4d158183c86c2f7" [
    express .provider .disclaimer .user [.«全部错误纠正»]]
    (sources := [10594])

-- 11.1.4 · 使用风险
def art11_1_4 : Clause :=
  clause 10834 "11.1.4" "cd18e46d768bbf08" [
    express .provider .disclaimer .user [.«零风险»]]
    (sources := [10594])

-- 11.2 · 财产风险
def art11_2 : Clause :=
  clause 10868 "11.2" "84e12ba5b5887d39" [
    express .user .advice .provider [.«谨慎自行判断»]
      { alternatives := [.«涉财信息», .«账号密码信息», .«广告推广»] },
    express .provider .disclaimer .user [.«直接赔偿», .«间接赔偿», .«连带赔偿», .«惩罚性赔偿»]
      { required := [.«特定涉财密码或广告信息致损»],
        excluded := [.«法律明确另定»] }]

-- 11.3 · 不可抗力
def art11_3 : Clause :=
  clause 10995 "11.3" "0e0bc33e7740f9f7" [
    express .provider .effect .user [.«构成不可抗力»]
      { required := [.«不可预见», .«不可克服», .«不可避免», .«客观事件»] },
    express .provider .effort .user [.«第一时间修复»]
      { alternatives := [.«不可抗力», .«其他不可控因素»] },
    express .provider .disclaimer .user [.«服务暂停中止终止损失», .«其他损失»]
      { required := [.«不可控因素或不可抗力导致», .«法律允许»] }]

-- 11.4 · 内容审查
def art11_4 : Clause :=
  clause 11259 "11.4" "6486524f9dc123dd" [
    express .provider .power .user [.«处理违法违规内容»]
      { required := [.«依法依约依规»] },
    express .provider .noDuty .user [.«一般处置承诺»],
    express .provider .disclaimer .user [.«及时发现违法», .«保证相应处理»]]
    (needs := ["平台规范"])

-- 11.5 · 判定差异
def art11_5 : Clause :=
  clause 11337 "11.5" "acff79cd3fd74b46" [
    express .provider .effort .user [.«能力内依法判断»],
    express .provider .disclaimer .user [.«与司法行政判断完全一致»],
    express .user .liability .provider [.«判断差异后果»]
      { required := [.«判断差异致后果»] }]

-- 11.6 · 利润与总额
def art11_6 : Clause :=
  clause 11460 "11.6" "5cb53c9861a8142a" [
    express .provider .disclaimer .user [.«间接后果惩罚偶然特殊刑罚性利润损害»]
      { required := [.«使用致利润损失»],
        excluded := [.«法律明确另定»] },
    express .provider .effect .user [.«责任上限为使用期已付费用»]
      { excluded := [.«法律明确另定»] }]

-- 12.1 · 单项服务
def art12_1 : Clause :=
  clause 11610 "12.1" "f24dc6a78b90b04f" [
    express .provider .effect .user [.«包含合法内容链接及关联单项服务»],
    express .provider .possibility .user [.«独立板块展示»],
    express .provider .power .user [.«增减特别板块», .«调整板块设置和服务»]]

-- 12.2 · 单项期限
def art12_2 : Clause :=
  clause 11734 "12.2" "988f2bb12cd8296b" [
    express .user .permission .provider [.«开启单项服务», .«使用单项服务»],
    express .user .possibility .provider [.«另需接受单项约定»]
      { required := [.«拟用单项服务»] },
    express .provider .duty .user [.«醒目提供单项条款»]
      { required := [.«拟用单项服务», .«必要时»] },
    express .user .effect .provider [.«视为接受单项约束»]
      { required := [.«开始使用单项服务»] },
    express .user .effect .provider [.«期限从开始使用至端内下线»]
      { required := [.«单项服务»],
        alternatives := [.«未标期限», .«永久», .«无限期», .«无限制»] }]
    (needs := ["单项协议和规则"])

-- 12.3 · 第三方服务
def art12_3 : Clause :=
  clause 11975 "12.3" "faae2116b1c0bdeb" [
    express .user .duty .provider [.«遵守本协议及平台规则»]
      { required := [.«第三方服务»] },
    express .user .possibility .provider [.«另需同意遵守第三方规则»]
      { required := [.«第三方服务»] },
    express .user .duty .external [.«与第三方自行解决»]
      { required := [.«第三方争议或损害»] },
    express .provider .disclaimer .userOrThird [.«第三方服务争议损害»]
      { required := [.«第三方争议或损害»],
        excluded := [.«法律规范另定»] }]
    (needs := ["第三方协议政策"])

-- 12.4 · 金融服务
def art12_4 : Clause :=
  clause 12129 "12.4" "7979e5fc911475fd" [
    express .user .duty .external [.«了解服务», .«阅读金融协议», .«同意金融协议»]
      { required := [.«使用第三方金融服务»] }]
    (sources := [11975])
    (needs := ["第三方金融服务条款"])

def remedies : List Clause := [
  art10_1,
  art10_2,
  art10_3,
  art11_1,
  art11_1_1,
  art11_1_2,
  art11_1_3,
  art11_1_4,
  art11_2,
  art11_3,
  art11_4,
  art11_5,
  art11_6,
  art12_1,
  art12_2,
  art12_3,
  art12_4]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
