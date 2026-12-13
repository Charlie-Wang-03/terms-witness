import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 5.1 · 工具干扰
def art5_1 : Clause :=
  clause 5586 "5.1" "18849008a01e127c" [
    express .user .ban .provider [.«工具干扰», .«自动接入», .«自动收集», .«自动处理»]]

-- 5.2 · 危害系统安全
def art5_2 : Clause :=
  clause 5679 "5.2" "364d6d86473c5f0e" [
    express .user .ban .provider [.«危害系统安全», .«危害网络安全»]]

-- 5.2(1) · 非法侵入
def art5_2_1 : Clause :=
  clause 5738 "5.2(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰他人网络», .«窃取网络数据»]]
    (sources := [5679])

-- 5.2(2) · 提供危害网络工具
def art5_2_2 : Clause :=
  clause 5775 "5.2(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供危害网络工具»]]
    (sources := [5679])

-- 5.2(3) · 提供技术广告结算支持
def art5_2_3 : Clause :=
  clause 5828 "5.2(3)" "57996a4b04f7ff35" [
    express .user .ban .provider [.«提供技术广告结算支持»]
      { required := [.«明知危害网络安全»] }]
    (sources := [5679])

-- 5.2(4) · 使用未许可数据
def art5_2_4 : Clause :=
  clause 5871 "5.2(4)" "6b2c0792b4584730" [
    express .user .ban .provider [.«使用未许可数据», .«进入未许可服务器», .«进入未许可账号»]]
    (sources := [5679])

-- 5.2(5) · 删除存储信息
def art5_2_5 : Clause :=
  clause 5899 "5.2(5)" "44c7c8b5c5653c57" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«未许可进入系统»] }]
    (sources := [5679])

-- 5.2(6) · 尝试探查扫描测试弱点
def art5_2_6 : Clause :=
  clause 5939 "5.2(6)" "5fc3f040a105c850" [
    express .user .ban .provider [.«尝试探查扫描测试弱点», .«破坏网络安全»]
      { excluded := [.«授权»] }]
    (sources := [5679])

-- 5.2(7) · 企图干扰运行
def art5_2_7 : Clause :=
  clause 5983 "5.2(7)" "c1d7a6d77a8e5a84" [
    express .user .ban .provider [.«企图干扰运行», .«故意传播有害程序», .«干扰网络服务»]]
    (sources := [5679])

-- 5.2(8) · 伪造数据包名称
def art5_2_8 : Clause :=
  clause 6038 "5.2(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造数据包名称»]]
    (sources := [5679])

-- 5.2(9) · 逆向工程
def art5_2_9 : Clause :=
  clause 6061 "5.2(9)" "6f89c0fdc3d65fd8" [
    express .user .ban .provider [.«逆向工程», .«反汇编», .«编译», .«尝试发现源码»]]
    (sources := [5679])

-- 5.2(10) · 恶意注册
def art5_2_10 : Clause :=
  clause 6100 "5.2(10)" "86824e7b44a5900b" [
    express .user .ban .provider [.«恶意注册»]]
    (sources := [5679])

-- 5.2(11) · 其他可能危害网络安全行为
def art5_2_11 : Clause :=
  clause 6130 "5.2(11)" "165dceb3df03350e" [
    express .user .ban .provider [.«其他可能危害网络安全行为»]]
    (sources := [5679])

-- 5.3 · 书面许可例外与协助范围由各项继承
def art5_3 : Clause :=
  clause 6159 "5.3" "a52a02358fbc8f41" []
    (reason := "书面许可例外与协助范围由各项继承")

-- 5.3(1) · 不正当竞争利用
def art5_3_1 : Clause :=
  clause 6208 "5.3(1)" "96cebec86cb88a3e" [
    express .userOrThird .ban .provider [.«不正当竞争利用»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(2) · 擅改后站外展示
def art5_3_2 : Clause :=
  clause 6265 "5.3(2)" "b1dfbc345e8d48cf" [
    express .userOrThird .ban .provider [.«擅改后站外展示»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(3) · 技术篡改
def art5_3_3 : Clause :=
  clause 6310 "5.3(3)" "757f25373a2a9c63" [
    express .userOrThird .ban .provider [.«技术篡改», .«劫持», .«导流», .«遮挡», .«插入», .«弹窗»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(4) · 不当盗取
def art5_3_4 : Clause :=
  clause 6377 "5.3(4)" "06e8e065cbb52d9a" [
    express .userOrThird .ban .provider [.«不当盗取», .«不当监视», .«不当复制», .«不当传播», .«不当展示», .«不当镜像», .«不当上传», .«不当下载», .«不当使用»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(5) · 隐改标识使用
def art5_3_5 : Clause :=
  clause 6453 "5.3(5)" "b798ffd88b3d164b" [
    express .userOrThird .ban .provider [.«隐改标识使用», .«隐改标识传播»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(6) · 未授权获取后统计
def art5_3_6 : Clause :=
  clause 6497 "5.3(6)" "54f2a200418dfbc1" [
    express .userOrThird .ban .provider [.«未授权获取后统计»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(7) · 销售信息内容
def art5_3_7 : Clause :=
  clause 6546 "5.3(7)" "e27ef11be67dab7a" [
    express .userOrThird .ban .provider [.«销售信息内容», .«商业使用信息内容», .«向第三方提供», .«允许第三方使用»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(8) · 干扰内容数据
def art5_3_8 : Clause :=
  clause 6596 "5.3(8)" "0eda8a2a10f7bd31" [
    express .userOrThird .ban .provider [.«干扰内容数据»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.3(9) · 其他非法获取使用
def art5_3_9 : Clause :=
  clause 6635 "5.3(9)" "2566df62eb435433" [
    express .userOrThird .ban .provider [.«其他非法获取使用»]
      { excluded := [.«公司书面同意»] }
      (ways := [.direct, .assist])]
    (sources := [6159])

-- 5.4 · 无预警处置
def art5_4 : Clause :=
  clause 6661 "5.4" "63fe8f176336669a" [
    express .provider .power .user [.«无预警处置», .«终止服务», .«依法追责»]
      { alternatives := [.«合理认为违规或可能违规», .«不利影响内容», .«损害用户权益»] }]

def security : List Clause := [
    art5_1,
    art5_2,
    art5_2_1,
    art5_2_2,
    art5_2_3,
    art5_2_4,
    art5_2_5,
    art5_2_6,
    art5_2_7,
    art5_2_8,
    art5_2_9,
    art5_2_10,
    art5_2_11,
    art5_3,
    art5_3_1,
    art5_3_2,
    art5_3_3,
    art5_3_4,
    art5_3_5,
    art5_3_6,
    art5_3_7,
    art5_3_8,
    art5_3_9,
    art5_4]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
