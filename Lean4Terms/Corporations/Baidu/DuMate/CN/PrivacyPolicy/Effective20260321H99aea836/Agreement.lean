import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836

open Lean4Terms.Agreements

-- 范围 · 入口表述涵盖各种访问方式
def paragraph_4572 : Clause :=
  clause 4572 "@4572" "764650c1f4f45fd2" [
    express .provider .effect .user [.«声明适用搭子隐私政策»] { required := [.«访问使用搭子服务»] }]

-- 必要性 · 本地网盘办公与自动化均受必要范围限制
def paragraph_4678 : Clause :=
  clause 4678 "@4678" "b19985f70c6018c0" [
    express .provider .duty .user [.«仅处理服务所需个人信息»]]

-- 适用 · 应用程序访问明确纳入，未据此排除其他入口
def paragraph_4958 : Clause :=
  clause 4958 "@4958" "c30d8fac7a22e151" [
    express .provider .effect .user [.«声明适用搭子隐私政策»] { required := [.«搭子应用访问使用»] }]

-- 同意 · 不因总同意捆绑全部收集，具体规则同效
def paragraph_4998 : Clause :=
  clause 4998 "@4998" "9c5d808a15755a90" [
    express .provider .duty .user [.«按政策收集使用»],
    express .provider .ban .user [.«强制捆绑收集全部个人信息»] { required := [.«仅同意隐私政策»] },
    express .provider .duty .user [.«征求单独同意»] { required := [.«法规要求单独同意»] },
    express .provider .possibility .user [.«另行提示处理规则»],
    express .provider .effect .user [.«业务具体规则同效且依具体规则»] { required := [.«业务有具体规则»] }] (needs := ["具体业务处理规则"])

-- 权利 · 法律行政法规另定除外
def paragraph_5242 : Clause :=
  clause 5242 "@5242" "99fbdf221cc42499" [
    express .user .claim .provider [.«知情决定限制或拒绝处理», .«要求解释个人信息处理规则»] { excluded := [.«法律行政法规另有规定»] },
    express .user .duty .provider [.«使用前阅读理解隐私政策»]]

-- 目录 · 引出政策内容导航
def paragraph_5386 : Clause :=
  clause 5386 "@5386" "83307b34cd41e2fc" [] (reason := "引出政策内容导航")

-- 原则 · 列举保护与参与原则
def paragraph_5527 : Clause :=
  clause 5527 "@5527" "7ffee27808226d1b" [
    express .provider .duty .user [.«遵循权责目的选择最少安全参与透明原则»]]

-- 措施 · 明示按成熟标准保护
def paragraph_5671 : Clause :=
  clause 5671 "@5671" "62034b85cd8b45f3" [
    express .provider .duty .user [.«按业界成熟标准保护个人信息»]]

-- 来源 · 业务必要范围，他人信息另需授权
def paragraph_5732 : Clause :=
  clause 5732 "@5732" "deb9ce3a3a144dcc" [
    express .provider .duty .user [.«合法正当必要收集使用»],
    express .user .duty .provider [.«确保已取得相关主体授权»] { required := [.«提供他人个人信息»] },
    express .provider .power .user [.«核查信息合法来源»] { required := [.«提供他人个人信息»] }]

-- 分层 · 区分基本必要与扩展必要，拒绝扩展不影响基本
def paragraph_5852 : Clause :=
  clause 5852 "@5852" "2a8442544abbf247" [
    express .user .duty .provider [.«提供基本必要信息»] { required := [.«使用相应基本功能»] },
    express .provider .effect .user [.«无法提供对应基本功能»] { required := [.«拒绝基本必要信息»] },
    express .user .permission .provider [.«选择提供扩展信息»],
    express .provider .duty .user [.«告知使用目的»] { required := [.«处理扩展信息»] },
    express .provider .permission .user [.«处理扩展信息»] { alternatives := [.«获得用户同意», .«所选扩展功能必需»] },
    express .provider .effect .user [.«不影响基本功能»] { required := [.«拒绝扩展信息»] },
    express .provider .effect .user [.«无法提供扩展功能»] { required := [.«拒绝扩展必要信息»] }]

-- 功能 · 引出按功能列举的处理目的和数据
def paragraph_6113 : Clause :=
  clause 6113 "@6113" "06f2ca212de4e4a7" [] (reason := "引出按功能列举的处理目的和数据")

-- 搜索 · 可未登录浏览，依法自动记录
def paragraph_6161 : Clause :=
  clause 6161 "@6161" "4e38ad4fb84fec36" [
    express .user .noDuty .provider [.«登录百度账号»] { required := [.«搜索或浏览»] },
    express .provider .effect .user [.«为安全内容管理和推荐记录活动»] { required := [.«搜索或浏览»] }]

-- 词项 · 搜索词
def paragraph_6269 : Clause :=
  clause 6269 "@6269" "154db0fa06152b91" [
    express .provider .effect .user [.«记录搜索关键词»] { required := [.«输入搜索词»] }] (sources := [6161])

-- 行为 · 浏览及互动
def paragraph_6282 : Clause :=
  clause 6282 "@6282" "c2a040ac74e9ce4b" [
    express .provider .effect .user [.«记录浏览收藏互动»] { required := [.«搜索或浏览»] }] (sources := [6161])

-- 设备 · 设备标识及网络大致位置等
def paragraph_6316 : Clause :=
  clause 6316 "@6316" "8142f9166e0de35a" [
    express .provider .effect .user [.«记录设备网络大致位置»] { required := [.«搜索或浏览»] }] (sources := [6161])

-- 反馈 · 报错评论
def paragraph_6413 : Clause :=
  clause 6413 "@6413" "4b36c877fecb202d" [
    express .provider .effect .user [.«记录报错反馈评论»] { required := [.«发布报错反馈评论»] }] (sources := [6161])

-- 日志 · 其他日志
def paragraph_6431 : Clause :=
  clause 6431 "@6431" "08fe0d747b3ea592" [
    express .provider .effect .user [.«记录其他日志»] { required := [.«搜索或浏览»] }] (sources := [6161])

-- 存储 · 可能本地缓存用于改进
def paragraph_6441 : Clause :=
  clause 6441 "@6441" "5cdf7306227547c2" [
    express .provider .possibility .user [.«用于搜索信息流改进», .«通过网络存储缓存本地收集储存»] { required := [.«搜索或浏览»] }] (sources := [6161])

-- 注册 · 手机注册可完善资料
def paragraph_6556 : Clause :=
  clause 6556 "@6556" "5de8bfdc1760c10b" [
    express .user .permission .provider [.«手机创建通用账号», .«完善账号信息»]]

-- 手机 · 注册登录手机号必需，其他自选
def paragraph_6588 : Clause :=
  clause 6588 "@6588" "fab237c965e410eb" [
    express .user .duty .provider [.«提供手机号»] { required := [.«注册或登录通用账号»] },
    express .user .permission .provider [.«设置名称头像密码邮箱»] { required := [.«注册或登录通用账号»] }]

-- 实名 · 特定服务或需求触发实名，核验为可能
def paragraph_6644 : Clause :=
  clause 6644 "@6644" "22cd89d763ce27a2" [
    express .user .duty .provider [.«提供姓名证件人脸实名»] { required := [.«特定服务或进一步需求»], alternatives := [.«法律强制», .«提供服务必要», .«增强账号保护需求»] },
    express .provider .effect .user [.«不妨碍大部分功能»] { required := [.«未注册登录»] },
    express .provider .possibility .user [.«实名功能受影响»] { required := [.«未注册登录»] },
    express .provider .possibility .user [.«与允许或授权或合法留存机构比对实名»] { alternatives := [.«校验准确完整», .«保障账号安全»] }]

-- 快捷 · 可选一键登录
def paragraph_6908 : Clause :=
  clause 6908 "@6908" "741425723ca2922b" [
    express .user .permission .provider [.«选择一键登录»],
    express .external .effect .provider [.«运营商处理手机号»] { required := [.«选择一键登录»] }]

-- 文件 · 介绍智能管理处理服务
def paragraph_6975 : Clause :=
  clause 6975 "@6975" "ed015587e6cc9df8" [] (reason := "介绍智能管理处理服务")

-- 文件 · 使用触发权限申请，同意后为归档转换处理提取等收集内容和元数据
def paragraph_7001 : Clause :=
  clause 7001 "@7001" "7d1615c1fc49daaf" [
    express .provider .effect .user [.«申请文件读写与目录读取»] { required := [.«使用本地文件处理»] },
    express .provider .effect .user [.«收集文件内容名称类型时间路径»] { required := [.«使用本地文件处理», .«文件访问已获同意»] }]

-- 文档 · 通过使用文档了解文件服务
def paragraph_7130 : Clause :=
  clause 7130 "@7130" "7c57ee0aca99be55" [
    express .user .permission .provider [.«查阅文件处理说明»]] (needs := ["使用文档"])

-- 撤回 · 取消读写权限，相关服务可能受影响
def paragraph_7179 : Clause :=
  clause 7179 "@7179" "f8e83eec90c644ef" [
    express .user .power .provider [.«取消文件读写权限»],
    express .provider .effect .user [.«停止文件信息收集», .«不影响无关功能»] { required := [.«已取消文件读写权限»] },
    express .provider .possibility .user [.«文件服务不可用或效果受限»] { required := [.«已取消文件读写权限»] }]

-- 办公 · 介绍文档生成与数据处理
def paragraph_7342 : Clause :=
  clause 7342 "@7342" "9eaf7cd46553f7c3" [] (reason := "介绍文档生成与数据处理")

-- 办公 · 应用启动控制及剪贴板，与文件读取分开
def paragraph_7368 : Clause :=
  clause 7368 "@7368" "57d8071adf5329e5" [
    express .provider .effect .user [.«申请应用启动控制与剪贴板»] { required := [.«使用办公自动化»] },
    express .provider .effect .user [.«收集文档记录内容表格图表配置»] { required := [.«使用办公自动化», .«办公自动化已获同意»] }]

-- 文档 · 办公服务说明
def paragraph_7501 : Clause :=
  clause 7501 "@7501" "f7583ad1f5053ad7" [
    express .user .permission .provider [.«查阅办公自动化说明»]] (needs := ["使用文档"])

-- 撤回 · 取消控制权限影响相应服务
def paragraph_7557 : Clause :=
  clause 7557 "@7557" "f6206db3289fa24a" [
    express .user .power .provider [.«取消应用控制权限»],
    express .provider .effect .user [.«停止办公信息收集», .«不影响无关功能»] { required := [.«已取消应用控制权限»] },
    express .provider .possibility .user [.«办公服务不可用或效果受限»] { required := [.«已取消应用控制权限»] }]

-- 浏览器 · 介绍网页操作和企业巡检
def paragraph_7716 : Clause :=
  clause 7716 "@7716" "5dd778d91f5b746d" [] (reason := "介绍网页操作和企业巡检")

-- 系统 · 网络及输入等权限，同意后为自动化收集
def paragraph_7744 : Clause :=
  clause 7744 "@7744" "4c30cb23fa430003" [
    express .provider .effect .user [.«申请联网浏览器控制后台与模拟输入»] { required := [.«使用浏览器业务自动化»] },
    express .provider .effect .user [.«收集浏览操作输入截图配置»] { required := [.«使用浏览器业务自动化», .«浏览器自动化已获同意»] }]

-- 文档 · 系统自动化说明
def paragraph_7896 : Clause :=
  clause 7896 "@7896" "fac388e15ceb23e1" [
    express .user .permission .provider [.«查阅浏览器自动化说明»]] (needs := ["使用文档"])

-- 撤回 · 网络和模拟输入并列
def paragraph_7950 : Clause :=
  clause 7950 "@7950" "e2416324c67b7706" [
    express .user .power .provider [.«取消网络访问与输入模拟»],
    express .provider .effect .user [.«停止系统自动化信息收集», .«不影响无关功能»] { required := [.«已取消联网与模拟输入»] },
    express .provider .possibility .user [.«系统自动化不可用或效果受限»] { required := [.«已取消联网与模拟输入»] }]

-- 新功能 · 未获授权要另行同意，敏感信息需单独同意
def paragraph_8124 : Clause :=
  clause 8124 "@8124" "3e36849d9bb23213" [
    express .provider .duty .user [.«另行获得同意»] { required := [.«新服务需处理信息或申请权限»], excluded := [.«此前已获授权»] },
    express .provider .duty .user [.«另获单独同意»] { required := [.«新服务需处理敏感信息»], excluded := [.«此前已获授权»] }]

-- 活动 · 仅参与者可能需提供
def paragraph_8234 : Clause :=
  clause 8234 "@8234" "6584b6d31cfdb887" [
    express .provider .possibility .user [.«为联系奖励收集身份联系方式交易账号»] { required := [.«参加运营活动»] },
    express .user .noDuty .provider [.«提供活动信息»] { excluded := [.«参加运营活动»] }]

-- 客服 · 核验与留存为可能
def paragraph_8327 : Clause :=
  clause 8327 "@8327" "b73eeaf13cbdfb00" [
    express .provider .possibility .user [.«要求身份核验», .«保留通话争议联系方式»] { alternatives := [.«有服务疑问», .«需客服介入»] }]

-- 通知 · 可发送消息，商业信息可退订
def paragraph_8475 : Clause :=
  clause 8475 "@8475" "1427a81e09afb5d1" [
    express .provider .possibility .user [.«发送消息验证调研通知»] { required := [.«已提供联系方式»] },
    express .provider .possibility .user [.«短信电话发送商业信息»] { required := [.«已提供联系方式»] },
    express .user .permission .provider [.«短信或联系退订商业信息»] { required := [.«不愿接收商业信息»] }]

-- 安全 · 正常运行、改进、反欺诈与安全
def paragraph_8688 : Clause :=
  clause 8688 "@8688" "a00d2e473e56be62" [
    express .provider .effect .user [.«收集设备日志和登录环境信息»] { required := [.«使用搭子»] }]

-- 后台 · 仅因部分机型系统可能短暂延续
def paragraph_8870 : Clause :=
  clause 8870 "@8870" "3236d641ddfdb09e" [
    express .provider .possibility .user [.«短暂后台继续收集»] { required := [.«切换至后台», .«既有收集行为», .«受机型系统影响»] }]

-- 汇聚 · 区分标签、设备关联和跨产品条件
def paragraph_8986 : Clause :=
  clause 8986 "@8986" "037d6d6b4e129e2a" [
    express .provider .permission .user [.«自行或委托分析画像生成标签»] { required := [.«使用搭子»] },
    express .provider .effect .user [.«场景化标签自动决策»] { required := [.«已生成标签»] },
    express .provider .possibility .user [.«跨设备关联汇聚»] { required := [.«为一致服务»] },
    express .provider .possibility .user [.«设备或电话关联百度账户»] { required := [.«同意百度用户协议», .«同意百度隐私总则»] },
    express .provider .possibility .user [.«跨产品汇聚并加工标签»] { required := [.«同一业务实体控制», .«安全能力管理水平不变», .«为一致服务»] },
    express .provider .ban .user [.«汇入直接识别身份信息»] { required := [.«跨产品汇聚»] },
    express .provider .duty .user [.«保障汇聚后安全»] { required := [.«跨产品汇聚»] }] (needs := ["百度用户协议", "百度隐私政策总则"])

-- 决策 · 有重大影响才有此项说明和拒绝权
def paragraph_9480 : Clause :=
  clause 9480 "@9480" "1bfc31b2b4644436" [
    express .user .claim .provider [.«要求自动决策说明»] { required := [.«自动决策重大影响个人权益»] },
    express .user .power .provider [.«拒绝仅自动决策»] { required := [.«自动决策重大影响个人权益»] }]

-- 间接 · 合理需要有授权或法律依据，超范围另征明示同意
def paragraph_9620 : Clause :=
  clause 9620 "@9620" "858c6a69fa3e8732" [
    express .provider .possibility .user [.«从平台关联合作可信方接收信息»] { required := [.«共同服务优化安全等合理需要»], alternatives := [.«符合法律规定», .«有效授权»] },
    express .provider .duty .user [.«事先核查来源及合法性授权范围»] { required := [.«间接接收信息»] },
    express .provider .duty .user [.«获取后合理期限或处理前直接或经提供方征明示同意»] { required := [.«超既有授权范围»] }]

-- 例外 · 下列收集使用例外不自动适用于共享
def paragraph_9912 : Clause :=
  clause 9912 "@9912" "25c7b91588d91b38" [] (reason := "下列收集使用例外不自动适用于共享")

-- 国家安全 · 直接相关
def paragraph_9946 : Clause :=
  clause 9946 "@9946" "917b9a70a85bf63a" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«直接涉及国家国防安全»] }] (sources := [9912])

-- 合同 · 必需且个人为一方
def paragraph_9963 : Clause :=
  clause 9963 "@9963" "0af9d9ead2c2196e" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«订立履行个人为一方合同必需»] }] (sources := [9912])

-- 法定 · 必需
def paragraph_9986 : Clause :=
  clause 9986 "@9986" "49b8dc1dd6d88547" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«履行法定职责义务必需»] }] (sources := [9912])

-- 应急 · 公共卫生或紧急保护必需
def paragraph_10004 : Clause :=
  clause 10004 "@10004" "def7c62baab731b7" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { alternatives := [.«应对突发公共卫生», .«紧急保护生命健康财产必需»] }] (sources := [9912])

-- 刑事 · 侦诉审判执行直接相关
def paragraph_10044 : Clause :=
  clause 10044 "@10044" "27503e9a4b750e95" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«直接相关犯罪侦诉审判执行»] }] (sources := [9912])

-- 权益 · 难获同意亦必要
def paragraph_10068 : Clause :=
  clause 10068 "@10068" "8899f57cebe098bd" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«维护生命财产等重大权益», .«难获本人同意»] }] (sources := [9912])

-- 公开 · 依法在合理范围
def paragraph_10104 : Clause :=
  clause 10104 "@10104" "69802442b51b09da" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«依法合理收集自行或合法公开信息»] }] (sources := [9912])

-- 渠道 · 合法公开渠道
def paragraph_10148 : Clause :=
  clause 10148 "@10148" "68731a13d0842c5a" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«依法合理从合法披露渠道收集»] }] (sources := [9912])

-- 公益 · 合理范围内新闻监督等
def paragraph_10204 : Clause :=
  clause 10204 "@10204" "b369a97f7adab6d3" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«公益新闻监督合理处理»] }] (sources := [9912])

-- 研究 · 公益研究必要，外供结果须去标识
def paragraph_10239 : Clause :=
  clause 10239 "@10239" "1280b7fc898d4938" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«学术机构公益统计研究必要», .«外供结果已去标识或未外供»] }] (sources := [9912])

-- 其他 · 保留法定情形
def paragraph_10304 : Clause :=
  clause 10304 "@10304" "ed1fdbdfa1b4fba7" [
    express .provider .noDuty .user [.«事先取得收集使用同意»] { required := [.«法规另定收集使用例外»] }] (sources := [9912])

-- 匿名 · 匿名化后利用限不对外提供个人信息
def paragraph_10333 : Clause :=
  clause 10333 "@10333" "205d916a1269fb2d" [
    express .provider .power .user [.«商用等分析利用匿名数据库»] { required := [.«已匿名化»], excluded := [.«公开披露个人信息», .«对外提供个人信息»] },
    express .provider .power .user [.«统计并共享匿名统计信息»] { required := [.«统计已匿名化»], excluded := [.«公开披露个人信息», .«对外提供个人信息»] }]

-- 新目的 · 未载用途或目的改变先征同意
def paragraph_10448 : Clause :=
  clause 10448 "@10448" "8792931da8957994" [
    express .provider .duty .user [.«事先征求同意»] { alternatives := [.«用途未载明», .«变更收集目的»] }]

-- 标识符 · 交互可回传，用于偏好安全统计等
def paragraph_10541 : Clause :=
  clause 10541 "@10541" "55fd2096726b51f8" [
    express .provider .effect .user [.«发送Cookie或匿名标识符»] { required := [.«使用搭子»] },
    express .provider .permission .user [.«允许回传标识符»] { required := [.«与服务交互»] }]

-- 管理 · 目的限制，用户可管理，可能影响依赖功能
def paragraph_10821 : Clause :=
  clause 10821 "@10821" "6d038dbd66f3e128" [
    express .provider .ban .user [.«政策外目的使用Cookie»],
    express .user .permission .provider [.«管理删除Cookie»],
    express .user .effect .provider [.«再访问需重设»] { required := [.«清除或阻止Cookie»] },
    express .user .possibility .provider [.«无法登录或使用依赖功能»] { required := [.«清除或阻止Cookie»] }] (needs := ["AboutCookies.org"])

-- 合作 · 共享限合法必要及明确目的，合作方受限
def paragraph_11052 : Clause :=
  clause 11052 "@11052" "25acee0b7fe4022b" [
    express .provider .possibility .user [.«向授权合作伙伴共享必要信息»] { required := [.«合法正当必要特定明确政策目的», .«服务所需»] },
    express .external .ban .provider [.«改作他用»] { required := [.«获得共享信息»], excluded := [.«另获授权», .«法律法规另有要求»] }]

-- 共享 · 例外仅排除一般限制，接收方须受保密约束
def paragraph_11227 : Clause :=
  clause 11227 "@11227" "709910c6356c02fd" [
    express .provider .ban .user [.«向百度外共享个人信息»] { excluded := [.«事先单独同意», .«其他法定共享情形», .«不可识别且不可复原»] },
    express .provider .duty .user [.«调查环境签署保密协议要求安全措施»] { required := [.«向第三方共享个人信息»] }]

-- 服务 · 第三方服务信息提供依据
def paragraph_11425 : Clause :=
  clause 11425 "@11425" "c6909a522eb1b9d4" [
    express .provider .effect .user [.«向服务第三方提供信息»] { required := [.«使用接入第三方服务»], alternatives := [.«有效授权», .«订立履行个人为一方合同必需»] },
    express .user .advice .provider [.«参考第三方协议政策»] { required := [.«使用接入第三方服务»] }] (needs := ["第三方服务协议及隐私政策"])

-- 营销 · 单独同意或必要，拒绝必要共享影响参与
def paragraph_11582 : Clause :=
  clause 11582 "@11582" "bbc2e75a41f80afc" [
    express .provider .effect .user [.«营销服务共享信息»] { required := [.«参加第三方营销或服务»], alternatives := [.«单独同意», .«第三方服务活动必要»] },
    express .external .effect .provider [.«无法提供或拒绝参与»] { required := [.«第三方服务活动必要», .«拒绝共享»] }]

-- 技能 · 使用第三方技能触发第三方获取，停用终止获取调用
def paragraph_11763 : Clause :=
  clause 11763 "@11763" "49c44e2dd727e1de" [
    express .external .effect .provider [.«获取联系方式账号及操作数据»] { required := [.«使用第三方技能»] },
    express .user .permission .provider [.«查看管理已授权技能»],
    express .user .power .provider [.«随时停用对应技能»],
    express .external .effect .provider [.«终止技能信息获取与调用»] { required := [.«已停用对应技能»] }]

-- 广告 · 效果数据和直接识别信息分开
def paragraph_11906 : Clause :=
  clause 11906 "@11906" "3de87631d9f29348" [
    express .provider .possibility .user [.«共享设备网络广告效果数据»] { required := [.«不识别个人身份评估广告»] },
    express .provider .ban .user [.«向广告方共享直接识别信息»] { excluded := [.«有效授权»] },
    express .external .effect .provider [.«广告方直接处理»] { required := [.«主动为广告方留资»] }]

-- 关联 · 合规必要，敏感或变更目的再次授权
def paragraph_12104 : Clause :=
  clause 12104 "@12104" "b4a65f6fc1e7447b" [
    express .provider .effect .user [.«关联或同账号体系必要共享»] { required := [.«依法共同服务安全一致体验»] },
    express .provider .duty .user [.«再次征求授权同意»] { required := [.«关联或同账号体系共享»], alternatives := [.«共享敏感个人信息», .«接收方改变目的»] }]

-- 账号 · 同体系账号基本信息仍以有效授权为条件
def paragraph_12292 : Clause :=
  clause 12292 "@12292" "f8bb280f33ad1c93" [
    express .provider .possibility .user [.«共享昵称头像绑定手机等信息»] { required := [.«同一账号体系», .«有效授权»], alternatives := [.«监管要求», .«账号安全», .«一致展示»] }]

-- 分享 · 用户主动选择，建议查阅隐私声明
def paragraph_12400 : Clause :=
  clause 12400 "@12400" "352131d4c39f15a7" [
    express .user .permission .provider [.«主动分享内容给好友»],
    express .user .duty .provider [.«考虑接收人信誉»] { required := [.«使用第三方或分享前»] },
    express .user .advice .provider [.«查阅第三方隐私声明»] { required := [.«使用第三方或分享前»] }] (needs := ["第三方隐私声明"])

-- 转让 · 除列明情形外不转让
def paragraph_12550 : Clause :=
  clause 12550 "@12550" "ae41e1f3f995415f" [
    express .provider .ban .user [.«向百度外转让个人信息»] { excluded := [.«事前明确授权或同意», .«法定程序政府强制或司法要求», .«并购分立清算等交易转移»] }]

-- 同意 · 明示同意例外
def paragraph_12591 : Clause :=
  clause 12591 "@12591" "687ad8d86ae0e165" [
    express .provider .effect .user [.«排除一般转让限制»] { required := [.«事前明确授权或同意»] }] (sources := [12550])

-- 法定 · 程序或强制要求
def paragraph_12606 : Clause :=
  clause 12606 "@12606" "c8ae44ddd02ee6e4" [
    express .provider .effect .user [.«排除一般转让限制»] { required := [.«法定程序政府强制或司法要求»] }] (sources := [12550])

-- 交易 · 交易可能转移，需保密告知并尽力维持约束
def paragraph_12636 : Clause :=
  clause 12636 "@12636" "415f47eb69dffeb6" [
    express .provider .possibility .user [.«转移个人信息»] { required := [.«涉及并购分立清算等交易»] },
    express .provider .duty .user [.«确保机密并告知接收方名称及联系»] { required := [.«并购分立清算等交易转移»] },
    express .provider .effort .user [.«使新持有人继续受约束»] { required := [.«并购分立清算等交易转移»] },
    express .provider .duty .user [.«要求新持有人重新征同意»] { required := [.«并购分立清算等交易转移»], excluded := [.«新持有人继续受政策约束»] }] (sources := [12550])

-- 披露 · 限三类情形
def paragraph_12804 : Clause :=
  clause 12804 "@12804" "b65aca31ffb9ce5c" [
    express .provider .ban .user [.«公开披露个人信息»] { excluded := [.«单独同意», .«法律程序诉讼或强制要求», .«违规处罚公告»] }]

-- 同意 · 单独同意例外
def paragraph_12827 : Clause :=
  clause 12827 "@12827" "4d16b6b53e80eaa9" [
    express .provider .effect .user [.«落入披露情形»] { required := [.«单独同意»] }] (sources := [12804])

-- 法定 · 程序或强制要求
def paragraph_12837 : Clause :=
  clause 12837 "@12837" "88addff8fba77463" [
    express .provider .effect .user [.«落入披露情形»] { required := [.«法律程序诉讼或强制要求»] }] (sources := [12804])

-- 处罚 · 公告涉及认证及违规信息
def paragraph_12866 : Clause :=
  clause 12866 "@12866" "bc5384f5f2b060aa" [
    express .provider .effect .user [.«披露账号认证及违规信息»] { required := [.«违规处罚公告»] }] (sources := [12804])

-- 例外 · 下列事前同意例外限共享转让公开披露
def paragraph_12953 : Clause :=
  clause 12953 "@12953" "fbe45d80ea32c627" [] (reason := "下列事前同意例外限共享转让公开披露")

-- 安全 · 国家国防直接相关
def paragraph_12993 : Clause :=
  clause 12993 "@12993" "917b9a70a85bf63a" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«直接涉及国家国防安全»] }] (sources := [12953])

-- 合同 · 个人一方且必需
def paragraph_13010 : Clause :=
  clause 13010 "@13010" "0af9d9ead2c2196e" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«订立履行个人为一方合同必需»] }] (sources := [12953])

-- 职责 · 法定必需
def paragraph_13033 : Clause :=
  clause 13033 "@13033" "49b8dc1dd6d88547" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«履行法定职责义务必需»] }] (sources := [12953])

-- 公共 · 直接相关，含紧急保护示例
def paragraph_13051 : Clause :=
  clause 13051 "@13051" "ae21ce73c511062f" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«直接涉及公共安全卫生重大公益»] }] (sources := [12953])

-- 刑事 · 侦诉审判执行
def paragraph_13117 : Clause :=
  clause 13117 "@13117" "6b6f5b9e5e82916e" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«直接相关犯罪侦诉审判执行»] }] (sources := [12953])

-- 保护 · 难获同意
def paragraph_13141 : Clause :=
  clause 13141 "@13141" "e219caa4b2d2ef79" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«维护生命财产等重大权益», .«难获本人同意»] }] (sources := [12953])

-- 公开 · 依法合理范围
def paragraph_13182 : Clause :=
  clause 13182 "@13182" "040692cb359727c7" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«依法合理处理已合法公开信息»] }] (sources := [12953])

-- 其他 · 保留法定情形
def paragraph_13245 : Clause :=
  clause 13245 "@13245" "9cca3de6f27b0b70" [
    express .provider .noDuty .user [.«事先取得共享转让披露同意»] { required := [.«法律行政法规另定披露等例外»] }] (sources := [12953])

-- 合作 · 共同委托均须协议和保护
def paragraph_13275 : Clause :=
  clause 13275 "@13275" "e82623bb7f7f74bc" [
    express .provider .duty .user [.«依法签约并履行个人信息保护义务»] { alternatives := [.«委托处理», .«共同处理»] }]

-- 期限 · 必要期限与延长情形，最终届满删除或匿名
def paragraph_13362 : Clause :=
  clause 13362 "@13362" "2dadc49e07f612b2" [
    express .provider .duty .user [.«服务必要期限保存»],
    express .provider .effect .user [.«依法依约或合理延长保存»] { required := [.«服务必要期限届满»], alternatives := [.«法规另定保存期», .«同意更长留存», .«保障服务安全质量», .«争议解决», .«技术困难等»] },
    express .provider .duty .user [.«依法删除或匿名化»] { required := [.«最终保存期已过»] }]

-- 地域 · 原则境内，出境需守法保障安全
def paragraph_13522 : Clause :=
  clause 13522 "@13522" "e9debd7b13a13df3" [
    express .provider .effect .user [.«原则境内存储»] { required := [.«境内收集产生»] },
    express .provider .duty .user [.«依法执行并保障安全»] { required := [.«需向境外提供个人信息»] }]

-- 最小化 · 告知目的范围
def paragraph_13622 : Clause :=
  clause 13622 "@13622" "500f91d95c56bd8c" [
    express .provider .duty .user [.«最小化收用存传», .«告知目的和范围»]]

-- 技术 · 关键岗位审查，行业安全措施
def paragraph_13678 : Clause :=
  clause 13678 "@13678" "b08f8a4071f63dbc" [
    express .provider .duty .user [.«关键人员安全审查», .«采取行业标准合理保护措施», .«加密保密并防攻击»]]

-- 员工 · 培训认证、保密与违约后果
def paragraph_13916 : Clause :=
  clause 13916 "@13916" "02a98c14c2d7fbad" [
    express .provider .duty .user [.«培训考核授权访问», .«签署保密协议及离岗保密要求»],
    express .provider .effect .user [.«立即终止合作并追责»] { required := [.«违反保密协议»] }]

-- 交互 · 提醒第三方位置交互风险
def paragraph_14107 : Clause :=
  clause 14107 "@14107" "4a530ed99d6078b1" [
    express .user .advice .provider [.«注意位置轨迹安全»] { required := [.«经第三方交互位置轨迹»] }]

-- 局限 · 不保证绝对安全
def paragraph_14215 : Clause :=
  clause 14215 "@14215" "b01851dbaffe3e81" [
    express .provider .noDuty .user [.«保证信息始终绝对安全»],
    express .provider .possibility .user [.«外部环节发生安全问题»]]

-- 应急 · 泄露毁损丢失启动联合响应
def paragraph_14344 : Clause :=
  clause 14344 "@14344" "4328a8f04c552edc" [
    express .provider .duty .user [.«启动最高级预案及联合小组»] { required := [.«个人信息泄露毁损或丢失»] }]

-- 网络 · 应急处置及报告
def paragraph_14444 : Clause :=
  clause 14444 "@14444" "0bf5c2f7ce3067d5" [
    express .provider .duty .user [.«制定网络预案及时处置风险»],
    express .provider .duty .user [.«立即启动预案补救并依规报告»] { required := [.«危害网络安全事件»] }]

-- 演练 · 定期演练，事件紧急处置
def paragraph_14542 : Clause :=
  clause 14542 "@14542" "55e7408d19766ee5" [
    express .provider .duty .user [.«定期演练»],
    express .provider .duty .user [.«最高优先响应追溯减损»] { required := [.«个人信息泄露毁损或丢失»] }]

-- 通知 · 有效避害时可免通知，监管要求除外；上报独立
def paragraph_14651 : Clause :=
  clause 14651 "@14651" "eb18d0101724039a" [
    express .provider .duty .user [.«及时告知情况影响措施建议补救»] { required := [.«个人信息安全事件»], excluded := [.«措施有效避免所列危害»] },
    express .provider .duty .user [.«及时告知情况影响措施建议补救»] { required := [.«个人信息安全事件», .«监管要求通知»] },
    express .provider .duty .user [.«以合理有效公告告知»] { required := [.«个人信息安全事件», .«难以逐一告知», .«需告知»] },
    express .provider .duty .user [.«依监管要求主动上报»] { required := [.«个人信息安全事件»] },
    express .provider .permission .user [.«不通知用户»] { required := [.«个人信息安全事件», .«措施有效避免所列危害»], excluded := [.«监管要求通知»] }]

-- 行权 · 保障权利，可联系
def paragraph_14930 : Clause :=
  clause 14930 "@14930" "50259be94a54f837" [
    express .provider .duty .user [.«保障行使个人信息权利»],
    express .user .permission .provider [.«联系公司»] { required := [.«行权疑问或主张»] }]

-- 查阅 · 原则性查阅入口
def paragraph_15032 : Clause :=
  clause 15032 "@15032" "c96e1eb623486847" [
    express .user .permission .provider [.«查阅个人信息»]]

-- 账号 · 账号中心可编辑认证
def paragraph_15054 : Clause :=
  clause 15054 "@15054" "215e3bcc32a70aa9" [
    express .user .permission .provider [.«编辑资料改密关联认证»] { required := [.«登录账号中心»] }] (sources := [15032])

-- 对话 · 左侧任务栏可单独清除对话
def paragraph_15123 : Clause :=
  clause 15123 "@15123" "5eda21d26f29856e" [
    express .user .permission .provider [.«查阅对话记录», .«清除对话记录»]] (sources := [15032])

-- 更正 · 验证身份且不影响客观准确
def paragraph_15171 : Clause :=
  clause 15171 "@15171" "9699934861c3308f" [
    express .user .power .provider [.«自行更正补充或提交申请»] { required := [.«身份验证通过», .«不影响客观性准确性»], alternatives := [.«个人信息错误», .«个人信息不完整»] }]

-- 删除 · 以下均为可请求事由
def paragraph_15335 : Clause :=
  clause 15335 "@15335" "8d89176c87574fa9" [] (reason := "以下均为可请求事由")

-- 违规 · 违法或违约
def paragraph_15361 : Clause :=
  clause 15361 "@15361" "215fffc6142eed63" [
    express .user .claim .provider [.«请求删除个人信息»] { required := [.«违法或违约处理»] }] (sources := [15335])

-- 目的 · 已实现、落空或无必要
def paragraph_15387 : Clause :=
  clause 15387 "@15387" "6988ba039d93f5cc" [
    express .user .claim .provider [.«请求删除个人信息»] { alternatives := [.«处理目的实现», .«处理目的无法实现», .«不再必要»] }] (sources := [15335])

-- 期限 · 停止服务或届满
def paragraph_15419 : Clause :=
  clause 15419 "@15419" "31ff91e7a6267a8a" [
    express .user .claim .provider [.«请求删除个人信息»] { alternatives := [.«停止提供产品服务», .«保存期届满»] }] (sources := [15335])

-- 撤回 · 撤回触发请求权
def paragraph_15445 : Clause :=
  clause 15445 "@15445" "e523951bdade09b0" [
    express .user .claim .provider [.«请求删除个人信息»] { required := [.«已撤回同意»] }] (sources := [15335])

-- 法定 · 法规其他事由
def paragraph_15454 : Clause :=
  clause 15454 "@15454" "76abeb93a3124454" [
    express .user .claim .provider [.«请求删除个人信息»] { required := [.«法律行政法规其他删除情形»] }] (sources := [15335])

-- 备份 · 服务删除后备份或滞后，保留或技术困难时仅存储与保护
def paragraph_15470 : Clause :=
  clause 15470 "@15470" "d43eace8e24b1ae1" [
    express .provider .possibility .user [.«备份不立即删除»] { required := [.«已从服务删除信息»] },
    express .provider .duty .user [.«删除备份信息»] { required := [.«已从服务删除信息», .«备份更新时»] },
    express .provider .duty .user [.«停止存储及必要保护以外处理»] { alternatives := [.«法定或政策保存期限未满», .«技术上难以删除»] }]

-- 同意 · 额外信息可随时授权撤回
def paragraph_15613 : Clause :=
  clause 15613 "@15613" "a2a7f2b0484789ae" [
    express .user .power .provider [.«给予或撤回同意»] { required := [.«额外收集使用个人信息»] }]

-- 技能 · 解除绑定或停用部分技能
def paragraph_15673 : Clause :=
  clause 15673 "@15673" "2ae39e30fb83011b" [
    express .user .power .provider [.«解除第三方账号绑定»] { required := [.«登录账号中心»] },
    express .user .power .provider [.«停用部分技能撤销部分授权»]]

-- 系统 · 可关闭列明设备权限
def paragraph_15750 : Clause :=
  clause 15750 "@15750" "1fe86509d6e07f45" [
    express .user .power .provider [.«关闭定位通讯录摄像麦克风相册权限»]]

-- 撤回 · 仅作用相应服务，保留此前处理
def paragraph_15808 : Clause :=
  clause 15808 "@15808" "8b17e40a17b29383" [
    express .provider .effect .user [.«不再提供相应服务», .«此前基于同意的处理不受影响»] { required := [.«已撤回同意»] },
    express .provider .ban .user [.«继续使用相应个人信息»] { required := [.«已撤回同意»] }]

-- 注销 · 账号中心提供注销入口
def paragraph_15894 : Clause :=
  clause 15894 "@15894" "74791ca5158ec043" [
    express .user .permission .provider [.«发起百度账号注销»]]

-- 跨产品 · 请求与完成分开，网盘有资料等例子仅不立即支持
def paragraph_15940 : Clause :=
  clause 15940 "@15940" "2f36ceba5774d1e8" [
    express .provider .effect .user [.«不立即支持注销»] { required := [.«注销请求»], alternatives := [.«经验稿费未提现», .«糯米卡未消费», .«网盘仍有资料»] },
    express .provider .effect .user [.«全线产品不可用»] { required := [.«完成百度账号注销»] },
    express .provider .duty .user [.«停止提供产品服务»] { required := [.«完成百度账号注销»], excluded := [.«法律法规另有规定»] },
    express .provider .duty .user [.«依要求删除个人信息»] { required := [.«完成百度账号注销», .«要求删除个人信息»], excluded := [.«法律法规另有规定»] }]

-- 痕迹 · 暂不支持整体清除，不推及单独对话
def paragraph_16135 : Clause :=
  clause 16135 "@16135" "cbf2251aae0ae4f9" [
    express .provider .effect .user [.«暂不支持清除使用痕迹»]]

-- 携带 · 复制和转移条件不同
def paragraph_16169 : Clause :=
  clause 16169 "@16169" "f151dfb7c471038a" [
    express .user .permission .provider [.«复制本人个人信息»],
    express .user .claim .provider [.«要求向指定主体转移»] { required := [.«法规条件满足», .«网信要求满足», .«技术可行»] }]

-- 停运 · 特殊原因停运需通知停止收集并删除或匿名
def paragraph_16272 : Clause :=
  clause 16272 "@16272" "f24a493549d6e4f5" [
    express .provider .duty .user [.«合理期间通知», .«停止收集», .«依法删除或匿名化»] { required := [.«特殊原因产品停运»] }]

-- 解释 · 可要求解释处理规则
def paragraph_16413 : Clause :=
  clause 16413 "@16413" "440791bab56ca650" [
    express .user .claim .provider [.«要求解释个人信息处理规则»]]

-- 例外 · 仅对所列请求可能无法响应
def paragraph_16472 : Clause :=
  clause 16472 "@16472" "6f5350ced20aeff3" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«直接涉及国家国防安全»] }]

-- 公共 · 公共利益直接相关
def paragraph_16535 : Clause :=
  clause 16535 "@16535" "e275e3dd19e33784" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«直接涉及公共安全卫生重大公益»] }] (sources := [16472])

-- 刑事 · 刑事直接关联
def paragraph_16559 : Clause :=
  clause 16559 "@16559" "e1e32f736a60a68d" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«直接相关犯罪侦诉审判执行»] }] (sources := [16472])

-- 滥用 · 需充分证据
def paragraph_16583 : Clause :=
  clause 16583 "@16583" "c76157ca53344ca6" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«充分证据表明主观恶意或滥用»] }] (sources := [16472])

-- 损害 · 须达到严重程度
def paragraph_16655 : Clause :=
  clause 16655 "@16655" "5435a5d8ec95b260" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«响应将严重损害合法权益»] }] (sources := [16472])

-- 秘密 · 商业秘密
def paragraph_16692 : Clause :=
  clause 16692 "@16692" "9f9464024d246244" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«涉及商业秘密»] }] (sources := [16472])

-- 其他 · 依法另定
def paragraph_16701 : Clause :=
  clause 16701 "@16701" "9cca3de6f27b0b70" [
    express .provider .possibility .user [.«无法响应所列行权请求»] { required := [.«法律行政法规另有规定»] }] (sources := [16472])

-- 响应 · 以验证通过起算，答复不等于满足
def paragraph_16734 : Clause :=
  clause 16734 "@16734" "c8eec7f2b85d5cc4" [
    express .provider .possibility .user [.«要求书面请求或证明身份»] { required := [.«行权请求»] },
    express .provider .duty .user [.«十五个工作日内答复»] { required := [.«行权请求», .«身份验证通过»] },
    express .user .permission .provider [.«反馈投诉»] { required := [.«不满意答复»] }]

-- 成本 · 合理原则免费，重复超限酌收，拒绝仅可能
def paragraph_16863 : Clause :=
  clause 16863 "@16863" "88f08da71bfcfb70" [
    express .provider .effect .user [.«原则免费»] { required := [.«合理请求»] },
    express .provider .possibility .user [.«收取成本费用»] { required := [.«多次重复且超合理限度»] },
    express .provider .possibility .user [.«拒绝请求»] { alternatives := [.«无端重复», .«技术投入过多», .«危及他人合法权益», .«极不实际»] }]

-- 未成年 · 介绍未成年人保护立场
def paragraph_17024 : Clause :=
  clause 17024 "@17024" "625065fd3547526a" [] (reason := "介绍未成年人保护立场")

-- 条件 · 以法定允许且监护人同意为处理条件
def paragraph_17044 : Clause :=
  clause 17044 "@17044" "1aa316338572eaa4" [
    express .provider .permission .user [.«处理未成年人个人信息»] { required := [.«法律法规允许», .«监护人同意»] }]

-- 儿童 · 未满十四需监护人阅读同意
def paragraph_17100 : Clause :=
  clause 17100 "@17100" "eea5691c7d5a2d8e" [
    express .minor .duty .provider [.«请监护人阅读或共同阅读两份政策», .«使用或提供信息前取得监护同意»] { required := [.«未满十四周岁»] }] (needs := ["百度儿童个人信息保护声明"])

-- 删除 · 发现未获事前可证同意或监护人反映
def paragraph_17236 : Clause :=
  clause 17236 "@17236" "6263e94327d9ec8b" [
    express .provider .duty .user [.«尽快采取删除措施»] { alternatives := [.«发现未获事先可证同意收集不满十四信息», .«监护人反映未获同意收集未成年信息»] },
    express .guardian .duty .provider [.«通过反馈联系»] { required := [.«有理由相信未经同意收集»] }]

-- 变更 · 保留可能性
def paragraph_17408 : Clause :=
  clause 17408 "@17408" "505db3d72f853fa9" [
    express .provider .possibility .user [.«变更隐私政策»]]

-- 权利 · 削减需明确同意，所有变更页面发布
def paragraph_17421 : Clause :=
  clause 17421 "@17421" "d853688c76b8c8b0" [
    express .provider .ban .user [.«削减政策权利»] { excluded := [.«明确同意»] },
    express .provider .duty .user [.«页面发布»] { required := [.«政策变更»] }]

-- 通知 · 重大变更须通知，不同意立即停用
def paragraph_17476 : Clause :=
  clause 17476 "@17476" "37f1661715976723" [
    express .provider .duty .user [.«通过可触达方式通知»] { required := [.«重大变更»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意重大变更»] }]

-- 范围 · 重大变更非穷尽
def paragraph_17560 : Clause :=
  clause 17560 "@17560" "184ee70294e63202" [] (reason := "重大变更非穷尽")

-- 服务 · 目的类型方式等
def paragraph_17578 : Clause :=
  clause 17578 "@17578" "24f2a35b8c7accaf" [
    express .provider .effect .user [.«属重大变更»] { required := [.«服务模式重大变化»] }] (sources := [17560])

-- 组织 · 所有权或组织结构
def paragraph_17625 : Clause :=
  clause 17625 "@17625" "76f394637985f332" [
    express .provider .effect .user [.«属重大变更»] { required := [.«所有权组织架构重大变化»] }] (sources := [17560])

-- 对象 · 对外主要对象
def paragraph_17670 : Clause :=
  clause 17670 "@17670" "1b38e33816b374cf" [
    express .provider .effect .user [.«属重大变更»] { required := [.«提供转让披露主要对象变化»] }] (sources := [17560])

-- 权利 · 处理参与权和行使方式
def paragraph_17697 : Clause :=
  clause 17697 "@17697" "cd31f8f88f43eca0" [
    express .provider .effect .user [.«属重大变更»] { required := [.«参与权及行使方式重大变化»] }] (sources := [17560])

-- 联络 · 责任部门等
def paragraph_17725 : Clause :=
  clause 17725 "@17725" "eaf0e6859a220cd8" [
    express .provider .effect .user [.«属重大变更»] { required := [.«安全部门联络投诉渠道变化»] }] (sources := [17560])

-- 评估 · 已识别高风险
def paragraph_17759 : Clause :=
  clause 17759 "@17759" "3ed6fa4179184668" [
    express .provider .effect .user [.«属重大变更»] { required := [.«影响评估报告表明高风险»] }] (sources := [17560])

-- 补充 · 未尽事项引向保护声明
def paragraph_17781 : Clause :=
  clause 17781 "@17781" "278b7bea3b484bac" [
    express .provider .priority .user [.«保护声明补充适用»] { required := [.«政策未尽事项»] } (takesPriority := ["百度隐私权保护声明"])] (needs := ["百度隐私权保护声明"])

-- 致谢 · 反馈致谢
def paragraph_17818 : Clause :=
  clause 17818 "@17818" "f17efc6835c1f4ec" [] (reason := "反馈致谢")

-- 反馈 · 客户端入口
def paragraph_17872 : Clause :=
  clause 17872 "@17872" "e3e46c916f311558" [
    express .user .permission .provider [.«客户端反馈建议问题»]]

-- 平台 · 隐私问题专门渠道
def paragraph_17969 : Clause :=
  clause 17969 "@17969" "14b601d04c470f86" [
    express .user .permission .provider [.«使用个人信息保护反馈平台»]]

-- 邮寄 · 下列联络方式
def paragraph_17993 : Clause :=
  clause 17993 "@17993" "bb3e65e8a6cc1977" [
    express .user .permission .provider [.«按列明地址联系法务»]]

-- 地址 · 通信地址
def paragraph_18012 : Clause :=
  clause 18012 "@18012" "c0a001875f001000" [] (sources := [17993]) (reason := "通信地址")

-- 收件人 · 公司法务部门
def paragraph_18028 : Clause :=
  clause 18028 "@18028" "1c599767fc6ed476" [] (sources := [17993]) (reason := "公司法务部门")

-- 邮编 · 邮政编码
def paragraph_18045 : Clause :=
  clause 18045 "@18045" "2cd7d1f2b6f60eb2" [] (sources := [17993]) (reason := "邮政编码")

-- 材料 · 联系处理所需材料，此处未单设起算期
def paragraph_18057 : Clause :=
  clause 18057 "@18057" "76d48f24f22739c7" [
    express .user .duty .provider [.«提交身份证明联系方式书面请求及证据»] { required := [.«通过所述途径请求处理»] },
    express .provider .duty .user [.«核验身份处理请求»] { required := [.«收到所述材料»] }]

-- 诉讼 · 不满意可寻求诉讼
def paragraph_18123 : Clause :=
  clause 18123 "@18123" "3c90ff621cc12892" [
    express .user .permission .provider [.«向海淀区法院起诉»] { required := [.«不满意答复»] }]

-- 个资 · 定义排除匿名化信息
def paragraph_18206 : Clause :=
  clause 18206 "@18206" "91566304969efcdb" [
    express .provider .effect .user [.«不属于个人信息»] { required := [.«已匿名化»] }]

-- 敏感 · 定义包括不满十四周岁者信息
def paragraph_18347 : Clause :=
  clause 18347 "@18347" "a9c6c9abb9d5fb4f" [
    express .provider .effect .user [.«属敏感个人信息»] { alternatives := [.«泄露非法利用易侵害尊严或危及安全», .«不满十四周岁个人信息»] }]

-- 设备 · 界定终端范围
def paragraph_18455 : Clause :=
  clause 18455 "@18455" "50cb7bb29b2a62c3" [] (reason := "界定终端范围")

-- 设备信息 · 属性连接及状态
def paragraph_18495 : Clause :=
  clause 18495 "@18495" "b88c291e1294f1f1" [] (reason := "属性连接及状态")

-- 日志 · 服务器自动记录的访问请求
def paragraph_18664 : Clause :=
  clause 18664 "@18664" "d607f656ebf471db" [] (reason := "服务器自动记录的访问请求")

-- 标识符 · Cookie机制说明
def paragraph_18787 : Clause :=
  clause 18787 "@18787" "ce6e9f4908faac69" [] (reason := "Cookie机制说明")

-- 画像 · 直接与间接建模定义
def paragraph_18976 : Clause :=
  clause 18976 "@18976" "855227d605984114" [] (reason := "直接与间接建模定义")

-- 匿名化 · 不可识别且不可复原
def paragraph_19143 : Clause :=
  clause 19143 "@19143" "d18c2d6a081de96f" [
    express .provider .effect .user [.«不属于个人信息»] { required := [.«不可识别且不可复原»] }]

-- 平台 · 百度旗下频道产品的举例
def paragraph_19216 : Clause :=
  clause 19216 "@19216" "6ae6359e8de936c4" [] (reason := "百度旗下频道产品的举例")

-- 关联 · 控制与共同控制定义
def paragraph_19313 : Clause :=
  clause 19313 "@19313" "3aa0b740c6a83235" [] (reason := "控制与共同控制定义")

-- 致谢 · 结语
def paragraph_19527 : Clause :=
  clause 19527 "@19527" "e99162b64422fef4" [] (reason := "结语")

-- 署名 · 运营者署名
def paragraph_19547 : Clause :=
  clause 19547 "@19547" "1cf4a4c93add19f3" [] (reason := "运营者署名")

def agreement : Agreement where
  version := "baidu-dumate-privacypolicy-cn-99aea836afe00b49"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_4572, paragraph_4678, paragraph_4958, paragraph_4998,
    paragraph_5242, paragraph_5386, paragraph_5527, paragraph_5671,
    paragraph_5732, paragraph_5852, paragraph_6113, paragraph_6161,
    paragraph_6269, paragraph_6282, paragraph_6316, paragraph_6413,
    paragraph_6431, paragraph_6441, paragraph_6556, paragraph_6588,
    paragraph_6644, paragraph_6908, paragraph_6975, paragraph_7001,
    paragraph_7130, paragraph_7179, paragraph_7342, paragraph_7368,
    paragraph_7501, paragraph_7557, paragraph_7716, paragraph_7744,
    paragraph_7896, paragraph_7950, paragraph_8124, paragraph_8234,
    paragraph_8327, paragraph_8475, paragraph_8688, paragraph_8870,
    paragraph_8986, paragraph_9480, paragraph_9620, paragraph_9912,
    paragraph_9946, paragraph_9963, paragraph_9986, paragraph_10004,
    paragraph_10044, paragraph_10068, paragraph_10104, paragraph_10148,
    paragraph_10204, paragraph_10239, paragraph_10304, paragraph_10333,
    paragraph_10448, paragraph_10541, paragraph_10821, paragraph_11052,
    paragraph_11227, paragraph_11425, paragraph_11582, paragraph_11763,
    paragraph_11906, paragraph_12104, paragraph_12292, paragraph_12400,
    paragraph_12550, paragraph_12591, paragraph_12606, paragraph_12636,
    paragraph_12804, paragraph_12827, paragraph_12837, paragraph_12866,
    paragraph_12953, paragraph_12993, paragraph_13010, paragraph_13033,
    paragraph_13051, paragraph_13117, paragraph_13141, paragraph_13182,
    paragraph_13245, paragraph_13275, paragraph_13362, paragraph_13522,
    paragraph_13622, paragraph_13678, paragraph_13916, paragraph_14107,
    paragraph_14215, paragraph_14344, paragraph_14444, paragraph_14542,
    paragraph_14651, paragraph_14930, paragraph_15032, paragraph_15054,
    paragraph_15123, paragraph_15171, paragraph_15335, paragraph_15361,
    paragraph_15387, paragraph_15419, paragraph_15445, paragraph_15454,
    paragraph_15470, paragraph_15613, paragraph_15673, paragraph_15750,
    paragraph_15808, paragraph_15894, paragraph_15940, paragraph_16135,
    paragraph_16169, paragraph_16272, paragraph_16413, paragraph_16472,
    paragraph_16535, paragraph_16559, paragraph_16583, paragraph_16655,
    paragraph_16692, paragraph_16701, paragraph_16734, paragraph_16863,
    paragraph_17024, paragraph_17044, paragraph_17100, paragraph_17236,
    paragraph_17408, paragraph_17421, paragraph_17476, paragraph_17560,
    paragraph_17578, paragraph_17625, paragraph_17670, paragraph_17697,
    paragraph_17725, paragraph_17759, paragraph_17781, paragraph_17818,
    paragraph_17872, paragraph_17969, paragraph_17993, paragraph_18012,
    paragraph_18028, paragraph_18045, paragraph_18057, paragraph_18123,
    paragraph_18206, paragraph_18347, paragraph_18455, paragraph_18495,
    paragraph_18664, paragraph_18787, paragraph_18976, paragraph_19143,
    paragraph_19216, paragraph_19313, paragraph_19527, paragraph_19547]

end Lean4Terms.Corporations.Baidu.DuMate.CN.PrivacyPolicy.Effective20260321H99aea836
