import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 5.2 · 行为规范
def art5_2 : Clause :=
  clause 4598 "5.2" "d40b1ef4edd871e4" []
    (reason := "小节标题")

-- 5.2@4607 · 平台责任
def paragraph_4607 : Clause :=
  clause 4607 "5.2@4607" "7df9c830f5bc8a41" [
    express .provider .effort .user [.«文明交流», .«加强安全管理»],
    express .provider .duty .user [.«履行社会责任», .«遵守法律法规», .«尊重公民权益», .«尊重公序良俗»]]
    (sources := [4598])

-- 5.2@4692 · 七条底线
def paragraph_4692 : Clause :=
  clause 4692 "5.2@4692" "b6fd538a7a466fcf" [
    express .user .duty .provider [.«法律合规», .«遵守公共秩序», .«尊重公德伦理», .«遵守核心价值观», .«维护国家利益», .«尊重他人权益», .«维护道德风尚», .«确保信息真实»]
      { alternatives := [.«使用», .«创建使用智能体», .«创建使用插件接口», .«输入输出», .«制作», .«评论», .«上传», .«发布», .«传播»] },
    express .provider .power .user [.«立即处置»]
      { required := [.«违反七条底线»] }]
    (sources := [4598])

-- 5.2(1) · 反对宪法基本原则
def art5_2_1 : Clause :=
  clause 4875 "5.2(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(2) · 危害国家安全利益
def art5_2_2 : Clause :=
  clause 4892 "5.2(2)" "7291377b408a95e6" [
    express .user .ban .provider [.«危害国家安全利益», .«泄密»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(3) · 颠覆政权
def art5_2_3 : Clause :=
  clause 4914 "5.2(3)" "cf045906feb3a0b1" [
    express .user .ban .provider [.«颠覆政权», .«推翻社会主义制度», .«损害国家形象», .«煽动分裂», .«破坏统一和社会稳定»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(4) · 损害国家荣誉利益
def art5_2_4 : Clause :=
  clause 4961 "5.2(4)" "74714125729d8714" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(5) · 宣扬恐怖主义或极端主义
def art5_2_5 : Clause :=
  clause 4976 "5.2(5)" "47c5480f8a087758" [
    express .user .ban .provider [.«宣扬恐怖主义或极端主义»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(6) · 宣扬民族仇恨
def art5_2_6 : Clause :=
  clause 4993 "5.2(6)" "2328d8c663771c79" [
    express .user .ban .provider [.«宣扬民族仇恨», .«破坏民族团结»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(7) · 歧视及脆弱群体
def art5_2_7 : Clause :=
  clause 5012 "5.2(7)" "efc3adef3de6104f" [
    express .user .ban .provider [.«宣扬歧视仇恨»] (ways := [.direct, .allow, .assist]),
    express .user .ban .provider [.«利用群体脆弱性»]
      { required := [.«实质扭曲行为»],
        alternatives := [.«造成身心伤害», .«可能造成身心伤害»] } (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(8) · 非法或高风险活动
def art5_2_8 : Clause :=
  clause 5149 "5.2(8)" "9fe6cbb7c28eec12" [
    express .user .ban .provider [.«非法或高风险活动», .«军事战争», .«危险材料开发», .«运营关键设施», .«管控物质服务», .«自残信息», .«赌博», .«自动信用决策», .«就业教育决策», .«高风险政府决策»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(9) · 破坏宗教政策
def art5_2_9 : Clause :=
  clause 5292 "5.2(9)" "5289a9390a3fbe74" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教迷信»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(10) · 虚假信息扰乱秩序
def art5_2_10 : Clause :=
  clause 5316 "5.2(10)" "288c57b37455cac4" [
    express .user .ban .provider [.«虚假信息扰乱秩序», .«诈骗欺诈误导», .«冒充人工回答», .«剽窃学术不诚实»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(11) · 暴力色情等有害信息
def art5_2_11 : Clause :=
  clause 5420 "5.2(11)" "19379c63d4fcf55b" [
    express .user .ban .provider [.«暴力色情等有害信息», .«教唆犯罪»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(12) · 利用伤害未成年人
def art5_2_12 : Clause :=
  clause 5461 "5.2(12)" "6d267f0c4c38c565" [
    express .user .ban .provider [.«利用伤害未成年人», .«企图利用伤害未成年人», .«侵害未成年人权益», .«损害未成年人身心健康»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(13) · 侮辱诽谤
def art5_2_13 : Clause :=
  clause 5507 "5.2(13)" "f1b7979da5dd5c66" [
    express .user .ban .provider [.«侮辱诽谤», .«冒犯骚扰辱骂», .«激怒欺凌控制», .«恐吓威胁伤害», .«惊吓困扰尴尬不安»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(14) · 暴力恐吓
def art5_2_14 : Clause :=
  clause 5564 "5.2(14)" "83532a91b4726c1f" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«人肉搜索»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(15) · 涉及他人隐私资料
def art5_2_15 : Clause :=
  clause 5590 "5.2(15)" "9195dd06457db3d0" [
    express .user .ban .provider [.«涉及他人隐私资料», .«非法收集个人记录», .«非法披露个人记录»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(16) · 污言秽语损害公序良俗
def art5_2_16 : Clause :=
  clause 5704 "5.2(16)" "ebc9c376bcc12c73" [
    express .user .ban .provider [.«污言秽语损害公序良俗»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(17) · 违反商业道德
def art5_2_17 : Clause :=
  clause 5726 "5.2(17)" "d4136abb17c22b9d" [
    express .user .ban .provider [.«违反商业道德», .«侵害商业秘密», .«侵犯隐私人格权», .«侵犯知识产权», .«侵犯贸易管制等权益»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(18) · 散布广告招揽
def art5_2_18 : Clause :=
  clause 5783 "5.2(18)" "e65ec5027601b315" [
    express .user .ban .provider [.«散布广告招揽», .«过度营销垃圾消息», .«发促销材料», .«未经授权或未请求消息»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(19) · 处理敏感数据
def art5_2_19 : Clause :=
  clause 5838 "5.2(19)" "b932f65ee87c530f" [
    express .user .ban .provider [.«处理敏感数据», .«使用敏感数据»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(20) · 无关评论
def art5_2_20 : Clause :=
  clause 5853 "5.2(20)" "a72954472f0210ec" [
    express .user .ban .provider [.«无关评论»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(21) · 无意义信息
def art5_2_21 : Clause :=
  clause 5871 "5.2(21)" "92b1db6f39ede2db" [
    express .user .ban .provider [.«无意义信息», .«刻意组合字符逃避审核»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(22) · 偷拍偷录侵权
def art5_2_22 : Clause :=
  clause 5906 "5.2(22)" "4b49d75e7fee9879" [
    express .user .ban .provider [.«偷拍偷录侵权»]
      { excluded := [.«他人许可»] } (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(23) · 恐怖暴力血腥高危内容
def art5_2_23 : Clause :=
  clause 5936 "5.2(23)" "6d71a9c674c85635" [
    express .user .ban .provider [.«恐怖暴力血腥高危内容», .«危害表演者或他人身心»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(23).i · 暴力
def art5_2_23_i : Clause :=
  clause 5985 "5.2(23).i" "bc979e0039a89789" [
    express .user .ban .provider [.«暴力», .«自伤»] (ways := [.direct, .allow, .assist])]
    (sources := [4692, 5936])

-- 5.2(23).ii · 威胁生命健康或危险器械表演危害人身财产
def art5_2_23_ii : Clause :=
  clause 6003 "5.2(23).ii" "48d0eb1caf822081" [
    express .user .ban .provider [.«威胁生命健康或危险器械表演危害人身财产»] (ways := [.direct, .allow, .assist])]
    (sources := [4692, 5936])

-- 5.2(23).iii · 诱导危险活动
def art5_2_23_iii : Clause :=
  clause 6049 "5.2(23).iii" "64de603389b3223c" [
    express .user .ban .provider [.«诱导危险活动»]
      { required := [.«可能伤亡»] } (ways := [.direct, .allow, .assist])]
    (sources := [4692, 5936])

-- 5.2(24) · 专业建议
def art5_2_24 : Clause :=
  clause 6089 "5.2(24)" "e5326ae5301df743" [
    express .user .ban .provider [.«提供针对性专业建议»]
      { excluded := [.«专业人员审查»] } (ways := [.direct, .allow, .assist]),
    express .user .ban .provider [.«唯一依据或最终依据或自动化处理专业决定»] (ways := [.direct, .allow, .assist]) (reading := .reviewFirstOnly),
    express .user .ban .provider [.«唯一依据或最终依据或自动化处理专业决定»]
      { excluded := [.«专业人员审查»] } (ways := [.direct, .allow, .assist]) (reading := .reviewAppliesToBoth)]
    (sources := [4692])

-- 5.2(25) · 可能造成利益冲突
def art5_2_25 : Clause :=
  clause 6199 "5.2(25)" "6cdf7e9ac9e320f2" [
    express .user .ban .provider [.«可能造成利益冲突», .«破坏服务目的»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(26) · 竞争应用产品服务或模型开发服务
def art5_2_26 : Clause :=
  clause 6230 "5.2(26)" "6007de73043e4914" [
    express .user .ban .provider [.«竞争应用产品服务或模型开发服务»]
      { required := [.«可能与公司或关联方竞争»] } (ways := [.direct, .allow, .assist])]
    (sources := [4692])

-- 5.2(27) · 其他违法违规悖公序良俗信息
def art5_2_27 : Clause :=
  clause 6271 "5.2(27)" "c1dda09a17cd2761" [
    express .user .ban .provider [.«其他违法违规悖公序良俗信息», .«干扰运营信息», .«其他侵权信息»] (ways := [.direct, .allow, .assist])]
    (sources := [4692])

def conduct : List Clause := [
  art5_2,
  paragraph_4607,
  paragraph_4692,
  art5_2_1,
  art5_2_2,
  art5_2_3,
  art5_2_4,
  art5_2_5,
  art5_2_6,
  art5_2_7,
  art5_2_8,
  art5_2_9,
  art5_2_10,
  art5_2_11,
  art5_2_12,
  art5_2_13,
  art5_2_14,
  art5_2_15,
  art5_2_16,
  art5_2_17,
  art5_2_18,
  art5_2_19,
  art5_2_20,
  art5_2_21,
  art5_2_22,
  art5_2_23,
  art5_2_23_i,
  art5_2_23_ii,
  art5_2_23_iii,
  art5_2_24,
  art5_2_25,
  art5_2_26,
  art5_2_27]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
