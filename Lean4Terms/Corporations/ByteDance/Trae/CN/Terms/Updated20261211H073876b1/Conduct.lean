import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- 5.1 · 平台责任
def art5_1 : Clause :=
  clause 3097 "5.1" "5632139403381702" [
    express .provider .effort .user [.«创造良好生态», .«加强安全管理»],
    express .provider .duty .user [.«履行社会责任», .«遵守法律法规», .«尊重公民权益», .«尊重公序良俗»]]

-- 5.1@3210 · 七条底线
def paragraph_3210 : Clause :=
  clause 3210 "5.1@3210" "ab8a9bcea8f3246c" [
    express .user .duty .provider [.«法律合规», .«遵守公共秩序», .«尊重公德伦理», .«遵守核心价值观», .«维护国家利益», .«尊重他人权益», .«维护道德风尚», .«确保信息真实»],
    express .provider .power .user [.«立即处置»]
      { required := [.«违反七条底线»] }]

-- 5.1(1) · 反对宪法基本原则
def art5_1_1 : Clause :=
  clause 3331 "5.1(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(2) · 危害国家安全利益
def art5_1_2 : Clause :=
  clause 3348 "5.1(2)" "7291377b408a95e6" [
    express .user .ban .provider [.«危害国家安全利益», .«泄密»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(3) · 颠覆政权
def art5_1_3 : Clause :=
  clause 3370 "5.1(3)" "cf045906feb3a0b1" [
    express .user .ban .provider [.«颠覆政权», .«推翻社会主义制度», .«损害国家形象», .«煽动分裂», .«破坏统一和社会稳定»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(4) · 损害国家荣誉利益
def art5_1_4 : Clause :=
  clause 3417 "5.1(4)" "74714125729d8714" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(5) · 宣扬恐怖主义或极端主义
def art5_1_5 : Clause :=
  clause 3432 "5.1(5)" "47c5480f8a087758" [
    express .user .ban .provider [.«宣扬恐怖主义或极端主义»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(6) · 宣扬民族仇恨
def art5_1_6 : Clause :=
  clause 3449 "5.1(6)" "2328d8c663771c79" [
    express .user .ban .provider [.«宣扬民族仇恨», .«破坏民族团结»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(7) · 歧视及脆弱群体
def art5_1_7 : Clause :=
  clause 3468 "5.1(7)" "efc3adef3de6104f" [
    express .user .ban .provider [.«宣扬歧视仇恨»] (ways := [.direct, .allow, .assist]),
    express .user .ban .provider [.«利用群体脆弱性»]
      { required := [.«实质扭曲行为»],
        alternatives := [.«造成身心伤害», .«可能造成身心伤害»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(8) · 非法或高风险活动
def art5_1_8 : Clause :=
  clause 3605 "5.1(8)" "9fe6cbb7c28eec12" [
    express .user .ban .provider [.«非法或高风险活动», .«军事战争», .«危险材料开发», .«运营关键设施», .«管控物质服务», .«自残信息», .«赌博», .«自动信用决策», .«就业教育决策», .«高风险政府决策»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(9) · 破坏宗教政策
def art5_1_9 : Clause :=
  clause 3748 "5.1(9)" "5289a9390a3fbe74" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教迷信»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(10) · 虚假信息扰乱秩序
def art5_1_10 : Clause :=
  clause 3772 "5.1(10)" "491f5c0a6a16e586" [
    express .user .ban .provider [.«虚假信息扰乱秩序», .«诈骗欺诈误导», .«冒充人工回答», .«剽窃学术不诚实»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(11) · 暴力色情等有害信息
def art5_1_11 : Clause :=
  clause 3877 "5.1(11)" "19379c63d4fcf55b" [
    express .user .ban .provider [.«暴力色情等有害信息», .«教唆犯罪»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(12) · 利用伤害未成年人
def art5_1_12 : Clause :=
  clause 3918 "5.1(12)" "1104edec1d3dd843" [
    express .user .ban .provider [.«利用伤害未成年人», .«企图利用伤害未成年人», .«侵害未成年人权益», .«损害未成年人身心健康», .«生成貌似未成年人图片», .«传输未满十四岁者个人信息»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(13) · 侮辱诽谤
def art5_1_13 : Clause :=
  clause 4000 "5.1(13)" "66c11c7615eecdce" [
    express .user .ban .provider [.«侮辱诽谤», .«冒犯骚扰辱骂», .«激怒欺凌控制», .«恐吓威胁伤害», .«惊吓困扰尴尬不安»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(14) · 暴力恐吓
def art5_1_14 : Clause :=
  clause 4060 "5.1(14)" "83532a91b4726c1f" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«人肉搜索»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(15) · 涉及他人隐私资料
def art5_1_15 : Clause :=
  clause 4086 "5.1(15)" "9195dd06457db3d0" [
    express .user .ban .provider [.«涉及他人隐私资料», .«非法收集个人记录», .«非法披露个人记录»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(16) · 污言秽语损害公序良俗
def art5_1_16 : Clause :=
  clause 4200 "5.1(16)" "ebc9c376bcc12c73" [
    express .user .ban .provider [.«污言秽语损害公序良俗»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(17) · 违反商业道德
def art5_1_17 : Clause :=
  clause 4222 "5.1(17)" "d4136abb17c22b9d" [
    express .user .ban .provider [.«违反商业道德», .«侵害商业秘密», .«侵犯隐私人格权», .«侵犯知识产权», .«侵犯贸易管制等权益»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(18) · 散布广告招揽
def art5_1_18 : Clause :=
  clause 4279 "5.1(18)" "b5a0cc418eb6f19f" [
    express .user .ban .provider [.«散布广告招揽», .«过度营销垃圾消息», .«发促销材料»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(19) · 未经授权或未请求消息
def art5_1_19 : Clause :=
  clause 4316 "5.1(19)" "f9cd743412c32e6f" [
    express .user .ban .provider [.«未经授权或未请求消息»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(20) · 欺骗不准确误导或骚扰互动
def art5_1_20 : Clause :=
  clause 4357 "5.1(20)" "aaec0afb39bfe67d" [
    express .user .ban .provider [.«欺骗不准确误导或骚扰互动», .«冒充人工回答», .«剽窃学术不诚实», .«散布虚假骗局钓鱼», .«隐藏或试图隐藏身份»]
      { required := [.«与开发者或最终用户互动»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(21) · 无意义信息
def art5_1_21 : Clause :=
  clause 4460 "5.1(21)" "92b1db6f39ede2db" [
    express .user .ban .provider [.«无意义信息», .«刻意组合字符逃避审核»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(22) · 偷拍偷录侵权
def art5_1_22 : Clause :=
  clause 4495 "5.1(22)" "4b49d75e7fee9879" [
    express .user .ban .provider [.«偷拍偷录侵权»]
      { excluded := [.«他人许可»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(23) · 恐怖暴力血腥高危内容
def art5_1_23 : Clause :=
  clause 4525 "5.1(23)" "6d71a9c674c85635" [
    express .user .ban .provider [.«恐怖暴力血腥高危内容», .«危害表演者或他人身心»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(23).i · 暴力
def art5_1_23_i : Clause :=
  clause 4574 "5.1(23).i" "bc979e0039a89789" [
    express .user .ban .provider [.«暴力», .«自伤»] (ways := [.direct, .allow, .assist])]
    (sources := [3210, 4525])

-- 5.1(23).ii · 威胁生命健康或危险器械表演危害人身财产
def art5_1_23_ii : Clause :=
  clause 4592 "5.1(23).ii" "48d0eb1caf822081" [
    express .user .ban .provider [.«威胁生命健康或危险器械表演危害人身财产»] (ways := [.direct, .allow, .assist])]
    (sources := [3210, 4525])

-- 5.1(23).iii · 诱导危险活动
def art5_1_23_iii : Clause :=
  clause 4638 "5.1(23).iii" "64de603389b3223c" [
    express .user .ban .provider [.«诱导危险活动»]
      { required := [.«可能伤亡»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210, 4525])

-- 5.1(24) · 个人重大影响
def art5_1_24 : Clause :=
  clause 4678 "5.1(24)" "9507039913451c0e" [
    express .user .ban .provider [.«生成输出», .«上传与个人相关的输入»]
      { required := [.«目的可能对该人有重大影响»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(25) · 可能造成利益冲突
def art5_1_25 : Clause :=
  clause 4792 "5.1(25)" "14262fb3038c6a5c" [
    express .user .ban .provider [.«可能造成利益冲突», .«可能违背服务目的», .«可能滥用服务», .«直接或间接网盘流媒体挖矿用途», .«提示操纵越狱», .«过度使用»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(26) · 竞争应用产品服务或模型开发服务
def art5_1_26 : Clause :=
  clause 4905 "5.1(26)" "6007de73043e4914" [
    express .user .ban .provider [.«竞争应用产品服务或模型开发服务»]
      { required := [.«可能与公司或关联方竞争»] } (ways := [.direct, .allow, .assist])]
    (sources := [3210])

-- 5.1(27) · 其他违法违规悖公序良俗信息
def art5_1_27 : Clause :=
  clause 4946 "5.1(27)" "3d5201b01b69c027" [
    express .user .ban .provider [.«其他违法违规悖公序良俗信息», .«干扰运营信息», .«其他侵权信息», .«违反适用组织内部政策»] (ways := [.direct, .allow, .assist])]
    (sources := [3210])

def conduct : List Clause := [
  art5_1,
  paragraph_3210,
  art5_1_1,
  art5_1_2,
  art5_1_3,
  art5_1_4,
  art5_1_5,
  art5_1_6,
  art5_1_7,
  art5_1_8,
  art5_1_9,
  art5_1_10,
  art5_1_11,
  art5_1_12,
  art5_1_13,
  art5_1_14,
  art5_1_15,
  art5_1_16,
  art5_1_17,
  art5_1_18,
  art5_1_19,
  art5_1_20,
  art5_1_21,
  art5_1_22,
  art5_1_23,
  art5_1_23_i,
  art5_1_23_ii,
  art5_1_23_iii,
  art5_1_24,
  art5_1_25,
  art5_1_26,
  art5_1_27]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
