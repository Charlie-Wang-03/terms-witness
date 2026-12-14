import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
open Lean4Terms.Agreements

-- 5.1 · 行为要求
def art5_1 : Clause :=
  clause 4739 "5.1" "2e65681cf66749b9" []
    (reason := "行为规范标题")

-- 5.1@4750 · 总领例外
def paragraph_4750 : Clause :=
  clause 4750 "5.1@4750" "a433c1003d233554" [
    express .user .liability .provider [.«使用行为责任»]
      { required := [.«使用»] }]
    (sources := [4739])

-- 5.1.1 · 外挂干扰
def art5_1_1 : Clause :=
  clause 4820 "5.1.1" "c3ef4c1d277b8601" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具其他影响»]
      { required := [.«使用», .«未经许可工具»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750])

-- 5.1.2 · 网络安全
def art5_1_2 : Clause :=
  clause 4892 "5.1.2" "2f82815240384d80" [
    express .user .ban .provider [.«危害网络安全»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750])

-- 5.1.2(1) · 非法侵入
def art5_1_2_1 : Clause :=
  clause 4941 "5.1.2(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(2) · 提供专用入侵工具
def art5_1_2_2 : Clause :=
  clause 4978 "5.1.2(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供专用入侵工具», .«提供专用干扰工具», .«提供专用窃取工具»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(3) · 技术支持
def art5_1_2_3 : Clause :=
  clause 5031 "5.1.2(3)" "57996a4b04f7ff35" [
    express .user .ban .provider [.«技术支持», .«广告推广», .«支付结算», .«提供其他帮助»]
      { required := [.«使用», .«明知他人危害网络安全»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(4) · 使用未经许可数据
def art5_1_2_4 : Clause :=
  clause 5074 "5.1.2(4)" "6b2c0792b4584730" [
    express .user .ban .provider [.«使用未经许可数据», .«进入未许可服务器», .«进入未许可账号»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(5) · 删除存储信息
def art5_1_2_5 : Clause :=
  clause 5102 "5.1.2(5)" "44c7c8b5c5653c57" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«使用», .«擅入公共网络或他人系统»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(6) · 企图探测弱点
def art5_1_2_6 : Clause :=
  clause 5142 "5.1.2(6)" "6644af1c879565c1" [
    express .user .ban .provider [.«企图探测弱点», .«企图扫描弱点», .«企图测试弱点», .«实施其他网络破坏»]
      { required := [.«使用»],
        excluded := [.«另有探测许可», .«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(7) · 企图干涉运行
def art5_1_2_7 : Clause :=
  clause 5190 "5.1.2(7)" "bd07291c833619e1" [
    express .user .ban .provider [.«企图干涉运行», .«企图破坏运行», .«故意传播恶意程序», .«故意传播病毒», .«其他干扰信息服务»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(8) · 伪造全部或部分包名称
def art5_1_2_8 : Clause :=
  clause 5249 "5.1.2(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造全部或部分包名称»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(9) · 反向工程
def art5_1_2_9 : Clause :=
  clause 5272 "5.1.2(9)" "4e2e3eb982ec0e3f" [
    express .user .ban .provider [.«反向工程», .«反向汇编», .«编译软件», .«其他尝试发现源码»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(10) · 恶意注册
def art5_1_2_10 : Clause :=
  clause 5323 "5.1.2(10)" "192811bebe0fbc6a" [
    express .user .ban .provider [.«恶意注册», .«频繁恶意注册», .«批量恶意注册»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.2(11) · 其他违法违规违约侵权行为
def art5_1_2_11 : Clause :=
  clause 5365 "5.1.2(11)" "49595c0cce1f281c" [
    express .user .ban .provider [.«其他违法违规违约侵权行为»]
      { required := [.«使用»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4750, 4892])

-- 5.1.3 · 行为处置
def art5_1_3 : Clause :=
  clause 5403 "5.1.3" "c5e4dcfc9ad0772d" [
    express .provider .power .user [.«自行判断处理», .«不事先通知终止服务», .«追究法律责任»]
      { alternatives := [.«有理由认为违反行为约定», .«有理由认为可能违反行为约定»] }]
    (sources := [4750])

-- 5.2 · 信息规范
def art5_2 : Clause :=
  clause 5481 "5.2" "0a3da25ed356dc43" []
    (reason := "发布规则标题")

-- 5.2.1 · 登录发布
def art5_2_1 : Clause :=
  clause 5492 "5.2.1" "9e69a35de55e751b" [
    express .user .permission .provider [.«发布信息», .«互动交流», .«评论»]
      { required := [.«已登录»] },
    express .provider .effect .user [.«展示关注和粉丝信息»]
      { required := [.«形成关注粉丝关系»] }]

-- 5.2.2 · 来源标注
def art5_2_2 : Clause :=
  clause 5574 "5.2.2" "02fb5363a5d60dba" [
    express .provider .effort .user [.«促进优质交流», .«加强安全管理», .«完善自律»],
    express .provider .duty .user [.«履行社会责任», .«遵守法律法规», .«尊重公民权益», .«尊重公序良俗»],
    express .user .duty .provider [.«准确标注来源»]
      { required := [.«发布»],
        alternatives := [.«国内外时事», .«公共政策», .«社会事件», .«人工智能生成内容», .«其他要求标源内容»] }]

-- 5.2.3 · 内容底线
def art5_2_3 : Clause :=
  clause 5761 "5.2.3" "594e2bdc782c700e" [
    express .user .duty .provider [.«法律合规», .«遵守社会主义制度», .«维护国家利益», .«尊重公民权益», .«遵守公共秩序», .«维护道德风尚», .«确保信息真实»]
      { alternatives := [.«制作», .«评论», .«上传», .«发布», .«传播»] },
    express .provider .power .user [.«立即处置»]
      { required := [.«违反七条底线»] }]

-- 5.2.3(1) · 反对宪法基本原则
def art5_2_3_1 : Clause :=
  clause 5882 "5.2.3(1)" "1b2a6ce5c30141c4" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(2) · 危害国家安全
def art5_2_3_2 : Clause :=
  clause 5900 "5.2.3(2)" "82b8d5fcb725c75d" [
    express .user .ban .provider [.«危害国家安全», .«泄露国家秘密», .«颠覆政权», .«破坏统一»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(3) · 损害国家荣誉利益
def art5_2_3_3 : Clause :=
  clause 5933 "5.2.3(3)" "521198a1d3e86aae" [
    express .user .ban .provider [.«损害国家荣誉利益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(4) · 歪曲丑化亵渎否定英烈事迹精神
def art5_2_3_4 : Clause :=
  clause 5948 "5.2.3(4)" "3642e9319d00876d" [
    express .user .ban .provider [.«歪曲丑化亵渎否定英烈事迹精神», .«侵害英烈人格权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(5) · 宣扬恐怖主义或极端主义
def art5_2_3_5 : Clause :=
  clause 6005 "5.2.3(5)" "771180e53520e6f2" [
    express .user .ban .provider [.«宣扬恐怖主义或极端主义», .«煽动恐怖或极端活动»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(6) · 煽动民族仇恨歧视
def art5_2_3_6 : Clause :=
  clause 6039 "5.2.3(6)" "8a865b8297d0e4f9" [
    express .user .ban .provider [.«煽动民族仇恨歧视», .«破坏民族团结»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(7) · 破坏宗教政策
def art5_2_3_7 : Clause :=
  clause 6063 "5.2.3(7)" "c65db3a8e137f72c" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教迷信»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(8) · 散谣扰乱经济社会秩序
def art5_2_3_8 : Clause :=
  clause 6087 "5.2.3(8)" "ecadbe4bf59cceec" [
    express .user .ban .provider [.«散谣扰乱经济社会秩序»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(9) · 淫秽色情
def art5_2_3_9 : Clause :=
  clause 6109 "5.2.3(9)" "3e830c1b30b845d5" [
    express .user .ban .provider [.«淫秽色情», .«赌博», .«暴力凶杀恐怖», .«教唆犯罪»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(10) · 侮辱诽谤
def art5_2_3_10 : Clause :=
  clause 6140 "5.2.3(10)" "8a5353bfb8767cd0" [
    express .user .ban .provider [.«侮辱诽谤», .«侵害名誉隐私等权益»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(11) · 违法商业广告
def art5_2_3_11 : Clause :=
  clause 6172 "5.2.3(11)" "52231192b49d3b5c" [
    express .user .ban .provider [.«违法商业广告»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.3(12) · 其他法律行政法规禁止内容
def art5_2_3_12 : Clause :=
  clause 6196 "5.2.3(12)" "b6d318776181f61a" [
    express .user .ban .provider [.«其他法律行政法规禁止内容»] (ways := [.make, .copy, .publish, .distribute])]
    (sources := [5761])

-- 5.2.4 · 不良信息
def art5_2_4 : Clause :=
  clause 6216 "5.2.4" "ba4211681698ffc7" []
    (reason := "下列各项分开记录禁止制作复制发布和主动抵制传播")

-- 5.2.4(1) · 夸张标题严重不符
def art5_2_4_1 : Clause :=
  clause 6256 "5.2.4(1)" "84b1dac153a22414" [
    express .user .ban .provider [.«夸张标题严重不符»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«夸张标题严重不符»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(2) · 炒作绯闻丑闻劣迹
def art5_2_4_2 : Clause :=
  clause 6278 "5.2.4(2)" "592c6ea11dfff5e5" [
    express .user .ban .provider [.«炒作绯闻丑闻劣迹»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«炒作绯闻丑闻劣迹»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(3) · 不当评述灾难
def art5_2_4_3 : Clause :=
  clause 6295 "5.2.4(3)" "6567d1c44dcee6d6" [
    express .user .ban .provider [.«不当评述灾难»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«不当评述灾难»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(4) · 性暗示挑逗
def art5_2_4_4 : Clause :=
  clause 6317 "5.2.4(4)" "3925e0f6884bcbe8" [
    express .user .ban .provider [.«性暗示挑逗»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«性暗示挑逗»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(5) · 令人不适的血腥惊悚残忍
def art5_2_4_5 : Clause :=
  clause 6341 "5.2.4(5)" "fc98e3f52b9885c0" [
    express .user .ban .provider [.«令人不适的血腥惊悚残忍»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«令人不适的血腥惊悚残忍»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(6) · 煽动群体地域歧视
def art5_2_4_6 : Clause :=
  clause 6364 "5.2.4(6)" "1bbacc40b5d6b000" [
    express .user .ban .provider [.«煽动群体地域歧视»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«煽动群体地域歧视»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(7) · 宣扬低俗庸俗媚俗
def art5_2_4_7 : Clause :=
  clause 6382 "5.2.4(7)" "1983741db3482ca8" [
    express .user .ban .provider [.«宣扬低俗庸俗媚俗»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«宣扬低俗庸俗媚俗»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(8) · 诱导未成年人不当模仿或嗜好
def art5_2_4_8 : Clause :=
  clause 6400 "5.2.4(8)" "d750902b8567874e" [
    express .user .ban .provider [.«诱导未成年人不当模仿或嗜好»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«诱导未成年人不当模仿或嗜好»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(9) · 暴力恐吓威胁
def art5_2_4_9 : Clause :=
  clause 6442 "5.2.4(9)" "6648123e49f0c5b6" [
    express .user .ban .provider [.«暴力恐吓威胁», .«网络暴力»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«暴力恐吓威胁», .«网络暴力»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(10) · 污言秽语损害公序良俗
def art5_2_4_10 : Clause :=
  clause 6469 "5.2.4(10)" "8a0c9e8aeb41ed91" [
    express .user .ban .provider [.«污言秽语损害公序良俗»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«污言秽语损害公序良俗»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.2.4(11) · 其他违法违政策悖公序良俗或可能干扰运营
def art5_2_4_11 : Clause :=
  clause 6491 "5.2.4(11)" "62325dc9dda66fc5" [
    express .user .ban .provider [.«其他违法违政策悖公序良俗或可能干扰运营»] (ways := [.make, .copy, .publish]),
    express .user .duty .provider [.«其他违法违政策悖公序良俗或可能干扰运营»] (ways := [.resistSpread])]
    (sources := [6216])

-- 5.3 · 投诉举报
def art5_3 : Clause :=
  clause 6539 "5.3" "2018cd6e2e2c35e5" []
    (reason := "救济标题")

-- 5.3.1 · 投诉
def art5_3_1 : Clause :=
  clause 6549 "5.3.1" "e8c764a897404a53" []
    (reason := "投诉子标题")

-- 5.3.1@6558 · 投诉与申诉
def paragraph_6558 : Clause :=
  clause 6558 "5.3.1@6558" "2dd9208cdc3fdf48" [
    express .user .permission .provider [.«端内或官网投诉»]
      { required := [.«发现自身权利受侵害»] },
    express .user .duty .provider [.«提供权利证据»]
      { required := [.«侵权投诉»] },
    express .provider .duty .user [.«依法及时处理投诉»]
      { required := [.«收到侵权投诉»] },
    express .user .duty .provider [.«依指引申诉», .«提交不侵权声明», .«提供权利证据»]
      { required := [.«发布内容被投诉», .«投诉已处理», .«不认可处理结果»] },
    express .provider .duty .user [.«依法及时处理申诉»]
      { required := [.«收到申诉»] }]
    (sources := [6549])
    (needs := ["侵权投诉指引"])

-- 5.3.2 · 举报
def art5_3_2 : Clause :=
  clause 6820 "5.3.2" "8854524d8ffd44e0" []
    (reason := "举报子标题")

-- 5.3.2@6829 · 举报处理
def paragraph_6829 : Clause :=
  clause 6829 "5.3.2@6829" "19d371a95c0d1a2c" [
    express .provider .duty .user [.«设立公众举报平台»],
    express .user .permission .provider [.«按公示制度举报»]
      { alternatives := [.«违法违规行为», .«违法传播», .«违法有害信息»] },
    express .provider .duty .user [.«及时受理举报», .«及时处理举报»]
      { required := [.«收到举报»] }]
    (sources := [6820])
    (needs := ["举报制度"])

def conduct : List Clause := [
  art5_1,
  paragraph_4750,
  art5_1_1,
  art5_1_2,
  art5_1_2_1,
  art5_1_2_2,
  art5_1_2_3,
  art5_1_2_4,
  art5_1_2_5,
  art5_1_2_6,
  art5_1_2_7,
  art5_1_2_8,
  art5_1_2_9,
  art5_1_2_10,
  art5_1_2_11,
  art5_1_3,
  art5_2,
  art5_2_1,
  art5_2_2,
  art5_2_3,
  art5_2_3_1,
  art5_2_3_2,
  art5_2_3_3,
  art5_2_3_4,
  art5_2_3_5,
  art5_2_3_6,
  art5_2_3_7,
  art5_2_3_8,
  art5_2_3_9,
  art5_2_3_10,
  art5_2_3_11,
  art5_2_3_12,
  art5_2_4,
  art5_2_4_1,
  art5_2_4_2,
  art5_2_4_3,
  art5_2_4_4,
  art5_2_4_5,
  art5_2_4_6,
  art5_2_4_7,
  art5_2_4_8,
  art5_2_4_9,
  art5_2_4_10,
  art5_2_4_11,
  art5_3,
  art5_3_1,
  paragraph_6558,
  art5_3_2,
  paragraph_6829]

end Lean4Terms.Corporations.ByteDance.Toutiao.CN.UserAgreement.Observed20261213H25eb4da4
