import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84

open Lean4Terms.Agreements

-- 接受 · 使用触发接受，异议可停止
def paragraph_19 : Clause :=
  clause 19 "@19" "c2339bd43666a1b6" [
    express .user .effect .provider [.«视为同意»] { required := [.«使用»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不同意»] }]

-- 适用对象 · 界定注册登录使用，没有独立履行动作
def paragraph_200 : Clause :=
  clause 200 "1" "234eef32c561d7c5" [] (reason := "界定注册登录使用，没有独立履行动作")

-- 单项服务 · 触发为实际使用，提供者可能不同
def paragraph_232 : Clause :=
  clause 232 "2" "00a03ca4b07cd457" [
    express .user .effect .provider [.«视为同意单项条款及公告»] { required := [.«使用单项服务»] }] (needs := ["单项服务公告"])

-- 规则更新 · 允许更新且不另行通知，同时要求关注
def paragraph_339 : Clause :=
  clause 339 "3" "9832b9cdd6c5cffc" [
    express .provider .power .user [.«更新规则»],
    express .provider .noDuty .user [.«另行通知更新»],
    express .user .duty .provider [.«关注并遵守适用规则»] { required := [.«使用单项服务»] }]

-- 注册门槛 · 仅部分产品需要注册
def paragraph_422 : Clause :=
  clause 422 "@422" "1460d67f387535a6" [
    express .user .duty .provider [.«注册账号»] { required := [.«产品要求注册»] }]

-- 凭据与责任 · 密码保管和活动责任分开
def paragraph_465 : Clause :=
  clause 465 "1@465" "f30de2b050abfe17" [
    express .user .duty .provider [.«保管凭据»] { required := [.«注册成功»] },
    express .user .liability .provider [.«账号活动责任»] { required := [.«账号发生操作»] }]

-- 注册完成 · 保留产品另行注册的可能
def paragraph_551 : Clause :=
  clause 551 "2@551" "161f3723b62ef7d4" [
    express .user .permission .provider [.«使用平台产品»] { required := [.«完成全部注册»], excluded := [.«单独注册要求»] }]

-- 统一通行 · 联动未规定所有产品处罚相同
def paragraph_668 : Clause :=
  clause 668 "3@668" "755fdf20d528c073" [
    express .user .permission .provider [.«同步登录»] { required := [.«注册成功»] },
    express .provider .effect .user [.«处罚状态联动»] { required := [.«注册成功»] },
    express .provider .effect .user [.«绑定状态联动»] { required := [.«注册成功»] }]

-- 跨端状态 · 自动同步存在选择空间
def paragraph_765 : Clause :=
  clause 765 "4" "3f427f72a484996a" [
    express .provider .possibility .user [.«同步登录»] { required := [.«已登录其他产品», .«首次使用本产品»] },
    express .user .permission .provider [.«退出登录»] { required := [.«已登录»] }]

-- 所有权 · 账号归属不同于用户资格
def paragraph_901 : Clause :=
  clause 901 "5" "84109bfd04b95c2e" [
    express .provider .effect .user [.«账号归平台»]]

-- 真实身份 · 仅对需要提供信息的服务
def paragraph_1313 : Clause :=
  clause 1313 "6" "e211c6a6e2c97fd1" [
    express .user .duty .provider [.«提供真实身份资料»] { required := [.«服务要求实名»] }]

-- 刷脸场景 · 只覆盖特定验证，机构资格另查
def paragraph_1542 : Clause :=
  clause 1542 "7" "c6a5da73585d351f" [
    express .provider .effect .user [.«收集保存面部特征»] { required := [.«使用刷脸», .«具备列举核验目的»] }]

-- 登录 · 可采取不同验证方式
def paragraph_1775 : Clause :=
  clause 1775 "8" "ea720fa83cbb5295" [
    express .provider .power .user [.«追加身份验证»] { required := [.«登录验证需要»] },
    express .user .permission .provider [.«密码登录»] { required := [.«具备账号密码»] }]

-- 使用权 · 禁止转交，合理风险判断后可处置
def paragraph_1941 : Clause :=
  clause 1941 "9" "82af4bde1f4bb449" [
    express .user .ban .provider [.«转让账号»],
    express .user .ban .provider [.«出售账号»],
    express .user .ban .provider [.«出借账号»],
    express .provider .power .user [.«冻结账号»] { alternatives := [.«合理判断账号交易», .«合理判断被盗风险»] },
    express .provider .power .user [.«封禁账号»] { alternatives := [.«合理判断账号交易», .«合理判断被盗风险»] }]

-- 找回 · 归属不明和二次放号是不同风险
def paragraph_2320 : Clause :=
  clause 2320 "10" "9756546469004718" [
    express .provider .power .user [.«拒绝找回»] { required := [.«个人原因无法使用», .«无法判断账号归属»] },
    express .user .duty .provider [.«更换绑定手机»] { required := [.«个人原因停用绑定号码»] }]

-- 注销 · 申请、获准、信息后果与备份分别处理
def paragraph_2717 : Clause :=
  clause 2717 "11" "3e5c2ec730552ac9" [
    express .user .permission .provider [.«申请注销»] { required := [.«本人账号», .«依程序», .«需要终止账号服务»] },
    express .user .duty .provider [.«预先备份»] { required := [.«准备注销»] },
    express .provider .effect .user [.«原账号不能登录»] { required := [.«注销成功»], excluded := [.«法定另规», .«另有约定»] },
    express .provider .effect .user [.«关联信息不可恢复»] { required := [.«注销成功»], excluded := [.«法定另规», .«另有约定»] }]

-- 长期未用 · 六个月修饰两项，分别检验独立触发和共同触发
def paragraph_3028 : Clause :=
  clause 3028 "12" "936d43fd506d357e" [
    express .provider .power .user [.«回收账号»] { alternatives := [.«半年未用», .«半年未以认可其他方式登录»] } (reading := .separateIdle),
    express .provider .power .user [.«回收账号»] { required := [.«半年未用», .«半年未以认可其他方式登录»] } (reading := .jointIdle),
    express .provider .effect .user [.«原账号不能登录»] { required := [.«实施回收»] },
    express .provider .duty .user [.«合理范围协助处理»] { required := [.«实施回收»], alternatives := [.«关联理财», .«待处理交易», .«存在余额»] }]

-- 信息处理 · 须另查隐私声明
def paragraph_3181 : Clause :=
  clause 3181 "13" "0ad07625f648cf88" [
    express .provider .effect .user [.«依隐私声明处理信息»] { required := [.«注册或使用»] }] (needs := ["百度隐私权保护声明"])

-- 二次号 · 仅处理安全核验授权
def paragraph_3316 : Clause :=
  clause 3316 "14" "6dedd4300644b632" [
    express .provider .permission .user [.«向运营商核实身份»] { required := [.«敏感操作», .«安全核验需要»] }]

-- 一键登录 · 传输不自动推出验证成功
def paragraph_3577 : Clause :=
  clause 3577 "15" "25a3fe889f674cf6" [
    express .provider .effect .user [.«运营商传输号码»] { required := [.«使用一键登录»] }]

-- 机关要求 · 不把冻结自动升级为封禁
def paragraph_3773 : Clause :=
  clause 3773 "16" "a34cf670b4d8c288" [
    express .provider .power .user [.«冻结账号»] { alternatives := [.«符合法规», .«机关要求»] },
    express .provider .power .user [.«限制账号»] { alternatives := [.«符合法规», .«机关要求»] }]

-- 注册秩序 · 官方渠道与使用规范分别适用
def paragraph_3997 : Clause :=
  clause 3997 "17" "5a1fc58676a1c767" [
    express .user .duty .provider [.«通过官方渠道注册»] { required := [.«申请注册»] },
    express .user .ban .provider [.«恶意注册»],
    express .user .ban .provider [.«违规使用账号»]]

-- 风险处置 · 风险判断并非既成违规
def paragraph_4523 : Clause :=
  clause 4523 "18" "bba8d7bead59e6df" [
    express .provider .power .user [.«限制登录», .«冻结账号», .«封禁账号»] { required := [.«平台判定列举异常风险»] }]

-- 违约处置 · 依独立判断选择措施，作弊申诉另有举证条件
def paragraph_4631 : Clause :=
  clause 4631 "19" "783c8d55cc4217e5" [
    express .provider .power .user [.«封禁账号», .«限制登录», .«回收账号»] { required := [.«合理判断列举违规»] },
    express .user .permission .provider [.«提出作弊申诉»] { required := [.«有未作弊证据»] },
    express .provider .effect .user [.«具体产品账号规则同时适用»] { required := [.«产品有账号特别规定»] }]

-- 行为总则 · 列项并不穷尽
def paragraph_5031 : Clause :=
  clause 5031 "1@5031" "db2e66251d0fb074" [
    express .user .ban .provider [.«违法或不当使用»] { required := [.«使用»] }]

-- 内容范围 · 列举限制面向所列传播方式
def paragraph_5253 : Clause :=
  clause 5253 "1(1)" "06bbcf578cba6670" [
    express .user .ban .provider [.«传播禁止内容»] { required := [.«使用»] }]

-- 反对宪法基本原则 · 依列举对象限定，是否命中须另证
def paragraph_5288 : Clause :=
  clause 5288 "1)" "6ada8d5c692c16b6" [
    express .user .ban .provider [.«传播反对宪法基本原则»] { required := [.«使用»] }]

-- 危害国家安全等 · 依列举对象限定，是否命中须另证
def paragraph_5305 : Clause :=
  clause 5305 "2)" "497da6bdbf44b25d" [
    express .user .ban .provider [.«传播危害国家安全等»] { required := [.«使用»] }]

-- 损害国家荣誉利益 · 依列举对象限定，是否命中须另证
def paragraph_5337 : Clause :=
  clause 5337 "3)" "d6a2ac0ef981c668" [
    express .user .ban .provider [.«传播损害国家荣誉利益»] { required := [.«使用»] }]

-- 侵害英烈权益 · 依列举对象限定，是否命中须另证
def paragraph_5351 : Clause :=
  clause 5351 "4)" "a995d6604ea3e6c7" [
    express .user .ban .provider [.«传播侵害英烈权益»] { required := [.«使用»] }]

-- 宣扬恐怖极端主义 · 依列举对象限定，是否命中须另证
def paragraph_5407 : Clause :=
  clause 5407 "5)" "30da73a73f5bb538" [
    express .user .ban .provider [.«传播宣扬恐怖极端主义»] { required := [.«使用»] }]

-- 煽动民族仇恨等 · 依列举对象限定，是否命中须另证
def paragraph_5440 : Clause :=
  clause 5440 "6)" "4919687beebdf01c" [
    express .user .ban .provider [.«传播煽动民族仇恨等»] { required := [.«使用»] }]

-- 列明宗教活动等 · 依列举对象限定，是否命中须另证
def paragraph_5463 : Clause :=
  clause 5463 "7)" "374fcf21e9cb35f3" [
    express .user .ban .provider [.«传播列明宗教活动等»] { required := [.«使用»] }]

-- 谣言扰序 · 依列举对象限定，是否命中须另证
def paragraph_5577 : Clause :=
  clause 5577 "8)" "8172be88b9e40fdb" [
    express .user .ban .provider [.«传播谣言扰序»] { required := [.«使用»] }]

-- 淫秽暴力等 · 依列举对象限定，是否命中须另证
def paragraph_5600 : Clause :=
  clause 5600 "9)" "3b2972f136151db7" [
    express .user .ban .provider [.«传播淫秽暴力等»] { required := [.«使用»] }]

-- 侮辱诽谤等 · 依列举对象限定，是否命中须另证
def paragraph_5630 : Clause :=
  clause 5630 "10)" "60736764534025cd" [
    express .user .ban .provider [.«传播侮辱诽谤等»] { required := [.«使用»] }]

-- 欺诈骚扰等 · 依列举对象限定，是否命中须另证
def paragraph_5661 : Clause :=
  clause 5661 "11)" "e8c5bc80ca2c7023" [
    express .user .ban .provider [.«传播欺诈骚扰等»] { required := [.«使用»] }]

-- 违法捕捞相关 · 依列举对象限定，是否命中须另证
def paragraph_5717 : Clause :=
  clause 5717 "12)" "295a7fdcdad2f5dc" [
    express .user .ban .provider [.«传播违法捕捞相关»] { required := [.«使用»] }]

-- 违规地图等 · 依列举对象限定，是否命中须另证
def paragraph_5777 : Clause :=
  clause 5777 "13)" "d1a366e1e3a4d77f" [
    express .user .ban .provider [.«传播违规地图等»] { required := [.«使用»] }]

-- 其他规范限制内容 · 依列举对象限定，是否命中须另证
def paragraph_5820 : Clause :=
  clause 5820 "14)" "529beed1040fcc0f" [
    express .user .ban .provider [.«传播其他规范限制内容»] { required := [.«使用»] }]

-- 目的限制 · 单独审查不法目的
def paragraph_5865 : Clause :=
  clause 5865 "14)(2)" "ef46b996f743513c" [
    express .user .ban .provider [.«非法目的使用»]]

-- 系统行为 · 下列行为是具体化，未判断事实违法
def paragraph_5888 : Clause :=
  clause 5888 "14)(3)" "305306a72d14f61b" [
    express .user .ban .provider [.«危害系统安全»]]

-- 擅入网络或使用资源 · 依列举对象限定，是否命中须另证
def paragraph_5909 : Clause :=
  clause 5909 "1)@5909" "e087166ea8ef4b5f" [
    express .user .ban .provider [.«擅入网络或使用资源»] { required := [.«使用»] }]

-- 擅改网络功能 · 依列举对象限定，是否命中须另证
def paragraph_5942 : Clause :=
  clause 5942 "2)@5942" "d811b7215dfe427d" [
    express .user .ban .provider [.«擅改网络功能»] { required := [.«使用»] }]

-- 擅改数据程序 · 依列举对象限定，是否命中须另证
def paragraph_5974 : Clause :=
  clause 5974 "3)@5974" "9dd9a38ec3e34c67" [
    express .user .ban .provider [.«擅改数据程序»] { required := [.«使用»] }]

-- 故意制作传播破坏程序 · 依列举对象限定，是否命中须另证
def paragraph_6024 : Clause :=
  clause 6024 "4)@6024" "d5b51c6206283df8" [
    express .user .ban .provider [.«故意制作传播破坏程序»] { required := [.«使用»] }]

-- 其他危害网络安全行为 · 依列举对象限定，是否命中须另证
def paragraph_6048 : Clause :=
  clause 6048 "5)@6048" "007a4071c6af75c0" [
    express .user .ban .provider [.«其他危害网络安全行为»] { required := [.«使用»] }]

-- 信息生态 · 适用制作发布复制转载，具体类别见分项
def paragraph_6069 : Clause :=
  clause 6069 "2@6069" "f73e786fcc1c0004" [
    express .user .ban .provider [.«制作发布复制转载不良信息»] { required := [.«通过账号生产发布信息»] }]

-- 严重标题失实 · 依列举对象限定，是否命中须另证
def paragraph_6123 : Clause :=
  clause 6123 "2(1)" "84b1dac153a22414" [
    express .user .ban .provider [.«制发复制转载严重标题失实»] { required := [.«通过账号生产发布信息»] }]

-- 炒作绯闻 · 依列举对象限定，是否命中须另证
def paragraph_6145 : Clause :=
  clause 6145 "2(2)" "592c6ea11dfff5e5" [
    express .user .ban .provider [.«制发复制转载炒作绯闻»] { required := [.«通过账号生产发布信息»] }]

-- 不当评灾 · 依列举对象限定，是否命中须另证
def paragraph_6162 : Clause :=
  clause 6162 "2(3)" "6567d1c44dcee6d6" [
    express .user .ban .provider [.«制发复制转载不当评灾»] { required := [.«通过账号生产发布信息»] }]

-- 性暗示 · 依列举对象限定，是否命中须另证
def paragraph_6184 : Clause :=
  clause 6184 "2(4)" "3925e0f6884bcbe8" [
    express .user .ban .provider [.«制发复制转载性暗示»] { required := [.«通过账号生产发布信息»] }]

-- 血腥惊悚 · 依列举对象限定，是否命中须另证
def paragraph_6208 : Clause :=
  clause 6208 "2(5)" "fc98e3f52b9885c0" [
    express .user .ban .provider [.«制发复制转载血腥惊悚»] { required := [.«通过账号生产发布信息»] }]

-- 群体地域歧视 · 依列举对象限定，是否命中须另证
def paragraph_6231 : Clause :=
  clause 6231 "2(6)" "1bbacc40b5d6b000" [
    express .user .ban .provider [.«制发复制转载群体地域歧视»] { required := [.«通过账号生产发布信息»] }]

-- 宣扬低俗 · 依列举对象限定，是否命中须另证
def paragraph_6249 : Clause :=
  clause 6249 "2(7)" "1983741db3482ca8" [
    express .user .ban .provider [.«制发复制转载宣扬低俗»] { required := [.«通过账号生产发布信息»] }]

-- 诱发未成年危险模仿 · 依列举对象限定，是否命中须另证
def paragraph_6267 : Clause :=
  clause 6267 "2(8)" "d750902b8567874e" [
    express .user .ban .provider [.«制发复制转载诱发未成年危险模仿»] { required := [.«通过账号生产发布信息»] }]

-- 其他不良生态内容 · 依列举对象限定，是否命中须另证
def paragraph_6309 : Clause :=
  clause 6309 "2(9)" "88738d9971c44f66" [
    express .user .ban .provider [.«制发复制转载其他不良生态内容»] { required := [.«通过账号生产发布信息»] }]

-- 违约赔偿 · 赔偿以因果联系为前提
def paragraph_6330 : Clause :=
  clause 6330 "3@6330" "fda3c894e042e48d" [
    express .user .duty .provider [.«赔偿平台及合作关联方»] { required := [.«违约致第三方索赔损失»] },
    express .provider .power .user [.«回收账号»] { required := [.«违约致第三方索赔损失»] }]

-- 商业利用 · 复制出售和其他商业目的分别保留
def paragraph_6486 : Clause :=
  clause 6486 "4@6486" "a1d0d3b620e7a31a" [
    express .user .ban .provider [.«复制服务», .«转售服务», .«商业使用服务»]]

-- 责任追偿 · 仅限先行承担的相关额
def paragraph_6538 : Clause :=
  clause 6538 "5@6538" "bb29ebf08d14e09b" [
    express .user .duty .provider [.«等额补偿平台»] { required := [.«用户行为致平台先行承担指定责任»] }]

-- 服务范围 · 内容依实际提供确定，缺产品清单
def paragraph_6655 : Clause :=
  clause 6655 "1@6655" "03ef23aa547fd140" [] (reason := "内容依实际提供确定，缺产品清单")

-- 新服务 · 明示另约优先
def paragraph_6686 : Clause :=
  clause 6686 "2@6686" "d21e892dbc5bc620" [
    express .provider .effect .user [.«适用基础条款»] { required := [.«新增产品或功能»], excluded := [.«另有明示»] }]

-- 联网 · 接入和设备由使用者准备
def paragraph_6738 : Clause :=
  clause 6738 "3@6738" "58a24bb0e8067a66" [
    express .user .duty .provider [.«承担接入费», .«自备设备»] { required := [.«使用»] }]

-- 中断及变更 · 包括收费网络服务
def paragraph_6846 : Clause :=
  clause 6846 "4@6846" "266bcb7317020a52" [
    express .provider .power .user [.«不事先通知终止服务», .«变更网络服务», .«中断网络服务»]]

-- 中断恢复 · 限列举原因且合理时长，保留合理行动
def paragraph_6949 : Clause :=
  clause 6949 "5@6949" "2ff05be329bccde8" [
    express .provider .disclaimer .user [.«中断责任»] { required := [.«列明中断原因», .«合理中断时间»] },
    express .provider .effort .user [.«促使服务恢复»] { required := [.«列明中断原因», .«合理中断时间»] }]

-- 外链 · 排除所列外链损失
def paragraph_7230 : Clause :=
  clause 7230 "6@7230" "e53d88bb790e76fc" [
    express .provider .disclaimer .user [.«外链依赖损失»] { required := [.«依赖外部资源»] }]

-- 下载风险 · 取得资料使用风险由用户承担
def paragraph_7418 : Clause :=
  clause 7418 "7@7418" "5cb2966c08ebe2b6" [
    express .user .liability .provider [.«下载资料风险»] { required := [.«下载资料»] }]

-- 推荐 · 不担保算法推荐的内容质量
def paragraph_7551 : Clause :=
  clause 7551 "8@7551" "efc20a0952e0e79e" [
    express .provider .disclaimer .user [.«链接有效性安全性合法性»] { required := [.«推送已访问链接»] }]

-- 服务变更 · 修改与终止可独立选择
def paragraph_7636 : Clause :=
  clause 7636 "9@7636" "78f95c0d84bc8c8d" [
    express .provider .power .user [.«修改服务», .«终止服务»]]

-- 终止服务 · 一年仅是事由示例，删档另需行使
def paragraph_7714 : Clause :=
  clause 7714 "@7714" "a0fe8e5603d7527b" [
    express .provider .power .user [.«终止账号使用», .«移除账号内容», .«立即关闭账号»]]

-- 账号投诉 · 限身份展示信息
def paragraph_8018 : Clause :=
  clause 8018 "@8018" "eebad3cc669cb496" [
    express .user .duty .provider [.«按说明提供资料»] { required := [.«主张账号侵权»] }]

-- 错误投诉 · 陈述失实须有因果关联
def paragraph_8080 : Clause :=
  clause 8080 "@8080" "9f93520290c56a12" [
    express .user .liability .provider [.«通知失实所致责任»] { required := [.«权利通知失实»] }]

-- 通知格式 · 文件组成见下列各项
def paragraph_8198 : Clause :=
  clause 8198 "@8198" "6389bc5b5209fa59" [
    express .user .duty .provider [.«按序号提交通知»] { required := [.«提出账号侵权通知»] }]

-- 权属证明 · 权利通知的独立材料要求，限个人提交者
def paragraph_8240 : Clause :=
  clause 8240 "1)@8240" "a5966eb87e3a635a" [
    express .user .duty .provider [.«提交权属证明»] { required := [.«提出账号侵权通知»] }]

-- 侵害情况及账号信息 · 权利通知的独立材料要求，限个人提交者
def paragraph_8265 : Clause :=
  clause 8265 "2)@8265" "c9be1c48f68b476c" [
    express .user .duty .provider [.«提交侵害情况及账号信息»] { required := [.«提出账号侵权通知»] }]

-- 具体侵权内容 · 权利通知的独立材料要求，限个人提交者
def paragraph_8329 : Clause :=
  clause 8329 "3)@8329" "8cf9a0069e392edf" [
    express .user .duty .provider [.«提交具体侵权内容»] { required := [.«提出账号侵权通知»] }]

-- 联系资料 · 权利通知的独立材料要求，限个人提交者
def paragraph_8359 : Clause :=
  clause 8359 "4)@8359" "32039349f856d490" [
    express .user .duty .provider [.«提交联系资料»] { required := [.«提出账号侵权通知»] }]

-- 真实性声明 · 权利通知的独立材料要求，限个人提交者
def paragraph_8430 : Clause :=
  clause 8430 "5)@8430" "6f263ea9617384d6" [
    express .user .duty .provider [.«提交真实性声明»] { required := [.«提出账号侵权通知»] }]

-- 签署文件 · 权利通知的独立材料要求，限个人提交者
def paragraph_8515 : Clause :=
  clause 8515 "6)@8515" "782b59c9c7885c44" [
    express .user .duty .provider [.«提交签署文件»] { required := [.«提出账号侵权通知»] }]

-- 提交 · 原件提交路径需结合客户端查看
def paragraph_8548 : Clause :=
  clause 8548 "6)@8548" "0245cb1d8f410624" [] (reason := "原件提交路径需结合客户端查看")

-- 网页端 · 仅记载入口，不据此推定处理期限
def paragraph_8566 : Clause :=
  clause 8566 "6)@8566" "7da55310aaad8754" [] (reason := "仅记载入口，不据此推定处理期限")

-- 应用端 · 仅记载入口，不推定一定可达
def paragraph_8591 : Clause :=
  clause 8591 "6)@8591" "0e15d5d82d6e9b28" [] (reason := "仅记载入口，不推定一定可达")

-- 受理范围 · 账号之外应按产品路径处理
def paragraph_8627 : Clause :=
  clause 8627 "6)@8627" "45b34c6d1e730e57" [
    express .user .duty .provider [.«另循产品投诉路径»] { required := [.«非账号产品投诉»] }] (needs := ["百度权利声明"])

-- 版权投诉 · 另行指定平台
def paragraph_8754 : Clause :=
  clause 8754 "6)@8754" "76c240e4e8c0b8ec" [
    express .user .duty .provider [.«使用版权平台»] { required := [.«产品版权投诉»] }]

-- 公开区域 · 上传与受众范围须同时成立
def paragraph_8816 : Clause :=
  clause 8816 "2@8816" "104753a0d9064ff7" [
    express .provider .permission .user [.«永久非独占使用», .«再许可»] { required := [.«经百度服务上传», .«网站可公开获取»] }]

-- 站内资料 · 限获授权资料，保留用途与声明
def paragraph_9014 : Clause :=
  clause 9014 "3@9014" "a647e6ae90df5d40" [
    express .user .duty .provider [.«附版权声明»] { required := [.«获授权使用资料»] },
    express .user .ban .provider [.«商业使用资料»] { required := [.«获授权使用资料»] }]

-- 商标 · 归属介绍不提供独立授权
def paragraph_9135 : Clause :=
  clause 9135 "3@9135" "fac2c390d458dce0" [] (reason := "归属介绍不提供独立授权")

-- 未授权使用 · 前段产品技术标识是对象
def paragraph_9217 : Clause :=
  clause 9217 "3@9217" "7b24621eb23d5911" [
    express .user .ban .provider [.«擅用产品技术标志»] { excluded := [.«平台许可»] }]

-- 未成年保护 · 未成年人服务范围单列
def paragraph_9297 : Clause :=
  clause 9297 "1@9297" "c2bdd6faac0dee8d" [] (reason := "未成年人服务范围单列")

-- 监护人同意 · 未成年人同意程序不移用于成年人
def paragraph_9375 : Clause :=
  clause 9375 "2@9375" "e6076f48cc1fcf37" [] (reason := "未成年人同意程序不移用于成年人")

-- 青少年活动 · 青少年使用条件不在成人证明域
def paragraph_9570 : Clause :=
  clause 9570 "3@9570" "911ba20b4a46f19c" [] (reason := "青少年使用条件不在成人证明域")

-- 网络公约 · 特定年龄倡导未作强制义务
def paragraph_9632 : Clause :=
  clause 9632 "4@9632" "800558e110833b56" [] (reason := "特定年龄倡导未作强制义务")

-- 准据法 · 记载选择，不判定效力
def paragraph_9741 : Clause :=
  clause 9741 "1@9741" "fb636c105cf5772e" [
    express .provider .effect .user [.«适用中国法»]]

-- 争议处理 · 协商不成才有列明诉讼选择
def paragraph_9777 : Clause :=
  clause 9777 "2@9777" "3acd53e4d4c186ea" [
    express .user .permission .provider [.«向海淀法院起诉»] { required := [.«争议协商不成»] }]

-- 权利保留 · 未行使本身不表示放弃
def paragraph_9848 : Clause :=
  clause 9848 "3@9848" "5cfbad46271aa403" [
    express .provider .effect .user [.«不构成放弃»] { required := [.«未行使约定权利»] }]

-- 可分性 · 部分无效不及其余条款
def paragraph_9890 : Clause :=
  clause 9890 "4@9890" "202af9b69262f172" [
    express .provider .effect .user [.«其余条款有效»] { required := [.«部分条款无效»] }]

-- 产品文件 · 各产品以各自范围为限
def paragraph_9945 : Clause :=
  clause 9945 "5@9945" "1260a7ff5959b482" [
    express .user .duty .provider [.«遵守单项协议»] { required := [.«使用单项服务»] }] (needs := ["移动应用@BP", "网盘服务@BN", "地图@BM", "地图隐私政策"])

-- 第三方 · 以百度账号使用第三方时
def paragraph_10311 : Clause :=
  clause 10311 "6@10311" "9019b2a848cab87d" [
    express .user .duty .provider [.«遵守第三方使用规则»] { required := [.«百度账号登录使用第三方»] }] (needs := ["第三方使用规则"])

-- 违规通知 · 提供端侧路径，未规定处理时限
def paragraph_10425 : Clause :=
  clause 10425 "6@10425" "3a24d8b12e8dc0a7" [
    express .user .duty .provider [.«通知平台»] { required := [.«发现违反服务协议»] }]

def agreement : Agreement where
  version := "baidu-account-useragreement-cn-82546a844516bcaf"
  operator := "百度公司"
  clauses := [
    paragraph_19, paragraph_200, paragraph_232, paragraph_339,
    paragraph_422, paragraph_465, paragraph_551, paragraph_668,
    paragraph_765, paragraph_901, paragraph_1313, paragraph_1542,
    paragraph_1775, paragraph_1941, paragraph_2320, paragraph_2717,
    paragraph_3028, paragraph_3181, paragraph_3316, paragraph_3577,
    paragraph_3773, paragraph_3997, paragraph_4523, paragraph_4631,
    paragraph_5031, paragraph_5253, paragraph_5288, paragraph_5305,
    paragraph_5337, paragraph_5351, paragraph_5407, paragraph_5440,
    paragraph_5463, paragraph_5577, paragraph_5600, paragraph_5630,
    paragraph_5661, paragraph_5717, paragraph_5777, paragraph_5820,
    paragraph_5865, paragraph_5888, paragraph_5909, paragraph_5942,
    paragraph_5974, paragraph_6024, paragraph_6048, paragraph_6069,
    paragraph_6123, paragraph_6145, paragraph_6162, paragraph_6184,
    paragraph_6208, paragraph_6231, paragraph_6249, paragraph_6267,
    paragraph_6309, paragraph_6330, paragraph_6486, paragraph_6538,
    paragraph_6655, paragraph_6686, paragraph_6738, paragraph_6846,
    paragraph_6949, paragraph_7230, paragraph_7418, paragraph_7551,
    paragraph_7636, paragraph_7714, paragraph_8018, paragraph_8080,
    paragraph_8198, paragraph_8240, paragraph_8265, paragraph_8329,
    paragraph_8359, paragraph_8430, paragraph_8515, paragraph_8548,
    paragraph_8566, paragraph_8591, paragraph_8627, paragraph_8754,
    paragraph_8816, paragraph_9014, paragraph_9135, paragraph_9217,
    paragraph_9297, paragraph_9375, paragraph_9570, paragraph_9632,
    paragraph_9741, paragraph_9777, paragraph_9848, paragraph_9890,
    paragraph_9945, paragraph_10311, paragraph_10425]

end Lean4Terms.Corporations.Baidu.Account.CN.UserAgreement.Observed20261215H82546a84
