import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f

open Lean4Terms.Agreements

-- 合同接受 · 个人及团队均在文本内，证明只取个人
def paragraph_18 : Clause :=
  clause 18 "@18" "d648f12b57419ec0" [
    express .user .effect .provider [.«视为同意»] { required := [.«使用»] }]

-- 存储平台 · 服务范围不等于对用户文件的内容授权
def paragraph_197 : Clause :=
  clause 197 "1.1" "9b1c00cbedc9ef1c" [] (reason := "服务范围不等于对用户文件的内容授权")

-- 接入成本 · 服务设备及费用自理
def paragraph_281 : Clause :=
  clause 281 "1.2" "a7742a2907020034" [
    express .user .duty .provider [.«自备设备», .«承担接入费»] { required := [.«使用»] }]

-- 设备与身份 · 统计设备和并发数是两个独立条件
def paragraph_403 : Clause :=
  clause 403 "1.3" "e3d411d7b70291ae" [
    express .user .ban .provider [.«交第三方使用»],
    express .user .ban .provider [.«超六设备使用»],
    express .user .ban .provider [.«超两设备并发»]]

-- 站内违约 · 要求发现违约，处置有裁量
def paragraph_771 : Clause :=
  clause 771 "1.4" "d25845be3a1e8707" [
    express .provider .power .user [.«立即终止部分或全部服务»] { required := [.«发现网盘违约»] }]

-- 纠正与停止 · 可直接采取措施，未设先整改条件
def paragraph_982 : Clause :=
  clause 982 "1.5" "d3ef7daa7a68d543" [
    express .provider .power .user [.«要求改正», .«暂停服务», .«终止服务»] { required := [.«发现网盘违约»] }]

-- 跨产品封禁 · 须核实运营、账号关联、违规定性及因果
def paragraph_1223 : Clause :=
  clause 1223 "1.6" "edd17b0e6af467e4" [
    express .provider .effect .user [.«网盘使用中断»] { required := [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致»] },
    express .provider .power .user [.«拒退剩余权益费用»] { required := [.«百度运营其他产品», .«有关账号», .«他项违规», .«封禁由该违规导致», .«有剩余付费权益»] }]

-- 权属 · 范围由以下三项限定
def paragraph_1345 : Clause :=
  clause 1345 "@1345" "474962553b1ea709" [] (reason := "范围由以下三项限定")

-- 服务元素 · 排除用户自行上传传播的内容
def paragraph_1380 : Clause :=
  clause 1380 "2.1" "33313c51a9897acf" [
    express .provider .effect .user [.«平台保留元素权利»] { required := [.«服务元素»], excluded := [.«用户自行上传传播»] }]

-- 账号权属 · 使用权限初始注册人，所有权归度友
def paragraph_1454 : Clause :=
  clause 1454 "2.2" "b818961c3fadd716" [
    express .provider .effect .user [.«账号归平台»],
    express .user .permission .provider [.«使用网盘账号»] { required := [.«完成全部注册», .«初始申请人»] },
    express .user .ban .provider [.«使用网盘账号»] { excluded := [.«初始申请人»] },
    express .user .ban .provider [.«转让账号», .«出售账号»]]

-- 反馈 · 属于前句所列客体
def paragraph_1617 : Clause :=
  clause 1617 "2.3" "81070065ff539a6f" [
    express .provider .effect .user [.«平台保留反馈权利»] { required := [.«提交平台相关反馈»] }]

-- 资料使用 · 排除已同意的范围
def paragraph_1651 : Clause :=
  clause 1651 "2.3@1651" "84e0113d8efa80f9" [
    express .user .ban .provider [.«发布所列资料», .«商业使用资料»] { excluded := [.«平台许可»] }]

-- 上传保证 · 仅作后续禁令的范围前件
def paragraph_2040 : Clause :=
  clause 2040 "3.1" "15cc2aebf90548a1" [] (reason := "仅作后续禁令的范围前件")

-- 权属标志 · 直接与间接均覆盖
def paragraph_2075 : Clause :=
  clause 2075 "3.1.1" "24182e15832be615" [
    express .user .ban .provider [.«改动权属声明»] { required := [.«经上传内容实施»] }]

-- 正常运行 · 包括干扰尝试
def paragraph_2124 : Clause :=
  clause 2124 "3.1.2" "cbd7665c4febba0e" [
    express .user .ban .provider [.«干扰或尝试干扰服务»] { required := [.«经上传内容实施»] }]

-- 保护与计量 · 包括尝试或声称
def paragraph_2169 : Clause :=
  clause 2169 "3.1.3" "68cddc137ba467ef" [
    express .user .ban .provider [.«规避或声称规避计量保护»] { required := [.«经上传内容实施»] }]

-- 平台标志 · 作品和标志须核书面许可
def paragraph_2222 : Clause :=
  clause 2222 "3.1.4" "0c6f5c31b793f1e5" [
    express .user .ban .provider [.«书面图形使用平台标志»] { required := [.«经上传内容实施»], excluded := [.«事先书面同意»] }]

-- 标志及权利 · 至少涵盖损害权利的使用
def paragraph_2298 : Clause :=
  clause 2298 "3.1.5" "cd1c40f5898622dd" [
    express .user .ban .provider [.«损害标志权益»] { required := [.«经上传内容实施»] }]

-- 信息提供 · 以原用户事先同意为例外
def paragraph_2395 : Clause :=
  clause 2395 "3.1.6" "6a1ec193d8c01d71" [
    express .user .ban .provider [.«向他人展示用户信息»] { required := [.«经上传内容实施»], excluded := [.«原用户事先同意»] }]

-- 认证材料 · 针对获取访问权
def paragraph_2439 : Clause :=
  clause 2439 "3.1.7" "995aa645ae2a02ec" [
    express .user .ban .provider [.«索取凭据访问权»] { required := [.«经上传内容实施»] }]

-- 自动登录 · 限代理认证凭据
def paragraph_2496 : Clause :=
  clause 2496 "3.1.8" "6ece362e896abf98" [
    express .user .ban .provider [.«代理自动登录凭据»] { required := [.«经上传内容实施»] }]

-- 跟踪 · 主页操作是例示
def paragraph_2528 : Clause :=
  clause 2528 "3.1.9" "9ec43362571b33c5" [
    express .user .ban .provider [.«提供跟踪功能»] { required := [.«经上传内容实施»] }]

-- 重定向 · 针对自动行为
def paragraph_2566 : Clause :=
  clause 2566 "3.1.10" "d5c1b795fb1e0644" [
    express .user .ban .provider [.«自动重定向»] { required := [.«经上传内容实施»] }]

-- 冒充及识别 · 两个例外分别限定
def paragraph_2590 : Clause :=
  clause 2590 "3.1.11" "e5c826d9576954b4" [
    express .user .ban .provider [.«冒充他人»] { required := [.«经上传内容实施»], excluded := [.«获得授权»] },
    express .user .ban .provider [.«允许他人识别用户»] { required := [.«经上传内容实施»], excluded := [.«用户明确同意»] }]

-- 保证违反 · 取消资格与封禁为可选处置
def paragraph_2646 : Clause :=
  clause 2646 "3.1.12" "7cda9e31ee170a80" [
    express .provider .power .user [.«封禁网盘功能», .«取消会员资格»] { required := [.«违反上传保证»] }]

-- 承诺 · 下文区分权属、内容与行为
def paragraph_2800 : Clause :=
  clause 2800 "3.2" "15bde5b9f7bb65b2" [] (reason := "下文区分权属、内容与行为")

-- 权利链 · 有其他权利人时另需书面授权
def paragraph_2811 : Clause :=
  clause 2811 "3.2.1" "c3037f37f32190b9" [
    express .user .duty .provider [.«取得书面授权», .«约定权益分配»] { required := [.«通过网盘传播», .«有其他权利人»] },
    express .user .duty .provider [.«保证完整权属»] { required := [.«上传前»] }]

-- 禁止内容 · 列举不穷尽
def paragraph_2937 : Clause :=
  clause 2937 "3.2.2" "7d6f4f73d5ba1ef0" [
    express .user .ban .provider [.«传播违规内容»] { required := [.«通过网盘传播»] }]

-- 反对宪法基本原则 · 依列举对象限定，是否命中须另证
def paragraph_3012 : Clause :=
  clause 3012 "3.2.2.a" "1545ad93676bf785" [
    express .user .ban .provider [.«传播反对宪法基本原则»] { required := [.«通过网盘传播»] }]

-- 危害国家安全等 · 依列举对象限定，是否命中须另证
def paragraph_3030 : Clause :=
  clause 3030 "3.2.2.b" "fcd57e4bced3491b" [
    express .user .ban .provider [.«传播危害国家安全等»] { required := [.«通过网盘传播»] }]

-- 损害国家荣誉利益 · 依列举对象限定，是否命中须另证
def paragraph_3063 : Clause :=
  clause 3063 "3.2.2.c" "dbf51fbcf2a8302c" [
    express .user .ban .provider [.«传播损害国家荣誉利益»] { required := [.«通过网盘传播»] }]

-- 煽动民族仇恨等 · 依列举对象限定，是否命中须另证
def paragraph_3078 : Clause :=
  clause 3078 "3.2.2.d" "d9dce6c9a10ff512" [
    express .user .ban .provider [.«传播煽动民族仇恨等»] { required := [.«通过网盘传播»] }]

-- 破坏宗教政策等 · 依列举对象限定，是否命中须另证
def paragraph_3102 : Clause :=
  clause 3102 "3.2.2.e" "187f4d34bf8e4073" [
    express .user .ban .provider [.«传播破坏宗教政策等»] { required := [.«通过网盘传播»] }]

-- 谣言扰序 · 依列举对象限定，是否命中须另证
def paragraph_3126 : Clause :=
  clause 3126 "3.2.2.f" "2164578fcf9d07dc" [
    express .user .ban .provider [.«传播谣言扰序»] { required := [.«通过网盘传播»] }]

-- 淫秽暴力等 · 依列举对象限定，是否命中须另证
def paragraph_3150 : Clause :=
  clause 3150 "3.2.2.g" "55c3bfa54c4d2027" [
    express .user .ban .provider [.«传播淫秽暴力等»] { required := [.«通过网盘传播»] }]

-- 侮辱诽谤等 · 依列举对象限定，是否命中须另证
def paragraph_3181 : Clause :=
  clause 3181 "3.2.2.h" "e4e29ffc3c068bc9" [
    express .user .ban .provider [.«传播侮辱诽谤等»] { required := [.«通过网盘传播»] }]

-- 其他规范禁止内容 · 依列举对象限定，是否命中须另证
def paragraph_3204 : Clause :=
  clause 3204 "3.2.2.i" "7f553ac6447cd9a5" [
    express .user .ban .provider [.«传播其他规范禁止内容»] { required := [.«通过网盘传播»] }]

-- 不法用途 · 仅抽取目的和商业利益两项
def paragraph_3226 : Clause :=
  clause 3226 "3.2.3" "4232bb28f43bf288" [
    express .user .ban .provider [.«非法目的使用», .«侵害平台商业利益»]]

-- 系统行为 · 下列禁令以利用网盘为范围
def paragraph_3352 : Clause :=
  clause 3352 "3.2.4" "67c81e196e41a705" [] (reason := "下列禁令以利用网盘为范围")

-- 擅入网络或使用资源 · 依列举对象限定，是否命中须另证
def paragraph_3381 : Clause :=
  clause 3381 "3.2.4.a" "b4c8b2a340e7fcc8" [
    express .user .ban .provider [.«擅入网络或使用资源»] { required := [.«使用»] }]

-- 擅改网络功能 · 依列举对象限定，是否命中须另证
def paragraph_3414 : Clause :=
  clause 3414 "3.2.4.b" "fc298d108f2aa6c2" [
    express .user .ban .provider [.«擅改网络功能»] { required := [.«使用»] }]

-- 擅改数据程序 · 依列举对象限定，是否命中须另证
def paragraph_3446 : Clause :=
  clause 3446 "3.2.4.c" "4f1e6d0633bf0b2a" [
    express .user .ban .provider [.«擅改数据程序»] { required := [.«使用»] }]

-- 故意制作传播破坏程序 · 依列举对象限定，是否命中须另证
def paragraph_3496 : Clause :=
  clause 3496 "3.2.4.d" "4e94fe537518a5b3" [
    express .user .ban .provider [.«故意制作传播破坏程序»] { required := [.«使用»] }]

-- 作弊 · 针对所列不当行为
def paragraph_3520 : Clause :=
  clause 3520 "3.2.4.e" "a24a8066b77d6e1a" [
    express .user .ban .provider [.«作弊扩容», .«破坏网盘运行»] { required := [.«使用»] }]

-- 其他危害网络安全行为 · 依列举对象限定，是否命中须另证
def paragraph_3599 : Clause :=
  clause 3599 "3.2.4.f" "3dafad63a1a9a3a2" [
    express .user .ban .provider [.«其他危害网络安全行为»] { required := [.«使用»] }]

-- 权属瑕疵 · 传播方式不局限于对外公开
def paragraph_3620 : Clause :=
  clause 3620 "3.2.5" "919a80e90fd17bba" [
    express .user .ban .provider [.«传播瑕疵或侵权内容»] { required := [.«通过网盘传播»] }]

-- 违约 · 分别审查处置权与赔偿
def paragraph_3724 : Clause :=
  clause 3724 "3.3" "5fcd6c2e282aa9cc" [] (reason := "分别审查处置权与赔偿")

-- 处罚 · 限本节保证承诺，不吞并其他产品事由
def paragraph_3739 : Clause :=
  clause 3739 "3.3.1" "ea0ed596ea4b1ce9" [
    express .provider .power .user [.«封禁网盘功能», .«取消会员资格»] { alternatives := [.«违反上传保证», .«违反网盘承诺»] }]

-- 赔偿 · 违约与损失需相联系
def paragraph_3898 : Clause :=
  clause 3898 "3.3.2" "59f72ad7f6933b33" [
    express .user .duty .provider [.«赔偿直接间接损失»] { required := [.«违反承诺保证致平台或合作方损失»] }]

-- 记忆服务 · 名称位置授权与内容许可分别建模
def paragraph_4112 : Clause :=
  clause 4112 "4.1" "cfc2e1d78332af1d" [
    express .provider .permission .user [.«读取文件名及位置»] { required := [.«开启记忆», .«主动推荐»], excluded := [.«关闭记忆»] },
    express .provider .effect .user [.«记忆授权终止»] { required := [.«关闭记忆»] },
    express .provider .permission .user [.«读取文件内容»] { required := [.«智能服务», .«允许读取内容»] }]

-- 输入 · 内容权利单独判断
def paragraph_4422 : Clause :=
  clause 4422 "4.2" "c45e4780a1b7adde" [
    express .user .ban .provider [.«输入侵权内容»] { required := [.«智能服务»] }]

-- 审查 · 合规目的与违规后处置分开
def paragraph_4607 : Clause :=
  clause 4607 "4.3" "8ea26b00031c89e7" [
    express .provider .power .user [.«审查输入输出»] { required := [.«智能服务», .«履行合规要求»] },
    express .provider .power .user [.«依第三节处置»] { required := [.«智能服务», .«发生违规»] }]

-- 生成标识 · 用户自行去标与请求导出去标分开
def paragraph_4721 : Clause :=
  clause 4721 "4.4" "dd58fa58c8b31fd6" [
    express .provider .duty .user [.«添加生成标识»] { required := [.«生成内容»] },
    express .user .ban .provider [.«擅改生成标识»] { required := [.«生成内容»] },
    express .provider .duty .user [.«相关日志至少留存半年»] { required := [.«请求去显式标识导出»] }]

-- 开发运营 · 只标主体不判断每项成果的归属
def paragraph_5197 : Clause :=
  clause 5197 "5.1" "327e66174ff56570" [] (reason := "只标主体不判断每项成果的归属")

-- 平台内容 · 保留法定权利人例外
def paragraph_5286 : Clause :=
  clause 5286 "5.2" "4de520151fc984f1" [
    express .provider .effect .user [.«平台保留内容权利»] { required := [.«平台提供内容»], excluded := [.«法定第三方权利»] }]

-- 对外访问 · 对允许他人访问或分发的上传内容
def paragraph_5425 : Clause :=
  clause 5425 "5.3" "2ca5872105e6d33e" [
    express .user .duty .provider [.«遵守版权政策»] { required := [.«允许他人访问上传内容»] }]

-- 侵权通知 · 收到后要求立即行动，删除与屏蔽可选
def paragraph_5511 : Clause :=
  clause 5511 "5.3.1" "30ea81821530003f" [
    express .user .duty .provider [.«立即删除或禁止访问», .«联系通知方»] { required := [.«允许他人访问上传内容», .«收到侵权通知»] }]

-- 合格通知 · 按要求采取措施
def paragraph_5568 : Clause :=
  clause 5568 "5.3.2" "e9b41ade299357e3" [
    express .provider .duty .user [.«删除或禁止访问»] { required := [.«合格侵权通知», .«收到相应处理要求»] }]

-- 隐私政策 · 另查隐私政策，认证描述不等于结果担保
def paragraph_5700 : Clause :=
  clause 5700 "6.1" "914d155413119730" [] (needs := ["网盘隐私政策"]) (reason := "另查隐私政策，认证描述不等于结果担保")

-- 分享 · 公开行为与加密传输可并存
def paragraph_5979 : Clause :=
  clause 5979 "6.2" "3f9ee1f9204721ee" [
    express .user .permission .provider [.«主动分享»],
    express .provider .possibility .user [.«被搜索引擎抓取»] { required := [.«主动向网络公开分享»] }]

-- 非公开内容 · 各例外独立阻断本禁令，不据此推断积极许可
def paragraph_6080 : Clause :=
  clause 6080 "6.3" "9b0e08e27efd3954" [
    express .provider .ban .user [.«公开存储内容», .«向第三方提供存储内容»] { required := [.«非公开存储内容»], excluded := [.«用户同意», .«法规或合法程序规定», .«紧急维护权益», .«其他法定公开需要»] }]

-- 免费服务 · 无通知限定在免费分支
def paragraph_6234 : Clause :=
  clause 6234 "7.1" "4a101b15535b57e2" [
    express .provider .power .user [.«变更网络服务», .«中断网络服务», .«终止服务»],
    express .provider .noDuty .user [.«通知变更中断终止»] { required := [.«免费服务», .«变更中断终止»] }]

-- 维护 · 限收费服务合理时间维护中断
def paragraph_6341 : Clause :=
  clause 6341 "7.2" "07f5393c6b1af1ea" [
    express .provider .effort .user [.«事先通告»] { required := [.«维护中断收费服务», .«合理中断时间»] },
    express .provider .disclaimer .user [.«中断责任»] { required := [.«维护中断收费服务», .«合理中断时间»] }]

-- 终止 · 中止后尽力通知，取消或终止有权利后果
def paragraph_6451 : Clause :=
  clause 6451 "7.3" "01d2229448e7ee4b" [
    express .provider .power .user [.«取消服务», .«终止服务»],
    express .provider .effort .user [.«事后通知»] { alternatives := [.«中止服务», .«终止服务»] },
    express .provider .effect .user [.«使用权立即终止»] { alternatives := [.«取消服务», .«终止服务»] },
    express .provider .possibility .user [.«存储信息不可恢复»] { alternatives := [.«取消服务», .«终止服务»] }]

-- 不担保 · 对象由各子项补足
def paragraph_6626 : Clause :=
  clause 6626 "7.4" "fe9b537e4667d0a8" [] (reason := "对象由各子项补足")

-- 适用性 · 不作需求保证
def paragraph_6649 : Clause :=
  clause 6649 "7.4.1" "1205dc0937e9e1ec" [
    express .provider .disclaimer .user [.«适合所有需求»]]

-- 稳定性 · 不作无中断保证
def paragraph_6672 : Clause :=
  clause 6672 "7.4.2" "23b93796a499c7e4" [
    express .provider .disclaimer .user [.«连续稳定运行»]]

-- 下载风险 · 限下载取得资料
def paragraph_6739 : Clause :=
  clause 6739 "7.4.3" "eb3a96c3085e0f7b" [
    express .user .liability .provider [.«下载资料风险»] { required := [.«下载资料»] }]

-- 损失范围 · 列明损失与原因须同时存在
def paragraph_6812 : Clause :=
  clause 6812 "7.5" "f80f2982919eba81" [] (reason := "列明损失与原因须同时存在")

-- 使用障碍 · 所列损失须有因果
def paragraph_6871 : Clause :=
  clause 6871 "7.5.1" "17c3c5fd0eef6bc6" [
    express .provider .disclaimer .user [.«所列直接间接损失»] { required := [.«使用或不能使用致损»] }]

-- 通过服务取得物 · 所列损失须有因果
def paragraph_6894 : Clause :=
  clause 6894 "7.5.2" "057216317b840abc" [
    express .provider .disclaimer .user [.«所列直接间接损失»] { required := [.«取得产品资料服务致损»] }]

-- 资料变更 · 其他兜底事项未展开
def paragraph_6926 : Clause :=
  clause 6926 "7.5.3" "e56f41c2afde9801" [
    express .provider .disclaimer .user [.«所列直接间接损失»] { required := [.«未授权使用修改致损»] }]

-- 第三方 · 授权访问引起的争议或损失
def paragraph_6965 : Clause :=
  clause 6965 "7.6" "85ea6fe454c4afd0" [
    express .user .liability .provider [.«第三方访问后果»] { required := [.«授权第三方访问致损»] }]

-- 换号 · 新机主登录与损害须有因果
def paragraph_7032 : Clause :=
  clause 7032 "7.7" "4e1b75ce7903d09d" [
    express .user .liability .provider [.«未换绑致损»] { required := [.«未换绑», .«新机主登录致文件损害»] }]

-- 比例限制 · 特定情形下限权有范围约束
def paragraph_7129 : Clause :=
  clause 7129 "7.8" "040ce1c13784e600" [
    express .provider .duty .user [.«限制在必要合理范围»] { required := [.«特定情形限制权限»] }]

-- 未成年 · 范围排除未成年人本人
def paragraph_7215 : Clause :=
  clause 7215 "8.1" "6c4d40be1db7724b" [] (reason := "范围排除未成年人本人")

-- 未成年 · 不向成人移用未成年人条件
def paragraph_7293 : Clause :=
  clause 7293 "8.2" "d9ed1688535c1a53" [] (reason := "不向成人移用未成年人条件")

-- 未成年 · 附加要求见子项
def paragraph_7362 : Clause :=
  clause 7362 "8.3" "7c93cef861ceed2d" [] (reason := "附加要求见子项")

-- 未成年 · 特定年龄使用约束
def paragraph_7377 : Clause :=
  clause 7377 "8.3.1" "984f65f805ced286" [] (reason := "特定年龄使用约束")

-- 青少年 · 上网倡议不当作普遍义务
def paragraph_7448 : Clause :=
  clause 7448 "8.3.2" "2e057e0d09071f4b" [] (reason := "上网倡议不当作普遍义务")

-- 未成年 · 特别保护范围有别
def paragraph_7578 : Clause :=
  clause 7578 "8.3.3" "3c18a649c2e3fa9d" [] (reason := "特别保护范围有别")

-- 监护人 · 下列指导针对监护人
def paragraph_7697 : Clause :=
  clause 7697 "8.4" "bf8d024f05b9be09" [] (reason := "下列指导针对监护人")

-- 监护人 · 不推定本人即监护人
def paragraph_7709 : Clause :=
  clause 7709 "8.4.1" "43d9856e085b7a21" [] (reason := "不推定本人即监护人")

-- 监护人 · 充值指导不在本次证明域
def paragraph_7794 : Clause :=
  clause 7794 "8.4.2" "43dbd44fbb99879b" [] (reason := "充值指导不在本次证明域")

-- 第三方服务 · 具体范围待核
def paragraph_7904 : Clause :=
  clause 7904 "9.1" "f4612f56cac2e0b4" [
    express .user .duty .provider [.«遵守第三方使用规则»] { required := [.«使用第三方服务»] }] (needs := ["第三方协议"])

-- 模型许可 · 确认实际使用的模型与许可证版本
def paragraph_8038 : Clause :=
  clause 8038 "9.2" "7bbfa74b7c86905d" [
    express .user .duty .provider [.«遵守模型许可证»] { required := [.«使用指定模型»] }] (needs := ["模型及代码许可", "第三方云服务规则"])

-- 修订 · 解释受法律范围限制
def paragraph_8183 : Clause :=
  clause 8183 "10.1" "f1ba8973f07440f9" [
    express .provider .power .user [.«修订协议»]]

-- 协议修改 · 继续使用触发接受
def paragraph_8223 : Clause :=
  clause 8223 "10.2" "9ff1e37cf70d688b" [
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] },
    express .user .permission .provider [.«停止使用»] { required := [.«不同意变更»] }]

-- 送达 · 发送不等于实际阅读
def paragraph_8353 : Clause :=
  clause 8353 "10.3" "b2b8f1f9fe53042b" [
    express .provider .effect .user [.«发送日视为送达»] { required := [.«按指定渠道发送»] }]

-- 争议处理 · 约定法院取决于度友所在地
def paragraph_8429 : Clause :=
  clause 8429 "10.4" "d40452336e851b64" [
    express .user .permission .provider [.«向度友所在地法院起诉»] { required := [.«争议协商不成»] }]

-- 完整协议 · 限于本协议约定事项，不推断法定权利缺失
def paragraph_8532 : Clause :=
  clause 8532 "10.5" "c20cd68654fe93ee" [] (reason := "限于本协议约定事项，不推断法定权利缺失")

-- 可分性 · 部分无效的影响受限
def paragraph_8590 : Clause :=
  clause 8590 "10.6" "8cd32112e862e1db" [
    express .provider .effect .user [.«其余条款有效»] { required := [.«部分条款无效»] }]

def agreement : Agreement where
  version := "baidu-netdisk-serviceagreement-cn-3bda766f70acd8c8"
  operator := "北京度友科技有限公司及其关联公司"
  clauses := [
    paragraph_18, paragraph_197, paragraph_281, paragraph_403,
    paragraph_771, paragraph_982, paragraph_1223, paragraph_1345,
    paragraph_1380, paragraph_1454, paragraph_1617, paragraph_1651,
    paragraph_2040, paragraph_2075, paragraph_2124, paragraph_2169,
    paragraph_2222, paragraph_2298, paragraph_2395, paragraph_2439,
    paragraph_2496, paragraph_2528, paragraph_2566, paragraph_2590,
    paragraph_2646, paragraph_2800, paragraph_2811, paragraph_2937,
    paragraph_3012, paragraph_3030, paragraph_3063, paragraph_3078,
    paragraph_3102, paragraph_3126, paragraph_3150, paragraph_3181,
    paragraph_3204, paragraph_3226, paragraph_3352, paragraph_3381,
    paragraph_3414, paragraph_3446, paragraph_3496, paragraph_3520,
    paragraph_3599, paragraph_3620, paragraph_3724, paragraph_3739,
    paragraph_3898, paragraph_4112, paragraph_4422, paragraph_4607,
    paragraph_4721, paragraph_5197, paragraph_5286, paragraph_5425,
    paragraph_5511, paragraph_5568, paragraph_5700, paragraph_5979,
    paragraph_6080, paragraph_6234, paragraph_6341, paragraph_6451,
    paragraph_6626, paragraph_6649, paragraph_6672, paragraph_6739,
    paragraph_6812, paragraph_6871, paragraph_6894, paragraph_6926,
    paragraph_6965, paragraph_7032, paragraph_7129, paragraph_7215,
    paragraph_7293, paragraph_7362, paragraph_7377, paragraph_7448,
    paragraph_7578, paragraph_7697, paragraph_7709, paragraph_7794,
    paragraph_7904, paragraph_8038, paragraph_8183, paragraph_8223,
    paragraph_8353, paragraph_8429, paragraph_8532, paragraph_8590]

end Lean4Terms.Corporations.Baidu.Netdisk.CN.ServiceAgreement.Effective20260707H3bda766f
