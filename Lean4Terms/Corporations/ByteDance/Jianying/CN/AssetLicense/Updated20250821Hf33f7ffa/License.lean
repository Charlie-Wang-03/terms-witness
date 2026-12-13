import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
open Lean4Terms.Agreements

-- 3.1 · 逐项取得使用许可
def art3_1 : Clause :=
  clause 1846 "3.1" "0ad8558c9f8d5390" [
    express .user .effect .provider [.«逐项取得使用许可»]
      { required := [.«含素材», .«创作剪辑»],
        alternatives := [.«导出», .«存储», .«发布», .«发表»] },
    express .user .duty .provider [.«遵守素材规则»]
      { required := [.«使用素材»] }]

-- 3.2 · 区分个人与商用素材
def art3_2 : Clause :=
  clause 1950 "3.2" "d8dc3e77a5207909" []
    (reason := "区分个人与商用素材")

-- 3.2.1 · 个人用途素材
def art3_2_1 : Clause :=
  clause 1977 "3.2.1" "ad3cd889218388c4" [
    express .user .effect .provider [.«个人用途素材»]
      { excluded := [.«特殊标记»] },
    express .user .permission .provider [.«个人使用素材»]
      { required := [.«大陆», .«合法使用», .«遵守平台规则», .«许可期内»],
        excluded := [.«特殊标记», .«特别说明», .«许可已撤销»] },
    express .user .ban .provider [.«商业使用素材»]
      { excluded := [.«特殊标记», .«特别说明»] },
    express .provider .power .user [.«撤销素材许可»]
      { excluded := [.«特殊标记», .«特别说明»] },
    express .user .effect .provider [.«非永久许可», .«非独占许可», .«不可转让许可»]
      { excluded := [.«特殊标记», .«特别说明»] }]
    (needs := ["素材页面"])

-- 3.2.1@2129 · 许可场景表头
def art3_2_1_2129 : Clause :=
  clause 2129 "3.2.1@2129" "5ce71743b936a31a" []
    (reason := "许可场景表头")

-- 3.2.1@2133 · 许可场景表头
def art3_2_1_2133 : Clause :=
  clause 2133 "3.2.1@2133" "e179516f31a73871" []
    (reason := "许可场景表头")

-- 3.2.1@2137 · 个人资料与分享分类
def art3_2_1_2137 : Clause :=
  clause 2137 "3.2.1@2137" "0a9207c720dc2212" []
    (reason := "个人资料与分享分类")

-- 3.2.1@2147 · 个人分享
def art3_2_1_2147 : Clause :=
  clause 2147 "3.2.1@2147" "456f18640f2f570b" [
    express .user .permission .provider [.«个人分享», .«设置个人资料»]
      { required := [.«个人用途许可有效»],
        excluded := [.«商事主体账号»] }]
    (sources := [1977])

-- 3.2.1@2232 · 私人装饰分类
def art3_2_1_2232 : Clause :=
  clause 2232 "3.2.1@2232" "a6aff020657fbc60" []
    (reason := "私人装饰分类")

-- 3.2.1@2239 · 私人设备欣赏
def art3_2_1_2239 : Clause :=
  clause 2239 "3.2.1@2239" "75e4df25b19d1ad4" [
    express .user .permission .provider [.«私人设备欣赏», .«家庭装饰»]
      { required := [.«个人用途许可有效»] }]
    (sources := [1977])

-- 3.2.2 · 商业用途素材
def art3_2_2 : Clause :=
  clause 2277 "3.2.2" "ae36c2febfbeb4b0" [
    express .user .effect .provider [.«商业用途素材»]
      { required := [.«特殊标记»] },
    express .user .permission .provider [.«个人使用素材», .«有限商用素材»]
      { required := [.«大陆», .«合法使用», .«遵守平台规则», .«特殊标记», .«许可期内»],
        excluded := [.«页面另定», .«会员另定», .«许可已撤销»] },
    express .provider .power .user [.«撤销素材许可»]
      { required := [.«特殊标记»],
        excluded := [.«页面另定», .«会员另定»] },
    express .user .effect .provider [.«非永久许可», .«不可转让许可», .«非独占许可»]
      { required := [.«特殊标记»],
        excluded := [.«页面另定», .«会员另定»] }]
    (sources := [1977])
    (needs := ["会员协议@F", "素材页面"])

-- 3.2.2@2486 · 许可场景表头
def art3_2_2_2486 : Clause :=
  clause 2486 "3.2.2@2486" "5ce71743b936a31a" []
    (reason := "许可场景表头")

-- 3.2.2@2490 · 许可场景表头
def art3_2_2_2490 : Clause :=
  clause 2490 "3.2.2@2490" "e179516f31a73871" []
    (reason := "许可场景表头")

-- 3.2.2@2494 · 媒体与企业账号分类
def art3_2_2_2494 : Clause :=
  clause 2494 "3.2.2@2494" "b356612f5f0fc389" []
    (reason := "媒体与企业账号分类")

-- 3.2.2@2507 · 媒体账号发布
def art3_2_2_2507 : Clause :=
  clause 2507 "3.2.2@2507" "60e003eb27f6f98f" [
    express .user .permission .provider [.«媒体账号发布», .«设置媒体资料»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2549 · 直播分类
def art3_2_2_2549 : Clause :=
  clause 2549 "3.2.2@2549" "9e0da96e2c15cdb4" []
    (reason := "直播分类")

-- 3.2.2@2553 · 在线直播
def art3_2_2_2553 : Clause :=
  clause 2553 "3.2.2@2553" "0509a0d5fe36aa0e" [
    express .user .permission .provider [.«在线直播»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2561 · 电商分类
def art3_2_2_2561 : Clause :=
  clause 2561 "3.2.2@2561" "091669efe7314bb6" []
    (reason := "电商分类")

-- 3.2.2@2567 · 商品详情
def art3_2_2_2567 : Clause :=
  clause 2567 "3.2.2@2567" "e5eba965d24b6c59" [
    express .user .permission .provider [.«商品详情», .«促销广告», .«店铺装饰»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2591 · 产品设计分类
def art3_2_2_2591 : Clause :=
  clause 2591 "3.2.2@2591" "daca98ee971273ca" []
    (reason := "产品设计分类")

-- 3.2.2@2597 · 数字产品界面设计
def art3_2_2_2597 : Clause :=
  clause 2597 "3.2.2@2597" "2ea98827f4a77ee4" [
    express .user .permission .provider [.«数字产品界面设计», .«交互设计»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2621 · 线上广告分类
def art3_2_2_2621 : Clause :=
  clause 2621 "3.2.2@2621" "011a0cfc7edb92ef" []
    (reason := "线上广告分类")

-- 3.2.2@2625 · 在线广告
def art3_2_2_2625 : Clause :=
  clause 2625 "3.2.2@2625" "ecc923cd6b5d5e4d" [
    express .user .permission .provider [.«在线广告», .«品牌宣传册»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2645 · 企业宣传分类
def art3_2_2_2645 : Clause :=
  clause 2645 "3.2.2@2645" "e36bd0b7e0a6cc17" []
    (reason := "企业宣传分类")

-- 3.2.2@2655 · 品牌发布会
def art3_2_2_2655 : Clause :=
  clause 2655 "3.2.2@2655" "327b4cc947cfc68e" [
    express .organization .permission .provider [.«品牌发布会», .«展会展示», .«企业宣传», .«企业培训»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2678 · 虚拟人分类
def art3_2_2_2678 : Clause :=
  clause 2678 "3.2.2@2678" "b901660d9e331c36" []
    (reason := "虚拟人分类")

-- 3.2.2@2681 · 数字人直播
def art3_2_2_2681 : Clause :=
  clause 2681 "3.2.2@2681" "3c39f7c75d262972" [
    express .user .permission .provider [.«数字人直播», .«数字人视频»]
      { required := [.«商用素材许可有效»] }]
    (sources := [2277])

-- 3.2.2@2694 · 非营利机构分类
def art3_2_2_2694 : Clause :=
  clause 2694 "3.2.2@2694" "50f6ff51fecd34e1" []
    (reason := "非营利机构分类")

-- 3.2.2@2700 · 公益项目推广
def art3_2_2_2700 : Clause :=
  clause 2700 "3.2.2@2700" "a3736a74dde720c6" [
    express .organization .permission .provider [.«公益项目推广», .«组织培训»]
      { required := [.«非营利主体», .«商用素材许可有效»] }]
    (sources := [2277])

-- 3.3 · 遵守页面授权限制
def art3_3 : Clause :=
  clause 2741 "3.3" "219c977168be8682" [
    express .user .duty .provider [.«遵守页面授权限制»]
      { required := [.«特殊限制»] }]
    (needs := ["素材页面"])

-- 3.4 · 单独下载素材
def art3_4 : Clause :=
  clause 2826 "3.4" "3631e39969d74e79" [
    express .user .ban .provider [.«单独下载素材», .«单独转售素材», .«单独分发素材», .«许可他人单独复制素材», .«许可他人单独下载素材», .«许可他人单独使用素材», .«许可他人单独分发素材»],
    express .provider .disclaimer .user [.«修改后仍有许可»]
      { required := [.«站外编辑»] }]

-- 3.5 · 商业使用作品
def art3_5 : Clause :=
  clause 2964 "3.5" "f4c40a36c11326ee" [
    express .user .ban .provider [.«商业使用作品»]
      { required := [.«混用个人及商业素材»] },
    express .user .duty .provider [.«仅限个人使用»]
      { required := [.«混用个人及商业素材»] },
    express .user .duty .provider [.«取素材许可交集»]
      { alternatives := [.«特殊限制», .«不同商用范围»] }]

-- 3.6 · 遵守素材期限
def art3_6 : Clause :=
  clause 3141 "3.6" "96ff89f3faf817b4" [
    express .user .duty .provider [.«遵守素材期限»]
      { required := [.«使用素材»] },
    express .user .duty .provider [.«核查可用性»]
      { required := [.«未导出未发布草稿», .«发布时»] },
    express .user .duty .provider [.«立即停止使用»]
      { required := [.«未导出未发布草稿», .«发布时»],
        alternatives := [.«发现更改», .«发现下架»] },
    express .user .liability .provider [.«承担未停止后果»]
      { required := [.«发现失效», .«未停止», .«因此受损»] }]
    (needs := ["素材页面", "会员协议@F"])

-- 3.7 · 另取授权
def art3_7 : Clause :=
  clause 3455 "3.7" "681e3838fb2877e2" [
    express .user .duty .provider [.«另取授权»]
      { alternatives := [.«超出许可用途», .«超过许可期限»] },
    express .user .duty .provider [.«自行处理索赔»]
      { required := [.«违反许可», .«遭索赔»] },
    express .user .liability .provider [.«承担索赔责任»]
      { required := [.«违反许可», .«遭索赔»] },
    express .user .duty .provider [.«为平台抗辩», .«全额赔偿损失»]
      { required := [.«涉嫌违反许可», .«平台遭索赔»] }]

-- 4.1 · 访问第三方素材
def art4_1 : Clause :=
  clause 3644 "4.1" "9b96ebeff6d3d39f" [
    express .user .permission .provider [.«访问第三方素材»],
    express .provider .effect .user [.«不控制第三方素材»],
    express .provider .disclaimer .user [.«第三方素材可用»],
    express .user .duty .provider [.«联系第三方解决»]
      { required := [.«第三方素材损失»] },
    express .provider .duty .user [.«必要协助»]
      { required := [.«第三方素材损失», .«法律范围»] },
    express .user .liability .provider [.«承担互动责任»]
      { required := [.«第三方互动»] }]

-- 4.2 · 未授予标记肖像等权利
def art4_2 : Clause :=
  clause 3882 "4.2" "7ff77484ac41ec28" [
    express .provider .effect .user [.«未授予标记肖像等权利»]
      { required := [.«免费第三方素材»] },
    express .provider .disclaimer .user [.«第三方元素可用»]
      { required := [.«免费第三方素材»] },
    express .user .duty .provider [.«核实授权需求»]
      { required := [.«免费第三方素材»] },
    express .user .duty .provider [.«另取授权»]
      { required := [.«免费第三方素材», .«需要额外授权»] }]

def license : List Clause := [
    art3_1,
    art3_2,
    art3_2_1,
    art3_2_1_2129,
    art3_2_1_2133,
    art3_2_1_2137,
    art3_2_1_2147,
    art3_2_1_2232,
    art3_2_1_2239,
    art3_2_2,
    art3_2_2_2486,
    art3_2_2_2490,
    art3_2_2_2494,
    art3_2_2_2507,
    art3_2_2_2549,
    art3_2_2_2553,
    art3_2_2_2561,
    art3_2_2_2567,
    art3_2_2_2591,
    art3_2_2_2597,
    art3_2_2_2621,
    art3_2_2_2625,
    art3_2_2_2645,
    art3_2_2_2655,
    art3_2_2_2678,
    art3_2_2_2681,
    art3_2_2_2694,
    art3_2_2_2700,
    art3_3,
    art3_4,
    art3_5,
    art3_6,
    art3_7,
    art4_1,
    art4_2]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
