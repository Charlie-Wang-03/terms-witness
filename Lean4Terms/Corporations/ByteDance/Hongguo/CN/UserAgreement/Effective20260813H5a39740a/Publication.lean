import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 4.2 · 信息总则
def art4_2 : Clause :=
  clause 6266 "4.2" "d3f5beea6a68a84e" []
    (reason := "信息规则标题")

-- 4.2.1 · 实名与信息来源
def art4_2_1 : Clause :=
  clause 6279 "4.2.1" "96ea2123b9b36630" [
    express .provider .effort .user [.«文明交流»],
    express .user .permission .provider [.«制作内容», .«发布内容»]
      { required := [.«完成实名»] },
    express .user .duty .provider [.«确保合法»]
      { required := [.«发布»] },
    express .user .duty .provider [.«标注准确来源»]
      { required := [.«发布», .«涉及时事政策社会事件»] }]

-- 4.2.2 · 七项底线
def art4_2_2 : Clause :=
  clause 6423 "4.2.2" "0ea6efb361e305b2" [
    express .user .duty .provider [.«法律合规», .«遵守社会主义制度», .«维护国家利益», .«尊重公民权益», .«遵守公共秩序», .«维护道德风尚», .«确保信息真实»]
      { alternatives := [.«制作», .«复制», .«发布», .«传播»] },
    express .provider .power .user [.«立即处置»]
      { required := [.«违反七条底线»] }]

-- 4.2.3 · 违法内容总则
def art4_2_3 : Clause :=
  clause 6518 "4.2.3" "026e0b501b39327a" []
    (reason := "禁止制作复制发布传播的共用引导语")

-- 4.2.3(1) · 宪制基本原则
def art4_2_3_1 : Clause :=
  clause 6548 "4.2.3(1)" "32a4772ed4e99b65" [
    express .user .ban .provider [.«违背宪制原则»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(2) · 安全和秘密
def art4_2_3_2 : Clause :=
  clause 6565 "4.2.3(2)" "eff8caa93c525fd6" [
    express .user .ban .provider [.«危害国家安全», .«泄密»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(3) · 国家政权
def art4_2_3_3 : Clause :=
  clause 6584 "4.2.3(3)" "4b8978e1c1f4fc12" [
    express .user .ban .provider [.«颠覆政权», .«推翻社会主义制度», .«煽动分裂», .«破坏统一»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(4) · 国家荣誉
def art4_2_3_4 : Clause :=
  clause 6619 "4.2.3(4)" "8599ac2e4e166579" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(5) · 英烈权益侵害
def art4_2_3_5 : Clause :=
  clause 6634 "4.2.3(5)" "c25aa1e3b1727920" [
    express .user .ban .provider [.«歪曲英烈事迹», .«侵犯英烈权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(6) · 恐怖与极端宣传
def art4_2_3_6 : Clause :=
  clause 6691 "4.2.3(6)" "1845c97c885bc9fe" [
    express .user .ban .provider [.«宣扬恐怖主义», .«宣扬极端主义», .«煽动恐怖或极端行为»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(7) · 民族仇恨和歧视
def art4_2_3_7 : Clause :=
  clause 6726 "4.2.3(7)" "8a050f372a8c174c" [
    express .user .ban .provider [.«民族仇恨», .«民族歧视», .«破坏民族团结»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(8) · 宗教政策相关限制
def art4_2_3_8 : Clause :=
  clause 6750 "4.2.3(8)" "166d7140b729aac4" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教», .«宣扬迷信»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(9) · 谣言和社会秩序
def art4_2_3_9 : Clause :=
  clause 6774 "4.2.3(9)" "5c9b4daace2656e1" [
    express .user .ban .provider [.«扰乱秩序的谣言或虚假信息»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(10) · 色情赌博暴力等内容
def art4_2_3_10 : Clause :=
  clause 6811 "4.2.3(10)" "6efca65e3472447c" [
    express .user .ban .provider [.«淫秽», .«色情», .«赌博», .«暴力», .«凶杀», .«恐怖», .«教唆犯罪»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(12) · 侵害名誉等合法权益
def art4_2_3_12 : Clause :=
  clause 6846 "4.2.3(12)" "da44c75391d00e64" [
    express .user .ban .provider [.«侮辱», .«诽谤», .«侵犯名誉», .«侵犯隐私», .«侵犯肖像», .«侵犯知识产权», .«侵犯他人权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(13) · 违法商业广告
def art4_2_3_13 : Clause :=
  clause 6889 "4.2.3(13)" "8f1e68342f777892" [
    express .user .ban .provider [.«违法商业广告»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.3(14) · 其他禁止信息
def art4_2_3_14 : Clause :=
  clause 6913 "4.2.3(14)" "b7b4a79070eb79ce" [
    express .user .ban .provider [.«法律法规禁止内容»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [6518])

-- 4.2.4 · 不良内容
def art4_2_4 : Clause :=
  clause 6931 "4.2.4" "6ae93151199aca5a" []
    (reason := "禁制作复制发布传播并主动抵制传播")

-- 4.2.4(1) · 标题和内容严重不符
def art4_2_4_1 : Clause :=
  clause 6974 "4.2.4(1)" "ef0cdfa819551096" [
    express .user .ban .provider [.«标题夸张且严重不符»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«标题夸张且严重不符»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(2) · 炒作丑闻劣迹
def art4_2_4_2 : Clause :=
  clause 6996 "4.2.4(2)" "87aef7457b81753f" [
    express .user .ban .provider [.«炒作丑闻劣迹»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«炒作丑闻劣迹»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(3) · 不当评述灾害事故
def art4_2_4_3 : Clause :=
  clause 7013 "4.2.4(3)" "8f34df42c9bdaa50" [
    express .user .ban .provider [.«不当评述灾害事故»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«不当评述灾害事故»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(4) · 性暗示
def art4_2_4_4 : Clause :=
  clause 7035 "4.2.4(4)" "e7293734a0541ba3" [
    express .user .ban .provider [.«性暗示»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«性暗示»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(5) · 引起不适的惊悚内容
def art4_2_4_5 : Clause :=
  clause 7059 "4.2.4(5)" "1de85a00f3cd8548" [
    express .user .ban .provider [.«引起不适的惊悚内容»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«引起不适的惊悚内容»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(6) · 煽动歧视
def art4_2_4_6 : Clause :=
  clause 7082 "4.2.4(6)" "e90f6273f1a660da" [
    express .user .ban .provider [.«煽动歧视»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«煽动歧视»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(7) · 低俗内容
def art4_2_4_7 : Clause :=
  clause 7100 "4.2.4(7)" "d32a6f50adc3dd50" [
    express .user .ban .provider [.«低俗内容»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«低俗内容»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(8) · 可能诱导未成年人模仿
def art4_2_4_8 : Clause :=
  clause 7118 "4.2.4(8)" "c0eca72906584b8d" [
    express .user .ban .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好», .«侵害未成年人权益», .«损害未成年人身心健康»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好», .«侵害未成年人权益», .«损害未成年人身心健康»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(9) · 恐吓及网络暴力
def art4_2_4_9 : Clause :=
  clause 7182 "4.2.4(9)" "9cdb052599f061bf" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«网络暴力»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«暴力恐吓», .«威胁», .«网络暴力»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(10) · 粗俗语言和公序
def art4_2_4_10 : Clause :=
  clause 7209 "4.2.4(10)" "c93766282cf7e2a8" [
    express .user .ban .provider [.«粗俗语言», .«损害公序良俗»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«粗俗语言», .«损害公序良俗»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.4(11) · 评论语言
def art4_2_4_11 : Clause :=
  clause 7231 "4.2.4(11)" "b2122e33c327db17" [
    express .user .ban .provider [.«非常用语言评论»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«非常用语言评论»] (ways := [.resistSpread])]
    (sources := [6931])
    (needs := ["网站常用语言范围"])

-- 4.2.4(12) · 其他不良内容
def art4_2_4_12 : Clause :=
  clause 7260 "4.2.4(12)" "c0a602c4d9ede141" [
    express .user .ban .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .duty .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»] (ways := [.resistSpread])]
    (sources := [6931])

-- 4.2.5 · 危险表演总则
def art4_2_5 : Clause :=
  clause 7314 "4.2.5" "9cc47df1ea409caf" [
    express .user .ban .provider [.«高危险表演», .«危害身心表演»] (ways := [.make, .copy, .publish, .distribute])]

-- 4.2.5(1) · 暴力与自伤内容
def art4_2_5_1 : Clause :=
  clause 7360 "4.2.5(1)" "f17ad81d2353311c" [
    express .user .ban .provider [.«暴力», .«自伤»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [7314])

-- 4.2.5(2) · 危险表演与权益侵害
def art4_2_5_2 : Clause :=
  clause 7379 "4.2.5(2)" "8a79658a597df0ba" [
    express .user .ban .provider [.«危及生命健康», .«危险表演损害权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [7314])

-- 4.2.5(3) · 诱导他人冒险
def art4_2_5_3 : Clause :=
  clause 7427 "4.2.5(3)" "1edd2344e5418864" [
    express .user .ban .provider [.«诱导危险活动»]
      { required := [.«可能伤亡»] } (ways := [.make, .copy, .publish, .distribute])]
    (sources := [7314])

-- 4.2.6 · 合成内容与可识别标注
def art4_2_6 : Clause :=
  clause 7461 "4.2.6" "4ed9c1e5612ae118" [
    express .user .ban .provider [.«制作违法信息», .«发布违法信息», .«传播违法信息»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识»]
      { required := [.«新技术生成», .«非真实音视频»],
        alternatives := [.«发布», .«传播»] },
    express .user .duty .provider [.«显著标识»]
      { required := [.«可能混淆»],
        alternatives := [.«发布», .«传播»] },
    express .provider .power .user [.«添加提示标识»]
      { required := [.«发布», .«法律要求»] }]

-- 4.2.7 · 扰乱经营秩序及规避审核
def art4_2_7 : Clause :=
  clause 7665 "4.2.7" "7153ca0c577e8b67" [
    express .user .ban .provider [.«发布垃圾信息», .«发布招揽», .«发布过度营销», .«发布无关评论», .«故意规避审核», .«发布其他扰乱信息»]]

-- 4.2.8 · 观点和审核
def art4_2_8 : Clause :=
  clause 7748 "4.2.8" "aa8af488f0f4e4c1" [
    express .provider .effect .user [.«不代表平台观点政策»]
      { alternatives := [.«上传», .«发布», .«传播»] },
    express .user .liability .provider [.«独立承担内容责任»]
      { alternatives := [.«上传», .«发布», .«传播»] },
    express .provider .power .user [.«审核内容»]
      { alternatives := [.«上传», .«发布», .«传播»] },
    express .provider .disclaimer .user [.«法外附加责任»]
      { required := [.«审核»] },
    express .user .duty .provider [.«自行判断他人内容»],
    express .user .liability .provider [.«他人内容使用及依赖风险»]
      { required := [.«使用他人内容»] }]

def publication : List Clause := [
  art4_2,
  art4_2_1,
  art4_2_2,
  art4_2_3,
  art4_2_3_1,
  art4_2_3_2,
  art4_2_3_3,
  art4_2_3_4,
  art4_2_3_5,
  art4_2_3_6,
  art4_2_3_7,
  art4_2_3_8,
  art4_2_3_9,
  art4_2_3_10,
  art4_2_3_12,
  art4_2_3_13,
  art4_2_3_14,
  art4_2_4,
  art4_2_4_1,
  art4_2_4_2,
  art4_2_4_3,
  art4_2_4_4,
  art4_2_4_5,
  art4_2_4_6,
  art4_2_4_7,
  art4_2_4_8,
  art4_2_4_9,
  art4_2_4_10,
  art4_2_4_11,
  art4_2_4_12,
  art4_2_5,
  art4_2_5_1,
  art4_2_5_2,
  art4_2_5_3,
  art4_2_6,
  art4_2_7,
  art4_2_8]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
