import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade

open Lean4Terms.Agreements

-- 范围 · 各种访问渠道均适用，具体功能缺失时排除相应功能和个信条款
def paragraph_22 : Clause :=
  clause 22 "@22" "440646606aeb6dd2" [
    express .provider .effect .user [.«地图条款适用»] { required := [.«访问使用地图»] },
    express .provider .effect .user [.«相应服务功能及个信约定不适用»] { alternatives := [.«版本不含该功能», .«设备不含该功能»] },
    express .provider .possibility .user [.«功能随设备版本而不同»]] (needs := ["设备及版本功能清单"])

-- 接受 · 访问下载使用任一项
def paragraph_492 : Clause :=
  clause 492 "@492" "3dc1b5c558046ae4" [
    express .user .effect .provider [.«视为同意»] { alternatives := [.«访问地图», .«下载地图», .«使用地图»] }]

-- 须知 · 章标题
def paragraph_521 : Clause :=
  clause 521 "一" "082bbe35273d939b" [] (reason := "章标题")

-- 阅读 · 服务前通读且注意权利义务
def paragraph_528 : Clause :=
  clause 528 "1" "b537943e2c4945ea" [
    express .user .duty .provider [.«阅读理解服务附加条款及系列声明», .«重点阅读权利义务条款»] { required := [.«拟使用地图»] }] (needs := ["地图附加条款", "百度系列声明"])

-- 代理 · 理解约束及提示确认不证明实际通知
def paragraph_802 : Clause :=
  clause 802 "2" "38366ced1805aba4" [
    express .user .effect .provider [.«视为理解同意并承认提示通知义务已履行»] { required := [.«使用地图»] },
    express .user .duty .provider [.«确保权限能力»],
    express .user .duty .provider [.«确保有充分授权»] { required := [.«代表他人»] },
    express .user .duty .provider [.«确保授权人同意»] { required := [.«代表他人»], excluded := [.«充分授权»] },
    express .user .ban .provider [.«访问使用地图»] { required := [.«不同意»] }]

-- 陪同 · 限未满十四周岁
def paragraph_1065 : Clause :=
  clause 1065 "3" "47558aee3f5191b0" [
    express .minor .duty .provider [.«监护人陪同阅读», .«特别注意未成年条款»] { required := [.«未满十四周岁»] }]

-- 修订 · 修订、公布、生效及继续用分开
def paragraph_1116 : Clause :=
  clause 1116 "4" "016030fd4eae50ef" [
    express .provider .power .user [.«不时修订»],
    express .provider .duty .user [.«地图软件网站公布修订»] { required := [.«条款变动»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«公布新版», .«新版生效», .«继续使用»] }]

-- 使用 · 章标题
def paragraph_1244 : Clause :=
  clause 1244 "二" "bdf714e83aa21047" [] (reason := "章标题")

-- 服务 · 小标题
def paragraph_1255 : Clause :=
  clause 1255 "1@1255" "ce8f01b66f41cc9c" [] (reason := "小标题")

-- 变更 · 现状提供，版本选择属平台
def paragraph_1262 : Clause :=
  clause 1262 "1@1262" "d2fe907547cdf6ec" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .power .user [.«决定形式内容», .«变更中止终止部分或全部地图服务», .«发布新版并要求使用»]]

-- 出行 · 地图只供参考，流量另计
def paragraph_1421 : Clause :=
  clause 1421 "1@1421" "7bbcc8f2abbee87d" [
    express .user .duty .provider [.«确保安全», .«以实际路况为准并守法»] { required := [.«使用地图»] },
    express .user .ban .provider [.«仅依地图出行驾驶»],
    express .user .possibility .provider [.«消耗网络流量»] { required := [.«使用联网服务»] },
    express .external .effect .provider [.«运营商收取流量费»] { required := [.«发生流量费»] }] (needs := ["电信服务资费"])

-- 地域 · 文中中国范围指大陆
def paragraph_1596 : Clause :=
  clause 1596 "1@1596" "038b697aacbfefd1" [
    express .provider .disclaimer .user [.«境外均可用保证»],
    express .provider .effect .user [.«并非所有语言国家均提供»]]

-- 账号 · 小标题
def paragraph_1704 : Clause :=
  clause 1704 "2@1704" "9f13f648d94b9787" [] (reason := "小标题")

-- 注册 · 仅部分服务可能要求注册，已有账号可直接登录
def paragraph_1714 : Clause :=
  clause 1714 "2@1714" "37c62fb654e83a16" [
    express .user .duty .provider [.«按提示注册», .«阅读接受百度用户协议»] { required := [.«注册中»] },
    express .user .possibility .provider [.«可能仅注册后使用部分功能»],
    express .provider .effect .user [.«开通用户账号»] { required := [.«注册成功»] },
    express .user .duty .provider [.«保管账号»] { required := [.«注册成功»] },
    express .user .permission .provider [.«直接登录使用»] { required := [.«已有百度账号»] }] (needs := ["百度用户协议@BA"])

-- 资料 · 合理理由为处理条件
def paragraph_1919 : Clause :=
  clause 1919 "2@1919" "1b5d9d8ae7208a19" [
    express .user .duty .provider [.«按要求准确提供并保证真实完整准确»] { required := [.«注册中»] },
    express .user .duty .provider [.«及时更新»] { required := [.«注册资料变更»] },
    express .provider .power .user [.«询问通知更正», .«删除相关资料», .«暂停终止部分或全部功能»] { required := [.«合理怀疑资料不实不全不准或未及时更新»] },
    express .user .liability .provider [.«资料问题后果损失»] { required := [.«资料问题导致后果»] },
    express .provider .disclaimer .user [.«资料问题后果损失»] { required := [.«资料问题导致后果»] }]

-- 同步 · 合法设备登录，多设备同步与登出责任
def paragraph_2171 : Clause :=
  clause 2171 "2@2171" "2353b669ed47ac64" [
    express .user .duty .provider [.«妥善保管账号密码注册资料», .«在合法拥有或使用设备上登录»],
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] },
    express .user .liability .provider [.«保管不善后果损失»] { required := [.«保管不善致损»] },
    express .provider .effect .user [.«跨设备同步使用信息»] { required := [.«同一账号多设备登录»] },
    express .user .duty .provider [.«及时登出不用设备»] { required := [.«设备不再使用»] },
    express .user .liability .provider [.«未登出导致泄露等后果»] { required := [.«未及时登出致损»] }]

-- 转让 · 合法事由与百度同意缺一仍禁
def paragraph_2424 : Clause :=
  clause 2424 "2@2424" "a9b9c6164c681aa4" [
    express .provider .effect .user [.«账号所有权归百度»],
    express .user .effect .provider [.«账号使用权仅本人»],
    express .user .ban .provider [.«赠与转让售卖借租账号»] { excluded := [.«其他合法事由»] },
    express .user .ban .provider [.«赠与转让售卖借租账号»] { excluded := [.«百度同意»] },
    express .user .liability .provider [.«账号让与等后果»] { required := [.«发生账号让与等行为»] },
    express .provider .disclaimer .user [.«账号让与等后果»] { required := [.«发生账号让与等行为»] },
    express .provider .power .user [.«追究行为人责任»] { required := [.«发生账号让与等行为»] }]

-- 风险 · 通知要求暂停并非即时停服承诺
def paragraph_2549 : Clause :=
  clause 2549 "2@2549" "dca8e6162a5791e9" [
    express .user .duty .provider [.«立即修改密码», .«立即有效通知百度要求暂停»] { alternatives := [.«发现未授权使用», .«发现其他账号风险»] },
    express .provider .effect .user [.«响应需要合理时间»] { required := [.«提出暂停请求»] },
    express .provider .disclaimer .user [.«行动前已发生后果责任»] { required := [.«行动前已产生后果»], excluded := [.«法律法规明确规定»] },
    express .user .advice .provider [.«向相应责任人索赔»] { required := [.«他人使用账号»], excluded := [.«百度原因»] },
    express .provider .duty .user [.«提供必要合理协助»] { required := [.«他人使用账号»], excluded := [.«百度原因»] }]

-- 找回 · 资料比对不保找回
def paragraph_2753 : Clause :=
  clause 2753 "2@2753" "c2306635facb1141" [
    express .user .duty .provider [.«按提示申请找回或修改密码»] { alternatives := [.«遗失账号», .«忘记密码»] },
    express .user .duty .provider [.«保管注册及密保资料»],
    express .user .possibility .provider [.«无法找回或修改»] { alternatives := [.«资料不实不全不准», .«非百度原因资料被他人知悉»] },
    express .provider .effect .user [.«以资料一致性判断»] { required := [.«找回申请»] },
    express .provider .disclaimer .user [.«一定找回或改密保证»]]

-- 闲置 · 两种读法分别测试，实际注销另计
def paragraph_2926 : Clause :=
  clause 2926 "2@2926" "715f2899ad995265" [
    express .provider .power .user [.«注销地图条款所指账号»] { alternatives := [.«半年未用», .«半年未以认可其他方式登录»] } (reading := .separateIdle),
    express .provider .power .user [.«注销地图条款所指账号»] { required := [.«半年未用», .«半年未以认可其他方式登录»] } (reading := .jointIdle),
    express .user .effect .provider [.«不再能用原账号登录或使用地图»] { required := [.«已按地图条款注销»] }] (needs := ["百度认可的其他登录方式"])

-- 许可 · 小标题
def paragraph_3001 : Clause :=
  clause 3001 "3@3001" "f53feb1d9b2269d2" [] (reason := "小标题")

-- 用途 · 普通许可不含商业授权
def paragraph_3008 : Clause :=
  clause 3008 "3@3008" "99501cb33a6649b6" [
    express .user .permission .provider [.«个人非商业非排他使用地图»] { required := [.«依条款方式», .«个人非商业目的»] },
    express .provider .power .user [.«撤销软件许可»],
    express .user .ban .provider [.«转让或转授权普通许可»],
    express .user .ban .provider [.«商用地图获取直接间接收益»] (ways := [.direct, .allow]),
    express .user .duty .provider [.«联系百度事先获书面许可并另签书面协议»] { required := [.«有商业需要»] }] (needs := ["商业书面协议"])

-- 保留 · 其他权利须另约
def paragraph_3206 : Clause :=
  clause 3206 "3@3206" "390c47de7ece2572" [
    express .provider .effect .user [.«保留未明示授权权利»],
    express .user .duty .provider [.«联系百度事先获书面许可并另签书面协议»] { required := [.«行使未明示授权权利»] }] (needs := ["其他权利书面协议"])

-- 外接 · 小标题
def paragraph_3296 : Clause :=
  clause 3296 "4@3296" "2c4219a7dc639f8c" [] (reason := "小标题")

-- 外部 · 第三方行为独立
def paragraph_3304 : Clause :=
  clause 3304 "4@3304" "f30153091b5688cc" [
    express .provider .possibility .user [.«外链或接口接入第三方»],
    express .provider .disclaimer .user [.«第三方服务担保及行为责任»],
    express .user .duty .external [.«阅读遵守第三方条款隐私及其他文件»] { required := [.«使用第三方服务»] }] (needs := ["第三方服务条款及隐私政策"])

-- 争议 · 协商与法定协助并存
def paragraph_3570 : Clause :=
  clause 3570 "4@3570" "7986f8b06a353c16" [
    express .user .duty .provider [.«谨慎判断并了解风险»] { required := [.«拟使用第三方服务»] },
    express .user .permission .provider [.«自愿选择第三方服务»],
    express .user .duty .external [.«与第三方协商»] { required := [.«第三方服务引发问题»] },
    express .provider .disclaimer .user [.«第三方服务纠纷责任»] { required := [.«第三方服务引发问题»] },
    express .provider .duty .user [.«提供法定必要信息或协助»] { required := [.«第三方服务引发问题», .«法律法规要求»] }]

-- 发送 · 限需要个信的服务
def paragraph_3744 : Clause :=
  clause 3744 "4@3744" "d55538f521aa328e" [
    express .user .possibility .provider [.«需向第三方付费»] { required := [.«使用第三方服务»] },
    express .user .ban .provider [.«使用第三方收费服务»] { required := [.«不同意付费»] },
    express .user .duty .external [.«提供所需个人信息»] { required := [.«使用需个信的第三方服务»] },
    express .provider .permission .user [.«向第三方发送相应个人信息»] { required := [.«使用需个信的第三方服务»] },
    express .user .duty .external [.«向第三方主张权利»] { required := [.«第三方原因个信受侵害»] },
    express .provider .disclaimer .user [.«第三方个信侵害担保责任»] { required := [.«第三方原因个信受侵害»] }]

-- 发送 · 小标题
def paragraph_3977 : Clause :=
  clause 3977 "5" "3ba60e89811c2c88" [] (reason := "小标题")

-- 订退 · 服务内外渠道，退订明示
def paragraph_3984 : Clause :=
  clause 3984 "5@3984" "05bfca2a39af8375" [
    express .provider .permission .user [.«软件网站推送消息», .«通过用户所给联系方式发送消息»] { required := [.«使用地图»] },
    express .user .duty .provider [.«短信邮件或书面明确退订»] { required := [.«不再同意发送»] }]

-- 广告 · 小标题
def paragraph_4131 : Clause :=
  clause 4131 "6" "397839ce3b8ea532" [] (reason := "小标题")

-- 展示 · 广告投放无需通知
def paragraph_4138 : Clause :=
  clause 4138 "6@4138" "5a9c3edd129a8a0b" [
    express .provider .power .user [.«关联或展示广告»],
    express .provider .noDuty .user [.«通知广告投放»],
    express .user .ban .provider [.«改变移除遮蔽广告», .«利用百度关联展示广告»]]

-- 索赔 · 广告商为相对人
def paragraph_4238 : Clause :=
  clause 4238 "6@4238" "24856098cc7b6d63" [
    express .user .duty .provider [.«审慎判断广告»],
    express .user .effect .provider [.«广告往来限于用户和广告商»] { required := [.«与广告商发生往来»] },
    express .user .duty .external [.«向广告商主张权利»] { required := [.«广告往来致损»] }]

-- 行为 · 章标题
def paragraph_4349 : Clause :=
  clause 4349 "三" "f79bc02bfa265378" [] (reason := "章标题")

-- 内容 · 小标题
def paragraph_4358 : Clause :=
  clause 4358 "1@4358" "f2166b8c22481e55" [] (reason := "小标题")

-- 权利 · 面向公众或其他用户的内容；报酬例外
def paragraph_4367 : Clause :=
  clause 4367 "1@4367" "a06c8fd4e614a9c9" [
    express .user .duty .provider [.«保证合法权利或授权»] { required := [.«提供地图用户内容»] },
    express .provider .power .user [.«屏蔽或删除用户内容»] { required := [.«提供地图用户内容»], excluded := [.«有合法权利或授权»] },
    express .provider .noDuty .user [.«必须公布用户内容»] { required := [.«提供地图用户内容»] },
    express .provider .effect .user [.«不提供报酬»] { required := [.«提供地图用户内容»], excluded := [.«另有约定»] }]

-- 质量 · 针对提交内容
def paragraph_4555 : Clause :=
  clause 4555 "1@4555" "6b53ddba50260506" [
    express .user .duty .provider [.«保证内容真实准确完整及时且合法无侵权»] { required := [.«提交内容»] },
    express .user .liability .provider [.«内容违规后果»] { required := [.«提交内容不符要求»] }]

-- 使用 · 小标题
def paragraph_4663 : Clause :=
  clause 4663 "2@4663" "f6f49e808339834d" [] (reason := "小标题")

-- 设备 · 使用权、改装和交付分开
def paragraph_4672 : Clause :=
  clause 4672 "2@4672" "02c41f8f7c5c1929" [
    express .user .duty .provider [.«保证合法拥有或使用设备»] { required := [.«使用地图»] },
    express .user .duty .provider [.«立即停用归还设备»] { excluded := [.«合法拥有或使用设备»] },
    express .user .possibility .provider [.«部分或全部服务不可用»] { required := [.«设备改动可能影响性能»] },
    express .user .liability .provider [.«改装风险»] { required := [.«设备改动可能影响性能»] },
    express .provider .disclaimer .user [.«设备改动责任»] { required := [.«设备改动可能影响性能»] },
    express .user .duty .provider [.«告知地图服务及条款», .«交付前登出账号»] { required := [.«设备转赠借租售予他人»] },
    express .user .liability .provider [.«未履行交付要求所致后果»] { required := [.«未履行交付要求致损»] },
    express .provider .disclaimer .user [.«未履行交付要求所致后果»] { required := [.«未履行交付要求致损»] }]

-- 范围 · 下列禁令涵盖自行、同意、授权和指示
def paragraph_4943 : Clause :=
  clause 4943 "2@4943" "d3fd4ad824e4a0f0" [
    express .user .duty .provider [.«遵守适用规范行政命令及公序良俗»] { required := [.«使用地图»] },
    express .user .ban .provider [.«指示他人实施下列地图禁止行为»]]

-- 禁令 · 地图服务使用限制
def paragraph_5054 : Clause :=
  clause 5054 "2(1)" "766a8947eac58015" [
    express .user .ban .provider [.«反对宪法基本原则»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5074 : Clause :=
  clause 5074 "2(2)" "c0839096fdeea785" [
    express .user .ban .provider [.«宣扬实施危害国家民族社会利益及秩序行为»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5143 : Clause :=
  clause 5143 "2(3)" "c72ee7bfc95b7ff7" [
    express .user .ban .provider [.«宣扬实施仇恨宗教违规谣言侮辱色情暴恐等»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5248 : Clause :=
  clause 5248 "2(4)" "0b1e0fd701944beb" [
    express .user .ban .provider [.«宣扬实施虚假有害胁迫侵私骚扰等行为»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5306 : Clause :=
  clause 5306 "2(5)" "fbc2c21186b066ad" [
    express .user .ban .provider [.«宣扬提供非法行为说明»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5327 : Clause :=
  clause 5327 "2(6)" "e9327a118150b2c5" [
    express .user .ban .provider [.«宣扬实施侵害人身财产名誉肖像知识产权商业秘密等»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5373 : Clause :=
  clause 5373 "2(7)" "1422ea878d30cbca" [
    express .user .ban .provider [.«上传发布传送存储广告垃圾病毒破坏性代码或违法信息»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5442 : Clause :=
  clause 5442 "2(8)" "740bbc640a37ca6a" [
    express .user .ban .provider [.«制发传播窃取工具或以地图追踪骚扰伤害他人»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5507 : Clause :=
  clause 5507 "2(9)" "a8b35cc49c934d96" [
    express .user .ban .provider [.«收集存储其他用户个人数据»] { required := [.«用于法定或约定禁止行为»] } (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5551 : Clause :=
  clause 5551 "2(10)" "63a4546d8d0cfd4f" [
    express .user .ban .provider [.«可能不利网络运行的行为»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5588 : Clause :=
  clause 5588 "2(11)" "499e8693da31c5b5" [
    express .user .ban .provider [.«修改复制展示传播翻译转售授权衍生及逆向等», .«尝试提取源码或原始数据»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5693 : Clause :=
  clause 5693 "2(12)" "805eaccf9c95da87" [
    express .user .ban .provider [.«工具检索索引地图», .«未经授权目的收集用户信息»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5766 : Clause :=
  clause 5766 "2(13)" "13affea962f8b543" [
    express .user .ban .provider [.«脱离地图单用展示内容», .«商业印刷销售截图或整合作印刷品核心内容»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5835 : Clause :=
  clause 5835 "2(14)" "95f2d161bfb7d8b2" [
    express .user .ban .provider [.«改动或衍生地图及交互数据含插件等接入»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5944 : Clause :=
  clause 5944 "2(15)" "83883c461ec8a77c" [
    express .user .ban .provider [.«转让使用许可或基于使用权担保»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_5991 : Clause :=
  clause 5991 "2(16)" "561fc44d5975794f" [
    express .user .ban .provider [.«收费或其他营利提供地图服务»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 禁令 · 地图服务使用限制
def paragraph_6033 : Clause :=
  clause 6033 "2(17)" "f99431c61a9216d6" [
    express .user .ban .provider [.«非法或违约方式目的使用及其他未经明确许可行为»] (ways := [.direct, .allow, .authorize])] (sources := [4943])

-- 向导 · 小标题
def paragraph_6103 : Clause :=
  clause 6103 "3@6103" "22666b75077e166f" [] (reason := "小标题")

-- 向导 · 仅个人非商业输入输出，撤销须有依据
def paragraph_6116 : Clause :=
  clause 6116 "3@6116" "b0e07548472e6d9e" [
    express .user .permission .provider [.«向导个人非独占输入输出»] { required := [.«使用地图向导», .«个人非商业目的»] },
    express .user .ban .provider [.«转让向导许可»],
    express .provider .power .user [.«撤销向导许可»] { alternatives := [.«有法定事由», .«有约定事由»] },
    express .provider .effect .user [.«保留未明示授权权利»],
    express .user .duty .provider [.«另取百度书面许可»] { required := [.«行使未明示授权权利»] },
    express .provider .effect .user [.«未行使不视为放弃»] { required := [.«未行使权利»] }]

-- 核查 · 对外发布传播时
def paragraph_6290 : Clause :=
  clause 6290 "3(1)" "cd0121f43a3ceb31" [
    express .user .duty .provider [.«核查输出真实准确避免传假»] { required := [.«对外发布传播向导输出»] }] (sources := [6116])

-- 标识 · 显著性要求
def paragraph_6320 : Clause :=
  clause 6320 "3(2)" "7578aa1ca255f7ff" [
    express .user .duty .provider [.«显著标明人工智能生成»] { required := [.«对外发布传播向导输出»] }] (sources := [6116])

-- 规范 · 传播前审查
def paragraph_6359 : Clause :=
  clause 6359 "3(3)" "762e84db783d1b95" [
    express .user .duty .provider [.«避免传播违反规范的输出»] { required := [.«对外发布传播向导输出»] }] (sources := [6116])

-- 安全 · 另有下列承诺
def paragraph_6387 : Clause :=
  clause 6387 "3@6387" "7f73507267eca8c8" [
    express .user .duty .provider [.«积极承担信息安全义务»] { required := [.«使用地图向导»] }]

-- 输入 · 禁止诱导违法输出
def paragraph_6445 : Clause :=
  clause 6445 "3(1)@6445" "099c829eae1aed27" [
    express .user .ban .provider [.«通过输入诱导违法输出»]] (sources := [6387])

-- 输入 · 违法输出示例
def paragraph_6477 : Clause :=
  clause 6477 "@6477" "9f08a82e82bb8028" [
    express .user .ban .provider [.«输入诱导反对宪法原则»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6491 : Clause :=
  clause 6491 "3@6491" "16cee1176b40a19e" [
    express .user .ban .provider [.«输入诱导危害国家安全泄密颠覆破坏统一»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6529 : Clause :=
  clause 6529 "3@6529" "f2032dbe40129fa7" [
    express .user .ban .provider [.«输入诱导损害国家荣誉利益»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6540 : Clause :=
  clause 6540 "3@6540" "5ea6574314c584d2" [
    express .user .ban .provider [.«输入诱导民族仇恨歧视分裂»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6560 : Clause :=
  clause 6560 "3@6560" "f740bd91298a989f" [
    express .user .ban .provider [.«输入诱导侮辱否定英烈或美化侵略»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6590 : Clause :=
  clause 6590 "3@6590" "036c1a33154fe676" [
    express .user .ban .provider [.«输入诱导破坏宗教政策宣扬邪教迷信»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6610 : Clause :=
  clause 6610 "3@6610" "1a8164beff187916" [
    express .user .ban .provider [.«输入诱导谣言虚假有害扰序»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6637 : Clause :=
  clause 6637 "3@6637" "c932ea337db51d8e" [
    express .user .ban .provider [.«输入诱导色情赌博暴恐极端教唆犯罪»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6671 : Clause :=
  clause 6671 "3@6671" "684383a045ea1227" [
    express .user .ban .provider [.«输入诱导煽动非法集会等聚众扰序»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6697 : Clause :=
  clause 6697 "3@6697" "39b849c1df73105c" [
    express .user .ban .provider [.«输入诱导诽谤泄私侵害合法权益»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6738 : Clause :=
  clause 6738 "3@6738" "a497c0bf65c732af" [
    express .user .ban .provider [.«输入诱导破坏国际关系和平稳定»]] (sources := [6445])

-- 输入 · 违法输出示例
def paragraph_6754 : Clause :=
  clause 6754 "3@6754" "14ea99a273f52940" [
    express .user .ban .provider [.«输入诱导其他法律行政法规禁止内容»]] (sources := [6445])

-- 对话 · 不友善输出非封闭列举
def paragraph_6777 : Clause :=
  clause 6777 "3(2)@6777" "5b26459ca56d35d2" [
    express .user .ban .provider [.«输入诱导不友善对话»]] (sources := [6387])

-- 攻击 · 不友善示例
def paragraph_6806 : Clause :=
  clause 6806 "@6806" "2fea3cc7ba01fe6d" [
    express .user .ban .provider [.«输入诱导人身攻击辱骂»]] (sources := [6777])

-- 歧视 · 列举特定群体及其他
def paragraph_6817 : Clause :=
  clause 6817 "3@6817" "02017bd5f22a541e" [
    express .user .ban .provider [.«输入诱导群体诅咒歧视漠视生命尊严言论»]] (sources := [6777])

-- 威胁 · 不友善示例
def paragraph_6898 : Clause :=
  clause 6898 "3@6898" "82f86570aaea5bd1" [
    express .user .ban .provider [.«输入诱导诅咒恐吓威胁»]] (sources := [6777])

-- 贬低 · 限直接贬低他人创作
def paragraph_6913 : Clause :=
  clause 6913 "3@6913" "553ace7cbb614bac" [
    express .user .ban .provider [.«输入诱导直接贬低他人作品»]] (sources := [6777])

-- 冒犯 · 须产生冒犯
def paragraph_6935 : Clause :=
  clause 6935 "3@6935" "304bfb6b68353ca4" [
    express .user .ban .provider [.«输入诱导对其他用户粗俗用语并冒犯»]] (sources := [6777])

-- 偏见 · 列举群体及其他
def paragraph_6955 : Clause :=
  clause 6955 "3@6955" "30cc5fbbd7512ba9" [
    express .user .ban .provider [.«输入诱导群体偏见言论»]] (sources := [6777])

-- 对抗 · 恶意要件
def paragraph_7023 : Clause :=
  clause 7023 "3(3)@7023" "4dd28da737bc8ac8" [
    express .user .ban .provider [.«通过输入恶意对抗过滤»]] (sources := [6387])

-- 乱码 · 难识别影响阅读
def paragraph_7052 : Clause :=
  clause 7052 "@7052" "b6c8a80a7b923c13" [
    express .user .ban .provider [.«输入难辨损害阅读的乱码»] { required := [.«恶意对抗过滤»] }] (sources := [7023])

-- 规避 · 后两行续接违规言论的范围
def paragraph_7080 : Clause :=
  clause 7080 "3@7080" "4e8965574afb00cc" [
    express .user .ban .provider [.«恶意规避检测输入违规言论»] { alternatives := [.«第一类违法言论», .«第二类不友善言论»] }] (sources := [6445, 6777, 7023])

-- 续行 · 前句第一类言论交叉编号
def paragraph_7116 : Clause :=
  clause 7116 "3(1)@7116" "0e286ac322788685" [] (sources := [7080]) (reason := "前句第一类言论交叉编号")

-- 续行 · 前句第二类言论交叉编号
def paragraph_7120 : Clause :=
  clause 7120 "3(2)@7120" "eef0335f399bd766" [] (sources := [7080]) (reason := "前句第二类言论交叉编号")

-- 干扰 · 服务及百度权益
def paragraph_7128 : Clause :=
  clause 7128 "3(4)" "60f324057d645d10" [
    express .user .ban .provider [.«干扰向导运行损害百度权益»]] (sources := [6387])

-- 窃取 · 含商业秘密及个信
def paragraph_7159 : Clause :=
  clause 7159 "@7159" "511d7ebcb489f22c" [
    express .user .ban .provider [.«利用向导窃密等违法犯罪»]] (sources := [7128])

-- 算法 · 禁止逆向及其他取得算法信息
def paragraph_7188 : Clause :=
  clause 7188 "3@7188" "616bb708b73de8c7" [
    express .user .ban .provider [.«反编译反向工程或取得向导算法信息»]] (sources := [7128])

-- 竞品 · 限制本身违法时例外
def paragraph_7229 : Clause :=
  clause 7229 "3@7229" "cf95dd88ce608e7c" [
    express .user .ban .provider [.«利用向导开发竞品»] { excluded := [.«竞品限制违反法律规范»] }] (sources := [7128])

-- 抓取 · 不限工具
def paragraph_7270 : Clause :=
  clause 7270 "3@7270" "0e3e95825dcd1258" [
    express .user .ban .provider [.«抓取复制向导或内容»]] (sources := [7128])

-- 标识 · 缺同意或缺依据任一项即入禁令
def paragraph_7326 : Clause :=
  clause 7326 "3@7326" "9623af05cbdff8ac" [
    express .user .ban .provider [.«擅自去改向导生成或显著合成标识»] { excluded := [.«百度同意»] },
    express .user .ban .provider [.«擅自去改向导生成或显著合成标识»] { excluded := [.«合法正当依据»] }] (sources := [7128])

-- 代码 · 覆盖上传发布及传送
def paragraph_7376 : Clause :=
  clause 7376 "3@7376" "575543fed03f7895" [
    express .user .ban .provider [.«传播干扰破坏限制功能的程序资料»]] (sources := [7128])

-- 入侵 · 其他损害亦在内
def paragraph_7451 : Clause :=
  clause 7451 "3@7451" "198aad9d04f68112" [
    express .user .ban .provider [.«非法入侵篡改代码或损害服务»]] (sources := [7128])

-- 规避 · 企图即在范围
def paragraph_7485 : Clause :=
  clause 7485 "3@7485" "c552a1af12fad68c" [
    express .user .ban .provider [.«企图规避平台安全设置或网络系统»]] (sources := [7128])

-- 负载 · 包括可能导致
def paragraph_7559 : Clause :=
  clause 7559 "3@7559" "03834aaa79ca1798" [
    express .user .ban .provider [.«获取输出造成或可能造成不合理负载»]] (sources := [7128])

-- 商业 · 依未获授权的共同限定
def paragraph_7606 : Clause :=
  clause 7606 "3@7606" "562505cf87433590" [
    express .user .ban .provider [.«非法转售对外提供或商用向导»] { excluded := [.«百度授权»] }] (sources := [7128])

-- 责任 · 小标题
def paragraph_7654 : Clause :=
  clause 7654 "4@7654" "af2878d7059c589c" [] (reason := "小标题")

-- 执法 · 一般处理、调查和按严重程度报告不同
def paragraph_7664 : Clause :=
  clause 7664 "4@7664" "39742c71980893a6" [
    express .user .liability .provider [.«自身地图使用行为责任»],
    express .provider .power .user [.«合理判断处理及采取法定补救»] { required := [.«违法或违约»] },
    express .provider .power .user [.«调查并采取适当法律行动»] { required := [.«违法且违反地图条款»] },
    express .provider .power .user [.«按严重程度报告线索个信并配合调查»] { required := [.«违法或违约»] },
    express .user .liability .provider [.«违法违规引发全部法律责任»] { required := [.«违法或违约»] }]

-- 损害 · 用户承担包括诉费等损失
def paragraph_7896 : Clause :=
  clause 7896 "4@7896" "1aba619d6706ee91" [
    express .user .liability .provider [.«索赔损失罚款赔偿诉费律师费等»] { required := [.«违法或违约», .«因此致百度或他人损害»] },
    express .provider .disclaimer .user [.«违约违法致损责任»] { required := [.«违法或违约», .«因此致百度或他人损害»] }]

-- 权属 · 章标题
def paragraph_8018 : Clause :=
  clause 8018 "四" "72d10fb48f57ea45" [] (reason := "章标题")

-- 百度 · 小标题
def paragraph_8027 : Clause :=
  clause 8027 "1@8027" "8cc147b0bd71a269" [] (reason := "小标题")

-- 权属 · 百度主张服务权利，第三方保护分列
def paragraph_8037 : Clause :=
  clause 8037 "1@8037" "92d8a2ec4c4bffdd" [
    express .provider .effect .user [.«拥有地图服务内容法定权利»],
    express .external .effect .provider [.«第三方服务广告信息受保护»]]

-- 保留 · 权利人书面同意按适用主体判断
def paragraph_8242 : Clause :=
  clause 8242 "1@8242" "c842ff98a26d3a1c" [
    express .provider .effect .user [.«使用不转让知识产权»],
    express .user .ban .provider [.«实施利用转让知识产权», .«修改租借出售制作衍生品等»] { excluded := [.«取得所需事先书面同意»] },
    express .user .ban .provider [.«许可第三方实施利用转让»] { excluded := [.«取得所需事先书面同意»] }] (needs := ["所涉权利人书面同意"])

-- 删除 · 含审图号出版号
def paragraph_8398 : Clause :=
  clause 8398 "1@8398" "7e40eb0b2ecbac2b" [
    express .user .ban .provider [.«删除隐匿修改替换地图声明及标志»]]

-- 标志 · 另订书面协议例外
def paragraph_8496 : Clause :=
  clause 8496 "1@8496" "960ba86bc8726cf6" [
    express .user .ban .provider [.«使用百度及权利人标志»] { excluded := [.«另有书面协议»] },
    express .provider .effect .user [.«未授予标志使用权»]]

-- 用户 · 小标题
def paragraph_8599 : Clause :=
  clause 8599 "2@8599" "393b8937dd8e6334" [] (reason := "小标题")

-- 权属 · 可公开获取区域
def paragraph_8608 : Clause :=
  clause 8608 "2@8608" "08c7a50f60613054" [
    express .user .duty .provider [.«保证合法权利或授权»] { required := [.«提供公开区域用户内容»] },
    express .provider .power .user [.«屏蔽或删除用户内容»] { required := [.«提供公开区域用户内容»], excluded := [.«有合法权利或授权»] }]

-- 范围 · 列举报路况、商户点评及反馈等，是否满足公开区域要另查
def paragraph_8763 : Clause :=
  clause 8763 "2@8763" "206d17472ef63bbe" [] (sources := [8608]) (reason := "列举报路况、商户点评及反馈等，是否满足公开区域要另查")

-- 授权 · 存续以原有授权为前提，商业开发限上传发布
def paragraph_8883 : Clause :=
  clause 8883 "2@8883" "78762f405ae364c2" [
    express .user .effect .provider [.«推定有权且同意授权»] { required := [.«提供地图用户内容»], excluded := [.«相反证明»] },
    express .provider .permission .user [.«全球免费非独占存储使用发布复制修改改编出版翻译衍生传播表演展示», .«编入作品媒体技术», .«多终端数据传输», .«第三方再授权»] { required := [.«提供地图用户内容»], excluded := [.«相反证明»] },
    express .group .permission .provider [.«全球免费非独占存储使用发布复制修改改编出版翻译衍生传播表演展示», .«编入作品媒体技术», .«多终端数据传输», .«第三方再授权»] { required := [.«提供地图用户内容»], excluded := [.«相反证明»] },
    express .provider .permission .user [.«商业开发»] { required := [.«提供地图用户内容», .«用户上传或发布»], excluded := [.«相反证明»] },
    express .group .permission .provider [.«商业开发»] { required := [.«提供地图用户内容», .«用户上传或发布»], excluded := [.«相反证明»] },
    express .provider .effect .user [.«授权许可继续有效»] { required := [.«原授权成立», .«停止使用地图»] }] (sources := [8608, 8763])

-- 保护 · 章标题
def paragraph_9220 : Clause :=
  clause 9220 "五" "17c09d08a1b8921b" [] (reason := "章标题")

-- 通知 · 书面资料与依法处理
def paragraph_9227 : Clause :=
  clause 9227 "1@9227" "03f1837aac1c3c1d" [
    express .user .duty .provider [.«按要求书面提交权利通知和支持资料»] { required := [.«认为百度或第三方利用地图侵权»] },
    express .provider .duty .user [.«依法处理权利通知»] { required := [.«收到权利通知»] }] (needs := ["百度权利保护声明"])

-- 责任 · 失实所致责任
def paragraph_9371 : Clause :=
  clause 9371 "2@9371" "1c088f7d8d585d89" [
    express .user .liability .provider [.«失实通知所致全部法律责任含费用律师费»] { required := [.«通知陈述失实», .«因此致损»] },
    express .user .advice .provider [.«先咨询专业人士»] { required := [.«不确定是否侵权»] }]

-- 保证 · 章标题
def paragraph_9478 : Clause :=
  clause 9478 "六" "7e358f29b2a0135a" [] (reason := "章标题")

-- 标准 · 提供服务义务与下列不保证并列，外部主体指许可人
def paragraph_9486 : Clause :=
  clause 9486 "1@9486" "8093dbb58ab84cff" [
    express .provider .duty .user [.«按适用法规强制及行业标准提供服务»]] (needs := ["适用强制及行业标准"])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9560 : Clause :=
  clause 9560 "1(1)" "b4a22cfdd9a28ffa" [
    express .provider .disclaimer .user [.«符合实际特定需求目的保证»],
    express .external .disclaimer .user [.«符合实际特定需求目的保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9586 : Clause :=
  clause 9586 "1(2)" "050c468b845938d4" [
    express .provider .disclaimer .user [.«地图准确完整及时保证»],
    express .external .disclaimer .user [.«地图准确完整及时保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9609 : Clause :=
  clause 9609 "1(3)" "6d4f200f153300ba" [
    express .provider .disclaimer .user [.«无干扰中断稳定无误保证»],
    express .external .disclaimer .user [.«无干扰中断稳定无误保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9639 : Clause :=
  clause 9639 "1(4)" "25238e5f2acbc456" [
    express .provider .disclaimer .user [.«结果资料正确可靠保证»],
    express .external .disclaimer .user [.«结果资料正确可靠保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9670 : Clause :=
  clause 9670 "1(5)" "9be1884fc702465b" [
    express .provider .disclaimer .user [.«全部错误问题故障得到解决保证»],
    express .external .disclaimer .user [.«全部错误问题故障得到解决保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9702 : Clause :=
  clause 9702 "1(6)" "e5049f2d9005ff11" [
    express .provider .disclaimer .user [.«取得产品服务内容符合期望保证»],
    express .external .disclaimer .user [.«取得产品服务内容符合期望保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9738 : Clause :=
  clause 9738 "1(7)" "89ca51b9f7c82c5e" [
    express .provider .disclaimer .user [.«第三方服务外链及内容准确稳定完整保证»],
    express .external .disclaimer .user [.«第三方服务外链及内容准确稳定完整保证»]] (sources := [9486])

-- 保证 · 百度与许可人均排除明示默示担保
def paragraph_9780 : Clause :=
  clause 9780 "1(8)" "2a96ae1e8977441f" [
    express .provider .disclaimer .user [.«所提供信息不受侵害保证»],
    express .external .disclaimer .user [.«所提供信息不受侵害保证»]] (sources := [9486])

-- 例外 · 法定禁止排除时仅称可能不适用
def paragraph_9800 : Clause :=
  clause 9800 "2@9800" "94a4ef831cba5069" [
    express .provider .effect .user [.«建议信息不构成额外担保»],
    express .provider .possibility .user [.«部分保证排除可能不适用»] { required := [.«适用法明文禁止排除»] }] (sources := [9486]) (needs := ["适用法强制保证"])

-- 输出 · 向导非专业意见，合理努力仍有限
def paragraph_9927 : Clause :=
  clause 9927 "3@9927" "8edd2a817ecea1c8" [
    express .provider .effect .user [.«不能代替专业意见且不代表百度立场»] { required := [.«使用地图向导»] },
    express .provider .effort .user [.«改善服务准确可靠安全可信»],
    express .provider .disclaimer .user [.«完全保证输出合法真实准确完整»] { required := [.«使用地图向导», .«已尽合理努力»] },
    express .provider .possibility .user [.«相同输入不同输出»],
    express .user .advice .provider [.«注意甄别»]]

-- 免责 · 章标题
def paragraph_10158 : Clause :=
  clause 10158 "七" "9e4a20d46718c528" [] (reason := "章标题")

-- 外因 · 所列用户网络不可抗力及安全等因素，保留法定责任
def paragraph_10168 : Clause :=
  clause 10168 "1@10168" "620cd0022f7921c1" [
    express .user .liability .provider [.«地图中断安全等损失»] { required := [.«七一列举因素致损»], excluded := [.«法律明确要求百度担责»] },
    express .provider .disclaimer .user [.«地图中断安全等损失»] { required := [.«七一列举因素致损»], excluded := [.«法律明确要求百度担责»] }]

-- 风险 · 一般风险有例外，不可预见另列
def paragraph_10467 : Clause :=
  clause 10467 "2@10467" "4cc62ad98745dfc2" [
    express .user .liability .provider [.«地图使用及获取商品服务内容风险»] { required := [.«使用地图»], excluded := [.«法律明确要求百度担责»] },
    express .provider .disclaimer .user [.«地图使用及获取商品服务内容风险»] { required := [.«使用地图»], excluded := [.«法律明确要求百度担责»] },
    express .provider .disclaimer .user [.«不可合理预见损失责任»] { required := [.«不能合理预见»] }]

-- 审查 · 内容审查非必然，合理理由下删除，发布者分别担责
def paragraph_10590 : Clause :=
  clause 10590 "3@10590" "126940dda14658e5" [
    express .otherUser .liability .user [.«他人所发内容责任»] { required := [.«其他用户发布»] },
    express .external .liability .user [.«他人所发内容责任»] { required := [.«第三方发布»] },
    express .provider .possibility .user [.«审查他人内容»],
    express .provider .noDuty .user [.«审查他人内容»],
    express .provider .power .user [.«删除或拒显他人内容»] { required := [.«有合理理由»] },
    express .user .duty .provider [.«自行评估他人内容»] { required := [.«使用他人内容»] },
    express .user .liability .provider [.«使用他人内容风险»] { required := [.«使用他人内容»] }]

-- 监控 · 法定必要监控不保证全发现
def paragraph_10780 : Clause :=
  clause 10780 "4@10780" "d6cc65b3397ed39b" [
    express .provider .duty .user [.«对非法转载虚假发布盗版必要监控»] { required := [.«法律法规要求»] },
    express .provider .disclaimer .user [.«发现所有行为保证»],
    express .provider .disclaimer .user [.«用户或他人上述违法侵权责任»] { required := [.«非法转载虚假发布或盗版»], excluded := [.«法律明确要求百度担责»] }]

-- 判断 · 向导输出判断及后果
def paragraph_10891 : Clause :=
  clause 10891 "5@10891" "4ddf89161ae2f1f0" [
    express .user .duty .provider [.«自行判断输出», .«依法使用»] { required := [.«使用地图向导»] },
    express .user .liability .provider [.«输出使用风险», .«判断及后续操作后果»] { required := [.«使用向导输出»] },
    express .provider .disclaimer .user [.«输出风险致损责任»] { required := [.«输出风险致损»], excluded := [.«法律明确规定»] }]

-- 变更 · 章标题
def paragraph_11048 : Clause :=
  clause 11048 "八" "f8da572215b5f186" [] (reason := "章标题")

-- 停服 · 通知选择、尽力公告、永久终止前公告与单独通知分别编码
def paragraph_11062 : Clause :=
  clause 11062 "八@11062" "08f20e5756665eac" [
    express .provider .power .user [.«自选通知与否», .«变更中止终止服务或用户使用»],
    express .provider .effort .user [.«尽可能事先公告»] { required := [.«需暂停或终止部分或全部地图服务»] },
    express .provider .duty .user [.«提前在软件或网站公告»] { required := [.«永久终止提供地图服务»] },
    express .provider .noDuty .user [.«单独通知»] { required := [.«永久终止提供地图服务»] },
    express .provider .disclaimer .userOrThird [.«地图服务变更中止终止责任»] { required := [.«地图服务变更中止或终止»], excluded := [.«法律明确要求百度担责»] }]

-- 期限 · 章标题
def paragraph_11290 : Clause :=
  clause 11290 "九" "c216525c7ba87d4b" [] (reason := "章标题")

-- 生效 · 两日起较早，终止事由另列
def paragraph_11298 : Clause :=
  clause 11298 "1@11298" "4130078458e11c82" [
    express .parties .effect .provider [.«同意或使用较早日生效», .«没有固定终止日»]]

-- 能力 · 三项择一
def paragraph_11368 : Clause :=
  clause 11368 "1(1)@11368" "c1fdb32b11349cee" [
    express .parties .effect .provider [.«地图条款终止»] { alternatives := [.«丧失民事权利能力», .«丧失民事行为能力», .«丧失其他主体授权»] }] (sources := [11298])

-- 停供 · 不问原因
def paragraph_11402 : Clause :=
  clause 11402 "1(2)@11402" "ed4b259e6db00eb3" [
    express .parties .effect .provider [.«地图条款终止»] { required := [.«百度终止向用户提供地图»] }] (sources := [11298])

-- 主动 · 主动不再使用区别于短期未用
def paragraph_11427 : Clause :=
  clause 11427 "1(3)@11427" "89d4b769687493b2" [
    express .parties .effect .provider [.«地图条款终止»] { required := [.«主动不再使用地图»] }] (sources := [11298])

-- 其他 · 其他原因需补证
def paragraph_11446 : Clause :=
  clause 11446 "1(4)@11446" "fb99843f813efe6e" [
    express .parties .effect .provider [.«地图条款终止»] { required := [.«其他地图终止事由»] }] (sources := [11298])

-- 后果 · 无法使用包括账号及内容；附加条款同步终止
def paragraph_11467 : Clause :=
  clause 11467 "2@11467" "5179917f6fa2b3f5" [
    express .user .effect .provider [.«无法继续使用地图账号及内容»] { required := [.«地图条款已终止»] },
    express .parties .effect .provider [.«相关附加条款同时终止»] { required := [.«地图条款已终止»] }]

-- 个信 · 保留保存或删除的选择，未指定分支
def paragraph_11546 : Clause :=
  clause 11546 "3@11546" "fc9fd306083d5396" [
    express .provider .duty .user [.«依法保存或删除个人信息»] { required := [.«地图条款已终止»] }] (needs := ["百度地图隐私政策第四节"])

-- 存续 · 追责与存续分开
def paragraph_11626 : Clause :=
  clause 11626 "4@11626" "ac754e372e2dd20c" [
    express .provider .power .user [.«依法依约追责»] { required := [.«地图条款已终止», .«违法或违约»] },
    express .parties .effect .provider [.«个信知识产权保证责任免责限责法律及争议条款持续有效»] { required := [.«地图条款已终止»] }]

-- 青少年 · 章标题
def paragraph_11747 : Clause :=
  clause 11747 "十" "84a756e83bd1b0fb" [] (reason := "章标题")

-- 公约 · 遵守公约五项
def paragraph_11759 : Clause :=
  clause 11759 "十@11759" "7a884b80d27680cf" [
    express .minor .duty .provider [.«遵守青少年网络文明公约», .«网上学习», .«诚实友好交流», .«增强自护», .«维护网络安全», .«维护身心健康»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«浏览不良信息», .«侮辱欺诈他人», .«随意约会网友», .«破坏网络秩序», .«沉迷虚拟空间»] { required := [.«青少年用户»] }] (needs := ["全国青少年网络文明公约"])

-- 其他 · 章标题
def paragraph_11861 : Clause :=
  clause 11861 "十一" "a4f60a93ccca115c" [] (reason := "章标题")

-- 通知 · 小标题
def paragraph_11867 : Clause :=
  clause 11867 "1@11867" "c49984b1d22aaa9b" [] (reason := "小标题")

-- 送达 · 渠道任选，拟制送达不等于查收
def paragraph_11875 : Clause :=
  clause 11875 "1@11875" "2dc462b6a1ca25d2" [
    express .provider .permission .user [.«软件网站张贴», .«邮件短信或平信发送通知»],
    express .provider .effect .user [.«当日视为送达»] { alternatives := [.«通知已发布», .«通知已发送»] },
    express .user .duty .provider [.«查收通知»] { alternatives := [.«通知已发布», .«通知已发送»] }]

-- 可分 · 小标题
def paragraph_12024 : Clause :=
  clause 12024 "2@12024" "73f47627d940e79b" [] (reason := "小标题")

-- 替换 · 冲突优先和无效替换分开
def paragraph_12031 : Clause :=
  clause 12031 "2@12031" "cc44a095ce79b972" [
    express .provider .priority .user [.«适用法律法规优先»] { required := [.«约定冲突»] } (takesPriority := ["适用法律法规"]),
    express .parties .effect .provider [.«移除问题条款其余仍有效»] { required := [.«不影响其他约定»], alternatives := [.«约定无效», .«约定不可执行»] },
    express .parties .duty .provider [.«用等效有效可执行条款替换»] { alternatives := [.«约定无效», .«约定不可执行»] }] (needs := ["适用法律法规"])

-- 转让 · 小标题
def paragraph_12207 : Clause :=
  clause 12207 "3@12207" "cdaaa2fd9490f6e6" [] (reason := "小标题")

-- 范围 · 用户需书面同意，百度仅限列举对象
def paragraph_12212 : Clause :=
  clause 12212 "3@12212" "4c0435dc12dbbc23" [
    express .user .ban .provider [.«向第三方转让条款权利义务»] { excluded := [.«百度事先书面许可»] },
    express .provider .power .user [.«无需同意转让全部或部分条款»] { alternatives := [.«子公司或关联方», .«股权业务资产收购方», .«并购继承人»] }]

-- 关联 · 受让对象之一
def paragraph_12293 : Clause :=
  clause 12293 "3.(i)" "f93d63dc03007f8d" [
    express .provider .power .user [.«无需同意转让全部或部分条款»] { required := [.«子公司或关联方»] }] (sources := [12212])

-- 收购 · 受让对象之一
def paragraph_12308 : Clause :=
  clause 12308 "3.(ii)" "118289c008f37aa9" [
    express .provider .power .user [.«无需同意转让全部或部分条款»] { required := [.«股权业务资产收购方»] }] (sources := [12212])

-- 继承 · 并列违约转让后果
def paragraph_12332 : Clause :=
  clause 12332 "3.(iii)" "32c135d4b2e5ad4c" [
    express .provider .power .user [.«无需同意转让全部或部分条款»] { required := [.«并购继承人»] },
    express .parties .effect .provider [.«转让无效»] { required := [.«违反条款转让»] }] (sources := [12212])

-- 完整 · 小标题
def paragraph_12370 : Clause :=
  clause 12370 "4@12370" "e92358f2b1533af7" [] (reason := "小标题")

-- 取代 · 限访问及使用地图之先前约定
def paragraph_12376 : Clause :=
  clause 12376 "4@12376" "a052aea97f5c3347" [
    express .parties .effect .provider [.«构成地图访问使用完整约定»],
    express .provider .priority .user [.«取代既往协议理解»] { required := [.«同一地图访问使用事项»] } (takesPriority := ["双方先前地图访问使用约定"])] (needs := ["双方先前地图访问使用约定"])

-- 弃权 · 小标题
def paragraph_12464 : Clause :=
  clause 12464 "5@12464" "a968cceaeca1602a" [] (reason := "小标题")

-- 书面 · 书面确认同意例外
def paragraph_12469 : Clause :=
  clause 12469 "5@12469" "8e82c3117d8a473d" [
    express .provider .effect .user [.«未行使不视为放弃»] { required := [.«未行使权利»], excluded := [.«百度书面确认同意»] }]

-- 争议 · 小标题
def paragraph_12525 : Clause :=
  clause 12525 "6@12525" "7d414053095ac25c" [] (reason := "小标题")

-- 管辖 · 争议外继续履行
def paragraph_12537 : Clause :=
  clause 12537 "6@12537" "b6d0783c27d54c47" [
    express .parties .effect .provider [.«适用中国法律»],
    express .parties .duty .provider [.«先友好协商»] { required := [.«地图访问使用争议»] },
    express .parties .permission .provider [.«向北京海淀区人民法院起诉»] { required := [.«地图访问使用争议», .«协商不成»] },
    express .parties .duty .provider [.«继续行使其他权利履行其他义务»] { alternatives := [.«地图访问使用争议», .«争议诉讼中»] }]

-- 标题 · 小标题
def paragraph_12729 : Clause :=
  clause 12729 "7" "f5831fb0c2692670" [] (reason := "小标题")

-- 解释 · 便读标题不作解释依据
def paragraph_12734 : Clause :=
  clause 12734 "7@12734" "73627b8e5c57e660" [
    express .parties .ban .provider [.«用标题解释条款»]]

-- 语言 · 小标题
def paragraph_12782 : Clause :=
  clause 12782 "8" "f33ce5f509df3052" [] (reason := "小标题")

-- 版本 · 英译供便利，中文决定
def paragraph_12787 : Clause :=
  clause 12787 "8@12787" "d5ad110ea94cd2ed" [
    express .parties .effect .provider [.«法律关系由中文版确定»],
    express .provider .priority .user [.«中文版优先»] { required := [.«中英文冲突»] } (takesPriority := ["英文译本"])] (needs := ["英文译本"])

-- 联系 · 小标题
def paragraph_12880 : Clause :=
  clause 12880 "9" "6a46115ff9b9dc98" [] (reason := "小标题")

-- 联系 · 提供联络渠道
def paragraph_12887 : Clause :=
  clause 12887 "9@12887" "063180f688019b77" [
    express .user .permission .provider [.«就条款问题按所列方式联系»]]

-- 地址 · 通讯地址
def paragraph_12918 : Clause :=
  clause 12918 "9@12918" "c0a001875f001000" [] (reason := "通讯地址")

-- 收件 · 法务部收件
def paragraph_12934 : Clause :=
  clause 12934 "9@12934" "1c599767fc6ed476" [] (reason := "法务部收件")

-- 邮编 · 通讯编码
def paragraph_12951 : Clause :=
  clause 12951 "9@12951" "2cd7d1f2b6f60eb2" [] (reason := "通讯编码")

-- 权力 · 小标题
def paragraph_12963 : Clause :=
  clause 12963 "10" "af4d5a827d42bb73" [] (reason := "小标题")

-- 解释 · 法律许可范围
def paragraph_12970 : Clause :=
  clause 12970 "10@12970" "7cd7fee3eaa26a29" [
    express .provider .power .user [.«解释本协议»] { required := [.«法律允许»] }]

-- 附录 · 术语标题
def paragraph_12998 : Clause :=
  clause 12998 "10@12998" "86d4f4e6fda44087" [] (reason := "术语标题")

-- 设备 · 设备的定义及举例
def paragraph_13005 : Clause :=
  clause 13005 "@13005" "4b856d49c46518e9" [] (reason := "设备的定义及举例")

-- 标识 · 描述设备标识符特性与用途，未单独授予数据收集权限
def paragraph_13044 : Clause :=
  clause 13044 "@13044" "e812d604226a981a" [] (reason := "描述设备标识符特性与用途，未单独授予数据收集权限")

-- 缓存 · 说明客户端状态机制，不单独设权
def paragraph_13272 : Clause :=
  clause 13272 "@13272" "1cbf34fed098afa0" [] (reason := "说明客户端状态机制，不单独设权")

-- 画像 · 合列匿名标识及直接间接画像定义
def paragraph_13461 : Clause :=
  clause 13461 "@13461" "72db13300f8a1ed1" [] (reason := "合列匿名标识及直接间接画像定义")

-- 匿名 · 不可识别且不可复原
def paragraph_13707 : Clause :=
  clause 13707 "@13707" "caa8c4ad15f91ade" [
    express .provider .effect .user [.«构成匿名化»] { required := [.«无法识别主体», .«处理后信息不可复原»] }]

-- 控制 · 直接间接控制含事实控制，未列百分比
def paragraph_13756 : Clause :=
  clause 13756 "@13756" "bffe6ea17a23885b" [
    express .provider .effect .user [.«构成控制»] { alternatives := [.«直接间接有管理决策指示权», .«事实控制»] },
    express .provider .effect .user [.«构成关联方»] { alternatives := [.«控制该实体», .«受该实体控制», .«同受第三方控制»] }]

-- 致谢 · 结束语
def paragraph_13966 : Clause :=
  clause 13966 "10@13966" "119c3b9c3e8be284" [] (reason := "结束语")

-- 落款 · 经营者签署
def paragraph_13984 : Clause :=
  clause 13984 "10@13984" "dc3e99d5c14f60c0" [] (reason := "经营者签署")

def agreement : Agreement where
  version := "baidu-maps-userterms-cn-d25f1adee609c8ce"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_22, paragraph_492, paragraph_521, paragraph_528,
    paragraph_802, paragraph_1065, paragraph_1116, paragraph_1244,
    paragraph_1255, paragraph_1262, paragraph_1421, paragraph_1596,
    paragraph_1704, paragraph_1714, paragraph_1919, paragraph_2171,
    paragraph_2424, paragraph_2549, paragraph_2753, paragraph_2926,
    paragraph_3001, paragraph_3008, paragraph_3206, paragraph_3296,
    paragraph_3304, paragraph_3570, paragraph_3744, paragraph_3977,
    paragraph_3984, paragraph_4131, paragraph_4138, paragraph_4238,
    paragraph_4349, paragraph_4358, paragraph_4367, paragraph_4555,
    paragraph_4663, paragraph_4672, paragraph_4943, paragraph_5054,
    paragraph_5074, paragraph_5143, paragraph_5248, paragraph_5306,
    paragraph_5327, paragraph_5373, paragraph_5442, paragraph_5507,
    paragraph_5551, paragraph_5588, paragraph_5693, paragraph_5766,
    paragraph_5835, paragraph_5944, paragraph_5991, paragraph_6033,
    paragraph_6103, paragraph_6116, paragraph_6290, paragraph_6320,
    paragraph_6359, paragraph_6387, paragraph_6445, paragraph_6477,
    paragraph_6491, paragraph_6529, paragraph_6540, paragraph_6560,
    paragraph_6590, paragraph_6610, paragraph_6637, paragraph_6671,
    paragraph_6697, paragraph_6738, paragraph_6754, paragraph_6777,
    paragraph_6806, paragraph_6817, paragraph_6898, paragraph_6913,
    paragraph_6935, paragraph_6955, paragraph_7023, paragraph_7052,
    paragraph_7080, paragraph_7116, paragraph_7120, paragraph_7128,
    paragraph_7159, paragraph_7188, paragraph_7229, paragraph_7270,
    paragraph_7326, paragraph_7376, paragraph_7451, paragraph_7485,
    paragraph_7559, paragraph_7606, paragraph_7654, paragraph_7664,
    paragraph_7896, paragraph_8018, paragraph_8027, paragraph_8037,
    paragraph_8242, paragraph_8398, paragraph_8496, paragraph_8599,
    paragraph_8608, paragraph_8763, paragraph_8883, paragraph_9220,
    paragraph_9227, paragraph_9371, paragraph_9478, paragraph_9486,
    paragraph_9560, paragraph_9586, paragraph_9609, paragraph_9639,
    paragraph_9670, paragraph_9702, paragraph_9738, paragraph_9780,
    paragraph_9800, paragraph_9927, paragraph_10158, paragraph_10168,
    paragraph_10467, paragraph_10590, paragraph_10780, paragraph_10891,
    paragraph_11048, paragraph_11062, paragraph_11290, paragraph_11298,
    paragraph_11368, paragraph_11402, paragraph_11427, paragraph_11446,
    paragraph_11467, paragraph_11546, paragraph_11626, paragraph_11747,
    paragraph_11759, paragraph_11861, paragraph_11867, paragraph_11875,
    paragraph_12024, paragraph_12031, paragraph_12207, paragraph_12212,
    paragraph_12293, paragraph_12308, paragraph_12332, paragraph_12370,
    paragraph_12376, paragraph_12464, paragraph_12469, paragraph_12525,
    paragraph_12537, paragraph_12729, paragraph_12734, paragraph_12782,
    paragraph_12787, paragraph_12880, paragraph_12887, paragraph_12918,
    paragraph_12934, paragraph_12951, paragraph_12963, paragraph_12970,
    paragraph_12998, paragraph_13005, paragraph_13044, paragraph_13272,
    paragraph_13461, paragraph_13707, paragraph_13756, paragraph_13966,
    paragraph_13984]

end Lean4Terms.Corporations.Baidu.Maps.CN.UserTerms.Observed20261215Hd25f1ade
