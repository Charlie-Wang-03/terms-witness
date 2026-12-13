import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
open Lean4Terms.Agreements

-- 3.1 · 实施禁止行为
def art3_1 : Clause :=
  clause 6589 "3.1" "885fdad5b31d56d0" [
    express .user .ban .provider [.«实施禁止行为», .«提供便利»]
      { alternatives := [.«访问官网», .«使用服务», .«允许他人使用»] }]

-- 3.1(1) · 影响正常运行
def art3_1_1 : Clause :=
  clause 6636 "3.1(1)" "ef90e85786521686" [
    express .user .ban .provider [.«影响正常运行»]]
    (sources := [6589])

-- 3.1(1).a · 未授权工具干扰
def art3_1_1_a : Clause :=
  clause 6676 "3.1(1).a" "381dd6cd6decd56e" [
    express .user .ban .provider [.«未授权工具干扰»]]
    (sources := [6589, 6636])

-- 3.1(1).b · 未授权接取
def art3_1_1_b : Clause :=
  clause 6802 "3.1(1).b" "c60d00b7a46a825c" [
    express .user .ban .provider [.«未授权接取», .«盗用», .«干扰», .«监测»]]
    (sources := [6589, 6636])

-- 3.1(1).c · 擅改配置
def art3_1_1_c : Clause :=
  clause 6857 "3.1(1).c" "f1c120e74f90cdf2" [
    express .user .ban .provider [.«擅改配置», .«破坏系统安全»]]
    (sources := [6589, 6636])

-- 3.1(1).d · 复制服务
def art3_1_1_d : Clause :=
  clause 6895 "3.1(1).d" "fc35f992facbf536" [
    express .user .ban .provider [.«复制服务», .«模仿», .«修改», .«翻译», .«改编», .«出借», .«出售», .«转许可», .«网络传播», .«发布服务», .«转让服务», .«逆向工程», .«反汇编», .«编译», .«尝试发现源码»]]
    (sources := [6589, 6636])

-- 3.1(1).e · 恶意注册
def art3_1_1_e : Clause :=
  clause 6982 "3.1(1).e" "b16c5964b6d41a4c" [
    express .user .ban .provider [.«恶意注册»]]
    (sources := [6589, 6636])

-- 3.1(2) · 访问目的限制引导
def art3_1_2 : Clause :=
  clause 7009 "3.1(2)" "147906d3cca1c523" []
    (reason := "访问目的限制引导")

-- 3.1(2).a · 竞争性访问
def art3_1_2_a : Clause :=
  clause 7027 "3.1(2).a" "71990a2a781dd9ab" [
    express .user .ban .provider [.«竞争性访问»]]
    (sources := [6589])

-- 3.1(2).b · 为复制功能访问
def art3_1_2_b : Clause :=
  clause 7045 "3.1(2).b" "8ea669a98bc1f20a" [
    express .user .ban .provider [.«为复制功能访问»]]
    (sources := [6589])

-- 3.1(2).c · 为执行或披露测试访问
def art3_1_2_c : Clause :=
  clause 7066 "3.1(2).c" "bfd4ebaf0c21d93e" [
    express .user .ban .provider [.«为执行或披露测试访问»]]
    (sources := [6589])

-- 3.1(3) · 危害网络安全
def art3_1_3 : Clause :=
  clause 7095 "3.1(3)" "e3c0aaf98b071bae" [
    express .user .ban .provider [.«危害网络安全», .«破坏网络秩序»]]
    (sources := [6589])

-- 3.1(3).a · 非法侵入
def art3_1_3_a : Clause :=
  clause 7147 "3.1(3).a" "2ec32d51e3aba13e" [
    express .user .ban .provider [.«非法侵入», .«干扰他人网络», .«窃取网络数据»]]
    (sources := [6589, 7095])

-- 3.1(3).b · 制作危害网络工具
def art3_1_3_b : Clause :=
  clause 7181 "3.1(3).b" "b640356efd6af084" [
    express .user .ban .provider [.«制作危害网络工具», .«传播危害网络工具»]]
    (sources := [6589, 7095])

-- 3.1(3).c · 提供技术广告结算支持
def art3_1_3_c : Clause :=
  clause 7238 "3.1(3).c" "c83117dd4465e7ea" [
    express .user .ban .provider [.«提供技术广告结算支持»]
      { required := [.«明知危害网络安全»] }]
    (sources := [6589, 7095])

-- 3.1(3).d · 使用未许可数据
def art3_1_3_d : Clause :=
  clause 7281 "3.1(3).d" "c5559111347869d1" [
    express .user .ban .provider [.«使用未许可数据», .«进入未许可服务器», .«进入未许可账号»]]
    (sources := [6589, 7095])

-- 3.1(3).e · 删除存储信息
def art3_1_3_e : Clause :=
  clause 7309 "3.1(3).e" "d9bc69e0afe51731" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息», .«存储信息»]
      { required := [.«未许可进入系统»] }]
    (sources := [6589, 7095])

-- 3.1(3).f · 尝试探查扫描测试弱点
def art3_1_3_f : Clause :=
  clause 7350 "3.1(3).f" "d93fd18a30149e2c" [
    express .user .ban .provider [.«尝试探查扫描测试弱点»]
      { excluded := [.«授权»] }]
    (sources := [6589, 7095])

-- 3.1(3).g · 传送有害程序
def art3_1_3_g : Clause :=
  clause 7380 "3.1(3).g" "edac1e32f307008b" [
    express .user .ban .provider [.«传送有害程序», .«上传有害程序», .«储存有害程序», .«传播有害程序», .«干扰网络服务»]]
    (sources := [6589, 7095])

-- 3.1(3).h · 伪造数据包名称
def art3_1_3_h : Clause :=
  clause 7516 "3.1(3).h" "7e4c8047c15b402a" [
    express .user .ban .provider [.«伪造数据包名称»]]
    (sources := [6589, 7095])

-- 3.1(4) · 违反法律
def art3_1_4 : Clause :=
  clause 7539 "3.1(4)" "c5e6dc2bf62d582c" [
    express .user .ban .provider [.«违反法律», .«违反协议», .«违反官网规则», .«侵犯他人权益»]]
    (sources := [6589])

-- 3.1(4).a · 欺诈
def art3_1_4_a : Clause :=
  clause 7574 "3.1(4).a" "02b71175573de5ab" [
    express .user .ban .provider [.«欺诈», .«误导», .«侵害知识产权», .«篡改权利声明», .«破坏技术措施»]]
    (sources := [6589, 7539])

-- 3.1(4).b · 经营引发频繁攻击殃及他人
def art3_1_4_b : Clause :=
  clause 7682 "3.1(4).b" "bfdaadc421878eb0" [
    express .user .ban .provider [.«经营引发频繁攻击殃及他人»]
      { alternatives := [.«未及时更正», .«未依要求消除影响»] }]
    (sources := [6589, 7539])

-- 3.1(5) · 访问官网
def art3_1_5 : Clause :=
  clause 7790 "3.1(5)" "5cd98766a406420d" [
    express .user .ban .provider [.«访问官网», .«试图访问官网»]
      { excluded := [.«适当授权»] }]
    (sources := [6589])

-- 3.1(6) · 其他有害不当行为
def art3_1_6 : Clause :=
  clause 7825 "3.1(6)" "0b9e5017f49f0d99" [
    express .user .ban .provider [.«其他有害不当行为»]]
    (sources := [6589])

-- 3.2 · 确保合法
def art3_2 : Clause :=
  clause 7841 "3.2" "711657b81d46e70f" [
    express .user .duty .provider [.«确保合法», .«确保合规»]
      { required := [.«制作内容»] },
    express .user .liability .provider [.«承担合法准确完整可靠责任»]
      { required := [.«制作内容»] }]

-- 3.2(1) · 制作反宪法信息
def art3_2_1 : Clause :=
  clause 7971 "3.2(1)" "8c70846dbd83b8bc" [
    express .user .ban .provider [.«制作反宪法信息»]]
    (sources := [7841])

-- 3.2(2) · 制作危害国家安全信息
def art3_2_2 : Clause :=
  clause 7989 "3.2(2)" "424e88ad177c21ea" [
    express .user .ban .provider [.«制作危害国家安全信息»]]
    (sources := [7841])

-- 3.2(3) · 制作损害国家荣誉利益信息
def art3_2_3 : Clause :=
  clause 8024 "3.2(3)" "2844a4176635bf18" [
    express .user .ban .provider [.«制作损害国家荣誉利益信息»]]
    (sources := [7841])

-- 3.2(4) · 制作侵害英烈信息
def art3_2_4 : Clause :=
  clause 8040 "3.2(4)" "4bf3105bde7c947b" [
    express .user .ban .provider [.«制作侵害英烈信息»]]
    (sources := [7841])

-- 3.2(5) · 制作恐怖极端信息
def art3_2_5 : Clause :=
  clause 8098 "3.2(5)" "33658a9a18f0d2f3" [
    express .user .ban .provider [.«制作恐怖极端信息»]]
    (sources := [7841])

-- 3.2(6) · 制作民族仇恨歧视信息
def art3_2_6 : Clause :=
  clause 8133 "3.2(6)" "be42b9ca61fc74dd" [
    express .user .ban .provider [.«制作民族仇恨歧视信息»]]
    (sources := [7841])

-- 3.2(7) · 制作地域歧视仇恨信息
def art3_2_7 : Clause :=
  clause 8158 "3.2(7)" "e67ae62c57ae1e16" [
    express .user .ban .provider [.«制作地域歧视仇恨信息»]]
    (sources := [7841])

-- 3.2(8) · 制作破坏宗教政策信息
def art3_2_8 : Clause :=
  clause 8176 "3.2(8)" "b2988f0b093dd5ed" [
    express .user .ban .provider [.«制作破坏宗教政策信息»]]
    (sources := [7841])

-- 3.2(9) · 制作扰乱秩序谣言
def art3_2_9 : Clause :=
  clause 8199 "3.2(9)" "ef8ed3fbee65be20" [
    express .user .ban .provider [.«制作扰乱秩序谣言»]]
    (sources := [7841])

-- 3.2(10) · 制作淫秽赌博暴力教唆信息
def art3_2_10 : Clause :=
  clause 8237 "3.2(10)" "5243364823aa6d2c" [
    express .user .ban .provider [.«制作淫秽赌博暴力教唆信息»]]
    (sources := [7841])

-- 3.2(11) · 制作危害网络国家安全信息
def art3_2_11 : Clause :=
  clause 8273 "3.2(11)" "7652a569a1466961" [
    express .user .ban .provider [.«制作危害网络国家安全信息»]]
    (sources := [7841])

-- 3.2(12) · 制作侮辱诽谤侵权信息
def art3_2_12 : Clause :=
  clause 8306 "3.2(12)" "2dc89d0ad31db2b9" [
    express .user .ban .provider [.«制作侮辱诽谤侵权信息»]]
    (sources := [7841])

-- 3.2(13) · 制作恐吓人肉搜索信息
def art3_2_13 : Clause :=
  clause 8339 "3.2(13)" "6159ef5ef35d2246" [
    express .user .ban .provider [.«制作恐吓人肉搜索信息»]]
    (sources := [7841])

-- 3.2(14) · 制作污言秽语
def art3_2_14 : Clause :=
  clause 8366 "3.2(14)" "c313ad0c76d2ec82" [
    express .user .ban .provider [.«制作污言秽语»]]
    (sources := [7841])

-- 3.2(15) · 制作侵权信息
def art3_2_15 : Clause :=
  clause 8389 "3.2(15)" "6a30cf3ed1bfabe3" [
    express .user .ban .provider [.«制作侵权信息»]]
    (sources := [7841])

-- 3.2(16) · 制作过度营销垃圾信息
def art3_2_16 : Clause :=
  clause 8424 "3.2(16)" "2ea7722adbbb0f22" [
    express .user .ban .provider [.«制作过度营销垃圾信息»]]
    (sources := [7841])

-- 3.2(17) · 制作侵害未成年人信息
def art3_2_17 : Clause :=
  clause 8442 "3.2(17)" "ea3f41d74df883d1" [
    express .user .ban .provider [.«制作侵害未成年人信息»]]
    (sources := [7841])

-- 3.2(18) · 制作其他违法违规干扰侵权信息
def art3_2_18 : Clause :=
  clause 8472 "3.2(18)" "04bb8742a79b4209" [
    express .user .ban .provider [.«制作其他违法违规干扰侵权信息»]]
    (sources := [7841])

-- 3.3 · 损害平台及关联方权益
def art3_3 : Clause :=
  clause 8531 "3.3" "cdd2b64e2f77a7e5" [
    express .user .ban .provider [.«损害平台及关联方权益», .«给平台及关联方造成风险»]]

-- 3.4 · 遵守大陆规范
def art3_4 : Clause :=
  clause 8630 "3.4" "c67c99361450fbba" [
    express .user .duty .provider [.«遵守大陆规范», .«遵守当地规范»]
      { alternatives := [.«大陆以外使用», .«采购境外资源»] }]

-- 3.5 · 遵守安全规则
def art3_5 : Clause :=
  clause 8748 "3.5" "64d55d2f556376a9" [
    express .user .duty .provider [.«遵守安全规则»],
    express .provider .power .user [.«暂停服务», .«限期改正», .«违规处罚», .«单方终止合作»]
      { alternatives := [.«违反安全规则», .«违反承诺保证»] },
    express .provider .disclaimer .user [.«违规终止责任»]
      { required := [.«违规终止»] }]
    (needs := ["安全规则"])

def restrictions : List Clause := [
    art3_1,
    art3_1_1,
    art3_1_1_a,
    art3_1_1_b,
    art3_1_1_c,
    art3_1_1_d,
    art3_1_1_e,
    art3_1_2,
    art3_1_2_a,
    art3_1_2_b,
    art3_1_2_c,
    art3_1_3,
    art3_1_3_a,
    art3_1_3_b,
    art3_1_3_c,
    art3_1_3_d,
    art3_1_3_e,
    art3_1_3_f,
    art3_1_3_g,
    art3_1_3_h,
    art3_1_4,
    art3_1_4_a,
    art3_1_4_b,
    art3_1_5,
    art3_1_6,
    art3_2,
    art3_2_1,
    art3_2_2,
    art3_2_3,
    art3_2_4,
    art3_2_5,
    art3_2_6,
    art3_2_7,
    art3_2_8,
    art3_2_9,
    art3_2_10,
    art3_2_11,
    art3_2_12,
    art3_2_13,
    art3_2_14,
    art3_2_15,
    art3_2_16,
    art3_2_17,
    art3_2_18,
    art3_3,
    art3_4,
    art3_5]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.Terms.Effective20261203Ha1335441
