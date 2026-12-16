import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09

open Lean4Terms.Agreements

-- 概述 · 约束双方，各种访问方式
def paragraph_74 : Clause :=
  clause 74 "@74" "cb8ec16a8df3c5fb" [
    express .parties .effect .provider [.«智能云协议适用»] { required := [.«访问使用智能云»] }]

-- 内容 · 以页面展示及实际提供为准
def paragraph_184 : Clause :=
  clause 184 "@184" "ab5e38d0ae0a3af5" [
    express .provider .duty .user [.«不断更新服务内容»],
    express .provider .effect .user [.«以展示和实际提供为准»]] (needs := ["智能云产品服务介绍"])

-- 接受 · 同意完成注册或使用
def paragraph_281 : Clause :=
  clause 281 "1" "d60b9d75dc6ce53d" [
    express .user .duty .provider [.«使用前读懂接受全部内容»] { required := [.«拟使用智能云»] },
    express .user .effect .provider [.«同意遵守智能云协议»] { required := [.«同意并完成注册»] },
    express .user .effect .provider [.«同意遵守智能云协议»] { required := [.«使用智能云»] }]

-- 外部 · 合并使用时另查
def paragraph_364 : Clause :=
  clause 364 "2" "7c42eb850fc85ce3" [
    express .user .duty .provider [.«阅读遵守使用百度前必读»] { required := [.«使用智能云»] },
    express .user .duty .provider [.«遵守其他产品协议»] { required := [.«使用其他百度产品»] }] (needs := ["使用百度前必读", "其他百度产品协议"])

-- 变更 · 公布和单独通知区分
def paragraph_491 : Clause :=
  clause 491 "3" "ee626a16e7d9ee5c" [
    express .provider .power .user [.«随时单方变更协议规则», .«推送公告公布»],
    express .provider .noDuty .user [.«单独通知»] { required := [.«协议变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«公告变更后继续使用»] },
    express .user .duty .provider [.«立即停止使用»] { required := [.«不同意变更»] }]

-- 并入 · 正式发布才并入
def paragraph_656 : Clause :=
  clause 656 "4" "1df50196c1d45e0b" [
    express .parties .effect .provider [.«相关协议业务保密规则并入»] { required := [.«相关规则正式发布»] },
    express .user .duty .provider [.«遵守已并入规则»] { required := [.«相关规则正式发布»] }] (needs := ["相关协议业务及保密规则"])

-- 能力 · 区分本人及雇主
def paragraph_741 : Clause :=
  clause 741 "5" "aaac1370fd08c7d0" [
    express .user .duty .provider [.«确保权限能力»] { required := [.«拟使用智能云»] },
    express .user .duty .provider [.«确保有充分授权»] { required := [.«代表雇主»] }]

-- 陪同 · 不推定监护陪同即符合资格
def paragraph_827 : Clause :=
  clause 827 "6" "78eaa3d7778f6468" [
    express .minor .duty .provider [.«监护人陪同阅读判断», .«特别注意未成年条款»] { required := [.«非完全行为能力»] }]

-- 隐私 · 接受联动
def paragraph_894 : Clause :=
  clause 894 "7" "79f1e670adb99fdc" [
    express .parties .effect .provider [.«隐私政策并入»],
    express .user .duty .provider [.«遵守智能云隐私政策»],
    express .user .effect .provider [.«视为接受智能云隐私政策»] { required := [.«接受智能云协议»] }] (needs := ["百度智能云隐私政策"])

-- 专项 · 发布后并入
def paragraph_1024 : Clause :=
  clause 1024 "8" "3b32f3cc9faf5180" [
    express .parties .effect .provider [.«专项规则并入»] { required := [.«专项规则正式发布»] },
    express .user .duty .provider [.«遵守专项规则»] { required := [.«专项规则正式发布»] }] (needs := ["专项协议服务声明业务规则公告指引"])

-- 类型 · 账号类型小标题
def paragraph_1162 : Clause :=
  clause 1162 "1@1162" "e8d822a650c8e8e0" [] (reason := "账号类型小标题")

-- 分类 · 个人与企业两类
def paragraph_1169 : Clause :=
  clause 1169 "1(1)" "c924937e23f71bfd" [] (reason := "个人与企业两类")

-- 个人 · 手机或邮箱注册，通用账号身份
def paragraph_1191 : Clause :=
  clause 1191 "1(2)" "8ecb7171165725db" [
    express .user .effect .provider [.«属百度通用账号»] { required := [.«智能云个人账号»] },
    express .user .permission .provider [.«手机或邮箱注册»] { required := [.«智能云个人账号»] }] (needs := ["百度用户协议@BA"])

-- 企业 · 与个人账号作相对比较
def paragraph_1230 : Clause :=
  clause 1230 "1(3)" "733150aff94e2b7f" [
    express .organization .effect .provider [.«更高安全等级及更多选项»] { required := [.«智能云企业账号»] }]

-- 说明 · 注册时可查页面
def paragraph_1278 : Clause :=
  clause 1278 "1(4)" "0cd0b98eb5c2cc4e" [
    express .user .permission .provider [.«查看账号差异»] { required := [.«注册中»] }] (needs := ["账号注册说明"])

-- 注册 · 小标题
def paragraph_1314 : Clause :=
  clause 1314 "2@1314" "9e59eb606e82580f" [] (reason := "小标题")

-- 资格 · 完全能力与主体资格，未成年及限制行为能力人特别后果
def paragraph_1319 : Clause :=
  clause 1319 "2(1)" "62b50888b3c3f4d9" [
    express .user .duty .provider [.«具备完整权利及行为能力»] { alternatives := [.«完成注册», .«其他获准方式实际使用»] },
    express .user .effect .provider [.«不具注册主体资格»] { alternatives := [.«未成年人», .«限制行为能力人»] },
    express .minor .liability .provider [.«不当注册所致全部后果»] { required := [.«不当注册»], alternatives := [.«未成年人», .«限制行为能力人»] },
    express .guardian .liability .provider [.«不当注册所致全部后果»] { required := [.«不当注册»], alternatives := [.«未成年人», .«限制行为能力人»] },
    express .provider .power .user [.«注销即永久冻结云账号»] { alternatives := [.«未成年人», .«限制行为能力人»] },
    express .provider .claim .user [.«向本人及监护人索偿»] { alternatives := [.«未成年人», .«限制行为能力人»] }]

-- 前置 · 使用前须先取得账号
def paragraph_1504 : Clause :=
  clause 1504 "2(2)" "b7b4994ad38f65c2" [
    express .user .duty .provider [.«事先注册取得账号»] { required := [.«拟使用智能云»] }]

-- 类型 · 选择责任与免责
def paragraph_1548 : Clause :=
  clause 1548 "@1548" "59c4c52f4b2bc05b" [
    express .user .duty .provider [.«读注册指引并正确选账号类型»] { required := [.«注册中»] },
    express .provider .disclaimer .user [.«账号类型所致后续问题责任»] { required := [.«类型问题»] }] (sources := [1504]) (needs := ["智能云注册指引"])

-- 信息 · 保证可联络
def paragraph_1612 : Clause :=
  clause 1612 "@1612" "4fe6e8cae8b06279" [
    express .user .duty .provider [.«保证信息真实准确完整及时和可联系»] { required := [.«注册中»] }] (sources := [1504])

-- 材料 · 按要求，否则可拒绝
def paragraph_1666 : Clause :=
  clause 1666 "@1666" "9c142f91355059f8" [
    express .user .duty .provider [.«及时提供所需身份资质资料»] { required := [.«服务要求认证资料»] },
    express .provider .power .user [.«拒绝相关服务»] { required := [.«服务要求认证资料»], excluded := [.«及时提供认证资料»] }] (sources := [1504])

-- 真实性 · 资料不实可处置
def paragraph_1725 : Clause :=
  clause 1725 "@1725" "637de6a370d0f115" [
    express .provider .power .user [.«取消账号资格», .«随时结束服务»] { alternatives := [.«资料不正确», .«资料不真实»] }] (sources := [1504])

-- 专用 · 仅本人取得使用资格
def paragraph_1781 : Clause :=
  clause 1781 "@1781" "e2affe4fcfa0555e" [
    express .user .duty .provider [.«对智能云账号负责»],
    express .user .ban .provider [.«转让赠与继承或交他人使用云账号»],
    express .provider .power .user [.«收回云账号»] { required := [.«违反账号专用限制»] }] (sources := [1504])

-- 代理 · 未提交书面等文件时以注册者为会员
def paragraph_1853 : Clause :=
  clause 1853 "@1853" "16149017f3dba449" [
    express .user .duty .provider [.«提供双方详细资料和书面授权»] { required := [.«代理注册»] },
    express .provider .effect .user [.«视注册者为会员»] { required := [.«代理注册»], excluded := [.«已交完整代理资料和文件»] }] (sources := [1504])

-- 联系 · 准确更新和保持有效
def paragraph_1934 : Clause :=
  clause 1934 "@1934" "3571cb796719bbf4" [
    express .user .duty .provider [.«准确填写及时更新保持联系方式有效»],
    express .user .duty .provider [.«按要求更新联系方式»] { required := [.«联系方式变更»] },
    express .user .liability .provider [.«失联所致损失和增费»] { required := [.«因无法联系致损或增费»] }] (sources := [1504])

-- 凭据 · 通知和响应前责任分列
def paragraph_2110 : Clause :=
  clause 2110 "2(3)" "46e8aad7f5b3ccb5" [
    express .provider .effect .user [.«以用户名密码识别指示»],
    express .user .duty .provider [.«保管用户名密码»],
    express .user .liability .provider [.«泄密或遗忘损失»] { alternatives := [.«密码泄露致损», .«忘记用户名致损»] },
    express .user .duty .provider [.«立即有效通知百度要求暂停»] { alternatives := [.«发现冒用盗用», .«发现未授权使用»] },
    express .provider .effect .user [.«响应需要合理时间»] { required := [.«提出暂停请求»] },
    express .provider .disclaimer .user [.«行动前已执行指令及所致损失责任»] { required := [.«行动前已执行指令»] }]

-- 实名 · 实名与特定产品进一步验证
def paragraph_2298 : Clause :=
  clause 2298 "3@2298" "3ae367a100a064da" [
    express .provider .power .user [.«随时要求云账号实名»],
    express .provider .possibility .user [.«要求额外身份资质验证»] { required := [.«开通特定云产品»] },
    express .user .effect .provider [.«尚不具相关产品使用资格»] { required := [.«要求进一步验证»], excluded := [.«通过所需认证验证»] }]

-- 统一 · 通常独立，统一处理须另有依据
def paragraph_2446 : Clause :=
  clause 2446 "4@2446" "36d17bd11ce506ac" [
    express .provider .effect .user [.«通常以云账号唯一识别»],
    express .user .permission .provider [.«每个账号独立活动»]]

-- 连带 · 关联和连带均满足
def paragraph_2571 : Clause :=
  clause 2571 "4(1)" "d0dccbbc49b89412" [
    express .provider .power .user [.«统一处理多个云账号»] { required := [.«同一或关联主体多个云账号», .«云账号间有关联关系», .«依据规则互负连带责任»] }] (sources := [2446]) (needs := ["连带责任依据"])

-- 实名 · 同实名且至少两个同时有列举行为
def paragraph_2665 : Clause :=
  clause 2665 "4(2)" "4eeebbaf872f689c" [
    express .provider .power .user [.«统一处理多个云账号»] { required := [.«同一或关联主体多个云账号», .«多个云账号同一实名», .«同时至少两账号恶意欠费或违规»] }] (sources := [2446]) (needs := ["智能云产品协议及其他云规则"])

-- 恶意 · 同一实体且识别为恶意
def paragraph_2753 : Clause :=
  clause 2753 "4(3)" "2e415dcc3b875d14" [
    express .provider .power .user [.«统一处理多个云账号»] { required := [.«多个云账号同一法律实体», .«识别为恶意注册谋不当利益»] }] (sources := [2446])

-- 其他 · 仍需充足理由
def paragraph_2794 : Clause :=
  clause 2794 "4(4)" "7bf7ab4d18f06974" [
    express .provider .power .user [.«统一处理多个云账号»] { required := [.«同一或关联主体多个云账号», .«其他充足理由»] }] (sources := [2446])

-- 背景 · 了解目的与限制功能分开
def paragraph_2832 : Clause :=
  clause 2832 "5@2832" "4e882bb8c3990bd8" [
    express .provider .power .user [.«了解真实背景目的», .«要求真实全面准确信息»],
    express .provider .power .user [.«暂时或永久限制账号下全部产品部分或全部功能»] { alternatives := [.«合理怀疑信息不实», .«合理怀疑虚假交易», .«合理怀疑违反网站规则»] }]

-- 机关 · 按要求在指定对象范围处理
def paragraph_2983 : Clause :=
  clause 2983 "6@2983" "e250754dff817c70" [
    express .provider .power .user [.«按指定范围查询冻结或扣划»] { required := [.«有权机关要求»] }] (needs := ["机关要求及对象范围"])

-- 注销 · 违约违法情形有处分权
def paragraph_3088 : Clause :=
  clause 3088 "7@3088" "6c6cf2860659a294" [
    express .provider .power .user [.«中止终止部分或全部服务直至注销云账号»] { required := [.«违法或违约»] }]

-- 资质 · 所需资质或批准，守法不侵权
def paragraph_3168 : Clause :=
  clause 3168 "1@3168" "38547f191ee3692d" [
    express .user .duty .provider [.«保证合法资质或获批», .«保证守法守约不侵权»]]

-- 提交 · 按要求提交及更新
def paragraph_3251 : Clause :=
  clause 3251 "2@3251" "578206c082c12b1f" [
    express .user .duty .provider [.«提交所需资质并保证真实合法准确完整»] { required := [.«云要求资质材料»] },
    express .user .duty .provider [.«及时更新»] { required := [.«资质信息变更»] }]

-- 运营 · 依产品类型提供文件，外部规范可能变动
def paragraph_3378 : Clause :=
  clause 3378 "3@3378" "1c699d7288b45284" [
    express .user .duty .provider [.«按运营类别提供相应文件»] { required := [.«网站应用等运营»] }] (needs := ["适用审批备案要求"])

-- 多站 · 全部网站
def paragraph_3463 : Clause :=
  clause 3463 "3(1)" "fceb49b66d04ee5d" [
    express .user .duty .provider [.«保证全部网站获许可批准»] { required := [.«云服务器开办多个网站»] }] (sources := [3378])

-- 经营 · 依协议列明，实际资质效力另核
def paragraph_3512 : Clause :=
  clause 3512 "3(2)" "8dc1a3366d124df3" [
    express .user .duty .provider [.«提供增值电信业务经营许可证»] { required := [.«经营性互联网信息服务»] }] (sources := [3378])

-- 非经营 · 备案和变更
def paragraph_3553 : Clause :=
  clause 3553 "3(3)" "9dcbd287915e74fb" [
    express .user .duty .provider [.«办非经营备案并保证真实有效»] { required := [.«非经营性互联网信息服务»] },
    express .user .duty .provider [.«及时在备案系统更新»] { required := [.«非经营性互联网信息服务», .«备案信息变化»] }] (sources := [3378])

-- 公告 · 按许可或备案阶段
def paragraph_3631 : Clause :=
  clause 3631 "3(4)" "32c3a9a07697cd08" [
    express .user .duty .provider [.«提供专项批准备案证明»] { required := [.«电子公告服务»] }] (sources := [3378])

-- 游戏 · 依协议列明
def paragraph_3709 : Clause :=
  clause 3709 "3(5)" "77e61e0cbdd3e2d8" [
    express .user .duty .provider [.«提供网络文化经营许可证等»] { required := [.«经营互联网游戏»] }] (sources := [3378])

-- 视频 · 依协议列明
def paragraph_3739 : Clause :=
  clause 3739 "3(6)" "4860eb211ad945c4" [
    express .user .duty .provider [.«依法取得视听节目许可证»] { required := [.«经营互联网视频站»] }] (sources := [3378])

-- 前置 · 法定须审核才适用
def paragraph_3775 : Clause :=
  clause 3775 "3(7)" "0233475b5b1ca910" [
    express .user .duty .provider [.«申请许可或备案前依法获审核同意»] { required := [.«所列新闻出版教育医疗药械等领域», .«依法须审核»] }] (sources := [3378])

-- 兜底 · 限其他法定情形
def paragraph_3876 : Clause :=
  clause 3876 "3(8)" "db4703ebc4060e6e" [
    express .user .duty .provider [.«提供其他审批备案证明»] { required := [.«依法须其他审批备案»] }] (sources := [3378])

-- 运营 · 禁扰平台与客户网站
def paragraph_3921 : Clause :=
  clause 3921 "1@3921" "d0429db02c2789b8" [
    express .user .ban .provider [.«破坏扰乱本站及其他云客户网站»]]

-- 内容 · 违规信息及帮助，终止不退款与赔偿条件不同
def paragraph_3960 : Clause :=
  clause 3960 "2@3960" "222145684c6b6cf8" [
    express .user .duty .provider [.«遵守国家地方法规行业惯例及公德»],
    express .user .ban .provider [.«存储发布传播违法政宣涉密色情赌博民族宗教网络安全侵权及失序内容», .«为他人发布违规内容提供便利»],
    express .provider .power .user [.«终止服务且不退任何款项»] { required := [.«违反云内容约定»] },
    express .user .duty .provider [.«赔偿百度损失»] { required := [.«违反云内容约定», .«因此致百度损失»] }]

-- 邮件 · 反垃圾邮件处置可免通知，二十四小时限收发服务
def paragraph_4326 : Clause :=
  clause 4326 "3@4326" "728454452ac013bf" [
    express .user .duty .provider [.«抵制未经请求批量或商业邮件»] { required := [.«使用云邮箱或服务»] },
    express .user .ban .provider [.«恶意注册发垃圾邮件», .«发送或导致传送垃圾邮件»] { required := [.«使用云邮箱或服务»] },
    express .provider .effect .user [.«属垃圾邮件»] { alternatives := [.«未请求同意宣传邮件», .«无法拒收邮件», .«隐匿信息邮件», .«虚假来源路由邮件», .«含有害信息邮件»] },
    express .provider .power .user [.«免通知阻止邮件», .«免通知自动停收发二十四小时», .«免通知中止终止涉事服务»] { required := [.«违反云邮件约定»] },
    express .provider .power .user [.«立即查封云账号»] { required := [.«判定传输或存储违规邮件»] }]

-- 短信 · 限简单消息服务
def paragraph_4779 : Clause :=
  clause 4779 "4@4779" "2cd6f8e4269a9659" [
    express .user .ban .provider [.«外传未报备批量或商业短信», .«外发垃圾短信», .«利用他人云服务发短信»] { required := [.«使用简单消息服务»] },
    express .provider .effect .user [.«属垃圾短信»] { required := [.«短信含所列违法政策涉密有害侵权等内容»] }]

-- 拒绝 · 违反本协议
def paragraph_5053 : Clause :=
  clause 5053 "5@5053" "333ca255963b44f5" [
    express .provider .power .user [.«拒绝继续提供任何服务»] { required := [.«违反智能云协议»] }]

-- 滥用 · 发现后明确写出后果，与另一处权力区分
def paragraph_5094 : Clause :=
  clause 5094 "6@5094" "5d09770c846c9667" [
    express .user .ban .provider [.«滥用云资源含攻击挖矿网格计算»],
    express .provider .effect .user [.«主机强制停机», .«账号立即冻结»] { required := [.«发现资源滥用»] }]

-- 备案 · 经云完成备案前
def paragraph_5175 : Clause :=
  clause 5175 "7@5175" "6da0bf42f948f98e" [
    express .user .ban .provider [.«对外开放网站»] { excluded := [.«经智能云完成ICP备案»] }]

-- 发票 · 仅现金，赠送排除
def paragraph_5210 : Clause :=
  clause 5210 "8@5210" "e9c9ebdb37e0dd62" [
    express .user .claim .provider [.«就已付服务费开正规发票»] { required := [.«已支付服务费»] },
    express .provider .effect .user [.«发票仅含现金不含赠送»] { required := [.«已支付服务费»] },
    express .user .duty .provider [.«同时交开票资质»] { required := [.«请求开票»] }]

-- 安全 · 服务外技术保护与行为责任
def paragraph_5290 : Clause :=
  clause 5290 "9" "f5e1ebe79ab44839" [
    express .user .duty .provider [.«服务外采取合理安全措施保障完整安全»] { required := [.«数据存在百度服务器»] },
    express .user .liability .provider [.«自身欠费安装加密等行为后果»] { required := [.«自身行为产生后果»] }]

-- 禁用 · 以下同时禁止实施与便利
def paragraph_5407 : Clause :=
  clause 5407 "10" "0742daa118f4ff97" [
    express .user .duty .provider [.«遵守协议及百度要求»] { required := [.«使用智能云»] }]

-- 禁用 · 同时限制为他人提供便利
def paragraph_5487 : Clause :=
  clause 5487 "10(1)" "06265b87d9fb8928" [
    express .user .ban .provider [.«云服务器用作虚拟服务器磁盘出租或代理邮箱服务器»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5542 : Clause :=
  clause 5542 "10(2)" "a285c0cfe472aa20" [
    express .user .ban .provider [.«博彩赌博私服外挂等非法活动»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5574 : Clause :=
  clause 5574 "10(3)" "ccc594a3f4a16b7f" [
    express .user .ban .provider [.«发布传送传播邮件广告垃圾邮件»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5604 : Clause :=
  clause 5604 "10(4)" "0910574901c16e97" [
    express .user .ban .provider [.«发布传送传播不受欢迎未经请求或有害邮件短信»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5664 : Clause :=
  clause 5664 "10(5)" "637ada25a4ff95e7" [
    express .user .ban .provider [.«运行无关程序致严重负荷或中断等»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5887 : Clause :=
  clause 5887 "10(6)" "a877d2cce34311f7" [
    express .user .ban .provider [.«破坏或企图破坏网络安全»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_5967 : Clause :=
  clause 5967 "10(7)" "2b04598e0de2274a" [
    express .user .ban .provider [.«改动或企图改动配置或破坏系统安全»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_6003 : Clause :=
  clause 6003 "10(8)" "7259f72c0ef82357" [
    express .user .ban .provider [.«破坏干扰运营或他人使用»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_6038 : Clause :=
  clause 6038 "10(9)" "958da8e2d21a74bc" [
    express .user .ban .provider [.«干扰企图干扰百度产品或制发传播相关工具方法»] (ways := [.direct, .assist])] (sources := [5407])

-- 禁用 · 同时限制为他人提供便利
def paragraph_6093 : Clause :=
  clause 6093 "10(10)" "01ed719868c769cb" [
    express .user .ban .provider [.«可能违反诚信公德秩序或发布诱导分享虚假信息»] (ways := [.direct, .assist])] (sources := [5407])

-- 负载 · 频繁受攻击、未纠正或未消除、形成威胁并被发现
def paragraph_6150 : Clause :=
  clause 6150 "10(11)" "adcd761c6923f05e" [
    express .user .ban .provider [.«从事所列致频繁受攻击未补救并形成威胁的业务»] (ways := [.direct, .assist]),
    express .provider .effect .user [.«主机强制停机», .«账号立即冻结»] { required := [.«业务致频繁受攻击», .«因此威胁平台或用户», .«已发现该情形»], alternatives := [.«未及时更正行为», .«未按要求消除影响»] }] (sources := [5407])

-- 审查 · 准入、违约终止、协查及损害范围分开
def paragraph_6306 : Clause :=
  clause 6306 "1@6306" "f01ae579795c67d8" [
    express .provider .power .user [.«审查决定是否接纳», .«配合上级部门审查»],
    express .provider .power .user [.«单方终止服务»] { required := [.«违法或违约»] },
    express .provider .disclaimer .user [.«间接偶然特殊继起损害赔偿»]]

-- 备案 · 公开后可配合解绑
def paragraph_6450 : Clause :=
  clause 6450 "2@6450" "1d4f3daf5a048bc2" [
    express .provider .power .user [.«配合部门解绑公网地址»] { required := [.«网站已开放»], excluded := [.«经智能云完成ICP备案»] }]

-- 滥用 · 保留权力不等于已执行
def paragraph_6505 : Clause :=
  clause 6505 "3@6505" "1a96cd938cb1244e" [
    express .provider .power .user [.«主机强制停机», .«冻结账号»] { required := [.«滥用系统资源»] }]

-- 资源 · 具体天数为外部参数，彻底销毁后不可恢复
def paragraph_6541 : Clause :=
  clause 6541 "4@6541" "548b8b36fcd67bc4" [
    express .provider .power .user [.«彻底销毁资源»] { required := [.«欠费超过产品规定天数»] },
    express .provider .effect .user [.«资源不可恢复»] { required := [.«资源已彻底销毁»] }] (needs := ["资源欠费产品文档"])

-- 技术 · 第三方文件展示后并入
def paragraph_6601 : Clause :=
  clause 6601 "5@6601" "3786b9ab96a76d3b" [
    express .provider .possibility .user [.«使用第三方软件或技术»],
    express .provider .duty .user [.«保证合法授权», .«依法依约展示相关文件»] { required := [.«使用第三方技术或软件»] },
    express .parties .effect .provider [.«展示文件并入且同等效力»] { required := [.«已展示第三方协议文件»] },
    express .user .duty .provider [.«遵守展示文件»] { required := [.«已展示第三方协议文件»] }] (needs := ["第三方软件技术协议文件"])

-- 处置 · 仅相应违规资源
def paragraph_6739 : Clause :=
  clause 6739 "6@6739" "307a52e4a45f25bc" [
    express .provider .power .user [.«审查用户», .«停用云账户», .«删除相应违规资源»] { alternatives := [.«从事云条款禁止事项», .«利用云违法或损人»] }]

-- 保证 · 不保证清单引语
def paragraph_6830 : Clause :=
  clause 6830 "1@6830" "c9df9185fbf918d4" [] (reason := "不保证清单引语")

-- 适合 · 不保证符合所有需求
def paragraph_6850 : Clause :=
  clause 6850 "1(1)@6850" "6fa764c0a75967d0" [
    express .provider .disclaimer .user [.«适合所有用户保证»]] (sources := [6830])

-- 质量 · 不承诺无错及符合期望
def paragraph_6871 : Clause :=
  clause 6871 "1(2)@6871" "f6d44a8181806f7d" [
    express .provider .disclaimer .user [.«免干扰及时安全可靠无误保证», .«取得产品服务材料符合期望保证»]] (sources := [6830])

-- 风险 · 使用资料与系统损害
def paragraph_6933 : Clause :=
  clause 6933 "1(3)@6933" "d63826deaa90ac36" [
    express .user .liability .provider [.«自担资料使用风险»] { required := [.«使用云取得资料»] },
    express .user .liability .provider [.«系统损坏资料流失责任»] { required := [.«使用云导致损坏系统或资料丢失»] }] (sources := [6830])

-- 中断 · 保留违法违约处置权
def paragraph_6998 : Clause :=
  clause 6998 "2@6998" "3422243e2247da1c" [
    express .provider .power .user [.«中止或终止服务»] { required := [.«违法或违约»] }]

-- 跨站 · 披露权与可能注销分开，后续效果按实际发生该项注销读取
def paragraph_7047 : Clause :=
  clause 7047 "3@7047" "e1143c15e206a6de" [
    express .provider .power .user [.«百度网站内披露»] { alternatives := [.«使用云欺诈», .«使用云发布销售伪劣商品», .«使用云侵犯他人权益», .«使用云严重违反任意百度网站规则»] },
    express .provider .possibility .user [.«注销智能云账号»] { alternatives := [.«使用云欺诈», .«使用云发布销售伪劣商品», .«使用云侵犯他人权益», .«使用云严重违反任意百度网站规则»] },
    express .provider .effect .user [.«无法再登录任一百度网站», .«所有网站服务同时终止»] { required := [.«已发生免责三所述云注销»] }] (needs := ["各百度网站规则及账号对应关系"])

-- 规则 · 以使用时页面或手机提示为准，不补写优先次序
def paragraph_7176 : Clause :=
  clause 7176 "4@7176" "00bc32e5b9e16c6e" [
    express .provider .effect .user [.«协议交易提示手机信息构成规则», .«以使用时页面或手机提示为准»],
    express .user .effect .provider [.«同意接受服务规则»] { required := [.«使用智能云»] },
    express .provider .power .user [.«无需同意单方修改服务规则»],
    express .user .duty .provider [.«同意并遵守规则»] { required := [.«拟使用智能云»] }] (needs := ["交易页面及手机提示"])

-- 通知 · 原文有承担后果字样，不擅改成免责；未及时查办另有免责
def paragraph_7361 : Clause :=
  clause 7361 "5@7361" "4fc25de9d6582dd8" [
    express .provider .possibility .user [.«邮件短信电话提示服务进展操作»],
    express .provider .disclaimer .user [.«收到或及时收到通知保证»],
    express .provider .liability .user [.«承担任何后果字面读法»] { required := [.«通知后果属于该承责句»] },
    express .user .duty .provider [.«及时登录查看并操作交易»] { required := [.«服务过程中»] },
    express .provider .disclaimer .user [.«未及时处理所致争议损失»] { alternatives := [.«未及时查看更改确认致损», .«未提交申请致损»] }] (needs := ["通知承责句范围待核"])

-- 失联 · 原因限于错误联系和邮箱问题
def paragraph_7550 : Clause :=
  clause 7550 "6@7550" "0a9741463a3dab32" [
    express .user .liability .provider [.«联系错误或邮箱问题后果»] { alternatives := [.«联络信息错误致损», .«接收邮箱不安全不稳定致损»] }]

-- 故障 · 中断无法使用且属于所述状况
def paragraph_7653 : Clause :=
  clause 7653 "7@7653" "a7db21aa5915c7f2" [
    express .provider .disclaimer .user [.«无法使用联网服务损害赔偿»] { required := [.«系统故障致无法联网使用», .«其他列举范围故障»] }]

-- 维护 · 维护期间
def paragraph_7719 : Clause :=
  clause 7719 "7(1)" "9c4c584050a682b2" [
    express .provider .disclaimer .user [.«无法使用联网服务损害赔偿»] { required := [.«系统故障致无法联网使用», .«系统停机维护期间»] }] (sources := [7653])

-- 电信 · 不能传输
def paragraph_7738 : Clause :=
  clause 7738 "7(2)" "536f1fc33d619819" [
    express .provider .disclaimer .user [.«无法使用联网服务损害赔偿»] { required := [.«系统故障致无法联网使用», .«电信设备故障不能传输»] }] (sources := [7653])

-- 外因 · 导致业务无法执行
def paragraph_7760 : Clause :=
  clause 7760 "7(3)" "94995bfd0f1867d7" [
    express .provider .disclaimer .user [.«无法使用联网服务损害赔偿»] { required := [.«系统故障致无法联网使用», .«不可抗力致系统不能执行业务»] }] (sources := [7653])

-- 延迟 · 含攻击电信升级银行等
def paragraph_7813 : Clause :=
  clause 7813 "7(4)" "f5495b6316e63c9f" [
    express .provider .disclaimer .user [.«无法使用联网服务损害赔偿»] { required := [.«系统故障致无法联网使用», .«攻击电信升级银行等所致中断延迟»] }] (sources := [7653])

-- 合作 · 合作单位负责
def paragraph_7864 : Clause :=
  clause 7864 "8@7864" "bf7cc90d51b7fdb9" [
    express .external .liability .user [.«合作服务品质内容责任»] { required := [.«合作方提供服务»] }]

-- 限责 · 即使预告或排他救济失效亦限法定允许范围
def paragraph_7898 : Clause :=
  clause 7898 "9@7898" "7f6b4da28161562b" [
    express .provider .disclaimer .user [.«间接惩罚特殊派生损失责任»] { required := [.«法律允许», .«与协议相关或因协议引发»] }]

-- 理由 · 正当理由、免责与尽力预告
def paragraph_8093 : Clause :=
  clause 8093 "10@8093" "02c2e473f16b0826" [
    express .provider .power .user [.«随时变更中断终止部分或全部网络服务»] { required := [.«有正当理由»] },
    express .provider .disclaimer .user [.«正当变动责任»] { required := [.«有正当理由», .«服务变更中断或终止»] },
    express .provider .effort .user [.«尽可能事前通知»] { required := [.«有正当理由», .«拟变更中断或终止服务»] }]

-- 维护 · 合理期间限制免责
def paragraph_8209 : Clause :=
  clause 8209 "11" "678519e78611714d" [
    express .provider .power .user [.«定期或不定期检修维护升级»],
    express .provider .disclaimer .user [.«维护升级所致中断暂停责任»] { required := [.«检修维护升级所致», .«合理时间内»] }]

-- 瑕疵 · 行业技术不可避免的条件
def paragraph_8309 : Clause :=
  clause 8309 "12" "4bd84d06f272dcf9" [
    express .provider .effect .user [.«按现状提供»],
    express .provider .effort .user [.«尽最大努力确保连续安全»],
    express .provider .disclaimer .user [.«无瑕疵及随时预防风险保证»],
    express .provider .effect .user [.«不视为违约»] { required := [.«瑕疵依当时技术无法避免»] },
    express .provider .disclaimer .user [.«瑕疵所致数据等损失责任»] { required := [.«瑕疵依当时技术无法避免», .«瑕疵致损»] }]

-- 修复 · 努力及时修复及免责
def paragraph_8590 : Clause :=
  clause 8590 "13" "85ba7c7921b0ac37" [
    express .provider .effort .user [.«尽早配合修复»] { required := [.«不可抗力等风险致中断»] },
    express .provider .disclaimer .user [.«中断所致损失责任»] { required := [.«不可抗力等风险致中断»] }]

-- 盗版 · 自装盗版损害与对百度致损分开
def paragraph_8694 : Clause :=
  clause 8694 "14" "5ad2be94b9076401" [
    express .provider .disclaimer .user [.«自装盗版资源自损责任»] { required := [.«云主机自装盗版致自身损失»] },
    express .provider .claim .user [.«追偿»] { required := [.«用户行为致百度损失»] }]

-- 版权 · 版权声明开头为残句，不自行补足版权归属
def paragraph_8782 : Clause :=
  clause 8782 "14@8782" "5df9b0f31315e114" [] (reason := "版权声明开头为残句，不自行补足版权归属")

-- 使用 · 获授权后仍有限制
def paragraph_8830 : Clause :=
  clause 8830 "14@8830" "c61d5577c0af542c" [
    express .user .ban .provider [.«商业使用»] { required := [.«获授权浏览复制打印传播云站信息»] },
    express .user .duty .provider [.«使用时保留版权声明»] { required := [.«使用云站信息»] }]

-- 标志 · 产品技术程序权属和标志另有许可
def paragraph_8898 : Clause :=
  clause 8898 "14@8898" "f87f9c7ef6ed29c9" [
    express .provider .effect .user [.«云产品技术程序知识产权归百度», .«相关名称图形标志为注册商标»],
    express .anyone .ban .provider [.«擅用云产品技术程序或标志»] { excluded := [.«智能云及百度许可»] },
    express .provider .duty .user [.«依法追究责任»] { required := [.«擅自使用云知识产权»] }]

-- 修改 · 公布生效和拒绝停用
def paragraph_9053 : Clause :=
  clause 9053 "1@9053" "fe2d79a38e025f19" [
    express .provider .effect .user [.«公布即生效»],
    express .provider .power .user [.«随时修改协议»],
    express .provider .duty .user [.«网站公布修改结果»] { required := [.«协议变更»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不同意变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«继续使用»] }]

-- 优惠 · 仅限优惠活动
def paragraph_9177 : Clause :=
  clause 9177 "2@9177" "e0d48d4ea67c72a2" [
    express .provider .power .user [.«合理处理及最终解释优惠活动»]]

-- 送达 · 发出日拟制与实际收到区分
def paragraph_9231 : Clause :=
  clause 9231 "3@9231" "e34e2d8d93f5e8d7" [
    express .provider .permission .user [.«网页站内邮件短信等通知»],
    express .provider .effect .user [.«当日视为送达»] { required := [.«通知已发送»] }]

-- 管辖 · 协商不成可起诉
def paragraph_9303 : Clause :=
  clause 9303 "4@9303" "5ad9473a3c30f114" [
    express .parties .effect .provider [.«适用中国法律及中国法院管辖»],
    express .parties .effort .provider [.«尽量友好协商»] { required := [.«因协议发生纠纷»] },
    express .parties .permission .provider [.«向北京海淀区人民法院起诉»] { required := [.«因协议发生纠纷», .«协商不成»] }]

-- 完整 · 约定事项的完整性声明
def paragraph_9401 : Clause :=
  clause 9401 "5@9401" "a72262d99bfcb46f" [
    express .parties .effect .provider [.«构成完整协议未赋其他权利»]]

-- 可分 · 局部无效不影响其余
def paragraph_9456 : Clause :=
  clause 9456 "6@9456" "232ead466afaefbd" [
    express .parties .effect .provider [.«其余条款仍有效且有约束力»] { alternatives := [.«条款全部或部分无效», .«条款不可执行»] }]

def agreement : Agreement where
  version := "baidu-cloud-serviceagreement-cn-b03d7a0966c6ce48"
  operator := "北京百度网讯科技有限公司"
  clauses := [
    paragraph_74, paragraph_184, paragraph_281, paragraph_364,
    paragraph_491, paragraph_656, paragraph_741, paragraph_827,
    paragraph_894, paragraph_1024, paragraph_1162, paragraph_1169,
    paragraph_1191, paragraph_1230, paragraph_1278, paragraph_1314,
    paragraph_1319, paragraph_1504, paragraph_1548, paragraph_1612,
    paragraph_1666, paragraph_1725, paragraph_1781, paragraph_1853,
    paragraph_1934, paragraph_2110, paragraph_2298, paragraph_2446,
    paragraph_2571, paragraph_2665, paragraph_2753, paragraph_2794,
    paragraph_2832, paragraph_2983, paragraph_3088, paragraph_3168,
    paragraph_3251, paragraph_3378, paragraph_3463, paragraph_3512,
    paragraph_3553, paragraph_3631, paragraph_3709, paragraph_3739,
    paragraph_3775, paragraph_3876, paragraph_3921, paragraph_3960,
    paragraph_4326, paragraph_4779, paragraph_5053, paragraph_5094,
    paragraph_5175, paragraph_5210, paragraph_5290, paragraph_5407,
    paragraph_5487, paragraph_5542, paragraph_5574, paragraph_5604,
    paragraph_5664, paragraph_5887, paragraph_5967, paragraph_6003,
    paragraph_6038, paragraph_6093, paragraph_6150, paragraph_6306,
    paragraph_6450, paragraph_6505, paragraph_6541, paragraph_6601,
    paragraph_6739, paragraph_6830, paragraph_6850, paragraph_6871,
    paragraph_6933, paragraph_6998, paragraph_7047, paragraph_7176,
    paragraph_7361, paragraph_7550, paragraph_7653, paragraph_7719,
    paragraph_7738, paragraph_7760, paragraph_7813, paragraph_7864,
    paragraph_7898, paragraph_8093, paragraph_8209, paragraph_8309,
    paragraph_8590, paragraph_8694, paragraph_8782, paragraph_8830,
    paragraph_8898, paragraph_9053, paragraph_9177, paragraph_9231,
    paragraph_9303, paragraph_9401, paragraph_9456]

end Lean4Terms.Corporations.Baidu.Cloud.CN.ServiceAgreement.Observed20261215Hb03d7a09
