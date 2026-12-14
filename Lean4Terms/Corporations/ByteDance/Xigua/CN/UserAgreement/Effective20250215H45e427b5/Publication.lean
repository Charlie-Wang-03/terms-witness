import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
open Lean4Terms.Agreements

-- 4.1 · 实名与信息来源
def art4_1 : Clause :=
  clause 4018 "4.1" "36d9f1536bd44320" [
    express .provider .effort .user [.«文明交流»],
    express .user .permission .provider [.«制作内容», .«发布内容»]
      { required := [.«完成实名»] },
    express .user .duty .provider [.«确保合法»]
      { required := [.«发布»] },
    express .user .duty .provider [.«标注准确来源»]
      { required := [.«发布», .«涉及时事政策社会事件»] }]

-- 4.2 · 违法内容总则
def art4_2 : Clause :=
  clause 4160 "4.2" "aefe28560ae9f554" []
    (reason := "禁止制作复制发布传播的共用引导语")

-- 4.2(1) · 宪制基本原则
def art4_2_1 : Clause :=
  clause 4188 "4.2(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«违背宪制原则»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(2) · 国家安全和保密
def art4_2_2 : Clause :=
  clause 4205 "4.2(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国家安全», .«泄密», .«颠覆政权», .«破坏统一»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(3) · 国家荣誉
def art4_2_3 : Clause :=
  clause 4238 "4.2(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(4) · 英烈权益侵害
def art4_2_4 : Clause :=
  clause 4253 "4.2(4)" "3642e9319d00876d" [
    express .user .ban .provider [.«歪曲英烈事迹», .«侵犯英烈权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(5) · 恐怖与极端宣传
def art4_2_5 : Clause :=
  clause 4310 "4.2(5)" "771180e53520e6f2" [
    express .user .ban .provider [.«宣扬恐怖主义», .«宣扬极端主义», .«煽动恐怖或极端行为»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(6) · 民族仇恨和歧视
def art4_2_6 : Clause :=
  clause 4344 "4.2(6)" "d572db0553bc3905" [
    express .user .ban .provider [.«民族仇恨», .«民族歧视», .«破坏民族团结»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(7) · 宗教政策相关限制
def art4_2_7 : Clause :=
  clause 4368 "4.2(7)" "c65db3a8e137f72c" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教», .«宣扬迷信»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(8) · 谣言和社会秩序
def art4_2_8 : Clause :=
  clause 4392 "4.2(8)" "a5d0241dc79869d7" [
    express .user .ban .provider [.«扰乱秩序的谣言或虚假信息»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(9) · 色情赌博暴力等内容
def art4_2_9 : Clause :=
  clause 4429 "4.2(9)" "59c7212cb65087cf" [
    express .user .ban .provider [.«淫秽», .«色情», .«赌博», .«暴力», .«凶杀», .«恐怖», .«教唆犯罪»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(10) · 侵害名誉等合法权益
def art4_2_10 : Clause :=
  clause 4463 "4.2(10)" "d26fe40254b054f5" [
    express .user .ban .provider [.«侮辱», .«诽谤», .«侵犯名誉», .«侵犯隐私», .«侵犯肖像», .«侵犯知识产权», .«侵犯他人权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(11) · 违法商业广告
def art4_2_11 : Clause :=
  clause 4506 "4.2(11)" "52231192b49d3b5c" [
    express .user .ban .provider [.«违法商业广告»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.2(12) · 其他法定禁止信息
def art4_2_12 : Clause :=
  clause 4530 "4.2(12)" "b6d318776181f61a" [
    express .user .ban .provider [.«法律行政法规禁止内容»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4160])

-- 4.3 · 不良内容总则
def art4_3 : Clause :=
  clause 4550 "4.3" "2255edaec4881d18" []
    (reason := "下列各项含删除及传播禁令和主动抵制义务")

-- 4.3(1) · 标题和内容严重不符
def art4_3_1 : Clause :=
  clause 4594 "4.3(1)" "84b1dac153a22414" [
    express .user .ban .provider [.«标题夸张且严重不符»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«标题夸张且严重不符»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(2) · 炒作丑闻劣迹
def art4_3_2 : Clause :=
  clause 4616 "4.3(2)" "592c6ea11dfff5e5" [
    express .user .ban .provider [.«炒作丑闻劣迹»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«炒作丑闻劣迹»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(3) · 不当评述灾害事故
def art4_3_3 : Clause :=
  clause 4633 "4.3(3)" "6567d1c44dcee6d6" [
    express .user .ban .provider [.«不当评述灾害事故»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«不当评述灾害事故»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(4) · 性暗示
def art4_3_4 : Clause :=
  clause 4655 "4.3(4)" "3925e0f6884bcbe8" [
    express .user .ban .provider [.«性暗示»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«性暗示»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(5) · 引起不适的惊悚内容
def art4_3_5 : Clause :=
  clause 4679 "4.3(5)" "fc98e3f52b9885c0" [
    express .user .ban .provider [.«引起不适的惊悚内容»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«引起不适的惊悚内容»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(6) · 煽动歧视
def art4_3_6 : Clause :=
  clause 4702 "4.3(6)" "1bbacc40b5d6b000" [
    express .user .ban .provider [.«煽动歧视»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«煽动歧视»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(7) · 低俗内容
def art4_3_7 : Clause :=
  clause 4720 "4.3(7)" "1983741db3482ca8" [
    express .user .ban .provider [.«低俗内容»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«低俗内容»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(8) · 可能诱导未成年人模仿
def art4_3_8 : Clause :=
  clause 4738 "4.3(8)" "d750902b8567874e" [
    express .user .ban .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(9) · 恐吓及网络暴力
def art4_3_9 : Clause :=
  clause 4780 "4.3(9)" "6648123e49f0c5b6" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«网络暴力»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«暴力恐吓», .«威胁», .«网络暴力»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(10) · 粗俗语言和公序
def art4_3_10 : Clause :=
  clause 4807 "4.3(10)" "8a0c9e8aeb41ed91" [
    express .user .ban .provider [.«粗俗语言», .«损害公序良俗»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«粗俗语言», .«损害公序良俗»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.3(11) · 其他不良内容
def art4_3_11 : Clause :=
  clause 4829 "4.3(11)" "70d8b4f9bd6c6f2e" [
    express .user .ban .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»] (ways := [.make, .copy, .publish, .erase, .distribute]),
    express .user .duty .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»] (ways := [.resistSpread])]
    (sources := [4550])

-- 4.4 · 危险表演总则
def art4_4 : Clause :=
  clause 4883 "4.4" "9e123d59cbf26def" [
    express .user .ban .provider [.«高危险表演», .«危害身心表演»] (ways := [.make, .copy, .publish, .distribute])]

-- 4.4(1) · 暴力与自伤内容
def art4_4_1 : Clause :=
  clause 4927 "4.4(1)" "ef3ca9d527eba68a" [
    express .user .ban .provider [.«暴力», .«自伤»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4883])

-- 4.4(2) · 危险表演与权益侵害
def art4_4_2 : Clause :=
  clause 4946 "4.4(2)" "bb1fc4bc7d72eccf" [
    express .user .ban .provider [.«危及生命健康», .«危险表演损害权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4883])

-- 4.4(3) · 诱导他人冒险
def art4_4_3 : Clause :=
  clause 4994 "4.4(3)" "ef1f314f5aae864f" [
    express .user .ban .provider [.«诱导危险活动»]
      { required := [.«可能伤亡»] } (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4883])

-- 4.5 · 合成标识
def art4_5 : Clause :=
  clause 5028 "4.5" "2e3565dcd99a9a94" [
    express .user .ban .provider [.«制作虚假新闻», .«发布虚假新闻», .«传播虚假新闻»]
      { required := [.«新技术生成»] },
    express .user .duty .provider [.«显著标识»]
      { required := [.«新技术生成», .«非真实音视频»],
        alternatives := [.«发布», .«传播»] },
    express .user .duty .provider [.«显著标识»]
      { required := [.«可能混淆»],
        alternatives := [.«发布», .«传播»] }]

-- 4.6 · 扰乱经营秩序及规避审核
def art4_6 : Clause :=
  clause 5154 "4.6" "eaa584738e6e00c3" [
    express .user .ban .provider [.«发布垃圾信息», .«发布招揽», .«发布过度营销», .«发布无关评论», .«故意规避审核», .«发布其他扰乱信息»]]

-- 4.7 · 处置条件
def art4_7 : Clause :=
  clause 5235 "4.7" "509981cae90940b8" [
    express .provider .power .user [.«无预警处置», .«终止部分服务», .«终止服务», .«依法追责»]
      { alternatives := [.«有理由认为违规», .«有理由认为很可能违规»] }]
    (needs := ["社区规范", "西瓜创作百科公告"])

def publication : List Clause := [
  art4_1,
  art4_2,
  art4_2_1,
  art4_2_2,
  art4_2_3,
  art4_2_4,
  art4_2_5,
  art4_2_6,
  art4_2_7,
  art4_2_8,
  art4_2_9,
  art4_2_10,
  art4_2_11,
  art4_2_12,
  art4_3,
  art4_3_1,
  art4_3_2,
  art4_3_3,
  art4_3_4,
  art4_3_5,
  art4_3_6,
  art4_3_7,
  art4_3_8,
  art4_3_9,
  art4_3_10,
  art4_3_11,
  art4_4,
  art4_4_1,
  art4_4_2,
  art4_4_3,
  art4_5,
  art4_6,
  art4_7]

end Lean4Terms.Corporations.ByteDance.Xigua.CN.UserAgreement.Effective20250215H45e427b5
