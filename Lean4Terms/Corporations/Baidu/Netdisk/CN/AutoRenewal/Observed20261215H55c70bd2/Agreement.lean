import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2

open Lean4Terms.Agreements

-- 接受 · 实际使用触发
def paragraph_48 : Clause :=
  clause 48 "@48" "f0f40dde4afd8c57" [
    express .user .effect .provider [.«视为同意»] { required := [.«使用自动续费»] }]

-- 总授权 · 仅限已开通者，绑定账户下期费用
def paragraph_329 : Clause :=
  clause 329 "2.1" "e26cafbd17f9d03c" [
    express .provider .permission .user [.«按总授权代扣下期费用»] { required := [.«已开自动续费», .«到期前后», .«约定扣款账户»] }]

-- 余额 · 不假设一定成功
def paragraph_592 : Clause :=
  clause 592 "2.2" "19ec56db2db609af" [
    express .user .duty .provider [.«确保可扣款»] { required := [.«已开自动续费»] },
    express .user .liability .provider [.«余额不足致续费失败»] { required := [.«余额不足致失败»] }]

-- 顺位 · 与会员协议冲突时另设反向优先
def paragraph_694 : Clause :=
  clause 694 "2.3" "ffc216671911891c" [
    express .provider .priority .user [.«续费规则优先»] { required := [.«同一事项冲突»] } (takesPriority := ["会员服务@BV"])] (needs := ["会员服务@BV", "网盘服务@BN"])

-- 使用范围 · 不涵盖非法剥离的服务
def paragraph_853 : Clause :=
  clause 853 "2.4" "cb521e4e7ce6833b" [
    express .user .ban .provider [.«非法剥离续费服务»]]

-- 到期扣费 · 以实际签约为准，显示可能延迟
def paragraph_985 : Clause :=
  clause 985 "3.1" "8ac3fcd668994014" [
    express .provider .duty .user [.«提前二十四小时划扣»] { required := [.«已开自动续费», .«本期应扣下一期费用»] },
    express .provider .duty .user [.«记录支付并延长会员期»] { required := [.«续费扣款成功»] },
    express .provider .possibility .user [.«显示延迟»] { required := [.«已开自动续费»] },
    express .provider .effect .user [.«进入续订扣款安排»] { required := [.«已开自动续费»], excluded := [.«至少提前二十四小时取消»] }]

-- 扣款差错 · 共同过错比例不明另作均摊
def paragraph_1146 : Clause :=
  clause 1146 "3.2" "b659c75bb60c9930" [
    express .provider .duty .user [.«配合查因»] { required := [.«扣费差错»] },
    express .user .duty .provider [.«配合查因»] { required := [.«扣费差错»] },
    express .provider .effect .user [.«双方均摊»] { required := [.«共同过错造成扣费损失», .«不能区分过错»] }]

-- 修改 · 页面公示与个别通知分开
def paragraph_1259 : Clause :=
  clause 1259 "3.3" "192d3791e11c891d" [
    express .provider .duty .user [.«公示或告知修改»] { required := [.«续费规则修改»] },
    express .provider .noDuty .user [.«个别通知»] { required := [.«续费规则修改»] },
    express .user .effect .provider [.«视为接受变更»] { required := [.«变更后继续使用»] }]

-- 通知 · 时间锚点为自动续费，非笼统到期
def paragraph_1421 : Clause :=
  clause 1421 "3.4" "f73b50b5aad5bb9c" [
    express .provider .duty .user [.«提前五日显著通知»] { required := [.«安排自动续费»] },
    express .user .effect .provider [.«视为同意尝试扣款»] { required := [.«已开自动续费», .«未按时取消»] },
    express .provider .duty .user [.«开通下一周期会员»] { required := [.«续费扣款成功»] }]

-- 调价 · 仅扣款时或此前
def paragraph_1547 : Clause :=
  clause 1547 "3.5" "f16d756f8b8faa42" [
    express .provider .effect .user [.«按现价»] { required := [.«扣款时或此前调价»] }]

-- 渠道授权 · 限安卓、电脑、网页及移动网页，日历日不等于固定小时
def paragraph_1607 : Clause :=
  clause 1607 "4.1" "8d367f27692606be" [
    express .provider .permission .user [.«渠道代扣下期费用»] { required := [.«列明渠道开通», .«约定扣款账户»], alternatives := [.«到期前一天», .«到期当天»] }]

-- 支付保障 · 包括同时订阅多个服务的资金需求
def paragraph_1761 : Clause :=
  clause 1761 "4.2" "b3f1088d81f7395c" [
    express .user .duty .provider [.«关注余额», .«确保余额充足»] { required := [.«已开自动续费»] },
    express .provider .effect .user [.«当期届满权益结束»] { required := [.«余额不足致失败»] }]

-- 展示 · 开通时依据页面，可差异化展示
def paragraph_1894 : Clause :=
  clause 1894 "4.3" "fc243fbc829e252a" [
    express .provider .effect .user [.«以开通页面为准»] { required := [.«开通续费»] },
    express .provider .power .user [.«差异展示购买方案»] { required := [.«列明运营事由»] }] (needs := ["开通页面"])

-- 有效期 · 平台另行指定除外
def paragraph_2009 : Clause :=
  clause 2009 "5.1" "1701520673e6da3b" [
    express .provider .effect .user [.«长期有效»] { required := [.«已开自动续费»], excluded := [.«另行指定»] }]

-- 默认支付 · 提前变更看第六节
def paragraph_2044 : Clause :=
  clause 2044 "5.2" "9d6b05f1f341f7a5" [
    express .provider .power .user [.«视为委托默认方式扣款»] { required := [.«已开自动续费»], excluded := [.«依约变更»] }]

-- 成功续费 · 开通下期自动续费服务和会员有效期分开
def paragraph_2134 : Clause :=
  clause 2134 "5.3" "3a8a0da90e77019e" [
    express .user .effect .provider [.«视为同意尝试扣款»] { required := [.«已开自动续费»], excluded := [.«选择取消»] },
    express .provider .duty .user [.«开通下期续费服务»] { required := [.«续费扣款成功»] },
    express .provider .effect .user [.«按现价»] { required := [.«扣款时或此前调价»] }]

-- 不退费 · 主张限按默认方式委托支付的费用
def paragraph_2255 : Clause :=
  clause 2255 "5.4" "223c415d84c50ccc" [
    express .provider .effect .user [.«已收费不退»] { required := [.«续费委托默认方式支付»] }]

-- 自主退订 · 选择不等于成功
def paragraph_2377 : Clause :=
  clause 2377 "6.1" "eebc2c85e4236488" [
    express .user .permission .provider [.«退订自动续费»] { required := [.«已开自动续费»] }]

-- 电脑端路径 · 列明路径不排除其他入口
def paragraph_2417 : Clause :=
  clause 2417 "6.1@2417" "dd3fcc3640216ef9" [
    express .user .permission .provider [.«官网取消续费»] { required := [.«电脑端», .«登录个人中心», .«已开自动续费»] }]

-- 成功取消 · 当期权利与到期后行为分开
def paragraph_2449 : Clause :=
  clause 2449 "6.2" "1e761d49dc9143f6" [
    express .provider .effect .user [.«保留已生效当期权益»] { required := [.«成功取消续费»] },
    express .provider .effect .user [.«到期后不续费»] { required := [.«成功取消续费»] }]

-- 旧指令 · 选择前委托与执行完毕不等同
def paragraph_2494 : Clause :=
  clause 2494 "6.3" "8caeb6094678b4c9" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«选择终止前已委托指令»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«选择终止前已委托指令», .«该指令已扣款»] }]

-- 协议期限 · 接受或使用起算，终止原因有二
def paragraph_2564 : Clause :=
  clause 2564 "7.1" "d2054875efc90be4" [
    express .provider .effect .user [.«续费协议生效»] { alternatives := [.«选择接受续费», .«使用自动续费»] },
    express .provider .effect .user [.«续费协议终止»] { alternatives := [.«终止续费服务», .«注销会员资格»] }]

-- 终止服务 · 账号设置是列明路径
def paragraph_2609 : Clause :=
  clause 2609 "7.2" "a0940e19c86bd939" [
    express .user .permission .provider [.«随时在设置中终止»] { required := [.«已开自动续费»] },
    express .provider .duty .user [.«停止自动续费»] { required := [.«终止续费服务»] }]

-- 指令保留 · 终止前委托的指令独立处理
def paragraph_2659 : Clause :=
  clause 2659 "7.3" "17cee1dc05733d62" [
    express .provider .effect .user [.«旧指令继续有效»] { required := [.«选择终止前已委托指令»] },
    express .provider .effect .user [.«已收费不退»] { required := [.«选择终止前已委托指令», .«该指令已扣款»] }]

-- 补偿 · 以用户为守约方建模
def paragraph_2735 : Clause :=
  clause 2735 "8.1" "c83574449ba5ab0d" [
    express .user .permission .provider [.«依约获得补偿»] { required := [.«平台违约», .«用户守约»] }]

-- 争议解决 · 协商不成后可诉
def paragraph_2770 : Clause :=
  clause 2770 "8.2" "fa9c119685ef1101" [
    express .user .permission .provider [.«向海淀法院起诉»] { required := [.«争议协商不成»] },
    express .provider .effect .user [.«适用中国法»]]

def agreement : Agreement where
  version := "baidu-netdisk-autorenewal-cn-55c70bd230db296b"
  operator := "北京度友科技有限公司及其关联公司"
  clauses := [
    paragraph_48, paragraph_329, paragraph_592, paragraph_694,
    paragraph_853, paragraph_985, paragraph_1146, paragraph_1259,
    paragraph_1421, paragraph_1547, paragraph_1607, paragraph_1761,
    paragraph_1894, paragraph_2009, paragraph_2044, paragraph_2134,
    paragraph_2255, paragraph_2377, paragraph_2417, paragraph_2449,
    paragraph_2494, paragraph_2564, paragraph_2609, paragraph_2659,
    paragraph_2735, paragraph_2770]

end Lean4Terms.Corporations.Baidu.Netdisk.CN.AutoRenewal.Observed20261215H55c70bd2
