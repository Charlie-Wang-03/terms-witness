import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 10.1 · 平台产品的权利基础
def art10_1 : Clause :=
  clause 8165 "10.1" "4e274645995e0c6f" [
    express .provider .effect .user [.«产品知识产权归平台», .«底层软件持权或获许可»]]

-- 10.2 · 用户内容的上游授权
def art10_2 : Clause :=
  clause 8286 "10.2" "73a303f914c57eed" [
    express .user .duty .provider [.«具有原创或合法授权»]
      { required := [.«发布», .«作品或内含组成部分»] },
    express .user .effect .provider [.«上传作品归用户或原作者»]
      { alternatives := [.«上传», .«发布»] }]

-- 10.3 · 上传发布和多层再授权
def art10_3 : Clause :=
  clause 8413 "10.3" "9030b6920638f02d" [
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品»,
        .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品»,
        .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«发布», .«作品或内含组成部分»] } (reading := .posted),
    express .provider .permission .user [.«全球免费使用», .«非独占使用», .«多层再许可», .«修改作品», .«复制作品»,
        .«翻译作品», .«汇编作品», .«网络传播», .«改编作品», .«制作衍生品», .«表演作品»,
        .«展示作品», .«跨端使用», .«开发全部或部分内容»]
      { required := [.«作品或内含组成部分»],
        alternatives := [.«上传», .«发布»] } (reading := .uploaded),
    express .provider .permission .user [.«宣传使用», .«推广使用», .«广告使用», .«营销使用», .«研究使用»,
        .«授权第三方使用»]
      { required := [.«已上传发布», .«与内容或平台相关»] },
    express .provider .permission .user [.«使用内含标记», .«复制内含标记», .«展示内含标记»]
      { required := [.«已上传发布», .«已植入素材», .«持有或获许使用素材»] }]

-- 10.4 · 维权代理和决策
def art10_4 : Clause :=
  clause 8795 "10.4" "6d8131e1a2f64c0d" [
    express .provider .power .user [.«自行维权», .«委托维权», .«监测侵权», .«发送维权函», .«诉讼»,
        .«仲裁», .«调解», .«和解», .«维权决策»]
      { required := [.«已上传发布», .«用户有知识产权», .«前款授权»] }]

-- 10.5 · 他人复用与投诉
def art10_5 : Clause :=
  clause 8914 "10.5" "5f856e27ec5caf68" [
    express .otherUser .possibility .user [.«复用创作», .«发布衍生内容», .«转发原作», .«复制作品», .«下载原作»]
      { required := [.«已上传发布», .«功能支持»] },
    express .provider .duty .user [.«要求他人尊重权益»]
      { required := [.«他人复用»] },
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«发现复用侵权»] }]

-- 10.6 · 技术支持与运营数据
def art10_6 : Clause :=
  clause 9095 "10.6" "dfab77c927213ed2" [
    express .provider .duty .user [.«技术支持»],
    express .provider .effect .user [.«运营数据权»]
      { required := [.«法律范围»] }]

-- 10.7 · 品牌标识使用
def art10_7 : Clause :=
  clause 9160 "10.7" "e670d3a0820a8002" [
    express .user .ban .provider [.«擅用标识»],
    express .user .ban .provider [.«展示标识», .«使用标识», .«注册商标», .«注册域名», .«声称有权处理标识»]
      { excluded := [.«事先书面同意»] },
    express .user .liability .provider [.«承担标识损害»]
      { required := [.«违规使用标识», .«造成损失»] }]

-- @9371 · 收益与纳税配合
def paragraph_9371 : Clause :=
  clause 9371 "@9371" "8d6175c61e002f36" [
    express .user .possibility .provider [.«缴税», .«申报»]
      { required := [.«取得收入»] },
    express .provider .possibility .user [.«收集涉税资料», .«使用涉税资料»]
      { required := [.«税务机关要求», .«代扣或代报»] },
    express .user .duty .provider [.«配合纳税»]
      { required := [.«税务机关要求», .«代扣或代报»] }]

-- 12.1 · 增减板块和服务
def art12_1 : Clause :=
  clause 9514 "12.1" "58ce9096d613115b" [
    express .provider .power .user [.«增加板块», .«减少板块», .«修改板块»]]

-- 12.2 · 子服务签约与期限
def art12_2 : Clause :=
  clause 9613 "12.2" "3e185dbf2c91840b" [
    express .user .permission .provider [.«开启单项服务», .«使用单项服务»],
    express .user .possibility .provider [.«另签单项条款»]
      { required := [.«使用专项»] },
    express .user .permission .provider [.«查明履约主体»]
      { required := [.«使用专项»] },
    express .provider .duty .user [.«提供规则查阅»]
      { required := [.«必要时»] },
    express .user .effect .provider [.«推定接受单项规则»]
      { required := [.«开始使用专项»] },
    express .user .effect .provider [.«期限止于停止提供»]
      { required := [.«开始使用专项»],
        alternatives := [.«未标期限», .«标永久», .«标无限期», .«标无限制»] }]
    (needs := ["所选单项服务协议"])

-- 12.3 · 外部产品及纠纷主体
def art12_3 : Clause :=
  clause 9866 "12.3" "5de08f4faadc7380" [
    express .user .possibility .provider [.«阅读第三方条款», .«接受第三方条款», .«遵守第三方协议»]
      { required := [.«使用第三方服务»] },
    express .user .duty .external [.«按第三方协议解决»]
      { required := [.«第三方争议或损失»] }]
    (needs := ["第三方服务协议"])

-- 12.4 · 第三方支付
def art12_4 : Clause :=
  clause 9979 "12.4" "022ecbe78749b555" [
    express .user .permission .provider [.«第三方支付», .«绑定银行卡支付»],
    express .provider .effect .user [.«支付由合格第三方提供»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«遵守支付方条款», .«遵守金融机构条款»]
      { required := [.«支付服务»] },
    express .user .duty .provider [.«阅读抖音支付条款», .«遵守抖音支付条款»]
      { required := [.«抖音支付»] },
    express .user .effect .external [.«与支付方确定条件»]
      { required := [.«支付服务»] }]
    (needs := ["支付方协议", "金融机构规则", "抖音支付协议"])

-- 12.5 · 具体服务的附加协议
def art12_5 : Clause :=
  clause 10196 "12.5" "a5d646c13b164bf2" [
    express .user .duty .provider [.«了解金融服务», .«阅读金融协议», .«同意金融协议»]
      { required := [.«使用金融服务»] }]
    (needs := ["金融协议"])

def rightsAndServices : List Clause := [
  art10_1, art10_2, art10_3, art10_4, art10_5,
  art10_6, art10_7, paragraph_9371, art12_1, art12_2,
  art12_3, art12_4, art12_5]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
