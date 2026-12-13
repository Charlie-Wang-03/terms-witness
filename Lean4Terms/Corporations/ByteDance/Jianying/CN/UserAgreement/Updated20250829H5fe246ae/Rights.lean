import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 11.1 · 产品知识产权归平台
def art11_1 : Clause :=
  clause 10559 "11.1" "37f23cee43142593" [
    express .provider .effect .user [.«产品知识产权归平台», .«底层软件持权或获许可»]]

-- 11.2 · 具有原创或合法授权
def art11_2 : Clause :=
  clause 10680 "11.2" "a325236fe4e30a90" [
    express .user .duty .provider [.«具有原创或合法授权»]
      { required := [.«发布», .«作品或内含组成部分»] },
    express .user .effect .provider [.«上传作品归用户或原作者»]
      { alternatives := [.«上传», .«发布»] }]

-- 11.3 · 全球免费使用
def art11_3 : Clause :=
  clause 10807 "11.3" "a216162f5241b57b" [
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«发布», .«作品或内含组成部分»] } (reading := .posted),
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品», .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品», .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«作品或内含组成部分»],
        alternatives := [.«上传», .«发布»] } (reading := .uploaded),
    express .provider .permission .user [.«宣传使用», .«推广使用», .«广告使用», .«营销使用», .«研究使用», .«授权第三方使用»]
      { required := [.«已上传发布», .«与内容或平台相关»] },
    express .provider .permission .user [.«使用内含标记», .«复制内含标记», .«展示内含标记»]
      { required := [.«已上传发布», .«已植入素材», .«持有或获许使用素材»] }]

-- 11.4 · 自行维权
def art11_4 : Clause :=
  clause 11189 "11.4" "e9afb5fe7c00bbf1" [
    express .provider .power .user [.«自行维权», .«委托维权», .«监测侵权», .«发送维权函», .«诉讼», .«仲裁», .«调解», .«和解», .«维权决策»]
      { required := [.«已上传发布», .«用户有知识产权», .«前款授权»] }]
    (sources := [10807])

-- 11.5 · 创作使用
def art11_5 : Clause :=
  clause 11308 "11.5" "6daf6dd5fee32bb5" [
    express .otherUser .permission .user [.«创作使用», .«发布使用»]
      { required := [.«已上传发布», .«功能支持»] },
    express .otherUser .possibility .user [.«转发», .«复制», .«下载»]
      { required := [.«已上传发布», .«功能支持»] },
    express .provider .duty .user [.«要求其他用户不得侵权»],
    express .user .permission .provider [.«投诉»]
      { required := [.«发现侵权»] }]
    (needs := ["平台规则"])

-- 11.6 · 享有开发运营数据权益
def art11_6 : Clause :=
  clause 11489 "11.6" "4d8bec02f9870c6a" [
    express .provider .effect .user [.«享有开发运营数据权益»]
      { required := [.«法律允许»] }]

-- 11.7 · 展示平台标识
def art11_7 : Clause :=
  clause 11554 "11.7" "99daad2beb8a4acf" [
    express .user .ban .provider [.«展示平台标识», .«使用平台标识», .«注册商标域名», .«暗示关联关系»]
      { excluded := [.«公司事先书面同意»] },
    express .user .liability .provider [.«承担标识损失»]
      { required := [.«擅用标识致损»] }]

-- @11767 · 纳税申报
def paragraph_11767 : Clause :=
  clause 11767 "@11767" "1b0ddcb49b7a3aed" [
    express .user .possibility .provider [.«纳税申报»]
      { required := [.«获得收入或奖励»] },
    express .provider .possibility .user [.«收集使用涉税资料»]
      { required := [.«税务机关要求代办»] },
    express .user .duty .provider [.«配合纳税»]
      { required := [.«税务机关要求代办»] }]

-- 13.1 · 增减变更服务板块
def art13_1 : Clause :=
  clause 11910 "13.1" "f4df61bc4dadfdd2" [
    express .provider .power .user [.«增减变更服务板块»]]

-- 13.2 · 开启使用专项服务
def art13_2 : Clause :=
  clause 12009 "13.2" "916f9a635678fe88" [
    express .user .permission .provider [.«开启使用专项服务»],
    express .user .effect .provider [.«接受专项规则»]
      { required := [.«使用专项服务»] },
    express .provider .duty .user [.«提供专项规则»]
      { required := [.«必要时»] },
    express .user .effect .provider [.«期限至服务停止»]
      { alternatives := [.«未标期限», .«永久或无限制»] }]
    (needs := ["专项服务协议", "公示信息"])

-- 13.3 · 需遵守第三方协议
def art13_3 : Clause :=
  clause 12262 "13.3" "e804b32db9915a98" [
    express .user .possibility .provider [.«需遵守第三方协议»]
      { required := [.«使用第三方产品»] },
    express .user .duty .provider [.«与第三方解决»]
      { required := [.«第三方争议»] }]
    (needs := ["第三方协议"])

-- 13.4 · 第三方支付
def art13_4 : Clause :=
  clause 12375 "13.4" "5dfd1dc473ba8a12" [
    express .user .permission .provider [.«第三方支付»],
    express .user .effect .provider [.«受金融与支付规则约束»]
      { required := [.«第三方支付»] }]
    (needs := ["金融支付规则"])

-- 13.5 · 了解并同意金融服务协议
def art13_5 : Clause :=
  clause 12502 "13.5" "46703072ffd20d15" [
    express .user .duty .provider [.«了解并同意金融服务协议»]
      { required := [.«使用金融服务»] }]
    (needs := ["金融服务协议"])

def rights : List Clause := [
    art11_1,
    art11_2,
    art11_3,
    art11_4,
    art11_5,
    art11_6,
    art11_7,
    paragraph_11767,
    art13_1,
    art13_2,
    art13_3,
    art13_4,
    art13_5]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
