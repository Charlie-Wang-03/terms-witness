import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978

open Lean4Terms.Agreements

-- 协议 · 协议名称
def paragraph_22 : Clause :=
  clause 22 "@22" "d5afec23149d4f48" [] (reason := "协议名称")

-- 问候 · 欢迎语
def paragraph_27 : Clause :=
  clause 27 "@27" "90cbe3f05bf073b6" [] (reason := "欢迎语")

-- 进入 · 入口接受管理与拒绝退出并存
def paragraph_37 : Clause :=
  clause 37 "@37" "5076292f4863b3f2" [
    express .user .advice .provider [.«仔细阅读»],
    express .user .permission .provider [.«选择不进入»] { required := [.«对任一条有异议»] },
    express .user .effect .provider [.«同意遵守全部规定及统一管理»] { required := [.«进入贴吧»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意»] }]

-- 附加 · 使用相应服务才并入产品要求
def paragraph_194 : Clause :=
  clause 194 "@194" "6880bb5ba3b14b34" [
    express .provider .duty .user [.«随服务提供附加条款»] { required := [.«存在附加条款»] },
    express .parties .effect .provider [.«纳入附加条款»] { required := [.«存在附加条款», .«使用对应服务»] }] (needs := ["附加条款及产品要求"])

-- 修订 · 公布替代与继续用接受分开
def paragraph_280 : Clause :=
  clause 280 "@280" "00ca43e259c8132b" [
    express .provider .effect .user [.«新版即代旧版»] { required := [.«公布新版»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«继续使用»] }]

-- 监护 · 阅读陪同和使用或供信前同意
def paragraph_400 : Clause :=
  clause 400 "@400" "1a839a163b581b97" [
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .minor .duty .provider [.«事先征得监护人同意»] { required := [.«未满十八岁»], alternatives := [.«使用», .«提供信息»] }]

-- 总则 · 章标题
def paragraph_464 : Clause :=
  clause 464 "第一条" "32afaf41c6da7263" [] (reason := "章标题")

-- 商标 · 限两个注册商标
def paragraph_471 : Clause :=
  clause 471 "1.1" "4fdafddad1694b50" [
    express .anyone .ban .provider [.«使用百度或贴吧商标»] { excluded := [.«获百度许可»] }]

-- 平台 · 存储空间及讨论交流平台的定义
def paragraph_518 : Clause :=
  clause 518 "1.2" "3c931fe565713f45" [] (reason := "存储空间及讨论交流平台的定义")

-- 同步 · 仅贴吧帖子向应用分发，任一端操作改另一端，处分需判定
def paragraph_559 : Clause :=
  clause 559 "1.3" "b3c22d7e2be761b9" [
    express .provider .effect .user [.«同步分发至百度应用»] { required := [.«贴吧发帖»] },
    express .provider .effect .user [.«跨端同步发删帖»] { alternatives := [.«贴吧发帖», .«贴吧删帖», .«应用发帖», .«应用删帖»] },
    express .user .duty .provider [.«同时遵守百度应用用户规范»],
    express .provider .power .user [.«贴吧处置», .«百度应用处置»] { alternatives := [.«贴吧判违规», .«应用判违规»] }] (needs := ["百度移动应用软件服务协议（贴吧链接指向agreement_harmony.html，不能直接绑定BP）"])

-- 归属 · 所有经营管理三权归百度
def paragraph_710 : Clause :=
  clause 710 "1.4" "96ff8aea5eda748c" [
    express .provider .effect .user [.«产品所有经营管理权归百度»]]

-- 解释 · 限法律允许范围
def paragraph_737 : Clause :=
  clause 737 "1.5" "f73df4c458840cbf" [
    express .provider .power .user [.«解释本协议»] { required := [.«法律允许»] }]

-- 用户 · 章标题
def paragraph_765 : Clause :=
  clause 765 "第二条" "dc48b16d4567e271" [] (reason := "章标题")

-- 范围 · 注册者和浏览者均在内
def paragraph_781 : Clause :=
  clause 781 "2.1" "2b0da518af89d13b" [
    express .user .effect .provider [.«属贴吧用户»] { alternatives := [.«注册用户», .«浏览用户»] }]

-- 表达 · 表达权限仍受行为规范约束
def paragraph_816 : Clause :=
  clause 816 "2.2" "4ada7e7f07a42457" [
    express .user .permission .provider [.«自由发表言论»]]

-- 规范 · 兜底条款与列举并行，法律另核
def paragraph_833 : Clause :=
  clause 833 "2.3" "25ba86c65eb33273" [
    express .user .ban .provider [.«违反法律及平台政策», .«违法或不正当活动»]] (needs := ["适用法律法规", "贴吧平台政策"])

-- 宪法 · 言行限制
def paragraph_1024 : Clause :=
  clause 1024 "2.3.1" "4ed00fc410686ca9" [
    express .user .ban .provider [.«反对宪法基本原则»]] (sources := [833])

-- 安全 · 言行限制
def paragraph_1045 : Clause :=
  clause 1045 "2.3.2" "0f7fd6b736b3dd95" [
    express .user .ban .provider [.«危害国安泄密颠覆或破坏统一»]] (sources := [833])

-- 荣誉 · 言行限制
def paragraph_1081 : Clause :=
  clause 1081 "2.3.3" "465ef9a00eba3e26" [
    express .user .ban .provider [.«损害国家荣誉利益»]] (sources := [833])

-- 民族 · 言行限制
def paragraph_1099 : Clause :=
  clause 1099 "2.3.4" "4b60088472d55e3e" [
    express .user .ban .provider [.«煽动民族仇恨歧视或破坏团结»]] (sources := [833])

-- 宗教 · 言行限制
def paragraph_1126 : Clause :=
  clause 1126 "2.3.5" "a5024838e32168b7" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»]] (sources := [833])

-- 秩序 · 言行限制
def paragraph_1153 : Clause :=
  clause 1153 "2.3.6" "a2288afdb3a4cb37" [
    express .user .ban .provider [.«散谣扰乱秩序破坏稳定»]] (sources := [833])

-- 不法 · 言行限制
def paragraph_1180 : Clause :=
  clause 1180 "2.3.7" "bb119f4357478eb2" [
    express .user .ban .provider [.«传播淫秽色情赌博暴恐凶杀或教唆犯罪»]] (sources := [833])

-- 名誉 · 言行限制
def paragraph_1214 : Clause :=
  clause 1214 "2.3.8" "a3282d9a100c6ccf" [
    express .user .ban .otherUser [.«侮辱诽谤侵害权益»]] (sources := [833])

-- 聚集 · 言行限制
def paragraph_1240 : Clause :=
  clause 1240 "2.3.9" "ef577826e114faa1" [
    express .user .ban .provider [.«煽动非法集会等或聚众扰序»]] (sources := [833])

-- 组织 · 言行限制
def paragraph_1273 : Clause :=
  clause 1273 "2.3.10" "5b5f5bad18c0dcad" [
    express .user .ban .provider [.«以非法民间组织名义活动»]] (sources := [833])

-- 有害 · 包括隐私及道德类
def paragraph_1294 : Clause :=
  clause 1294 "2.3.11" "38e3878207667158" [
    express .user .ban .provider [.«发布虚假有害胁迫侵私骚扰粗俗等内容»]] (sources := [833])

-- 权益 · 含知识产权
def paragraph_1349 : Clause :=
  clause 1349 "2.3.12" "552acc0c191d174c" [
    express .user .ban .otherUser [.«侵犯知识产权或其他合法权益»]] (sources := [833])

-- 生态 · 针对违法违规内容
def paragraph_1374 : Clause :=
  clause 1374 "2.3.13" "141711a9f5c1c348" [
    express .user .ban .provider [.«发布破坏渔业生态捕捞相关违规内容»]] (sources := [833])

-- 地图 · 含关联内容
def paragraph_1438 : Clause :=
  clause 1438 "2.3.14" "77b59e634076e003" [
    express .user .ban .provider [.«发布违规地图及关联内容»]] (sources := [833])

-- 宗教 · 限平台违法违规宗教信息及行为，非对法律独立判断
def paragraph_1484 : Clause :=
  clause 1484 "2.3.15" "ee5648a62e007c7b" [
    express .user .ban .provider [.«传播违规宗教信息或实施违规行为»]] (sources := [833])

-- 安全 · 宗教类第一项
def paragraph_1518 : Clause :=
  clause 1518 "2.3.15(1)" "890e8db33b2c5d58" [
    express .user .ban .provider [.«借宗教颠覆破坏制度团结或宣扬极端恐怖分裂狂热»]] (sources := [1484])

-- 制度 · 宗教类第二项
def paragraph_1595 : Clause :=
  clause 1595 "2.3.15(2)" "2f9b8e7657780f5b" [
    express .user .ban .provider [.«借宗教妨碍司法教育婚姻及社会管理制度»]] (sources := [1484])

-- 迷信 · 宗教类第三项
def paragraph_1627 : Clause :=
  clause 1627 "2.3.15(3)" "cf0348dfe1d3cc3b" [
    express .user .ban .provider [.«借宗教宣扬邪教迷信损害健康骗取胁取财物»]] (sources := [1484])

-- 自主 · 宗教类第四项
def paragraph_1671 : Clause :=
  clause 1671 "2.3.15(4)" "3edf79ca14851ed7" [
    express .user .ban .provider [.«违背宗教独立自主自办原则»]] (sources := [1484])

-- 和睦 · 宗教类第五项
def paragraph_1691 : Clause :=
  clause 1691 "2.3.15(5)" "f25dae6419c166f1" [
    express .user .ban .provider [.«破坏宗教内外和睦»]] (sources := [1484])

-- 歧视 · 宗教类第六项
def paragraph_1730 : Clause :=
  clause 1730 "2.3.15(6)" "0b71fec0b293f5ce" [
    express .user .ban .provider [.«歧视侮辱侵害信教或不信教者»]] (sources := [1484])

-- 便利 · 宗教类第七项
def paragraph_1770 : Clause :=
  clause 1770 "2.3.15(7)" "d95c32c683b45d0b" [
    express .user .ban .provider [.«实施或便利违法宗教活动»]] (sources := [1484])

-- 未成年 · 宗教类第八项
def paragraph_1797 : Clause :=
  clause 1797 "2.3.15(8)" "41cbe7a18c089abd" [
    express .user .ban .provider [.«诱导未成年人信教或组织强迫参与»]] (sources := [1484])

-- 商业 · 宗教类第九项
def paragraph_1829 : Clause :=
  clause 1829 "2.3.15(9)" "48a3ca9e935ab24f" [
    express .user .ban .provider [.«借宗教商业宣传经销发送所列用品出版物»]] (sources := [1484])

-- 冒充 · 宗教类第十项
def paragraph_1873 : Clause :=
  clause 1873 "2.3.15(10)" "e56171995c4d8b56" [
    express .user .ban .provider [.«冒充教职人员活动»]] (sources := [1484])

-- 传教 · 宗教类第十一项
def paragraph_1892 : Clause :=
  clause 1892 "2.3.15(11)" "dde28df62c5e2001" [
    express .user .ban .provider [.«传教»]] (sources := [1484])

-- 教育 · 含转发链接
def paragraph_1900 : Clause :=
  clause 1900 "2.3.15(12)" "9d2ecc6d4b929b05" [
    express .user .ban .provider [.«宗教培训发布转链讲经讲道»]] (sources := [1484])

-- 活动 · 宗教类第十三项
def paragraph_1934 : Clause :=
  clause 1934 "2.3.15(13)" "b06305ba41cc3478" [
    express .user .ban .provider [.«组织宗教活动»]] (sources := [1484])

-- 仪式 · 含直播及录播
def paragraph_1948 : Clause :=
  clause 1948 "2.3.15(14)" "3dad875b68cf527f" [
    express .user .ban .provider [.«直录播宗教仪式»]] (sources := [1484])

-- 设立 · 宗教类第十五项
def paragraph_1998 : Clause :=
  clause 1998 "2.3.15(15)" "d6c40e06c643d7d1" [
    express .user .ban .provider [.«成立宗教组织设立院校场所发展教徒»]] (sources := [1484])

-- 合段 · 宗教类末项、其他限制及发文守吧规分别编码
def paragraph_2029 : Clause :=
  clause 2029 "2.3.15(16)" "a19697efea39bce6" [
    express .user .ban .provider [.«借宗教募捐», .«发布其他规范禁限内容»],
    express .user .duty .provider [.«遵守本吧吧主规定»] { required := [.«发表贴吧文章»] }] (sources := [833, 1484]) (needs := ["吧主规定"])

-- 广告 · 仅指违规发布，列举非穷尽
def paragraph_2149 : Clause :=
  clause 2149 "2.5" "c97dea41f76a7399" [
    express .user .ban .provider [.«违规发布广告»]]

-- 创业 · 联系方式为条件
def paragraph_2196 : Clause :=
  clause 2196 "2.5.1" "a3c340b586c0696d" [
    express .user .ban .provider [.«发布创业兼职刷币或虚假中奖广告»] { required := [.«含联系方式»] }] (sources := [2149])

-- 学业 · 联系方式为条件
def paragraph_2239 : Clause :=
  clause 2239 "2.5.2" "0ec6ffbbb2f051f1" [
    express .user .ban .provider [.«发布代办学历职称代写或售答案广告»] { required := [.«含联系方式»] }] (sources := [2149])

-- 财税 · 联系方式为条件
def paragraph_2293 : Clause :=
  clause 2293 "2.5.3" "ae6147d1642e34e2" [
    express .user .ban .provider [.«发布代办银行卡买卖发票非法彩票信息»] { required := [.«含联系方式»] }] (sources := [2149])

-- 非法 · 联系方式为条件
def paragraph_2330 : Clause :=
  clause 2330 "2.5.4" "a1d166bbc0926dfc" [
    express .user .ban .provider [.«发布黑客收费删帖办证刻章等违法信息»] { required := [.«含联系方式»] }] (sources := [2149])

-- 合段 · 医疗美容广告限未认证；责任条款独立
def paragraph_2362 : Clause :=
  clause 2362 "2.5.5" "d51aab4df198f56f" [
    express .user .ban .provider [.«发布医疗美容相关信息»] { required := [.«含联系方式»], excluded := [.«官方认证»] },
    express .user .liability .provider [.«个人行为直接间接民刑责任»] { required := [.«个人行为导致责任»] },
    express .user .duty .provider [.«赔偿百度损失»] { required := [.«用户行为致百度损失»] }] (sources := [2149])

-- 违规 · 禁发范围限本吧
def paragraph_2470 : Clause :=
  clause 2470 "2.7" "667e82aba624d384" [
    express .provider .power .user [.«处理直至本吧禁发»] { required := [.«违反本站规则»] }]

-- 吧主 · 排除官方管理吧，申请不等于获任
def paragraph_2514 : Clause :=
  clause 2514 "2.8" "1870d318451edeab" [
    express .user .permission .provider [.«按流程申请吧主»] { excluded := [.«百度官方管理»] }] (needs := ["吧主申请流程"])

-- 软件 · 非法发帖软件用途限制
def paragraph_2553 : Clause :=
  clause 2553 "2.9" "0ac8ccc5000161f7" [
    express .user .ban .provider [.«用非法软件爆吧或违规发帖»]]

-- 投诉 · 允许按规则投诉疑似侵权或违反协议内容
def paragraph_2585 : Clause :=
  clause 2585 "2.10" "34a04c5d9595818b" [
    express .user .permission .provider [.«按贴吧规则投诉»] { alternatives := [.«发现疑似侵权», .«发现违反贴吧协议»] }] (needs := ["贴吧投诉规则"])

-- 封禁 · 处理承诺与处罚选择分开
def paragraph_2653 : Clause :=
  clause 2653 "2.11" "f7de662e798f089d" [
    express .provider .duty .user [.«严厉处理»] { required := [.«发现反动色情头像签名或盗版不良发布»] },
    express .provider .power .user [.«视情暂时或永久封禁并清空发言»] { required := [.«发现反动色情头像签名或盗版不良发布»] }]

-- 热榜 · 计算参数未给权重
def paragraph_2769 : Clause :=
  clause 2769 "2.12" "99a55f7c2468c3d8" [
    express .provider .duty .user [.«综合计算帖子热度»] { required := [.«贴吧发帖»] },
    express .provider .effect .user [.«热榜排名更高»] { required := [.«热度值更高»] }] (needs := ["热度计算细则"])

-- 声明 · 章标题
def paragraph_2846 : Clause :=
  clause 2846 "第三条" "db6d379d7ebcb141" [] (reason := "章标题")

-- 观点 · 作者真实性责任与平台免责
def paragraph_2855 : Clause :=
  clause 2855 "3.1" "727adf6e7fc56d77" [
    express .user .effect .provider [.«仅代表作者观点»] { required := [.«发表贴吧文章»] },
    express .user .liability .provider [.«言论真实性责任»] { required := [.«真实性引发责任»] },
    express .provider .disclaimer .user [.«言论真实性责任»] { required := [.«真实性引发责任»] }]

-- 纠纷 · 用户间纠纷自行处理
def paragraph_2968 : Clause :=
  clause 2968 "3.2" "7dea4599121a83c3" [
    express .user .duty .otherUser [.«自行解决并负责»] { alternatives := [.«使用贴吧发生用户间争议损失», .«可能发生用户间争议损失»] },
    express .provider .disclaimer .user [.«用户间纠纷损失责任»] { alternatives := [.«使用贴吧发生用户间争议损失», .«可能发生用户间争议损失»] }]

-- 归属 · 原创或获授权内容权属保留两种主体
def paragraph_3027 : Clause :=
  clause 3027 "3.3" "0ff79ae5b4efb85b" [
    express .user .effect .provider [.«权属用户或原作者»] { required := [.«发表或上传»], alternatives := [.«原创内容», .«已获合法授权»] }]

-- 使用 · 合理使用和必要维权并未指明独占
def paragraph_3100 : Clause :=
  clause 3100 "3.4" "67d95a4831b005d6" [
    express .provider .permission .user [.«合理使用贴吧内容»] { required := [.«贴吧上传发布或传输»] },
    express .group .permission .provider [.«合理使用贴吧内容»] { required := [.«贴吧上传发布或传输»] },
    express .provider .power .user [.«采取必要维权措施»] { required := [.«贴吧上传发布或传输», .«相关侵权»] },
    express .group .power .provider [.«采取必要维权措施»] { required := [.«贴吧上传发布或传输», .«相关侵权»] }]

-- 处罚 · 章标题
def paragraph_3205 : Clause :=
  clause 3205 "第四条" "bd8f9089fcfa180d" [] (reason := "章标题")

-- 处罚 · 任一事由触发后果范围，严重时另有责任
def paragraph_3214 : Clause :=
  clause 3214 "4.1" "aa0135c1939e0917" [
    express .user .possibility .provider [.«部分或全部关权暂停或删号»] { required := [.«属四一列举情形»] },
    express .user .liability .provider [.«相应法律责任»] { required := [.«属四一列举情形», .«情节严重»] }]

-- 昵称 · 处罚事由之一
def paragraph_3294 : Clause :=
  clause 3294 "4.1.1" "81497f4e2c43d98d" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«使用不雅或不当标识昵称»] }] (sources := [3214])

-- 言论 · 处罚事由之一
def paragraph_3314 : Clause :=
  clause 3314 "4.1.2" "7ef7650e799e8aa2" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«发表非法或侵权言论»] }] (sources := [3214])

-- 商业 · 处罚事由之一
def paragraph_3351 : Clause :=
  clause 3351 "4.1.3" "394169dfc117b01e" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«从事非法商业活动»] }] (sources := [3214])

-- 假冒 · 仿冒目的限定
def paragraph_3367 : Clause :=
  clause 3367 "4.1.4" "457b82f783bf157b" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«模仿管理者或他人标识»], alternatives := [.«为冒充管理者», .«为破坏管理者形象»] }] (sources := [3214])

-- 软件 · 处罚事由之一
def paragraph_3409 : Clause :=
  clause 3409 "4.1.5" "d03cec46a7175fda" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«用非法软件爆吧或违规发帖»] }] (sources := [2553, 3214])

-- 侵权 · 处罚事由之一
def paragraph_3439 : Clause :=
  clause 3439 "4.1.6" "3de8f8e46de2edd4" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«侵犯他人知识产权或其他权益»] }] (sources := [3214])

-- 合段 · 保留平台判断；删文无需提前通知，严重才扩及账号
def paragraph_3463 : Clause :=
  clause 3463 "4.1.7" "531ab130040694a3" [
    express .user .effect .provider [.«属四一列举情形»] { required := [.«百度认为其他不当»] },
    express .provider .power .user [.«免预告直接删文», .«依规处罚»] { required := [.«属四二列举文章»] },
    express .provider .power .user [.«关闭部分权限暂停直至删号»] { required := [.«属四二列举文章», .«情节严重»] }] (sources := [3214]) (needs := ["贴吧处罚规定"])

-- 禁发 · 删文事由之一
def paragraph_3574 : Clause :=
  clause 3574 "4.2.1" "3287415407b2c4a3" [
    express .user .effect .provider [.«属四二列举文章»] { required := [.«文章含二三禁发内容»] }] (sources := [833, 3463])

-- 灌水 · 删文事由之一
def paragraph_3606 : Clause :=
  clause 3606 "4.2.2" "64adf9e6e38e73fa" [
    express .user .effect .provider [.«属四二列举文章»] { alternatives := [.«文章偏题», .«无内容灌水»] }] (sources := [3463])

-- 重复 · 删文事由之一
def paragraph_3634 : Clause :=
  clause 3634 "4.2.3" "f1cb4c44d9bbb539" [
    express .user .effect .provider [.«属四二列举文章»] { required := [.«同文多次出现»] }] (sources := [3463])

-- 广告 · 删文事由之一
def paragraph_3651 : Clause :=
  clause 3651 "4.2.4" "ad3cb4d6e9cc52f5" [
    express .user .effect .provider [.«属四二列举文章»] { required := [.«违反二五发广告»] }] (sources := [2149, 3463])

-- 浏览 · 影响须严重
def paragraph_3678 : Clause :=
  clause 3678 "4.2.5" "41906e67c9212014" [
    express .user .effect .provider [.«属四二列举文章»] { required := [.«内容签名或格式严重影响浏览»] }] (sources := [3463])

-- 其他 · 保留平台判断
def paragraph_3714 : Clause :=
  clause 3714 "4.2.6" "8e7bb8bf5a3cda00" [
    express .user .effect .provider [.«属四二列举文章»] { required := [.«百度认为文章其他不当»] }] (sources := [3463])

-- 注意 · 章标题
def paragraph_3736 : Clause :=
  clause 3736 "第五条" "b9599115722ebd21" [] (reason := "章标题")

-- 外部 · 第三方产品服务另有协议
def paragraph_3747 : Clause :=
  clause 3747 "5.1" "bd5ef6286937afe5" [
    express .user .duty .external [.«遵守第三方用户协议»] { required := [.«使用贴吧内第三方产品服务»] },
    express .provider .disclaimer .user [.«第三方服务纠纷责任»] { required := [.«使用贴吧内第三方产品服务»] }] (needs := ["第三方用户协议"])

-- 外接 · 可能调用，结果由第三方提供
def paragraph_3819 : Clause :=
  clause 3819 "5.2" "b6f02a37fbc1c41d" [
    express .provider .possibility .user [.«调用第三方支持访问»] { required := [.«使用或请求特定服务»] },
    express .external .effect .provider [.«第三方提供结果»] { required := [.«通过第三方访问»] },
    express .provider .disclaimer .user [.«第三方服务内容安全准确有效保证», .«由此引发争议损害责任»] { required := [.«通过第三方访问»] }]

-- 标识 · 平台明示及元数据隐式标识并列
def paragraph_3993 : Clause :=
  clause 3993 "5.3" "3c3b58539e2a0e08" [
    express .provider .duty .user [.«添加可见生成标识», .«添加元数据隐式标识»] { required := [.«贴吧生成内容»] }] (needs := ["生成标识适用法规"])

-- 声明 · 发布者主动标识，保留工具对象原字误差
def paragraph_4106 : Clause :=
  clause 4106 "5.3@4106" "356609b92f794d9d" [
    express .user .duty .provider [.«主动声明生成合成», .«使用平台标识功能»] { required := [.«通过传播服务发布生成合成内容»] },
    express .user .ban .provider [.«删除篡改伪造隐匿标识», .«提供去改伪藏标识工具服务», .«不当标识损害他人»]]

-- 个信 · 章标题
def paragraph_4242 : Clause :=
  clause 4242 "第六条" "953c0157c62aba3d" [] (reason := "章标题")

-- 安全 · 许可和法定情形均为禁止披露的例外
def paragraph_4255 : Clause :=
  clause 4255 "6.1" "8145810b70fea2c5" [
    express .provider .duty .user [.«合理保护个人信息», .«专业加密存储传输»],
    express .provider .ban .user [.«向第三方披露个人信息»] { excluded := [.«用户许可», .«法定情形»] },
    express .provider .permission .user [.«按隐私政策收集使用个人信息»] { required := [.«使用贴吧»] }] (needs := ["贴吧隐私政策"])

-- 真实 · 必要信息和身份要求，缺漏或不准仅可能受限
def paragraph_4466 : Clause :=
  clause 4466 "6.2" "edc8f709b70e26b4" [
    express .user .duty .provider [.«填写必要信息并保持真实准确合法有效», .«及时更新», .«填写真实身份信息»] { required := [.«申请贴吧服务»] },
    express .user .possibility .provider [.«无法使用或受限»] { alternatives := [.«信息不全», .«信息不准确»] }]

-- 修改 · 一般可改，初始及验证信息可能受限
def paragraph_4617 : Clause :=
  clause 4617 "6.3" "9bf15a4877fee313" [
    express .user .permission .provider [.«浏览修改所提交信息»] { required := [.«一般情况»] },
    express .user .possibility .provider [.«可能无法更改»] { required := [.«初始注册或验证信息»], alternatives := [.«安全考虑», .«身份识别考虑»] }]

-- 防护 · 防未授权访问使用披露
def paragraph_4696 : Clause :=
  clause 4696 "6.4" "37e8f4f0f066f95e" [
    express .provider .duty .user [.«以技术程序和制度保护个信»]]

-- 披露 · 禁令例外不自动赋予披露权
def paragraph_4754 : Clause :=
  clause 4754 "6.5" "9e784701d497068c" [
    express .provider .ban .user [.«向公司外主体披露个人信息»] { excluded := [.«用户同意», .«法律法规另有规定»] }]

-- 书面 · 使用前书面要求
def paragraph_4812 : Clause :=
  clause 4812 "6.6" "9f6a0f9defc61d00" [
    express .minor .duty .provider [.«事先取得家长或法定监护人书面同意»] { required := [.«未满十八岁», .«拟使用贴吧»] }]

-- 他人 · 接触信息须尊重，另禁使用其他用户个信
def paragraph_4884 : Clause :=
  clause 4884 "6.7" "f7b38a08f4a5e7d4" [
    express .user .duty .otherUser [.«尊重所接触个人信息»] { required := [.«经服务接触个人信息»] },
    express .user .ban .otherUser [.«搜集复制存储传播等使用其他用户个信»],
    express .user .liability .provider [.«擅用他人个信后果»] { required := [.«使用其他用户个人信息»] }]

-- 未成年 · 章标题
def paragraph_4988 : Clause :=
  clause 4988 "第七条" "2745e72fa13cdc7a" [] (reason := "章标题")

-- 前置 · 指导同意及阅读后才可使用
def paragraph_5001 : Clause :=
  clause 5001 "7.1" "656321bac5b3adb4" [
    express .minor .duty .provider [.«监护指导同意下阅读并同意协议»] { required := [.«未满十八岁», .«拟使用贴吧»] }]

-- 填写 · 填写提示及监护要求
def paragraph_5074 : Clause :=
  clause 5074 "7.2" "aaa9b2435cd8a8ec" [
    express .minor .advice .provider [.«谨慎保护信息»] { required := [.«未满十八岁», .«填写个人信息»] },
    express .minor .duty .provider [.«经监护人同意指导正确使用»] { required := [.«未满十八岁», .«使用贴吧»] }]

-- 责任 · 按法分别核责，非当然连带
def paragraph_5161 : Clause :=
  clause 5161 "7.3" "a467d3b62e538260" [
    express .minor .liability .provider [.«依法承担可能责任»] { required := [.«未满十八岁», .«违法或违约»] },
    express .guardian .liability .provider [.«依法承担可能责任»] { required := [.«未满十八岁», .«违法或违约»] }] (needs := ["未成年人相关责任规定"])

-- 提示 · 未成年人特别提示小标题
def paragraph_5230 : Clause :=
  clause 5230 "7.4" "f9c28a57fd8c2850" [] (reason := "未成年人特别提示小标题")

-- 上网 · 监督指导及合理范围
def paragraph_5245 : Clause :=
  clause 5245 "7.4.1" "964a139c484c4476" [
    express .minor .duty .provider [.«在监护指导下合理上网避免沉迷»] { required := [.«未满十八岁»] }]

-- 公约 · 下接五组要求
def paragraph_5317 : Clause :=
  clause 5317 "7.4.2" "cf7f3ab90fa4808f" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»] { required := [.«青少年用户»] }] (needs := ["全国青少年网络文明公约"])

-- 学习 · 公约第一项
def paragraph_5347 : Clause :=
  clause 5347 "7.4.2.a" "c335e579beed0bcf" [
    express .minor .duty .provider [.«网上学习»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«浏览不良信息»] { required := [.«青少年用户»] }] (sources := [5317])

-- 交流 · 公约第二项
def paragraph_5367 : Clause :=
  clause 5367 "7.4.2.b" "5d32d20436006298" [
    express .minor .duty .provider [.«诚实友好交流»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«侮辱欺诈他人»] { required := [.«青少年用户»] }] (sources := [5317])

-- 自护 · 公约第三项
def paragraph_5387 : Clause :=
  clause 5387 "7.4.2.c" "e9bc4791b2668d61" [
    express .minor .duty .provider [.«增强自护»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«随意约会网友»] { required := [.«青少年用户»] }] (sources := [5317])

-- 秩序 · 公约第四项
def paragraph_5407 : Clause :=
  clause 5407 "7.4.2.d" "437e763f8ce80a77" [
    express .minor .duty .provider [.«维护网络安全»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«破坏网络秩序»] { required := [.«青少年用户»] }] (sources := [5317])

-- 合段 · 公约末项与任何发布者的素材规则
def paragraph_5427 : Clause :=
  clause 5427 "7.4.2.e" "49cce093600113e9" [
    express .minor .duty .provider [.«维护身心健康»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«沉迷虚拟空间»] { required := [.«青少年用户»] },
    express .user .advice .provider [.«慎发未成年人素材»],
    express .user .effect .provider [.«视作取得权利人展示同意»] { required := [.«发布含未成年人素材内容»] },
    express .provider .permission .user [.«依约使用处理未成年人相关内容»] { required := [.«发布含未成年人素材内容»] }] (sources := [5317])

-- 监护 · 监督注册使用和推定同意
def paragraph_5579 : Clause :=
  clause 5579 "7.5.1" "37e404aed9e64340" [
    express .guardian .duty .minor [.«指导监督注册使用»] { required := [.«被监护人使用贴吧»] },
    express .provider .power .user [.«可认为获监护人同意»] { required := [.«被监护人申请注册百度账号»] }] (needs := ["百度用户协议@BA"])

-- 消费 · 消费可能与保管义务
def paragraph_5665 : Clause :=
  clause 5665 "7.5.2" "a43d481264ea9239" [
    express .minor .possibility .provider [.«使用充值消费»] { required := [.«被监护人使用贴吧»] },
    express .guardian .duty .provider [.«保管支付设备账号密码»] { required := [.«被监护人使用贴吧»] }]

-- 权益 · 章标题
def paragraph_5770 : Clause :=
  clause 5770 "第八条" "0094e961db1d3f73" [] (reason := "章标题")

-- 保留 · 平台主张完整权属，未处理与第三条的交集
def paragraph_5784 : Clause :=
  clause 5784 "8.1" "b77d6664f3e9c633" [
    express .provider .effect .user [.«保留完整所有权及知识产权»] { alternatives := [.«贴吧元素或衍生品», .«提供服务相关信息反馈»] }]

-- 元素 · 所列范围含内容数据及衍生品
def paragraph_5823 : Clause :=
  clause 5823 "8.1.1" "f12990fb3919c14d" [
    express .provider .effect .user [.«属平台保留权属范围»] { required := [.«贴吧元素或衍生品»] }] (sources := [5784])

-- 合段 · 反馈也纳入权属主张；限制传播及商业使用，私人保存单列
def paragraph_5895 : Clause :=
  clause 5895 "8.1.2" "75eedb3fd94107fc" [
    express .provider .effect .user [.«属平台保留权属范围»] { required := [.«提供服务相关信息反馈»] },
    express .user .ban .provider [.«发布播放或为此改写再发行», .«商业使用»] { required := [.«属八一资料»], excluded := [.«百度同意»] },
    express .user .permission .provider [.«私人用途单机保存»] { required := [.«属八一资料»] },
    express .user .ban .provider [.«非私人用途保存»] { required := [.«属八一资料»] },
    express .provider .disclaimer .userOrThird [.«资料或传递延误差错遗漏及所致损害»] { required := [.«属八一资料»] }] (sources := [5784, 5823])

-- 软件 · 著作权人许可排除限制
def paragraph_6114 : Clause :=
  clause 6114 "8.3" "0ad4e11c593e40d4" [
    express .external .effect .provider [.«软件权利归著作权人»] { required := [.«服务软件»] },
    express .user .ban .provider [.«反向工程反编译反汇编或发现源码», .«涉嫌侵犯软件著作权»] { required := [.«服务软件»], excluded := [.«软件著作权人许可»] }]

-- 转发 · 规范含原链接及功能可用
def paragraph_6314 : Clause :=
  clause 6314 "8.4" "ef1fc65542e65ede" [
    express .user .duty .provider [.«遵守平台转发规范», .«展示原链接», .«确保附属功能可用»] { required := [.«向第三人分享转发复制平台内容»] }] (needs := ["贴吧分享规范"])

-- 获取 · 仅编码原文定性，保留非法获取前提
def paragraph_6420 : Clause :=
  clause 6420 "8.5" "bf89848e75888ef0" [
    express .user .effect .provider [.«协议将获取定为违法侵权»] { required := [.«非法获取»], excluded := [.«获得书面同意及权利人许可»] }]

-- 免责 · 章标题
def paragraph_6460 : Clause :=
  clause 6460 "第九条" "2b3113b6f7937838" [] (reason := "章标题")

-- 变更 · 免费情形免通知及责任
def paragraph_6469 : Clause :=
  clause 6469 "9.1" "adb71f27dfc20482" [
    express .provider .power .user [.«随时变更中断终止部分或全部网络服务»],
    express .provider .noDuty .user [.«通知服务变动»] { required := [.«免费网络服务», .«服务变更中断或终止»] },
    express .provider .disclaimer .userOrThird [.«服务变动责任»] { required := [.«免费网络服务», .«服务变更中断或终止»] }]

-- 检修 · 合理时间收费服务中断，预告为尽力
def paragraph_6569 : Clause :=
  clause 6569 "9.2" "d924bf6b410fa36e" [
    express .provider .disclaimer .user [.«收费服务中断责任»] { required := [.«检修维护所致», .«收费服务中断», .«合理时间内»] },
    express .provider .effort .user [.«尽可能预先通告»] { required := [.«检修维护所致», .«收费服务中断», .«合理时间内»] }]

-- 取消 · 无理由通知与可能无法恢复区分
def paragraph_6672 : Clause :=
  clause 6672 "9.3" "67365c1d16e6793a" [
    express .provider .power .user [.«随时变更服务或删部分功能», .«随时取消终止服务»],
    express .provider .noDuty .user [.«提供理由», .«通知取消或终止»] { alternatives := [.«取消服务», .«终止服务»] },
    express .user .effect .provider [.«使用权立即终止»] { required := [.«取消服务»] },
    express .user .possibility .provider [.«储存信息可能无法恢复»] { alternatives := [.«取消服务», .«终止服务»] }]

-- 保证 · 不保证事项列表引语
def paragraph_6810 : Clause :=
  clause 6810 "9.4" "2bc5a942e97dd251" [] (reason := "不保证事项列表引语")

-- 适用 · 不保证符合需求
def paragraph_6831 : Clause :=
  clause 6831 "9.4.1" "43634c1a70d1b4ca" [
    express .provider .disclaimer .user [.«满足使用需求保证»]] (sources := [6810])

-- 可靠 · 不保证服务质量和材料期望
def paragraph_6852 : Clause :=
  clause 6852 "9.4.2" "510c19874b874e4b" [
    express .provider .disclaimer .user [.«免干扰及时安全可靠无误保证», .«取得产品服务材料符合期望保证»]] (sources := [6810])

-- 合段 · 取得资料风险，另列九五所列原因直接间接免责
def paragraph_6914 : Clause :=
  clause 6914 "9.4.3" "2068eeaee6a8387d" [
    express .user .liability .provider [.«自担资料使用风险»] { required := [.«使用贴吧取得资料»] },
    express .user .liability .provider [.«系统损坏资料流失责任»] { required := [.«使用贴吧取得资料», .«因此损坏系统或丢失资料»] },
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«九五所列原因致损»] }] (sources := [6810])

-- 使用 · 使用或不能使用致损
def paragraph_7035 : Clause :=
  clause 7035 "9.5.1" "9fc646de221130fb" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«使用或不能使用贴吧致损»] }] (sources := [6914])

-- 购买 · 购买取得致损
def paragraph_7056 : Clause :=
  clause 7056 "9.5.2" "6794fa9cc371cfb0" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«经贴吧购买或取得产品资料服务致损»] }] (sources := [6914])

-- 合段 · 未授权资料使用与用户授权访问分开
def paragraph_7086 : Clause :=
  clause 7086 "9.5.3" "fb5580ccec8cd003" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { alternatives := [.«资料遭未授权使用修改致损», .«其他贴吧相关事项致损»] },
    express .user .liability .provider [.«授权访问纠纷损失责任»] { required := [.«用户授权第三方访问使用致争议损失»] }] (sources := [6914])

-- 选择 · 提供所选服务与准入裁量并存
def paragraph_7173 : Clause :=
  clause 7173 "9.7" "819a2d20566ca2c3" [
    express .provider .duty .user [.«按选择类型提供服务»] { required := [.«用户选择服务类型»] },
    express .provider .power .user [.«选择服务及合作对象», .«决定开放接口披露的对象范围»],
    express .provider .power .user [.«视情中止或终止贴吧服务»] { required := [.«其他九七情形»] }]

-- 违规 · 准入处置事由
def paragraph_7326 : Clause :=
  clause 7326 "9.7.1" "437ce8baea6c7e59" [
    express .provider .power .user [.«视情中止或终止贴吧服务»] { required := [.«违法或违约»] }] (sources := [7173])

-- 体验 · 准入处置事由
def paragraph_7347 : Clause :=
  clause 7347 "9.7.2" "aa430048dc04ef36" [
    express .provider .power .user [.«视情中止或终止贴吧服务»] { required := [.«影响用户体验»] }] (sources := [7173])

-- 安全 · 准入处置事由
def paragraph_7363 : Clause :=
  clause 7363 "9.7.3" "4ba7054711264bde" [
    express .provider .power .user [.«视情中止或终止贴吧服务»] { required := [.«存在安全隐患»] }] (sources := [7173])

-- 运营 · 准入处置事由
def paragraph_7378 : Clause :=
  clause 7378 "9.7.4" "bcb2d353febd417b" [
    express .provider .power .user [.«视情中止或终止贴吧服务»] { alternatives := [.«违背贴吧运营原则», .«不符其他管理要求»] }] (sources := [7173]) (needs := ["运营原则及管理要求"])

-- 投诉 · 章标题
def paragraph_7412 : Clause :=
  clause 7412 "第十条" "f0be426ae6b1afee" [] (reason := "章标题")

-- 权利人 · 区分普通用户投诉和权利人投诉
def paragraph_7421 : Clause :=
  clause 7421 "第十条@7421" "52bcef23ce5ed9dd" [
    express .external .permission .provider [.«按贴吧规则投诉»] { required := [.«权利人发现网络用户利用服务侵害其权益»] }] (needs := ["贴吧投诉规则"])

-- 管辖 · 章标题
def paragraph_7469 : Clause :=
  clause 7469 "第十一条" "aba5176474bb361a" [] (reason := "章标题")

-- 地点 · 签订地单列
def paragraph_7482 : Clause :=
  clause 7482 "11.1" "407afa723dc3f74b" [
    express .parties .effect .provider [.«签订地北京海淀»]]

-- 法律 · 成立生效履行解释及纠纷
def paragraph_7509 : Clause :=
  clause 7509 "11.2" "9343460433f48142" [
    express .parties .effect .provider [.«适用中国大陆法律»]]

-- 争议 · 先协商后按住所地法院
def paragraph_7552 : Clause :=
  clause 7552 "11.3" "8e6520ef937103d2" [
    express .parties .duty .user [.«先友好协商»] { required := [.«因协议发生纠纷»] },
    express .user .effect .provider [.«约定百度住所地有管辖权法院»] { required := [.«因协议发生纠纷», .«协商不成»] }]

-- 附则 · 章标题
def paragraph_7626 : Clause :=
  clause 7626 "第十二条" "eaefd693fdb28796" [] (reason := "章标题")

-- 解释 · 引述司法解释及通过施行日期，未新增当事人规则
def paragraph_7634 : Clause :=
  clause 7634 "12.1" "fb2687d1ed511eda" [] (needs := ["网络诽谤刑事案件司法解释"]) (reason := "引述司法解释及通过施行日期，未新增当事人规则")

-- 优先 · 未涉及时参照，冲突时法律优先
def paragraph_7786 : Clause :=
  clause 7786 "12.2" "e1a8271e0936ca1c" [
    express .parties .effect .provider [.«参照国家法律法规»] { required := [.«协议未涉及»] },
    express .provider .priority .user [.«国家法律法规优先»] { required := [.«协议与法律法规冲突»] } (takesPriority := ["国家法律法规"])] (needs := ["国家法律法规"])

def agreement : Agreement where
  version := "baidu-tieba-useragreement-cn-db0b0978d34cbc31"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_22, paragraph_27, paragraph_37, paragraph_194,
    paragraph_280, paragraph_400, paragraph_464, paragraph_471,
    paragraph_518, paragraph_559, paragraph_710, paragraph_737,
    paragraph_765, paragraph_781, paragraph_816, paragraph_833,
    paragraph_1024, paragraph_1045, paragraph_1081, paragraph_1099,
    paragraph_1126, paragraph_1153, paragraph_1180, paragraph_1214,
    paragraph_1240, paragraph_1273, paragraph_1294, paragraph_1349,
    paragraph_1374, paragraph_1438, paragraph_1484, paragraph_1518,
    paragraph_1595, paragraph_1627, paragraph_1671, paragraph_1691,
    paragraph_1730, paragraph_1770, paragraph_1797, paragraph_1829,
    paragraph_1873, paragraph_1892, paragraph_1900, paragraph_1934,
    paragraph_1948, paragraph_1998, paragraph_2029, paragraph_2149,
    paragraph_2196, paragraph_2239, paragraph_2293, paragraph_2330,
    paragraph_2362, paragraph_2470, paragraph_2514, paragraph_2553,
    paragraph_2585, paragraph_2653, paragraph_2769, paragraph_2846,
    paragraph_2855, paragraph_2968, paragraph_3027, paragraph_3100,
    paragraph_3205, paragraph_3214, paragraph_3294, paragraph_3314,
    paragraph_3351, paragraph_3367, paragraph_3409, paragraph_3439,
    paragraph_3463, paragraph_3574, paragraph_3606, paragraph_3634,
    paragraph_3651, paragraph_3678, paragraph_3714, paragraph_3736,
    paragraph_3747, paragraph_3819, paragraph_3993, paragraph_4106,
    paragraph_4242, paragraph_4255, paragraph_4466, paragraph_4617,
    paragraph_4696, paragraph_4754, paragraph_4812, paragraph_4884,
    paragraph_4988, paragraph_5001, paragraph_5074, paragraph_5161,
    paragraph_5230, paragraph_5245, paragraph_5317, paragraph_5347,
    paragraph_5367, paragraph_5387, paragraph_5407, paragraph_5427,
    paragraph_5579, paragraph_5665, paragraph_5770, paragraph_5784,
    paragraph_5823, paragraph_5895, paragraph_6114, paragraph_6314,
    paragraph_6420, paragraph_6460, paragraph_6469, paragraph_6569,
    paragraph_6672, paragraph_6810, paragraph_6831, paragraph_6852,
    paragraph_6914, paragraph_7035, paragraph_7056, paragraph_7086,
    paragraph_7173, paragraph_7326, paragraph_7347, paragraph_7363,
    paragraph_7378, paragraph_7412, paragraph_7421, paragraph_7469,
    paragraph_7482, paragraph_7509, paragraph_7552, paragraph_7626,
    paragraph_7634, paragraph_7786]

end Lean4Terms.Corporations.Baidu.Tieba.CN.UserAgreement.Observed20261215Hdb0b0978
