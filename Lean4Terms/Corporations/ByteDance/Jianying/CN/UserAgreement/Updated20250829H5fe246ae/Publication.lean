import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 4.1 · 制作内容
def art4_1 : Clause :=
  clause 4368 "4.1" "bbbf4dc5a0d6014a" [
    express .user .permission .provider [.«制作内容», .«发布内容»]
      { required := [.«已实名»] },
    express .user .duty .provider [.«确保合法»]
      { required := [.«发布内容»] },
    express .user .duty .provider [.«标注准确来源»]
      { required := [.«发布时政等信息»] }]

-- 4.2 · 违法内容行为范围由各项继承
def art4_2 : Clause :=
  clause 4506 "4.2" "aefe28560ae9f554" []
    (reason := "违法内容行为范围由各项继承")

-- 4.2(1) · 违背宪制原则
def art4_2_1 : Clause :=
  clause 4534 "4.2(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«违背宪制原则»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(2) · 危害国家安全
def art4_2_2 : Clause :=
  clause 4551 "4.2(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国家安全», .«泄密», .«颠覆政权», .«破坏统一»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(3) · 损害国家荣誉利益
def art4_2_3 : Clause :=
  clause 4584 "4.2(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(4) · 歪曲英烈事迹
def art4_2_4 : Clause :=
  clause 4599 "4.2(4)" "3642e9319d00876d" [
    express .user .ban .provider [.«歪曲英烈事迹», .«侵犯英烈权益»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(5) · 宣扬恐怖主义
def art4_2_5 : Clause :=
  clause 4656 "4.2(5)" "771180e53520e6f2" [
    express .user .ban .provider [.«宣扬恐怖主义», .«宣扬极端主义», .«煽动恐怖或极端行为»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(6) · 民族仇恨
def art4_2_6 : Clause :=
  clause 4690 "4.2(6)" "d572db0553bc3905" [
    express .user .ban .provider [.«民族仇恨», .«民族歧视», .«破坏民族团结»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(7) · 破坏宗教政策
def art4_2_7 : Clause :=
  clause 4714 "4.2(7)" "c65db3a8e137f72c" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教», .«宣扬迷信»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(8) · 扰乱秩序的谣言或虚假信息
def art4_2_8 : Clause :=
  clause 4738 "4.2(8)" "a5d0241dc79869d7" [
    express .user .ban .provider [.«扰乱秩序的谣言或虚假信息»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(9) · 淫秽
def art4_2_9 : Clause :=
  clause 4775 "4.2(9)" "59c7212cb65087cf" [
    express .user .ban .provider [.«淫秽», .«色情», .«赌博», .«暴力», .«凶杀», .«恐怖», .«教唆犯罪»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(10) · 侮辱
def art4_2_10 : Clause :=
  clause 4809 "4.2(10)" "d26fe40254b054f5" [
    express .user .ban .provider [.«侮辱», .«诽谤», .«侵犯名誉», .«侵犯隐私», .«侵犯肖像», .«侵犯知识产权», .«侵犯他人权益»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(11) · 违法商业广告
def art4_2_11 : Clause :=
  clause 4852 "4.2(11)" "52231192b49d3b5c" [
    express .user .ban .provider [.«违法商业广告»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.2(12) · 法律行政法规禁止内容
def art4_2_12 : Clause :=
  clause 4876 "4.2(12)" "b6d318776181f61a" [
    express .user .ban .provider [.«法律行政法规禁止内容»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [4506])

-- 4.3 · 不良内容行为范围与抵制要求由各项继承
def art4_3 : Clause :=
  clause 4896 "4.3" "19c904a6a796ae02" []
    (reason := "不良内容行为范围与抵制要求由各项继承")

-- 4.3(1) · 标题夸张且严重不符
def art4_3_1 : Clause :=
  clause 4934 "4.3(1)" "84b1dac153a22414" [
    express .user .ban .provider [.«标题夸张且严重不符»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«标题夸张且严重不符»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(2) · 炒作丑闻劣迹
def art4_3_2 : Clause :=
  clause 4956 "4.3(2)" "592c6ea11dfff5e5" [
    express .user .ban .provider [.«炒作丑闻劣迹»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«炒作丑闻劣迹»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(3) · 不当评述灾害事故
def art4_3_3 : Clause :=
  clause 4973 "4.3(3)" "6567d1c44dcee6d6" [
    express .user .ban .provider [.«不当评述灾害事故»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«不当评述灾害事故»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(4) · 性暗示
def art4_3_4 : Clause :=
  clause 4995 "4.3(4)" "3925e0f6884bcbe8" [
    express .user .ban .provider [.«性暗示»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«性暗示»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(5) · 引起不适的惊悚内容
def art4_3_5 : Clause :=
  clause 5019 "4.3(5)" "fc98e3f52b9885c0" [
    express .user .ban .provider [.«引起不适的惊悚内容»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«引起不适的惊悚内容»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(6) · 煽动歧视
def art4_3_6 : Clause :=
  clause 5042 "4.3(6)" "1bbacc40b5d6b000" [
    express .user .ban .provider [.«煽动歧视»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«煽动歧视»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(7) · 低俗内容
def art4_3_7 : Clause :=
  clause 5060 "4.3(7)" "1983741db3482ca8" [
    express .user .ban .provider [.«低俗内容»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«低俗内容»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(8) · 诱导未成年人不安全模仿
def art4_3_8 : Clause :=
  clause 5078 "4.3(8)" "d750902b8567874e" [
    express .user .ban .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«诱导未成年人不安全模仿», .«诱导不良嗜好»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(9) · 暴力恐吓
def art4_3_9 : Clause :=
  clause 5120 "4.3(9)" "6648123e49f0c5b6" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«网络暴力»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«暴力恐吓», .«威胁», .«网络暴力»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(10) · 粗俗语言
def art4_3_10 : Clause :=
  clause 5147 "4.3(10)" "8a0c9e8aeb41ed91" [
    express .user .ban .provider [.«粗俗语言», .«损害公序良俗»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«粗俗语言», .«损害公序良俗»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.3(11) · 其他违法
def art4_3_11 : Clause :=
  clause 5169 "4.3(11)" "70d8b4f9bd6c6f2e" [
    express .user .ban .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»]
      (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«可能干扰运营», .«侵犯他人权益»]
      (ways := [.resistSpread])]
    (sources := [4896])

-- 4.4 · 高危险表演
def art4_4 : Clause :=
  clause 5223 "4.4" "9e123d59cbf26def" [
    express .user .ban .provider [.«高危险表演», .«危害身心表演»]
      (ways := [.make, .copy, .publish, .distribute])]

-- 4.4(1) · 暴力
def art4_4_1 : Clause :=
  clause 5267 "4.4(1)" "ef3ca9d527eba68a" [
    express .user .ban .provider [.«暴力», .«自伤»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5223])

-- 4.4(2) · 危及生命健康
def art4_4_2 : Clause :=
  clause 5286 "4.4(2)" "97ebf332544c7b8f" [
    express .user .ban .provider [.«危及生命健康», .«危险表演损害权益»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5223])

-- 4.4(3) · 诱导危险活动
def art4_4_3 : Clause :=
  clause 5334 "4.4(3)" "ef1f314f5aae864f" [
    express .user .ban .provider [.«诱导危险活动»]
      (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5223])

-- 4.5 · 发布垃圾信息
def art4_5 : Clause :=
  clause 5368 "4.5" "54ba1ecaa5ec2b1e" [
    express .user .ban .provider [.«发布垃圾信息», .«发布招揽», .«发布过度营销», .«发布无关评论», .«故意规避审核»]]

-- 4.6 · 无预警处置
def art4_6 : Clause :=
  clause 5449 "4.6" "931c16ede0d78da0" [
    express .provider .power .user [.«无预警处置», .«终止部分服务», .«终止服务», .«依法追责»]
      { required := [.«合理认为违规或可能违规»] }]
    (needs := ["社区公约", "其他规则"])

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
    art4_6]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
