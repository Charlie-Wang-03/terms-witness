import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029

open Lean4Terms.Agreements

-- 问候 · 欢迎语
def paragraph_20 : Clause :=
  clause 20 "@20" "496349e4c9821214" [] (reason := "欢迎语")

-- 范围 · 产品别称限定，不覆盖其他移动应用
def paragraph_40 : Clause :=
  clause 40 "@40" "e77d027f0aa2ce77" [
    express .provider .effect .user [.«仅指百度移动应用»]]

-- 附加 · 使用相应服务才并入产品要求
def paragraph_205 : Clause :=
  clause 205 "@205" "6880bb5ba3b14b34" [
    express .provider .duty .user [.«随服务提供附加条款»] { required := [.«存在附加条款»] },
    express .parties .effect .provider [.«纳入附加条款»] { required := [.«存在附加条款», .«使用对应服务»] }] (needs := ["附加条款及产品要求"])

-- 修订 · 公布替代与继续用接受分开
def paragraph_291 : Clause :=
  clause 291 "@291" "01ffcfd19e7a61d7" [
    express .provider .effect .user [.«新版即代旧版»] { required := [.«公布新版»] },
    express .user .permission .provider [.«随时查阅最新条款»],
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«继续使用»] }]

-- 监护 · 阅读陪同和使用或供信前同意
def paragraph_428 : Clause :=
  clause 428 "@428" "bde99df7744af038" [
    express .minor .duty .provider [.«监护人陪同阅读»] { required := [.«未满十八岁»] },
    express .minor .duty .provider [.«事先征得监护人同意»] { required := [.«未满十八岁»], alternatives := [.«使用», .«提供信息»] }]

-- 内容 · 小标题
def paragraph_509 : Clause :=
  clause 509 "1.1" "b9fbdbe893dfc15d" [] (reason := "小标题")

-- 范围 · 搜索互动等与第三方服务分列，发删帖双向同步
def paragraph_518 : Clause :=
  clause 518 "1.1@518" "e6342a29cc4d9b13" [
    express .provider .effect .user [.«发布互动属存储空间服务»],
    express .provider .effect .user [.«同步分发至贴吧»] { required := [.«应用发帖»] },
    express .provider .effect .user [.«跨端同步发删帖»] { alternatives := [.«贴吧发帖», .«贴吧删帖», .«应用发帖», .«应用删帖»] }] (needs := ["贴吧协议@BT", "第三方服务条款"])

-- 形式 · 小标题
def paragraph_867 : Clause :=
  clause 867 "1.2" "ff5d3b3fdfa66f0b" [] (reason := "小标题")

-- 使用 · 个人不可转让非排他且有目的限制
def paragraph_876 : Clause :=
  clause 876 "1.2.1" "6512de717ff1f8e0" [
    express .user .duty .provider [.«下载软件»] { required := [.«使用本服务»] },
    express .user .permission .provider [.«个人非排他使用»] { required := [.«为访问或使用本服务»] },
    express .user .ban .provider [.«转让软件许可», .«其他目的使用软件服务»]]

-- 版本 · 终端匹配义务
def paragraph_963 : Clause :=
  clause 963 "1.2.2" "6121755347627eac" [
    express .user .duty .provider [.«选择终端匹配版本»]]

-- 许可 · 小标题
def paragraph_1036 : Clause :=
  clause 1036 "1.3" "97abf57261758723" [] (reason := "小标题")

-- 安装 · 单机非商业许可可撤销，未授权复制受限
def paragraph_1048 : Clause :=
  clause 1048 "1.3.1" "b665d5b1a182513a" [
    express .user .permission .provider [.«单机安装使用显示运行»] { required := [.«非商业目的», .«单一终端»] },
    express .provider .power .user [.«撤销软件许可»],
    express .user .ban .provider [.«转让软件许可»],
    express .user .ban .provider [.«销售复制改编传播预装捆绑等未授权访问使用»] { excluded := [.«百度事先书面许可»] }]

-- 备份 · 数量目的及版权信息要求
def paragraph_1198 : Clause :=
  clause 1198 "1.3.2" "25a3e87d7f4b8f08" [
    express .user .permission .provider [.«复制一个备份副本»] { required := [.«为使用软件服务», .«仅作备份»] },
    express .user .duty .provider [.«包含全部原著作权信息»] { required := [.«制作备份»] }]

-- 保留 · 未授予权利须另取书面许可
def paragraph_1260 : Clause :=
  clause 1260 "1.3.3" "344969d6f626a267" [
    express .provider .effect .user [.«保留未明示授权权利»],
    express .user .duty .provider [.«另取百度书面许可»] { required := [.«行使未明示授权权利»] },
    express .provider .effect .user [.«未行使不视为放弃»] { required := [.«未行使权利»] }]

-- 获取 · 小标题
def paragraph_1370 : Clause :=
  clause 1370 "2.1" "3d6559499d2e09ae" [] (reason := "小标题")

-- 渠道 · 官网或获授权第三方
def paragraph_1380 : Clause :=
  clause 1380 "2.1.1" "8ea1c60b2f188793" [
    express .user .permission .provider [.«官网获取软件», .«从获授权第三方获取»]]

-- 风险 · 非授权渠道包括同名程序
def paragraph_1426 : Clause :=
  clause 1426 "2.1.2" "ff65fe7a59193bf5" [
    express .provider .disclaimer .user [.«正常使用保证», .«因此致损责任»] { required := [.«从未经授权第三方获取软件或同名程序»] }]

-- 安装 · 小标题
def paragraph_1503 : Clause :=
  clause 1503 "2.2" "76ca49dc0d18415a" [] (reason := "小标题")

-- 选择 · 按终端选版
def paragraph_1516 : Clause :=
  clause 1516 "2.2.1" "0076ba19f6adf242" [
    express .provider .possibility .user [.«开发不同终端版本»],
    express .user .duty .provider [.«按实际选择合适版本安装»]]

-- 步骤 · 下载后依提示
def paragraph_1571 : Clause :=
  clause 1571 "2.2.2" "fbe19b9b93223762" [
    express .user .duty .provider [.«按提示正确安装»] { required := [.«已下载安装程序»] }]

-- 推荐 · 用户可拒绝
def paragraph_1604 : Clause :=
  clause 1604 "2.2.3" "f3da64802413eb8d" [
    express .provider .possibility .user [.«推荐其他软件»] { required := [.«安装时»] },
    express .user .permission .provider [.«选择安装或拒绝»] { required := [.«推荐安装其他软件»] }]

-- 卸载 · 可以自行卸载，原因征询非强制
def paragraph_1660 : Clause :=
  clause 1660 "2.2.4" "9738ebc4a5fd5935" [
    express .user .permission .provider [.«自行卸载»] { alternatives := [.«不再需要», .«需要安装新版»] },
    express .user .advice .provider [.«告知卸载原因»] { required := [.«愿帮助改进»] }]

-- 更新 · 小标题
def paragraph_1724 : Clause :=
  clause 1724 "2.3" "c8c5a9324d9c2aae" [] (reason := "小标题")

-- 迭代 · 新服务和更新无固定周期
def paragraph_1734 : Clause :=
  clause 1734 "2.3.1" "a79509f5b100d16f" [
    express .provider .effort .user [.«开发新服务»],
    express .provider .duty .user [.«不时提供更新»]]

-- 功能 · 变动可能性
def paragraph_1816 : Clause :=
  clause 1816 "2.3.2" "22abf2f85f4842e4" [
    express .provider .possibility .user [.«更新或改变限制部分功能»]]

-- 旧版 · 新版发布后不保可用或客服
def paragraph_1877 : Clause :=
  clause 1877 "2.3.3" "afe9ada81c02e920" [
    express .user .possibility .provider [.«旧版无法使用»] { required := [.«新版已发布»] },
    express .provider .disclaimer .user [.«旧版可用及客服保证»] { required := [.«新版已发布»] },
    express .user .advice .provider [.«核对下载最新版»]]

-- 停服 · 双方表述不同
def paragraph_1945 : Clause :=
  clause 1945 "2.3.4" "8da36f7ed4cbf685" [
    express .user .permission .provider [.«随时停止使用»],
    express .provider .possibility .user [.«随时停服或增加限制»]]

-- 搜索 · 自动链接聚合，注明条款保留
def paragraph_2027 : Clause :=
  clause 2027 "3.1" "ee66303cf3c5db8b" [
    express .provider .effect .user [.«自动生成第三方链接或聚合»] { required := [.«搜索»] },
    express .provider .disclaimer .user [.«使用应用意外疏忽侵权损失责任»] { excluded := [.«另有注明服务条款»] }] (needs := ["注明服务条款"])

-- 页面 · 外部网页和聚合由他人提供
def paragraph_2196 : Clause :=
  clause 2196 "3.2" "74b17f82233e18ff" [
    express .provider .disclaimer .user [.«第三方内容合法性保证及责任»] { required := [.«搜索链接第三方页面或聚合»] }]

-- 立场 · 不推论赞成
def paragraph_2294 : Clause :=
  clause 2294 "3.3" "ea57e56c7baa924f" [
    express .provider .effect .user [.«搜索结果不代表赞成»] { required := [.«搜索»] }]

-- 风险 · 搜索风险与不可用区分
def paragraph_2363 : Clause :=
  clause 2363 "3.4" "2907617b1336ce8d" [
    express .user .liability .provider [.«搜索结果风险»] { required := [.«使用搜索结果»] },
    express .provider .disclaimer .user [.«满足需求不中断及安全正确及时合法保证»] { required := [.«搜索»] },
    express .provider .disclaimer .user [.«无法正常使用法律责任»] { required := [.«无法正常使用»] }]

-- 通信 · 更新需连接服务器
def paragraph_2509 : Clause :=
  clause 2509 "3.5" "6150f4f1d613da52" [
    express .provider .effect .user [.«维持服务器通信以更新»] { required := [.«移动搜索»] }]

-- 收录 · 网站拒绝收录有两条途径
def paragraph_2595 : Clause :=
  clause 2595 "3.6" "b58a3b56ce3e7dbf" [
    express .external .duty .provider [.«及时反映或按协议标记»] { required := [.«网站不愿被收录»] },
    express .provider .effect .user [.«视为可收录»] { excluded := [.«网站及时反映», .«拒绝收录标记»] }] (needs := ["拒绝蜘蛛协议"])

-- 声明 · 三份外部文件
def paragraph_2713 : Clause :=
  clause 2713 "3.7" "44f4961610a109f8" [
    express .user .duty .provider [.«阅读并遵守搜索权利声明免责及应用隐私政策»] { required := [.«使用»] }] (needs := ["搜索权利声明", "搜索免责声明", "百度应用隐私政策"])

-- 账号 · 小标题
def paragraph_2784 : Clause :=
  clause 2784 "4.1" "1379f88b21fc6147" [] (reason := "小标题")

-- 登录 · 区分一般账号义务、贴吧发帖、百家号渠道
def paragraph_2793 : Clause :=
  clause 2793 "4.1.1" "4c30efa7a5c0339f" [
    express .user .duty .provider [.«登录百度账号»] { required := [.«使用发布互动等限登录服务»] },
    express .user .duty .provider [.«同意遵守百度用户协议和隐私政策»] { alternatives := [.«注册账号», .«使用账号»] },
    express .provider .duty .user [.«提供账号及密码»] { required := [.«注册成功»] },
    express .user .permission .provider [.«短信验证码登录», .«通过百家号发布互动或后台分享»],
    express .user .duty .provider [.«保管账号密码验证码»],
    express .user .liability .provider [.«账号下活动责任»] { required := [.«账号发生操作»] },
    express .user .duty .provider [.«遵守贴吧协议吧主制度及相关规则»] { required := [.«应用发帖»] },
    express .user .duty .provider [.«遵守百家号协议及相关规则»] { required := [.«使用百家号发布互动或后台分享»] }] (needs := ["百度用户协议@BA", "百度隐私政策", "贴吧协议@BT", "百度贴吧吧主制度", "百家号平台服务协议", "百家号账号规则"])

-- 昵称 · 登录后自选或系统分配，回收事由分列
def paragraph_3151 : Clause :=
  clause 3151 "4.1.2" "e5179964838fa633" [
    express .user .permission .provider [.«自取或使用分配昵称»] { required := [.«已登录»] }]

-- 闲置 · 连续期间限昵称
def paragraph_3226 : Clause :=
  clause 3226 "4.1.2.1" "3790d26400f47a52" [
    express .provider .power .user [.«收回昵称»] { required := [.«连续六个月未登录»] }] (sources := [3151])

-- 违规 · 冒充嫌疑或其他违法
def paragraph_3247 : Clause :=
  clause 3247 "4.1.2.2" "2a3fa8db53d8448f" [
    express .provider .power .user [.«收回昵称»] { alternatives := [.«昵称涉嫌冒充», .«其他违反法律法规情形»] }] (sources := [3151])

-- 让与 · 意愿和提出申请均需
def paragraph_3284 : Clause :=
  clause 3284 "4.1.2.3" "a30459edb749854a" [
    express .provider .power .user [.«收回昵称»] { required := [.«欲让与第三方», .«已向百度申请»] }] (sources := [3151])

-- 商业 · 误认或商业属性
def paragraph_3318 : Clause :=
  clause 3318 "4.1.2.4" "140d8e112f5f753a" [
    express .provider .power .user [.«收回昵称»] { alternatives := [.«易被误认公司团体媒体», .«昵称有商业属性»] }] (sources := [3151])

-- 自动 · 系统分配即足
def paragraph_3380 : Clause :=
  clause 3380 "4.1.2.5" "e22204ccf8f34a05" [
    express .provider .power .user [.«收回昵称»] { required := [.«系统自动分配昵称»] }] (sources := [3151])

-- 本人 · 非本人判断独立于书面同意例外
def paragraph_3415 : Clause :=
  clause 3415 "4.1.3" "f20cd4fe8b2e8c7b" [
    express .user .effect .provider [.«注册账号限本人使用»],
    express .user .ban .provider [.«赠借出租转卖等许可他人使用账号»] { excluded := [.«公司书面同意»] },
    express .provider .power .user [.«立即暂停或终止注册账号服务», .«永久禁用注册账号»] { alternatives := [.«发现使用人并非初始注册人», .«有合理理由认为非初始注册人»] }]

-- 风险 · 平台判断为前提，不自动执行全部处置
def paragraph_3551 : Clause :=
  clause 3551 "4.1.4" "4a9a6ac311015bf0" [
    express .provider .power .user [.«独立判断», .«限制登录», .«要求完善实名», .«冻结账号», .«封禁账号», .«禁止重新注册», .«上报或移交监管»] { alternatives := [.«平台判涉诈», .«平台判操作异常», .«平台判作弊», .«平台判安全风险»] }]

-- 软件 · 小标题
def paragraph_3668 : Clause :=
  clause 3668 "4.2" "ae725bbdc1ce6e5f" [] (reason := "小标题")

-- 保证 · 下列限制覆盖直接及间接行为
def paragraph_3679 : Clause :=
  clause 3679 "4.2.1" "cd06565a19a13db1" [] (reason := "下列限制覆盖直接及间接行为")

-- 声明 · 直接间接均禁
def paragraph_3702 : Clause :=
  clause 3702 "4.2.1.1" "83f6b23712cd9416" [
    express .user .ban .provider [.«删除隐匿改变权利声明»]] (sources := [3679])

-- 运行 · 包括未遂
def paragraph_3759 : Clause :=
  clause 3759 "4.2.1.2" "544a03e0d2208fc2" [
    express .user .ban .provider [.«干扰或企图干扰软件服务或网站»]] (sources := [3679])

-- 保护 · 包括声称或尝试
def paragraph_3810 : Clause :=
  clause 3810 "4.2.1.3" "1444f8baf703881d" [
    express .user .ban .provider [.«规避尝试或声称规避内容保护或度量»]] (sources := [3679])

-- 标志 · 事先书面同意例外
def paragraph_3862 : Clause :=
  clause 3862 "4.2.1.4" "ea408329c4266c57" [
    express .user .ban .provider [.«书面或图形使用百度标志»] { excluded := [.«百度事先书面许可»] }] (sources := [3679])

-- 导出 · 书面指明例外按覆盖导出和后续清理理解，起点是获取
def paragraph_3940 : Clause :=
  clause 3940 "4.2.1.5" "85d926d8260a98fd" [
    express .user .ban .provider [.«损害权利地使用标志», .«违约设权设义务»],
    express .user .ban .provider [.«导出用户信息»] { excluded := [.«百度书面指明»] },
    express .user .duty .provider [.«获取后二十四小时内停止使用», .«获取后二十四小时内删除»] { excluded := [.«百度书面指明»], alternatives := [.«获取用户信息», .«获取其他应用服务内容»] }] (sources := [3679]) (needs := ["百度书面指明范围"])

-- 显示 · 原用户事前同意例外
def paragraph_4118 : Clause :=
  clause 4118 "4.2.1.6" "50431717a269e36a" [
    express .user .ban .provider [.«向非原用户显示提供用户信息»] { excluded := [.«原用户事先同意»] }] (sources := [3679])

-- 凭据 · 禁止获取访问权
def paragraph_4166 : Clause :=
  clause 4166 "4.2.1.7" "8c3083bd3a4976b7" [
    express .user .ban .provider [.«索取收集账号密码等凭据访问权»]] (sources := [3679])

-- 代理 · 自动登录场景
def paragraph_4220 : Clause :=
  clause 4220 "4.2.1.8" "d7eab5e4a40201bb" [
    express .user .ban .provider [.«为自动登录代理凭据»]] (sources := [3679])

-- 身份 · 识别与冒充的例外不同
def paragraph_4252 : Clause :=
  clause 4252 "4.2.1.9" "84782973553708ef" [
    express .user .ban .provider [.«冒充或获取服务访问权»] { excluded := [.«授权»] },
    express .user .ban .provider [.«让他人识别用户»] { excluded := [.«用户明确同意»] }] (sources := [3679])

-- 违保 · 可按情节处罚，赔偿须造成特定损失
def paragraph_4315 : Clause :=
  clause 4315 "4.2.1.10" "bcd8d27fc3b79958" [
    express .provider .power .user [.«警告屏蔽直至取消资格»] { required := [.«违反四二一保证»] },
    express .user .liability .provider [.«全部法律责任»] { required := [.«违反四二一保证», .«造成服务用户或伙伴损失»] },
    express .user .duty .provider [.«赔偿损失»] { required := [.«违反四二一保证», .«造成服务用户或伙伴损失»] }] (sources := [3679])

-- 承诺 · 下接使用限制
def paragraph_4447 : Clause :=
  clause 4447 "4.2.2" "7534198d9c765375" [] (reason := "下接使用限制")

-- 商业 · 使用行为禁令
def paragraph_4458 : Clause :=
  clause 4458 "4.2.2.1" "155a4b665452dea5" [
    express .user .ban .provider [.«非法目的使用», .«侵犯百度商业利益», .«可能不利网络运行的行为»],
    express .user .ban .provider [.«发布商业广告»] { excluded := [.«获百度许可»] }] (sources := [4447])

-- 网络 · 网络安全活动禁令引语
def paragraph_4595 : Clause :=
  clause 4595 "4.2.2.2" "95a363f655f124f2" [] (reason := "网络安全活动禁令引语")

-- 资源 · 未经允许
def paragraph_4631 : Clause :=
  clause 4631 "4.2.2.2.1" "e226e1e71e845cbc" [
    express .user .ban .provider [.«进入网络或使用网络资源»] { excluded := [.«获允许»] }] (sources := [4595])

-- 功能 · 未经允许
def paragraph_4671 : Clause :=
  clause 4671 "4.2.2.2.2" "2f51efa0f3f3114e" [
    express .user .ban .provider [.«删改增网络功能»] { excluded := [.«获允许»] }] (sources := [4595])

-- 数据 · 未经允许
def paragraph_4710 : Clause :=
  clause 4710 "4.2.2.2.3" "9f8b653c56e6dca5" [
    express .user .ban .provider [.«删改增网络数据或应用程序»] { excluded := [.«获允许»] }] (sources := [4595])

-- 程序 · 故意要件
def paragraph_4767 : Clause :=
  clause 4767 "4.2.2.2.4" "b06c5bd2a2f60e3f" [
    express .user .ban .provider [.«制作传播破坏性程序»] { required := [.«故意»] }] (sources := [4595])

-- 安全 · 网络兜底
def paragraph_4798 : Clause :=
  clause 4798 "4.2.2.2.5" "0315b630a0291adc" [
    express .user .ban .provider [.«其他危害网络安全行为»]] (sources := [4595])

-- 搜索 · 禁令覆盖自身、授权与教唆第三方
def paragraph_4826 : Clause :=
  clause 4826 "4.2.2.3" "470a54b557bbbbae" [
    express .user .ban .provider [.«损害妨碍应用或搜索服务»],
    express .user .ban .provider [.«授权或教唆第三方妨碍搜索»]]

-- 干扰 · 非真实需求访问
def paragraph_4903 : Clause :=
  clause 4903 "4.2.2.3.1" "4a4f0b5aa8378de1" [
    express .user .ban .provider [.«干扰搜索运行或排序»] { required := [.«非真实需求访问»] } (ways := [.direct, .authorize]),
    express .user .ban .provider [.«教唆第三方干扰搜索运行或排序»] { required := [.«非真实需求访问»] }] (sources := [4826])

-- 结果 · 编辑调整及隐藏
def paragraph_5004 : Clause :=
  clause 5004 "4.2.2.3.2" "aa7746d48ae6c24a" [
    express .user .ban .provider [.«修改过滤排序删除隐藏最小化结果»] (ways := [.direct, .authorize]),
    express .user .ban .provider [.«教唆第三方修改过滤排序删除隐藏最小化结果»]] (sources := [4826])

-- 加框 · 搜索结果网页
def paragraph_5081 : Clause :=
  clause 5081 "4.2.2.3.3" "843765854209747d" [
    express .user .ban .provider [.«加框链接搜索结果页»] (ways := [.direct, .authorize]),
    express .user .ban .provider [.«教唆第三方加框链接搜索结果页»]] (sources := [4826])

-- 跳转 · 限直达路径
def paragraph_5127 : Clause :=
  clause 5127 "4.2.2.3.4" "10d7cb05201746b7" [
    express .user .ban .provider [.«重定向异版插入或替代直链»] (ways := [.direct, .authorize]),
    express .user .ban .provider [.«教唆第三方重定向异版插入或替代直链»]] (sources := [4826])

-- 存储 · 含副本和衍生信息
def paragraph_5243 : Clause :=
  clause 5243 "4.2.2.3.5" "f5e791b25eda5832" [
    express .user .ban .provider [.«非暂时存储缓存搜索结果相关信息»] (ways := [.direct, .authorize]),
    express .user .ban .provider [.«教唆第三方非暂时存储缓存搜索结果相关信息»]] (sources := [4826])

-- 侵权 · 争议或受损触发减损，赔偿限因此经济损失
def paragraph_5321 : Clause :=
  clause 5321 "4.2.2.4" "a476c4fbc0dec2d1" [
    express .user .duty .provider [.«尽可能使百度合作方免受索赔诉讼影响»] { required := [.«传播侵害第三方权益»], alternatives := [.«百度或合作方遭投诉等», .«百度或合作方受损»] },
    express .user .liability .provider [.«全赔百度及合作方直接间接经济损失»] { required := [.«传播侵害第三方权益», .«因此经济损失»] }]

-- 发布 · 小标题
def paragraph_5599 : Clause :=
  clause 5599 "4.3" "a3129a756e383a44" [] (reason := "小标题")

-- 定义 · 涵盖注册资料、互动及其他平台内容
def paragraph_5612 : Clause :=
  clause 5612 "4.3.1" "ccf8377cc4a44af0" [] (reason := "涵盖注册资料、互动及其他平台内容")

-- 秩序 · 制作复制发布传播分列
def paragraph_5768 : Clause :=
  clause 5768 "4.3.2" "5769c9f9d3275e6e" [
    express .user .ban .provider [.«扰序违法侵权内容»] (ways := [.make, .copy, .publish, .distribute]),
    express .user .ban .provider [.«非法目的使用»]]

-- 规范 · 平台言行受法律及政策约束
def paragraph_5923 : Clause :=
  clause 5923 "4.3.3" "51fbadb25241fb00" [
    express .user .duty .provider [.«遵守法律及应用平台政策»],
    express .user .ban .provider [.«违法或不正当活动»]] (needs := ["适用法律法规", "百度应用平台政策"])

-- 宪法 · 言行限制
def paragraph_6175 : Clause :=
  clause 6175 "4.3.3.1" "7af1488f85734653" [
    express .user .ban .provider [.«反对宪法基本原则»]] (sources := [5923])

-- 安全 · 言行限制
def paragraph_6198 : Clause :=
  clause 6198 "4.3.3.2" "2bfad25ca3dd1ad7" [
    express .user .ban .provider [.«危害国安泄密颠覆或破坏统一»]] (sources := [5923])

-- 荣誉 · 言行限制
def paragraph_6236 : Clause :=
  clause 6236 "4.3.3.3" "53ffae7e098f8d26" [
    express .user .ban .provider [.«损害国家荣誉利益»]] (sources := [5923])

-- 民族 · 言行限制
def paragraph_6256 : Clause :=
  clause 6256 "4.3.3.4" "7ff2ee3275171b78" [
    express .user .ban .provider [.«煽动民族仇恨歧视或破坏团结»]] (sources := [5923])

-- 宗教 · 言行限制
def paragraph_6285 : Clause :=
  clause 6285 "4.3.3.5" "c111da14f0e30ec3" [
    express .user .ban .provider [.«破坏宗教政策宣扬邪教迷信»]] (sources := [5923])

-- 秩序 · 言行限制
def paragraph_6314 : Clause :=
  clause 6314 "4.3.3.6" "d98a881634cb1ca2" [
    express .user .ban .provider [.«散谣扰乱秩序破坏稳定»]] (sources := [5923])

-- 不法 · 言行限制
def paragraph_6343 : Clause :=
  clause 6343 "4.3.3.7" "26331a5fcac2c9e2" [
    express .user .ban .provider [.«传播淫秽色情赌博暴恐凶杀或教唆犯罪»]] (sources := [5923])

-- 名誉 · 言行限制
def paragraph_6379 : Clause :=
  clause 6379 "4.3.3.8" "620e3cdd91a4c8fb" [
    express .user .ban .otherUser [.«侮辱诽谤侵害权益»]] (sources := [5923])

-- 未成年 · 权益及身心健康
def paragraph_6407 : Clause :=
  clause 6407 "4.3.3.9" "95f20faed7f0b7ef" [
    express .user .ban .provider [.«侵害未成年人权益或损害身心健康»]] (sources := [5923])

-- 其他 · 规范兜底
def paragraph_6439 : Clause :=
  clause 6439 "4.3.3.10" "3e8e3d8b683fda61" [
    express .user .ban .provider [.«违反中国有效法律规范»]] (sources := [5923])

-- 平台 · 下列行为禁令引语
def paragraph_6479 : Clause :=
  clause 6479 "4.3.4" "0b6bc141157e3e54" [] (reason := "下列行为禁令引语")

-- 虚假 · 含提交和发布
def paragraph_6510 : Clause :=
  clause 6510 "4.3.4.1" "01c0f7a37a377ee7" [
    express .user .ban .provider [.«提交发布虚假信息»]] (sources := [6479])

-- 引流 · 关注点击分享
def paragraph_6529 : Clause :=
  clause 6529 "4.3.4.2" "24dbe1a4b0c7172d" [
    express .user .ban .provider [.«强制诱导关注点击分享»]] (sources := [6479])

-- 诈骗 · 误导目的
def paragraph_6565 : Clause :=
  clause 6565 "4.3.4.3" "7fe8efef70af5c1a" [
    express .user .ban .provider [.«虚构隐瞒以误导欺骗或网络诈骗»]] (sources := [6479])

-- 权益 · 含商业秘密
def paragraph_6599 : Clause :=
  clause 6599 "4.3.4.4" "542ceea6d7f29f9d" [
    express .user .ban .otherUser [.«侵害名誉肖像知识产权商业秘密等»]] (sources := [6479])

-- 身份 · 注册资料与运营身份
def paragraph_6638 : Clause :=
  clause 6638 "4.3.4.5" "e3727ff901008e06" [
    express .user .ban .provider [.«违规填交注册资料», .«与公示身份无关的运营»]] (sources := [6479])

-- 运营 · 违规及规避流程
def paragraph_6689 : Clause :=
  clause 6689 "4.3.4.6" "44c4dfdf9bcb4700" [
    express .user .ban .provider [.«不按流程注册使用», .«违反功能限制运营策略», .«规避流程限制策略干扰运营»]] (sources := [6479]) (needs := ["应用业务流程及策略"])

-- 推广 · 书面许可例外
def paragraph_6770 : Clause :=
  clause 6770 "4.3.4.7" "4c1b423bbe75bc74" [
    express .user .ban .provider [.«利用其他账号功能及第三方平台推广互推»] { excluded := [.«百度书面许可»] }] (sources := [6479])

-- 接入 · 书面许可例外
def paragraph_6819 : Clause :=
  clause 6819 "4.3.4.8" "ee7788144c48d1f9" [
    express .user .ban .provider [.«通过插件外挂或第三方工具平台服务接入»] { excluded := [.«百度书面许可»] }] (sources := [6479])

-- 作弊 · 利益目的限定
def paragraph_6875 : Clause :=
  clause 6875 "4.3.4.9" "42ba0a56c613df43" [
    express .user .ban .provider [.«模拟制造虚假数据或其他作弊»] { required := [.«谋取不合法或不合理利益»] }] (sources := [6479])

-- 方法 · 不限商业目的
def paragraph_6958 : Clause :=
  clause 6958 "4.3.4.10" "24c1ea89a93e83e6" [
    express .user .ban .provider [.«制作发布运营传播上述方法工具»]] (sources := [6479])

-- 仿冒 · 含身份及内容
def paragraph_7018 : Clause :=
  clause 7018 "4.3.4.11" "7c73022231adf95c" [
    express .user .ban .provider [.«仿冒混淆账号内容或冒用名义»]] (sources := [6479])

-- 取数 · 非常规手段与商业用途，四类参与方式
def paragraph_7066 : Clause :=
  clause 7066 "4.3.4.12" "fed68fe974e2df2f" [
    express .user .ban .provider [.«非法获取内容»] { required := [.«非正常浏览获取», .«用于商业目的»], excluded := [.«百度书面许可»] } (ways := [.direct, .authorize, .allow, .assist])] (sources := [6479])

-- 竞争 · 第三方协议等为条件
def paragraph_7235 : Clause :=
  clause 7235 "4.3.4.13" "48b2aeffeb42e331" [
    express .user .ban .provider [.«发布排他阻碍强制选择等不善竞争内容»] { required := [.«与第三方达成协议承诺或确认»], excluded := [.«百度书面许可»] }] (sources := [6479])

-- 争议 · 可能性亦在内
def paragraph_7326 : Clause :=
  clause 7326 "4.3.4.14" "c0ca72386e5e9402" [
    express .user .ban .provider [.«导致或可能导致百度与第三方争议的行为»]] (sources := [6479])

-- 权管 · 未获书面许可与超许可用途分开，保留销售及向外提供是否限于超目的的两读
def paragraph_7365 : Clause :=
  clause 7365 "4.3.5" "60a0ee4543ca26d4" [
    express .user .ban .provider [.«盗取内容», .«删除改变电子权管信息»] { excluded := [.«公司书面许可»] },
    express .external .ban .provider [.«盗取内容», .«删除改变电子权管信息»] { excluded := [.«公司书面许可»] },
    express .anyone .ban .provider [.«超出书面许可目的使用数据»],
    express .anyone .ban .provider [.«销售商用数据», .«泄露提供或允许第三方使用数据»] (reading := .independentBans),
    express .anyone .ban .provider [.«销售商用数据», .«泄露提供或允许第三方使用数据»] { required := [.«超出书面许可目的»] } (reading := .purposeLimited)] (needs := ["公司书面许可范围"])

-- 风险 · 底线约束及使用风险
def paragraph_7588 : Clause :=
  clause 7588 "4.3.6" "fc15a93fec3434b6" [
    express .user .duty .provider [.«遵守七项底线», .«自行判断内容»],
    express .user .liability .provider [.«账号下全部行为及后果», .«使用内容风险»],
    express .provider .disclaimer .user [.«内容使用风险所致损害责任»] { required := [.«因内容风险致损»] }]

-- 上传 · 用户保证享有合法权益，发布争议责任自负
def paragraph_7825 : Clause :=
  clause 7825 "4.3.7" "236d79fe94032d42" [
    express .user .duty .provider [.«保证上传发布享有合法权益»] { required := [.«用户上传或发布»] },
    express .user .liability .provider [.«发布内容权利纠纷责任»] { alternatives := [.«发布内容权利争议», .«发布内容侵权»] }]

-- 外链 · 不保证，发现违规可限制
def paragraph_7915 : Clause :=
  clause 7915 "4.3.8" "3749320be39e28fb" [
    express .provider .disclaimer .user [.«外链准确完整保证»] { required := [.«转发外链»] },
    express .provider .power .user [.«禁访外链», .«删除违规内容»] { required := [.«发现转发链接和相关评论有违规内容»] }]

-- 注意 · 小标题
def paragraph_8055 : Clause :=
  clause 8055 "4.4" "de003f29abf8ae98" [] (reason := "小标题")

-- 投诉 · 疑似侵权可投诉
def paragraph_8066 : Clause :=
  clause 8066 "4.4.1" "31d56b73e85de5a6" [
    express .user .permission .provider [.«按应用规则投诉»] { alternatives := [.«发现疑似侵权», .«发现违反应用协议»] }] (needs := ["百度移动应用投诉规则"])

-- 封禁 · 按情节处理
def paragraph_8149 : Clause :=
  clause 8149 "4.4.2" "8ce3d4b9cd099b37" [
    express .provider .duty .user [.«严厉处理»] { required := [.«发现反动色情头像签名或盗版不良发布»] },
    express .provider .power .user [.«视情暂时或永久禁言封号并清空发言»] { required := [.«发现反动色情头像签名或盗版不良发布»] }]

-- 处置 · 内容措施与违规账号处罚区分，公告随处理
def paragraph_8276 : Clause :=
  clause 8276 "4.4.3" "2cfc1881ff4d6e9c" [
    express .provider .power .user [.«不经通知随时删除或屏蔽相关内容»] { alternatives := [.«发现违反协议», .«收到违约举报或投诉»] },
    express .provider .power .user [.«警告限权封禁直至注销账号», .«公告处理结果»] { required := [.«违规账号»], alternatives := [.«发现违反协议», .«收到违约举报或投诉»] }]

-- 追责 · 合理判断及法定留报
def paragraph_8402 : Clause :=
  clause 8402 "4.4.4" "08dd6a220eface7e" [
    express .provider .power .user [.«合理判断处罚», .«采取适当法律行动», .«依法存留信息及报告»] { required := [.«违法或违约»] },
    express .user .liability .provider [.«违法违规引发全部法律责任»] { required := [.«违法或违约»] }]

-- 赔偿 · 第三方主张和百度损失分开
def paragraph_8516 : Clause :=
  clause 8516 "4.4.5" "d9eb4f9a2c8c5dcc" [
    express .user .liability .external [.«第三方索赔要求损失责任»] { required := [.«违反协议或服务条款», .«引发第三方主张»] },
    express .user .duty .provider [.«赔偿百度损失»] { required := [.«违反协议或服务条款», .«因此致百度损失»] }]

-- 资源 · 设备使用及流量自负
def paragraph_8601 : Clause :=
  clause 8601 "4.4.6" "ad5ac88addad9126" [
    express .provider .effect .user [.«使用设备处理器带宽»] { required := [.«使用软件»] },
    express .user .possibility .provider [.«产生流量费»] { required := [.«使用软件»] },
    express .user .duty .provider [.«向运营商了解资费»] { required := [.«使用软件»] },
    express .user .liability .provider [.«流量费用»] { required := [.«发生流量费»] }]

-- 可见 · 部分功能可能向外暴露信息
def paragraph_8697 : Clause :=
  clause 8697 "4.4.7" "c6f253fe3a298bfc" [
    express .user .possibility .provider [.«第三方知晓用户信息»] { required := [.«使用部分互动功能»] }]

-- 单独 · 特定服务单独约定
def paragraph_8779 : Clause :=
  clause 8779 "4.4.8" "58456bef6e31ef5c" [
    express .user .duty .provider [.«事先阅读同意单独协议»] { required := [.«有单独协议», .«拟用特定服务»] },
    express .user .effect .provider [.«视为接受单独协议»] { required := [.«有单独协议», .«使用特定服务»] }] (needs := ["特定服务单独协议"])

-- 风险 · 不可控风险非封闭清单
def paragraph_8882 : Clause :=
  clause 8882 "4.4.9" "bb8444d011eae532" [
    express .user .liability .provider [.«不可控风险»] { required := [.«使用软件及服务»] }]

-- 丢失 · 不可抗因素致个信风险
def paragraph_8935 : Clause :=
  clause 8935 "4.4.9.1" "4ab55e81a8870dd5" [
    express .user .liability .provider [.«个人信息丢失泄漏风险»] { required := [.«不可抗拒因素»] }] (sources := [8882])

-- 匹配 · 版本失配后果
def paragraph_8970 : Clause :=
  clause 8970 "4.4.9.2" "297c4912e4e5efc5" [
    express .user .duty .provider [.«选择终端匹配版本»],
    express .user .liability .provider [.«版本不匹配致损责任»] { required := [.«版本失配致损»] }] (sources := [8882])

-- 网站 · 第三方访问风险
def paragraph_9039 : Clause :=
  clause 9039 "4.4.9.3" "8a24108766917646" [
    express .user .liability .provider [.«外部网站内容风险»] { required := [.«访问第三方网站»] }] (sources := [8882])

-- 分享 · 他人传播风险
def paragraph_9091 : Clause :=
  clause 9091 "4.4.9.4" "000eaede20e1a6a9" [
    express .user .liability .provider [.«转发分享风险责任»] { required := [.«内容被他人转发分享»] }] (sources := [8882])

-- 网络 · 无线网络风险
def paragraph_9131 : Clause :=
  clause 9131 "4.4.9.5" "45363a9dbb1b6ba0" [
    express .user .liability .provider [.«登录失败同步不全页面慢风险»] { required := [.«无线信号或带宽等问题»] }] (sources := [8882])

-- 第三方 · 小标题
def paragraph_9199 : Clause :=
  clause 9199 "4.4.10" "6225dfd1fd8cd574" [] (reason := "小标题")

-- 外接 · 含智能小程序，另有条款
def paragraph_9215 : Clause :=
  clause 9215 "4.4.10.1" "88c3d5b3c10d6851" [
    express .user .duty .external [.«遵守第三方协议和隐私政策»] { required := [.«使用第三方产品服务»] },
    express .provider .disclaimer .user [.«第三方服务纠纷责任»] { required := [.«使用第三方产品服务»] }] (needs := ["第三方用户协议", "第三方隐私政策"])

-- 外接 · 可能调用，结果由第三方提供
def paragraph_9313 : Clause :=
  clause 9313 "4.4.10.2" "84b9a4ce82eb17e2" [
    express .provider .possibility .user [.«调用第三方支持访问»] { required := [.«使用或请求特定服务»] },
    express .external .effect .provider [.«第三方提供结果»] { required := [.«通过第三方访问»] },
    express .provider .disclaimer .user [.«第三方服务内容安全准确有效保证», .«由此引发争议损害责任»] { required := [.«通过第三方访问»] }]

-- 推广 · 商业使用同时有个信保护及拒收选项
def paragraph_9495 : Clause :=
  clause 9495 "4.4.10.3" "33a663cf9e35fa30" [
    express .provider .power .user [.«决定商用及为第三方推广»],
    express .provider .effect .user [.«推广不代表承担第三方产品服务责任»],
    express .provider .duty .user [.«严格按约保护个信»] { required := [.«推广中»] },
    express .user .permission .provider [.«按系统设置屏蔽拒收推广»]]

-- 清理 · 不良且有潜在损害
def paragraph_9648 : Clause :=
  clause 9648 "4.4.11" "b3fc6cc7d5603ab9" [
    express .provider .permission .user [.«技术提示或清理不良信息»] { required := [.«第三方页面存在不良信息», .«可能损害用户利益»] }]

-- 安全 · 许可和法定情形均为禁止披露的例外
def paragraph_9735 : Clause :=
  clause 9735 "5.1" "4639c162e11cab17" [
    express .provider .duty .user [.«合理保护个人信息», .«专业加密存储传输»],
    express .provider .ban .user [.«向第三方披露个人信息»] { excluded := [.«用户许可», .«法定情形»] },
    express .provider .permission .user [.«按隐私政策收集使用个人信息»] { required := [.«使用百度应用»] }] (needs := ["百度应用隐私政策"])

-- 真实 · 必要信息和身份要求，缺漏或不准仅可能受限
def paragraph_9960 : Clause :=
  clause 9960 "5.2" "3740ac1e90077f8d" [
    express .user .duty .provider [.«填写必要信息并保持真实准确合法有效», .«及时更新», .«填写真实身份信息»] { required := [.«申请应用服务»] },
    express .user .possibility .provider [.«无法使用或受限»] { alternatives := [.«信息不全», .«信息不准确»] }]

-- 修改 · 一般可改，初始及验证信息可能受限
def paragraph_10105 : Clause :=
  clause 10105 "5.3" "2b467c8cc399bca9" [
    express .user .permission .provider [.«浏览修改所提交信息»] { required := [.«一般情况»] },
    express .user .possibility .provider [.«可能无法更改»] { required := [.«初始注册或验证信息»], alternatives := [.«安全考虑», .«身份识别考虑»] }]

-- 防护 · 防未授权访问使用披露
def paragraph_10184 : Clause :=
  clause 10184 "5.4" "af4ee701ec2b96e4" [
    express .provider .duty .user [.«以技术程序和制度保护个信»]]

-- 披露 · 禁令例外不自动赋予披露权
def paragraph_10242 : Clause :=
  clause 10242 "5.5" "883be0e3866b0cf6" [
    express .provider .ban .user [.«向公司外主体披露个人信息»] { excluded := [.«用户同意», .«法律法规另有规定»] }]

-- 他人 · 接触信息须尊重，另禁使用其他用户个信
def paragraph_10300 : Clause :=
  clause 10300 "5.6" "04f5d7c940d6978d" [
    express .user .duty .otherUser [.«尊重所接触个人信息»] { required := [.«经服务接触个人信息»] },
    express .user .ban .otherUser [.«搜集复制存储传播等使用其他用户个信»],
    express .user .liability .provider [.«擅用他人个信后果»] { required := [.«使用其他用户个人信息»] }]

-- 保留 · 主张完整权属，与发布内容条款并读
def paragraph_10416 : Clause :=
  clause 10416 "6.1" "e0cb21173120eac3" [
    express .provider .effect .user [.«保留完整所有权及知识产权»] { alternatives := [.«应用元素或衍生品», .«提供服务相关信息反馈»] }]

-- 元素 · 涵盖数据内容及衍生品
def paragraph_10455 : Clause :=
  clause 10455 "6.1.1" "5a2e41b2afaf9cd8" [
    express .provider .effect .user [.«属平台保留权属范围»] { required := [.«应用元素或衍生品»] }] (sources := [10416])

-- 信息 · 含服务反馈
def paragraph_10535 : Clause :=
  clause 10535 "6.1.2" "5d7b2b9b3fb65769" [
    express .provider .effect .user [.«属平台保留权属范围»] { required := [.«提供服务相关信息反馈»] }] (sources := [10416])

-- 资料 · 区分传播、私人保存、损失
def paragraph_10575 : Clause :=
  clause 10575 "6.2" "5911ead8ef40a427" [
    express .user .ban .provider [.«发布播放或为此改写再发行», .«商业使用»] { required := [.«属六一资料»], excluded := [.«百度同意»] },
    express .user .permission .provider [.«私人用途单机保存»] { required := [.«属六一资料»] },
    express .user .ban .provider [.«非私人用途保存»] { required := [.«属六一资料»] },
    express .provider .disclaimer .userOrThird [.«资料或传递延误差错遗漏及所致损害»] { required := [.«属六一资料»] }] (sources := [10416, 10455, 10535])

-- 软件 · 著作权人许可排除限制
def paragraph_10760 : Clause :=
  clause 10760 "6.3" "01f20c71c8d8f748" [
    express .external .effect .provider [.«软件权利归著作权人»] { required := [.«服务软件»] },
    express .user .ban .provider [.«反向工程反编译反汇编或发现源码», .«涉嫌侵犯软件著作权»] { required := [.«服务软件»], excluded := [.«软件著作权人许可»] }]

-- 发布 · 权属与传播效果并列
def paragraph_10968 : Clause :=
  clause 10968 "6.4" "8e3652d907dd626c" [
    express .user .effect .provider [.«权属用户或相关权利人», .«向公众传播共享»] { required := [.«应用发布内容»] }]

-- 转发 · 规范含原链接及功能可用
def paragraph_11069 : Clause :=
  clause 11069 "6.5" "29a6a7edf8ec11b4" [
    express .user .duty .provider [.«遵守平台转发规范», .«展示原链接», .«确保附属功能可用»] { required := [.«向第三人分享转发复制平台内容»] }] (needs := ["应用分享规范"])

-- 维权 · 保留非法获取前提，维权授权不导出分利
def paragraph_11183 : Clause :=
  clause 11183 "6.6" "9c69a661de4fabb0" [
    express .user .effect .provider [.«协议将获取定为违法侵权»] { required := [.«非法获取»], excluded := [.«获得书面同意及权利人许可»] },
    express .provider .power .user [.«自名或委托第三方维权», .«监控警告举报诉讼仲裁移送调解和解»] { required := [.«发现用户权益可能受侵害»] },
    express .provider .effect .user [.«维权授权不意味利益共享»]]

-- 授权 · 无相反证明时全球免费非独占可再许可，商业开发另限上传发布
def paragraph_11443 : Clause :=
  clause 11443 "6.7" "d0cf015f2775bf33" [
    express .user .effect .provider [.«推定有权且同意授权»] { excluded := [.«相反证明»], alternatives := [.«应用上传内容», .«应用发布内容», .«应用传输内容»] },
    express .provider .permission .user [.«全球免费非独占存储使用发布复制修改改编出版翻译衍生传播表演展示», .«编入作品媒体技术», .«多终端下载点播传输推广», .«第三方再授权»] { excluded := [.«相反证明»], alternatives := [.«应用上传内容», .«应用发布内容», .«应用传输内容»] },
    express .group .permission .provider [.«全球免费非独占存储使用发布复制修改改编出版翻译衍生传播表演展示», .«编入作品媒体技术», .«多终端下载点播传输推广», .«第三方再授权»] { excluded := [.«相反证明»], alternatives := [.«应用上传内容», .«应用发布内容», .«应用传输内容»] },
    express .provider .permission .user [.«商业开发»] { excluded := [.«相反证明»], alternatives := [.«应用上传内容», .«应用发布内容»] },
    express .group .permission .provider [.«商业开发»] { excluded := [.«相反证明»], alternatives := [.«应用上传内容», .«应用发布内容»] }]

-- 书面 · 许可主体是择一表述，不推定口头许可足够
def paragraph_11910 : Clause :=
  clause 11910 "6.8" "dabd6e4c90f4c4ea" [
    express .anyone .ban .provider [.«使用或创作相关衍生作品»] { required := [.«服务所含内容»], excluded := [.«百度用户或相关权利人书面许可»] }]

-- 变更 · 免费情形免通知及责任
def paragraph_11989 : Clause :=
  clause 11989 "7.1" "bd2a4bbf9c9291a2" [
    express .provider .power .user [.«随时变更中断终止部分或全部网络服务»],
    express .provider .noDuty .user [.«通知服务变动»] { required := [.«免费网络服务», .«服务变更中断或终止»] },
    express .provider .disclaimer .userOrThird [.«服务变动责任»] { required := [.«免费网络服务», .«服务变更中断或终止»] }]

-- 检修 · 合理时间收费服务中断，预告为尽力
def paragraph_12101 : Clause :=
  clause 12101 "7.2" "2a170841d3276089" [
    express .provider .disclaimer .user [.«收费服务中断责任»] { required := [.«检修维护所致», .«收费服务中断», .«合理时间内»] },
    express .provider .effort .user [.«尽可能预先通告»] { required := [.«检修维护所致», .«收费服务中断», .«合理时间内»] }]

-- 取消 · 无理由通知与可能无法恢复区分
def paragraph_12224 : Clause :=
  clause 12224 "7.3" "70e622f3c7945b77" [
    express .provider .power .user [.«随时变更服务或删部分功能», .«随时取消终止服务»],
    express .provider .noDuty .user [.«提供理由», .«通知取消或终止»] { alternatives := [.«取消服务», .«终止服务»] },
    express .user .effect .provider [.«使用权立即终止»] { required := [.«取消服务»] },
    express .user .possibility .provider [.«储存信息可能无法恢复»] { alternatives := [.«取消服务», .«终止服务»] }]

-- 保证 · 不保证事项列表引语
def paragraph_12383 : Clause :=
  clause 12383 "7.4" "32019ec84ef29805" [] (reason := "不保证事项列表引语")

-- 适用 · 不保证符合需求
def paragraph_12412 : Clause :=
  clause 12412 "7.4.1" "02b14fcd7e6291fd" [
    express .provider .disclaimer .user [.«满足使用需求保证»]] (sources := [12383])

-- 可靠 · 不保证服务质量和材料期望
def paragraph_12432 : Clause :=
  clause 12432 "7.4.2" "408fa8dbe5f00dfd" [
    express .provider .disclaimer .user [.«免干扰及时安全可靠无误保证», .«取得产品服务材料符合期望保证»]] (sources := [12383])

-- 资料 · 使用风险和损害自担
def paragraph_12492 : Clause :=
  clause 12492 "7.4.3" "f4432908d8289b91" [
    express .user .liability .provider [.«自担资料使用风险»] { required := [.«使用应用取得资料»] },
    express .user .liability .provider [.«系统损坏资料流失责任»] { required := [.«使用应用取得资料», .«因此损坏系统或丢失资料»] }] (sources := [12383])

-- 免责 · 限列举原因致有形或无形损失
def paragraph_12556 : Clause :=
  clause 12556 "7.5" "688b2bdd769c3aec" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«七五所列原因致损»] }]

-- 使用 · 使用或不能使用致损
def paragraph_12612 : Clause :=
  clause 12612 "7.5.1" "86b3a33c900f4994" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«使用或不能使用应用致损»] }] (sources := [12556])

-- 购买 · 购买取得致损
def paragraph_12632 : Clause :=
  clause 12632 "7.5.2" "d9c83b55a9424cb5" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { required := [.«经应用购买或取得产品资料服务致损»] }] (sources := [12556])

-- 资料 · 含其他相关事项
def paragraph_12661 : Clause :=
  clause 12661 "7.5.3" "5e59b65fa5bda7fa" [
    express .provider .disclaimer .user [.«直接及间接损害赔偿»] { alternatives := [.«资料遭未授权使用修改致损», .«其他应用相关事项致损»] }] (sources := [12556])

-- 授权 · 用户授权第三方访问后果
def paragraph_12697 : Clause :=
  clause 12697 "7.6" "53bab68766fb8051" [
    express .user .liability .provider [.«授权访问纠纷损失责任»] { required := [.«用户授权第三方访问使用致争议损失»] }]

-- 选择 · 提供所选服务与准入裁量并存
def paragraph_12750 : Clause :=
  clause 12750 "7.7" "83ce3b9755414549" [
    express .provider .duty .user [.«按选择类型提供服务»] { required := [.«用户选择服务类型»] },
    express .provider .power .user [.«选择服务及合作对象», .«决定开放接口披露的对象范围»],
    express .provider .power .user [.«视情中止或终止应用服务»] { required := [.«其他七七情形»] }]

-- 违规 · 准入处置事由
def paragraph_12909 : Clause :=
  clause 12909 "7.7(1)" "28c112a5bc99275e" [
    express .provider .power .user [.«视情中止或终止应用服务»] { required := [.«违法或违约»] }] (sources := [12750])

-- 体验 · 准入处置事由
def paragraph_12927 : Clause :=
  clause 12927 "7.7(2)" "9357be7203f0f1ac" [
    express .provider .power .user [.«视情中止或终止应用服务»] { required := [.«影响用户体验»] }] (sources := [12750])

-- 安全 · 准入处置事由
def paragraph_12940 : Clause :=
  clause 12940 "7.7(3)" "335be488e20a4b95" [
    express .provider .power .user [.«视情中止或终止应用服务»] { required := [.«存在安全隐患»] }] (sources := [12750])

-- 运营 · 准入处置事由
def paragraph_12952 : Clause :=
  clause 12952 "7.7(4)" "1b81a3c2b41978b9" [
    express .provider .power .user [.«视情中止或终止应用服务»] { alternatives := [.«违背应用运营原则», .«不符其他管理要求»] }] (sources := [12750]) (needs := ["运营原则及管理要求"])

-- 技术 · 使用可能性及授权声明
def paragraph_13000 : Clause :=
  clause 13000 "8.1" "a5f87b001fb63b25" [
    express .provider .possibility .user [.«使用第三方软件或技术»],
    express .provider .effect .user [.«声称已获合法授权»] { required := [.«使用第三方技术或软件»] }]

-- 文件 · 展示途径非必然，已展示纳入，违规可能引发制裁
def paragraph_13062 : Clause :=
  clause 13062 "8.2" "bf5f284fd66aeecb" [
    express .provider .duty .user [.«按法规或约定展示协议文件»] { required := [.«使用第三方技术或软件»] },
    express .parties .effect .provider [.«展示文件并入且同等效力»] { required := [.«已展示第三方协议文件»] },
    express .user .duty .provider [.«遵守展示文件»] { required := [.«已展示第三方协议文件»] },
    express .external .possibility .provider [.«对用户诉讼制裁并请求协助»] { required := [.«未遵守第三方文件»] },
    express .authority .possibility .provider [.«对用户诉讼制裁并请求协助»] { required := [.«未遵守第三方文件»] },
    express .user .liability .provider [.«未遵守文件法律责任»] { required := [.«未遵守第三方文件»] }] (needs := ["第三方软件许可及展示文件"])

-- 外部 · 技术纠纷与支持
def paragraph_13328 : Clause :=
  clause 13328 "8.3" "57437f4bc8a9f49a" [
    express .external .duty .user [.«解决技术纠纷»] { required := [.«第三方技术引发纠纷»] },
    express .provider .disclaimer .user [.«技术纠纷责任»] { required := [.«第三方技术引发纠纷»] },
    express .provider .effect .user [.«不提供第三方技术客服»],
    express .user .advice .provider [.«联系第三方»] { required := [.«需第三方技术支持»] }]

-- 智能 · 文心技术不等于适用另一产品协议
def paragraph_13431 : Clause :=
  clause 13431 "9.1" "f01654b5e41ea23d" [
    express .provider .effect .user [.«提供文心技术智能服务»],
    express .external .liability .user [.«第三方智能服务独立责任»] { required := [.«第三方提供智能服务»] }]

-- 搜索 · 输入后回应，功能随条件迭代
def paragraph_13544 : Clause :=
  clause 13544 "9.2" "cbb6fa908e0c2037" [
    express .user .duty .provider [.«输入文本或语音»] { required := [.«使用互动搜索»] },
    express .provider .effect .user [.«按输入提供搜索响应»] { required := [.«互动搜索已输入»] },
    express .provider .effect .user [.«功能持续迭代»] { alternatives := [.«反馈变化», .«技术升级», .«监管变化»] }]

-- 输出 · 生成与搜索并列，含第三方来源
def paragraph_13656 : Clause :=
  clause 13656 "9.3" "0f086e3a00c9189c" [
    express .provider .effect .user [.«模型生成或自动搜索», .«不能代替专业意见且不代表百度立场»] { required := [.«智能服务输出»] },
    express .external .effect .provider [.«第三方提供结果»] { required := [.«调用第三方智能体»] },
    express .user .advice .provider [.«理性认识»],
    express .user .duty .provider [.«依法使用»]]

-- 风险 · 合理努力与法定例外各有限定
def paragraph_13840 : Clause :=
  clause 13840 "9.4" "72c0f345319d383f" [
    express .provider .effort .user [.«改善服务准确可靠安全可信»],
    express .provider .disclaimer .user [.«完全保证输出合法真实准确完整»] { required := [.«已尽合理努力»] },
    express .user .duty .provider [.«自行判断输出»],
    express .user .liability .provider [.«输出使用风险»] { required := [.«使用输出»] },
    express .provider .disclaimer .user [.«输出风险致损责任»] { required := [.«输出风险致损»], excluded := [.«法律明确规定»] }]

-- 差异 · 同类输入也须甄别
def paragraph_14030 : Clause :=
  clause 14030 "9.5" "fbf56880eb89cdb6" [
    express .provider .possibility .user [.«产生相同相似或不同输出»] { required := [.«输入相同或相似»] },
    express .user .advice .provider [.«注意甄别»]]

-- 标识 · 禁令与导出后的责任并存，日志按紧邻情形理解，不由后果反推许可
def paragraph_14080 : Clause :=
  clause 14080 "9.6" "f5e5c92a7218f8ba" [
    express .provider .duty .user [.«添加可见生成标识», .«添加元数据隐式标识»] { required := [.«应用生成内容»] },
    express .user .advice .provider [.«阅读标识合规要求»],
    express .user .duty .provider [.«主动声明生成合成», .«使用平台标识功能»] { required := [.«通过传播服务发布生成合成内容»] },
    express .user .ban .provider [.«删除篡改伪造隐匿标识», .«提供去改伪藏标识工具服务», .«不当标识损害他人»],
    express .user .duty .provider [.«依法传播使用»] { alternatives := [.«导出下载自行去隐显式标识», .«导出下载要求去隐显式标识»] },
    express .user .liability .provider [.«生成内容使用后果»] { alternatives := [.«导出下载自行去隐显式标识», .«导出下载要求去隐显式标识»] },
    express .provider .duty .user [.«留存日志至少六个月»] { alternatives := [.«导出下载自行去隐显式标识», .«导出下载要求去隐显式标识»] }] (needs := ["人工智能生成合成内容标识办法及标准"])

-- 广告 · 推送可能与展示权能并列
def paragraph_14504 : Clause :=
  clause 14504 "10.1" "aaf45a6665dc3994" [
    express .provider .possibility .user [.«自行或广告商推送推广»] { required := [.«使用»] },
    express .provider .power .user [.«任意页面展示商业信息»]]

-- 交易 · 依法履责；购买或受损后果保留法定例外
def paragraph_14634 : Clause :=
  clause 14634 "10.2" "172844a006e97b57" [
    express .provider .duty .user [.«依法履行广告推广义务»],
    express .user .advice .provider [.«谨慎辨别广告保证»],
    express .user .liability .provider [.«广告交易损害后果»] { excluded := [.«法律法规明确规定»], alternatives := [.«依据广告交易», .«因广告受损»] }]

-- 通知 · 权利人发现侵害并有网站侵权，书面法定要件
def paragraph_14767 : Clause :=
  clause 14767 "@14767" "fbb6875025f6e70d" [
    express .external .duty .provider [.«依法书面提交权利通知»] { required := [.«权利人发现网络用户利用服务侵害其权益», .«应用网站服务内容侵权»] }] (needs := ["权利通知法定要件"])

-- 身份 · 材料之一
def paragraph_14874 : Clause :=
  clause 14874 "十一(1)" "af774ef4d698bf3c" [
    express .external .duty .provider [.«提供权利人姓名名称联系方式地址»] { required := [.«提交权利通知»] }] (sources := [14767])

-- 权属 · 材料之二
def paragraph_14896 : Clause :=
  clause 14896 "十一(2)" "01b38364ad05cc2c" [
    express .external .duty .provider [.«提供权属证明»] { required := [.«提交权利通知»] }] (sources := [14767])

-- 位置 · 材料之三
def paragraph_14914 : Clause :=
  clause 14914 "十一(3)" "b836fb1591036b49" [
    express .external .duty .provider [.«指明涉嫌侵权内容位置»] { required := [.«提交权利通知»] }] (sources := [14767])

-- 证据 · 材料之四
def paragraph_14996 : Clause :=
  clause 14996 "十一(4)" "295c6d9f9494e67f" [
    express .external .duty .provider [.«提供侵权初步证明»] { required := [.«提交权利通知»] }] (sources := [14767])

-- 失实 · 提交者责任和咨询建议
def paragraph_15019 : Clause :=
  clause 15019 "@15019" "f324e5b5434e1b84" [
    express .external .liability .provider [.«失实通知所致全部法律责任含费用律师费»] { required := [.«通知陈述失实», .«因此致损»] },
    express .external .advice .provider [.«先咨询专业人士»] { required := [.«不确定是否侵权»] }] (sources := [14767])

-- 寄送 · 依下列地址书面发出
def paragraph_15135 : Clause :=
  clause 15135 "@15135" "d48f237068d1017a" [
    express .external .duty .provider [.«书面寄送资料及联系方式至列明地址»] { required := [.«提交权利通知»] }] (sources := [14767])

-- 地址 · 寄送街道地址
def paragraph_15157 : Clause :=
  clause 15157 "@15157" "3d55718f5ea0fd3a" [] (reason := "寄送街道地址")

-- 收件 · 公司法务部为收件人
def paragraph_15171 : Clause :=
  clause 15171 "@15171" "1c599767fc6ed476" [] (reason := "公司法务部为收件人")

-- 邮编 · 邮递编码
def paragraph_15188 : Clause :=
  clause 15188 "@15188" "2cd7d1f2b6f60eb2" [] (reason := "邮递编码")

-- 前置 · 指导同意及阅读后才可使用
def paragraph_15212 : Clause :=
  clause 15212 "12.1" "3d98209c97b9b48a" [
    express .minor .duty .provider [.«监护指导同意下阅读并同意协议»] { required := [.«未满十八岁», .«拟使用应用»] }]

-- 填写 · 填写提示及监护要求
def paragraph_15291 : Clause :=
  clause 15291 "12.2" "cba96b64166285bb" [
    express .minor .advice .provider [.«谨慎保护信息»] { required := [.«未满十八岁», .«填写个人信息»] },
    express .minor .duty .provider [.«经监护人同意指导正确使用»] { required := [.«未满十八岁», .«使用应用»] }]

-- 责任 · 按法分别核责，非当然连带
def paragraph_15378 : Clause :=
  clause 15378 "12.3" "2f3c064ae2048278" [
    express .minor .liability .provider [.«依法承担可能责任»] { required := [.«未满十八岁», .«违法或违约»] },
    express .guardian .liability .provider [.«依法承担可能责任»] { required := [.«未满十八岁», .«违法或违约»] }] (needs := ["未成年人相关责任规定"])

-- 提示 · 未成年人特别提示小标题
def paragraph_15448 : Clause :=
  clause 15448 "12.4" "18706358bbb69a64" [] (reason := "未成年人特别提示小标题")

-- 上网 · 监督指导及合理范围
def paragraph_15464 : Clause :=
  clause 15464 "12.4(1)" "44287eb07efaa8d1" [
    express .minor .duty .provider [.«在监护指导下合理上网避免沉迷»] { required := [.«未满十八岁»] }]

-- 公约 · 下接五组要求
def paragraph_15532 : Clause :=
  clause 15532 "12.4(2)" "9635ac6dae8d29f1" [
    express .minor .duty .provider [.«遵守青少年网络文明公约»] { required := [.«青少年用户»] }] (needs := ["全国青少年网络文明公约"])

-- 学习 · 公约第一项
def paragraph_15559 : Clause :=
  clause 15559 "12.4(2).a)" "9a0a5aa40656c33e" [
    express .minor .duty .provider [.«网上学习»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«浏览不良信息»] { required := [.«青少年用户»] }] (sources := [15532])

-- 交流 · 公约第二项
def paragraph_15579 : Clause :=
  clause 15579 "12.4(2).b)" "8f4029fdcdbaf6c3" [
    express .minor .duty .provider [.«诚实友好交流»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«侮辱欺诈他人»] { required := [.«青少年用户»] }] (sources := [15532])

-- 自护 · 公约第三项
def paragraph_15599 : Clause :=
  clause 15599 "12.4(2).c)" "d30bf36483f0bdc9" [
    express .minor .duty .provider [.«增强自护»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«随意约会网友»] { required := [.«青少年用户»] }] (sources := [15532])

-- 秩序 · 公约第四项
def paragraph_15619 : Clause :=
  clause 15619 "12.4(2).d)" "a6c71b2b9d721f5c" [
    express .minor .duty .provider [.«维护网络安全»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«破坏网络秩序»] { required := [.«青少年用户»] }] (sources := [15532])

-- 健康 · 公约第五项
def paragraph_15639 : Clause :=
  clause 15639 "12.4(2).e)" "027c1babd045741a" [
    express .minor .duty .provider [.«维护身心健康»] { required := [.«青少年用户»] },
    express .minor .ban .provider [.«沉迷虚拟空间»] { required := [.«青少年用户»] }] (sources := [15532])

-- 素材 · 发布即推定获得展示同意
def paragraph_15659 : Clause :=
  clause 15659 "12.4(3)" "09c9f63f0db00ec4" [
    express .user .advice .provider [.«慎发未成年人素材»],
    express .user .effect .provider [.«视作取得权利人展示同意»] { required := [.«发布含未成年人素材内容»] },
    express .provider .permission .user [.«依约使用处理未成年人相关内容»] { required := [.«发布含未成年人素材内容»] }]

-- 监护 · 监护人特别提示小标题
def paragraph_15775 : Clause :=
  clause 15775 "12.5" "97e9553b6dc9662e" [] (reason := "监护人特别提示小标题")

-- 监护 · 监督注册使用和推定同意
def paragraph_15788 : Clause :=
  clause 15788 "12.5(1)" "455bee8318517d60" [
    express .guardian .duty .minor [.«指导监督注册使用»] { required := [.«被监护人使用应用»] },
    express .provider .power .user [.«可认为获监护人同意»] { required := [.«被监护人申请注册百度账号»] }] (needs := ["百度用户协议@BA"])

-- 打赏 · 打赏可能与保管义务
def paragraph_15870 : Clause :=
  clause 15870 "12.5(2)" "a3ab54821ce24308" [
    express .minor .possibility .provider [.«使用充值打赏»] { required := [.«被监护人使用应用»] },
    express .guardian .duty .provider [.«保管支付设备账号密码»] { required := [.«被监护人使用应用»] }]

-- 修改 · 公布生效与接受分开
def paragraph_15975 : Clause :=
  clause 15975 "13.1" "71adfcd64688ce5d" [
    express .provider .effect .user [.«公布即生效»],
    express .provider .power .user [.«随时修改协议»],
    express .user .effect .provider [.«视为接受变更»] { required := [.«继续使用»] },
    express .user .duty .provider [.«停止使用»] { required := [.«不同意变更»] }]

-- 签订地 · 管辖条款所指地点
def paragraph_16073 : Clause :=
  clause 16073 "13.2" "b3e800904b3ed092" [
    express .parties .effect .provider [.«签订地北京海淀»]]

-- 标题 · 标题不控制解释
def paragraph_16101 : Clause :=
  clause 16101 "13.3" "95cfcc09e923374b" [
    express .parties .effect .provider [.«标题不影响或限制解释»],
    express .user .advice .provider [.«细阅具体条款»]]

-- 争议 · 尽量协商，未成可向签订地法院起诉
def paragraph_16178 : Clause :=
  clause 16178 "13.4" "0748542034a31e3a" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«因协议发生纠纷»] },
    express .parties .permission .provider [.«向签订地有管辖权法院起诉»] { required := [.«因协议发生纠纷», .«协商不成»] }] (sources := [16073])

-- 完整 · 约定事项的完整性声明
def paragraph_16284 : Clause :=
  clause 16284 "13.5" "4cb9eb84efed47c6" [
    express .parties .effect .provider [.«构成完整协议未赋其他权利»]]

-- 放弃 · 未行使不失权
def paragraph_16342 : Clause :=
  clause 16342 "13.6" "326de13004038272" [
    express .provider .effect .user [.«未行使不视为放弃», .«权利救济仍有效»] { required := [.«未行使权利»] }]

-- 可分 · 无效或不可执行限局部
def paragraph_16439 : Clause :=
  clause 16439 "13.7" "0c35149881d25531" [
    express .parties .effect .provider [.«其余条款仍有效且有约束力»] { alternatives := [.«条款全部或部分无效», .«条款不可执行»] }]

-- 客服 · 提供电话和在线渠道
def paragraph_16496 : Clause :=
  clause 16496 "13.7@16496" "1b2d366fd108bffc" [
    express .user .permission .provider [.«电话或在线联系客服»] { required := [.«需要客服帮助»] }]

-- 致谢 · 结束语
def paragraph_16533 : Clause :=
  clause 16533 "13.7@16533" "483ed52689c15474" [] (reason := "结束语")

-- 落款 · 提供方署名
def paragraph_16555 : Clause :=
  clause 16555 "13.7@16555" "dc3e99d5c14f60c0" [] (reason := "提供方署名")

def agreement : Agreement where
  version := "baidu-mobileapp-softwareagreement-cn-f23480294bb1c631"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_20, paragraph_40, paragraph_205, paragraph_291,
    paragraph_428, paragraph_509, paragraph_518, paragraph_867,
    paragraph_876, paragraph_963, paragraph_1036, paragraph_1048,
    paragraph_1198, paragraph_1260, paragraph_1370, paragraph_1380,
    paragraph_1426, paragraph_1503, paragraph_1516, paragraph_1571,
    paragraph_1604, paragraph_1660, paragraph_1724, paragraph_1734,
    paragraph_1816, paragraph_1877, paragraph_1945, paragraph_2027,
    paragraph_2196, paragraph_2294, paragraph_2363, paragraph_2509,
    paragraph_2595, paragraph_2713, paragraph_2784, paragraph_2793,
    paragraph_3151, paragraph_3226, paragraph_3247, paragraph_3284,
    paragraph_3318, paragraph_3380, paragraph_3415, paragraph_3551,
    paragraph_3668, paragraph_3679, paragraph_3702, paragraph_3759,
    paragraph_3810, paragraph_3862, paragraph_3940, paragraph_4118,
    paragraph_4166, paragraph_4220, paragraph_4252, paragraph_4315,
    paragraph_4447, paragraph_4458, paragraph_4595, paragraph_4631,
    paragraph_4671, paragraph_4710, paragraph_4767, paragraph_4798,
    paragraph_4826, paragraph_4903, paragraph_5004, paragraph_5081,
    paragraph_5127, paragraph_5243, paragraph_5321, paragraph_5599,
    paragraph_5612, paragraph_5768, paragraph_5923, paragraph_6175,
    paragraph_6198, paragraph_6236, paragraph_6256, paragraph_6285,
    paragraph_6314, paragraph_6343, paragraph_6379, paragraph_6407,
    paragraph_6439, paragraph_6479, paragraph_6510, paragraph_6529,
    paragraph_6565, paragraph_6599, paragraph_6638, paragraph_6689,
    paragraph_6770, paragraph_6819, paragraph_6875, paragraph_6958,
    paragraph_7018, paragraph_7066, paragraph_7235, paragraph_7326,
    paragraph_7365, paragraph_7588, paragraph_7825, paragraph_7915,
    paragraph_8055, paragraph_8066, paragraph_8149, paragraph_8276,
    paragraph_8402, paragraph_8516, paragraph_8601, paragraph_8697,
    paragraph_8779, paragraph_8882, paragraph_8935, paragraph_8970,
    paragraph_9039, paragraph_9091, paragraph_9131, paragraph_9199,
    paragraph_9215, paragraph_9313, paragraph_9495, paragraph_9648,
    paragraph_9735, paragraph_9960, paragraph_10105, paragraph_10184,
    paragraph_10242, paragraph_10300, paragraph_10416, paragraph_10455,
    paragraph_10535, paragraph_10575, paragraph_10760, paragraph_10968,
    paragraph_11069, paragraph_11183, paragraph_11443, paragraph_11910,
    paragraph_11989, paragraph_12101, paragraph_12224, paragraph_12383,
    paragraph_12412, paragraph_12432, paragraph_12492, paragraph_12556,
    paragraph_12612, paragraph_12632, paragraph_12661, paragraph_12697,
    paragraph_12750, paragraph_12909, paragraph_12927, paragraph_12940,
    paragraph_12952, paragraph_13000, paragraph_13062, paragraph_13328,
    paragraph_13431, paragraph_13544, paragraph_13656, paragraph_13840,
    paragraph_14030, paragraph_14080, paragraph_14504, paragraph_14634,
    paragraph_14767, paragraph_14874, paragraph_14896, paragraph_14914,
    paragraph_14996, paragraph_15019, paragraph_15135, paragraph_15157,
    paragraph_15171, paragraph_15188, paragraph_15212, paragraph_15291,
    paragraph_15378, paragraph_15448, paragraph_15464, paragraph_15532,
    paragraph_15559, paragraph_15579, paragraph_15599, paragraph_15619,
    paragraph_15639, paragraph_15659, paragraph_15775, paragraph_15788,
    paragraph_15870, paragraph_15975, paragraph_16073, paragraph_16101,
    paragraph_16178, paragraph_16284, paragraph_16342, paragraph_16439,
    paragraph_16496, paragraph_16533, paragraph_16555]

end Lean4Terms.Corporations.Baidu.MobileApp.CN.SoftwareAgreement.Observed20261215Hf2348029
