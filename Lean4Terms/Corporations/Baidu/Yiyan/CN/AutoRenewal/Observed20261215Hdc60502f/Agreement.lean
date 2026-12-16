import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f

open Lean4Terms.Agreements

-- 接受 · 会员须接受才能使用，选择使用产生同意效果
def paragraph_43 : Clause :=
  clause 43 "@43" "66f30fd89e280400" [
    express .user .ban .provider [.«使用自动续费»] { excluded := [.«接受续费协议»] },
    express .user .effect .provider [.«视为同意»] { required := [.«使用自动续费»] }] (needs := ["文心一言会员服务@BI", "会员权益介绍", "收费规则"])

-- 授权 · 账户绑定和可扣款是实现条件，授权不保证扣费成功
def paragraph_381 : Clause :=
  clause 381 "2.1" "f652b379a5e4972b" [
    express .provider .permission .user [.«按总授权代扣下期费用», .«免核验密码验证码代扣»] { required := [.«已开会员», .«已开自动续费», .«到期前后», .«约定扣款账户»] },
    express .user .permission .provider [.«自选所示计费周期»] { required := [.«购买会员»] },
    express .provider .effect .user [.«具备续费支付条件»] { required := [.«已开会员», .«绑定扣款账户», .«可成功扣款»] }] (needs := ["购买页面"])

-- 续扣 · 未主动取消且余额恢复时仅可能续扣，成功后才恢复服务
def paragraph_692 : Clause :=
  clause 692 "2.2" "a59c93f3879d3098" [
    express .user .duty .provider [.«确保可扣款»] { required := [.«已开自动续费»] },
    express .user .liability .provider [.«余额不足致续费失败»] { required := [.«余额不足致失败»] },
    express .provider .possibility .user [.«继续自动续费»] { required := [.«余额不足致失败», .«余额恢复充足», .«渠道支持续扣»], excluded := [.«主动取消续费»] },
    express .provider .duty .user [.«恢复会员及续费服务»] { required := [.«余额不足致失败», .«续费扣款成功»] }] (sources := [381]) (needs := ["第三方支付渠道规则"])

-- 顺位 · 补充对象和冲突对象名称不同，不假定用户协议同版
def paragraph_889 : Clause :=
  clause 889 "2.3" "9ec967880d8854cd" [
    express .user .duty .provider [.«遵守文心App及一言会员协议»] { required := [.«使用自动续费»] },
    express .provider .priority .user [.«续费规则优先»] { required := [.«同一事项冲突»] } (takesPriority := ["文心一言用户协议", "文心一言会员服务@BI"]),
    express .user .effect .provider [.«同意续费条款及公示»] { required := [.«使用自动续费»] }] (needs := ["文心一言用户协议", "文心一言会员服务@BI", "文心App用户协议", "续费公示"])

-- 平台 · 限百度及指定平台，非法分离在范围外
def paragraph_1073 : Clause :=
  clause 1073 "2.4" "217c01fe6e488c5b" [
    express .user .ban .provider [.«在非指定平台使用续费服务»],
    express .provider .effect .user [.«不属约定续费服务»] { required := [.«非法剥离续费服务»] },
    express .user .liability .provider [.«非法分离后果»] { required := [.«非法剥离续费服务»] },
    express .provider .power .user [.«依法追责»] { required := [.«非法剥离续费服务»] }]

-- 支付 · 使用第三方渠道另受其条款约束
def paragraph_1221 : Clause :=
  clause 1221 "2.5" "b61603c26292ae0e" [
    express .user .duty .external [.«遵守支付渠道规则»] { required := [.«第三方渠道支付»] }] (needs := ["第三方服务条款及使用规则"])

-- 划扣 · 区分到期前二十四小时的安排、实际支付和显示
def paragraph_1282 : Clause :=
  clause 1282 "3.1" "94d26c49ab6f6293" [
    express .provider .duty .user [.«提前二十四小时划扣»] { required := [.«已开自动续费», .«本期应扣下一期费用»] },
    express .provider .duty .user [.«记录支付并延长会员期»] { required := [.«续费扣款成功»] },
    express .provider .possibility .user [.«显示延迟»] { required := [.«已开自动续费»] },
    express .provider .effect .user [.«以实际支付签约状态为准»] { required := [.«已开自动续费»] },
    express .provider .effect .user [.«进入续订扣款安排»] { required := [.«已开自动续费»], excluded := [.«至少提前二十四小时取消»] }]

-- 归责 · 查因、各自过错和无法区分时均摊分列
def paragraph_1459 : Clause :=
  clause 1459 "3.2" "e08d0c65da3ea078" [
    express .provider .duty .user [.«配合查因»] { required := [.«扣费差错»] },
    express .user .duty .provider [.«配合查因»] { required := [.«扣费差错»] },
    express .provider .liability .user [.«自身过错损失»] { required := [.«扣费差错», .«平台过错致损»] },
    express .user .liability .provider [.«自身过错损失»] { required := [.«扣费差错», .«用户过错致损»] },
    express .parties .effect .parties [.«按过错程度分担»] { required := [.«共同过错造成扣费损失», .«双方过错不等»], excluded := [.«不能区分过错»] },
    express .parties .effect .parties [.«双方均摊»] { required := [.«共同过错造成扣费损失», .«不能区分过错»] }]

-- 修改 · 告知义务与另行个别通知分开
def paragraph_1575 : Clause :=
  clause 1575 "3.3" "cd5a21275ef5ca31" [
    express .provider .power .user [.«修改续费规则»] { required := [.«业务技术等需要»] },
    express .provider .duty .user [.«公示或告知修改»] { required := [.«续费规则修改»] },
    express .provider .noDuty .user [.«个别通知»] { required := [.«续费规则修改»] },
    express .user .power .provider [.«取消并停止对应服务»] { required := [.«不同意续费变更»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }]

-- 尝试 · 可扣前通知，未取消仅同意尝试，成功才开通
def paragraph_1751 : Clause :=
  clause 1751 "3.4" "e1faf800ff23fcfd" [
    express .provider .permission .user [.«扣款前通知»] { required := [.«安排自动续费»] },
    express .user .power .provider [.«按时取消续费»] { required := [.«已开自动续费»] },
    express .user .effect .provider [.«视为同意尝试扣款»] { required := [.«选择不取消»] },
    express .provider .duty .user [.«开通下一周期会员»] { required := [.«续费扣款成功»] }]

-- 调价 · 以扣款时已生效价格为准
def paragraph_1868 : Clause :=
  clause 1868 "3.5" "d42913f61abe4d44" [
    express .provider .effect .user [.«按现价»] { required := [.«扣款时或此前调价»] }]

-- 渠道 · 安卓、iOS、电脑及网页开通者授权期限届满前后代扣
def paragraph_1926 : Clause :=
  clause 1926 "4.1" "9c5bc13f9a517378" [
    express .provider .permission .user [.«渠道代扣下期费用»] { required := [.«列明渠道开通», .«约定扣款账户», .«到期前后»] }]

-- 余额 · 兼顾多服务总额，当期无法继续与后来恢复分开
def paragraph_2088 : Clause :=
  clause 2088 "4.2" "67e5e74b370b6622" [
    express .user .duty .provider [.«关注余额», .«确保余额充足»] { required := [.«已开自动续费»] },
    express .provider .effect .user [.«相关会员服务无法继续»] { required := [.«支付渠道瑕疵致续费失败»] }]

-- 提示 · 接受前或到期前五日显著提示，未确定每次必须双重通知
def paragraph_2213 : Clause :=
  clause 2213 "4.3" "8c47d1bba3ee75a0" [
    express .provider .duty .user [.«接受前或到期前五日显著提示»] { required := [.«拟接受或续费»] }]

-- 存续 · 另定期限须经用户同意，取消终止长期安排
def paragraph_2285 : Clause :=
  clause 2285 "5.1" "eda9648abab70dad" [
    express .provider .effect .user [.«长期有效»] { required := [.«已开自动续费»], excluded := [.«另定且经同意», .«主动取消续费»] }]

-- 变更 · 未依第六条变更时可视作默认支付委托
def paragraph_2341 : Clause :=
  clause 2341 "5.2" "00fa2c20b7f98c25" [
    express .provider .duty .user [.«届满前续费»] { required := [.«已开自动续费», .«本期应扣下一期费用»] },
    express .user .duty .provider [.«依退订流程变更»] { required := [.«需要变更续费»] },
    express .provider .power .user [.«视为委托默认方式扣款»] { required := [.«已开自动续费»], excluded := [.«依约变更»] }]

-- 费用 · 默认方式委托付款被视作订购并排除退费
def paragraph_2431 : Clause :=
  clause 2431 "5.3" "800f177c837ba7eb" [
    express .provider .effect .user [.«视为订购付费服务», .«已收费不退»] { required := [.«续费委托默认方式支付»] }]

-- 退订 · 会员可选择关闭自动续费
def paragraph_2554 : Clause :=
  clause 2554 "6.1" "b6a81b322a5d9456" [
    express .user .power .provider [.«自主退订»] { required := [.«已开自动续费»] }]

-- 路径 · 区分苹果订阅与安卓订单管理
def paragraph_2593 : Clause :=
  clause 2593 "6.1@2593" "b4db60e8009e6a18" [
    express .user .permission .provider [.«苹果订阅关闭续费»] { required := [.«苹果端»] },
    express .user .permission .provider [.«安卓订单管理关闭续费»] { required := [.«安卓端»] }] (sources := [2554]) (needs := ["苹果商店订阅", "文心App会员中心"])

-- 当期 · 成功取消保留已生效权益并阻止后续续订
def paragraph_2673 : Clause :=
  clause 2673 "6.2" "ba018f3de79572ef" [
    express .provider .effect .user [.«保留已生效当期权益», .«到期后不续费»] { required := [.«成功取消续费»] }]

-- 已委托 · 旧委托效力不以执行完毕为明示前提，不退费另需已扣款
def paragraph_2718 : Clause :=
  clause 2718 "6.3" "753c86e7d11b9533" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«选择终止前已委托指令»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«选择终止前已委托指令», .«该指令已扣款»] }]

-- 换包 · 先取消再选购新套餐
def paragraph_2776 : Clause :=
  clause 2776 "6.4" "05840e1e5fe64dd9" [
    express .user .duty .provider [.«先取消后重新选购»] { required := [.«已开自动续费», .«希望更换套餐»] }]

-- 效期 · 接受或使用生效，终止服务或注销会员终止
def paragraph_2844 : Clause :=
  clause 2844 "7.1" "48b1ba1617ada361" [
    express .provider .effect .user [.«续费协议生效»] { alternatives := [.«选择接受续费», .«使用自动续费»] },
    express .provider .effect .user [.«续费协议终止»] { alternatives := [.«终止续费服务», .«注销会员资格»] }]

-- 终止 · 随时选择与终止后停止提供分开
def paragraph_2897 : Clause :=
  clause 2897 "7.2" "da1939d0b83d6da4" [
    express .user .power .provider [.«随时在设置中终止»] { required := [.«已开自动续费»] },
    express .provider .duty .user [.«停止提供续费服务»] { required := [.«终止续费服务»] }]

-- 执行 · 另列选择终止前已执行完毕的委托，保留按通知操作的提示
def paragraph_2951 : Clause :=
  clause 2951 "7.3" "67d703eb567e086c" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«选择终止前已委托指令», .«终止选择前已执行完毕»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«选择终止前已委托指令», .«终止选择前已执行完毕», .«该指令已扣款»] },
    express .user .liability .provider [.«旧指令扣费责任»] { required := [.«选择终止前已委托指令», .«终止选择前已执行完毕», .«该指令已扣款»] },
    express .user .advice .provider [.«按通知时点退订»] { required := [.«收到退订时间提示»] }]

-- 补偿 · 违约相对方须守约且依约定途径主张
def paragraph_3054 : Clause :=
  clause 3054 "8.1" "c83574449ba5ab0d" [
    express .user .claim .provider [.«依约获得补偿»] { required := [.«用户守约», .«平台违约»] },
    express .provider .claim .user [.«依约获得补偿»] { required := [.«平台守约», .«用户违约»] }]

-- 争议 · 协商不成方可向公司所在地有管辖权法院起诉
def paragraph_3089 : Clause :=
  clause 3089 "8.2" "366aa72663ad766f" [
    express .user .duty .provider [.«友好协商»] { required := [.«履约争议»] },
    express .provider .duty .user [.«友好协商»] { required := [.«履约争议»] },
    express .user .permission .provider [.«向公司所在地有管辖权法院起诉»] { required := [.«履约争议», .«协商不成»] },
    express .provider .permission .user [.«向公司所在地有管辖权法院起诉»] { required := [.«履约争议», .«协商不成»] },
    express .parties .effect .parties [.«适用中国法律»]]

-- 落款 · 单列公司名称，不独立变更首段合同主体
def paragraph_3201 : Clause :=
  clause 3201 "8.2@3201" "1cf4a4c93add19f3" [] (reason := "单列公司名称，不独立变更首段合同主体")

-- 日期 · 落款日期未说明是发布、修改或生效日
def paragraph_3214 : Clause :=
  clause 3214 "8.2@3214" "a0368362ee575f48" [] (reason := "落款日期未说明是发布、修改或生效日")

def agreement : Agreement where
  version := "baidu-yiyan-autorenewal-cn-dc60502f5b41a3a1"
  operator := "北京百度网讯科技有限公司及其关联公司"
  clauses := [
    paragraph_43, paragraph_381, paragraph_692, paragraph_889,
    paragraph_1073, paragraph_1221, paragraph_1282, paragraph_1459,
    paragraph_1575, paragraph_1751, paragraph_1868, paragraph_1926,
    paragraph_2088, paragraph_2213, paragraph_2285, paragraph_2341,
    paragraph_2431, paragraph_2554, paragraph_2593, paragraph_2673,
    paragraph_2718, paragraph_2776, paragraph_2844, paragraph_2897,
    paragraph_2951, paragraph_3054, paragraph_3089, paragraph_3201,
    paragraph_3214]

end Lean4Terms.Corporations.Baidu.Yiyan.CN.AutoRenewal.Observed20261215Hdc60502f
