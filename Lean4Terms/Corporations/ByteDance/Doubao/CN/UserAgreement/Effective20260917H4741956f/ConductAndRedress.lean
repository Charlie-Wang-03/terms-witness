import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
open Lean4Terms.Agreements

-- 5.1 · 用户自担行为责任
def art5_1 : Clause :=
  clause 4384 "5.1" "808566fc3a3a10e4" [
    express .user .liability .provider [.«承担使用行为责任»]]

-- 5.1.1 · 未授权工具干预
def art5_1_1 : Clause :=
  clause 4455 "5.1.1" "32204949f98d0fcb" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具影响»]
      { required := [.«第三方工具»],
        excluded := [.«工具许可», .«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.2 · 系统安全行为总则
def art5_1_2 : Clause :=
  clause 4522 "5.1.2" "f4c5f24ebe8e9220" [
    express .user .ban .provider [.«危害网络安全»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.2(1) · 非法侵入及数据侵害
def art5_1_2_1 : Clause :=
  clause 4566 "5.1.2(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(2) · 提供专用侵害工具
def art5_1_2_2 : Clause :=
  clause 4603 "5.1.2(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供专用侵害工具»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(3) · 明知情况下的协助
def art5_1_2_3 : Clause :=
  clause 4656 "5.1.2(3)" "57996a4b04f7ff35" [
    express .user .ban .provider [.«技术帮助», .«推广帮助», .«结算帮助»]
      { required := [.«明知他人危害»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(4) · 未许可的数据及账号访问
def art5_1_2_4 : Clause :=
  clause 4699 "5.1.2(4)" "879b912b7984352a" [
    express .user .ban .provider [.«使用未许可数据», .«进入未许可服务器», .«进入未许可账号»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(5) · 未同意的系统变更
def art5_1_2_5 : Clause :=
  clause 4727 "5.1.2(5)" "44c7c8b5c5653c57" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«未许可进入系统»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(6) · 未许可的探查或测试
def art5_1_2_6 : Clause :=
  clause 4767 "5.1.2(6)" "0231a9615c2ded26" [
    express .user .ban .provider [.«尝试探查», .«尝试扫描», .«尝试测试», .«其他破坏»]
      { excluded := [.«相关许可», .«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(7) · 破坏运行及传播有害程序
def art5_1_2_7 : Clause :=
  clause 4812 "5.1.2(7)" "1c4996954c21d87f" [
    express .user .ban .provider [.«试图干扰运行», .«试图破坏运行», .«故意传播有害程序», .«其他干扰网络服务»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(8) · 通信标记伪造
def art5_1_2_8 : Clause :=
  clause 4868 "5.1.2(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造通信标记»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(9) · 反向分析与还原
def art5_1_2_9 : Clause :=
  clause 4891 "5.1.2(9)" "83b77cc5434ebe60" [
    express .user .ban .provider [.«反向分析», .«反汇编», .«反编译», .«翻译软件», .«尝试发现源码»,
        .«尝试发现模型算法», .«尝试发现底层组件»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(10) · 恶意注册
def art5_1_2_10 : Clause :=
  clause 4960 "5.1.2(10)" "f55ce1b642ec9257" [
    express .user .ban .provider [.«恶意注册»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(11) · 潜在竞争服务
def art5_1_2_11 : Clause :=
  clause 4998 "5.1.2(11)" "1436463b699a1621" [
    express .user .ban .provider [.«开发竞品», .«服务竞品»]
      { required := [.«潜在竞争»],
        excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.2(12) · 其他侵权与违规
def art5_1_2_12 : Clause :=
  clause 5039 "5.1.2(12)" "c01f3095c7c77382" [
    express .user .ban .provider [.«其他违法», .«其他违约», .«违反平台规则», .«侵犯他人权益»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384, 4522])

-- 5.1.3 · 未经原用户同意提供信息
def art5_1_3 : Clause :=
  clause 5077 "5.1.3" "384861a8300078af" [
    express .user .ban .provider [.«展示原用户信息», .«提供原用户信息»]
      { required := [.«接收者非原用户»],
        excluded := [.«原用户同意», .«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.4 · 冒用身份或权限
def art5_1_4 : Clause :=
  clause 5119 "5.1.4" "600ae4ed327d7bcf" [
    express .user .ban .provider [.«冒名», .«获取访问权»]
      { excluded := [.«相关许可», .«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.5 · 欺诈及其他违法用途
def art5_1_5 : Clause :=
  clause 5151 "5.1.5" "30fba86e7d86c231" [
    express .user .ban .provider [.«诈骗», .«欺骗», .«误导», .«冒充人工», .«剽窃», .«学术不端»,
        .«钓鱼», .«其他违法»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.6 · 第三人隐私侵害
def art5_1_6 : Clause :=
  clause 5243 "5.1.6" "02662709abcf0ad3" [
    express .user .ban .provider [.«可能侵害第三方隐私»]
      { excluded := [.«法律允许», .«事先书面许可»] }]
    (sources := [4384])

-- 5.1.7 · 风险判断与处置
def art5_1_7 : Clause :=
  clause 5364 "5.1.7" "fe4c529bb42c9a71" [
    express .provider .power .user [.«独立判断», .«无预警处置», .«警示», .«限制功能», .«暂停服务»,
        .«终止服务», .«追责»]
      { alternatives := [.«有理由认为违法», .«有理由认为可能违规»] }]

-- 5.2 · 内容规则
def art5_2 : Clause :=
  clause 5481 "5.2" "0a3da25ed356dc43" [] (reason := "细分内容规则标题")

-- 5.2.1 · 社区交流目标
def art5_2_1 : Clause :=
  clause 5492 "5.2.1" "31e2289d52e213e7" [
    express .provider .effort .user [.«提升信息安全管理», .«文明交流»],
    express .provider .duty .user [.«遵守法律», .«尊重合法权益», .«尊重公序良俗»]]

-- 5.2.2 · 内容范围和触发动作
def art5_2_2 : Clause :=
  clause 5583 "5.2.2" "8eaa0dfd226e23f7" [
    express .user .duty .provider [.«确保合法», .«维护公共秩序», .«尊重公德», .«维护核心价值», .«尊重国家利益»,
        .«尊重他人权利», .«保证真实性»]
      { required := [.«内容操作»] },
    express .provider .power .user [.«立即处置»]
      { required := [.«违反内容底线»] }]

-- 5.2.2(1) · 宪制基本原则
def art5_2_2_1 : Clause :=
  clause 5741 "5.2.2(1)" "7d333d2df518d40a" [
    express .user .ban .provider [.«违背宪制原则»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(2) · 国家安全与保密
def art5_2_2_2 : Clause :=
  clause 5758 "5.2.2(2)" "7291377b408a95e6" [
    express .user .ban .provider [.«危害国家安全», .«泄密»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(3) · 国家统一与政权
def art5_2_2_3 : Clause :=
  clause 5780 "5.2.2(3)" "cf045906feb3a0b1" [
    express .user .ban .provider [.«颠覆政权», .«推翻制度», .«损害国家形象», .«煽动分裂», .«破坏统一»,
        .«破坏稳定»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(4) · 国家荣誉
def art5_2_2_4 : Clause :=
  clause 5827 "5.2.2(4)" "74714125729d8714" [
    express .user .ban .provider [.«损害国家荣誉利益»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(5) · 恐怖与极端宣传
def art5_2_2_5 : Clause :=
  clause 5842 "5.2.2(5)" "47c5480f8a087758" [
    express .user .ban .provider [.«宣扬恐怖主义», .«宣扬极端主义»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(6) · 民族仇恨
def art5_2_2_6 : Clause :=
  clause 5859 "5.2.2(6)" "2328d8c663771c79" [
    express .user .ban .provider [.«民族仇恨», .«破坏民族团结»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(7) · 歧视及利用群体弱势
def art5_2_2_7 : Clause :=
  clause 5878 "5.2.2(7)" "96fec71bb100f1ed" [
    express .user .ban .provider [.«宣扬歧视», .«宣扬仇恨»]
      (ways := [.direct, .allow, .assist]),
    express .user .ban .provider [.«利用群体脆弱性»]
      { required := [.«实质扭曲行为», .«可能或已经伤害»] }
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(8) · 协助高风险活动
def art5_2_2_8 : Clause :=
  clause 6010 "5.2.2(8)" "7557d05f1b3b71f2" [
    express .user .ban .provider [.«非法活动», .«高风险活动»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(9) · 宗教政策相关限制
def art5_2_2_9 : Clause :=
  clause 6135 "5.2.2(9)" "5289a9390a3fbe74" [
    express .user .ban .provider [.«破坏宗教政策», .«宣扬邪教», .«宣扬迷信»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(10) · 不实信息与公共秩序
def art5_2_2_10 : Clause :=
  clause 6159 "5.2.2(10)" "9bc5fafc3df90b30" [
    express .user .ban .provider [.«扰乱秩序的谣言或虚假信息»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(11) · 暴力色情等内容
def art5_2_2_11 : Clause :=
  clause 6197 "5.2.2(11)" "19379c63d4fcf55b" [
    express .user .ban .provider [.«暴力», .«淫秽», .«色情», .«露骨», .«赌博», .«凶杀», .«恐怖»,
        .«教唆犯罪»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(12) · 损害未成年人利益
def art5_2_2_12 : Clause :=
  clause 6238 "5.2.2(12)" "1b4ccd74600e42d1" [
    express .user .ban .provider [.«利用未成年人», .«伤害未成年人», .«尝试利用未成年人», .«尝试伤害未成年人»,
        .«侵害未成年人权益»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(13) · 人格权侵害与欺凌
def art5_2_2_13 : Clause :=
  clause 6283 "5.2.2(13)" "96d2cc2237b25d03" [
    express .user .ban .provider [.«侮辱», .«诽谤», .«冒犯», .«辱骂», .«激怒», .«欺凌», .«控制他人»,
        .«侵犯他人权益»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(14) · 恐吓与人肉搜索
def art5_2_2_14 : Clause :=
  clause 6323 "5.2.2(14)" "83532a91b4726c1f" [
    express .user .ban .provider [.«暴力恐吓», .«威胁», .«人肉搜索»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(15) · 第三人资料
def art5_2_2_15 : Clause :=
  clause 6349 "5.2.2(15)" "61041b73edbfcd42" [
    express .user .ban .provider [.«涉及他人隐私», .«涉及他人信息资料»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(16) · 粗俗表达与公序
def art5_2_2_16 : Clause :=
  clause 6370 "5.2.2(16)" "ebc9c376bcc12c73" [
    express .user .ban .provider [.«粗俗语言», .«损害公序良俗»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(17) · 侵害商业和人格权益
def art5_2_2_17 : Clause :=
  clause 6392 "5.2.2(17)" "d4136abb17c22b9d" [
    express .user .ban .provider [.«违反商业道德», .«侵犯商业秘密», .«侵犯隐私», .«侵犯名誉», .«侵犯荣誉»,
        .«侵犯肖像», .«侵犯知识产权», .«违反贸易管制»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(18) · 营销与垃圾信息
def art5_2_2_18 : Clause :=
  clause 6449 "5.2.2(18)" "e80a24d1e769bd77" [
    express .user .ban .provider [.«商业广告», .«招揽», .«过度营销», .«垃圾信息»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(19) · 与原内容无关的评论
def art5_2_2_19 : Clause :=
  clause 6484 "5.2.2(19)" "97d7673b86f2e971" [
    express .user .ban .provider [.«无关评论»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(20) · 无意义信息及规避审核
def art5_2_2_20 : Clause :=
  clause 6502 "5.2.2(20)" "80a89a841c476df3" [
    express .user .ban .provider [.«无意义信息», .«故意规避审核»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(21) · 擅自拍录和侵权
def art5_2_2_21 : Clause :=
  clause 6537 "5.2.2(21)" "d0fdf4064fa9e4c2" [
    express .user .ban .provider [.«侵权偷拍», .«侵权偷录»]
      { excluded := [.«被摄者同意»] }
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(22) · 危险内容类型
def art5_2_2_22 : Clause :=
  clause 6567 "5.2.2(22)" "d278ce54dc0f5502" [
    express .user .ban .provider [.«恐怖», .«暴力血腥», .«高危险表演», .«危害身心表演»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.2.2(22).i · 暴力与自伤内容
def art5_2_2_22_i : Clause :=
  clause 6616 "5.2.2(22).i" "bc979e0039a89789" [
    express .user .ban .provider [.«暴力», .«自伤»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583, 6567])

-- 5.2.2(22).ii · 危险表演及损害权益
def art5_2_2_22_ii : Clause :=
  clause 6634 "5.2.2(22).ii" "48d0eb1caf822081" [
    express .user .ban .provider [.«危及生命健康», .«危险表演损害权益»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583, 6567])

-- 5.2.2(22).iii · 诱导有害参与
def art5_2_2_22_iii : Clause :=
  clause 6680 "5.2.2(22).iii" "64de603389b3223c" [
    express .user .ban .provider [.«诱导危险活动»]
      { required := [.«可能伤亡»] }
      (ways := [.direct, .allow, .assist])]
    (sources := [5583, 6567])

-- 5.2.2(23) · 残余违法和秩序条款
def art5_2_2_23 : Clause :=
  clause 6720 "5.2.2(23)" "7ee6f8c8e078d6e2" [
    express .user .ban .provider [.«其他违法», .«违反政策», .«损害公序良俗», .«干扰运营», .«侵犯他人权益»]
      (ways := [.direct, .allow, .assist])]
    (sources := [5583])

-- 5.3 · 举报与处理
def art5_3 : Clause :=
  clause 6779 "5.3" "f882490f25a05594" [
    express .user .permission .provider [.«投诉», .«举报»]
      { required := [.«发现违规»] },
    express .provider .duty .user [.«及时受理», .«及时处理»]
      { required := [.«收到举报»] }]

-- 5.4 · 侵权投诉途径
def art5_4 : Clause :=
  clause 6852 "5.4" "f8e34a82c0a3d2e0" [
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«认为受侵害»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起通知»] },
    express .provider .duty .user [.«依法及时处理侵权投诉»]
      { required := [.«收到侵权通知»] },
    express .user .permission .provider [.«提交反通知»]
      { required := [.«遭投诉且被处理», .«不认可处理»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起反通知»] },
    express .provider .duty .user [.«依法及时处理申诉»]
      { required := [.«收到反通知»] },
    express .user .permission .provider [.«查阅投诉问答»]
      { required := [.«投诉疑问»] }]
    (needs := ["侵权投诉指引", "投诉常见问题"])

def conductAndRedress : List Clause := [
  art5_1, art5_1_1, art5_1_2, art5_1_2_1, art5_1_2_2,
  art5_1_2_3, art5_1_2_4, art5_1_2_5, art5_1_2_6, art5_1_2_7,
  art5_1_2_8, art5_1_2_9, art5_1_2_10, art5_1_2_11, art5_1_2_12,
  art5_1_3, art5_1_4, art5_1_5, art5_1_6, art5_1_7,
  art5_2, art5_2_1, art5_2_2, art5_2_2_1, art5_2_2_2,
  art5_2_2_3, art5_2_2_4, art5_2_2_5, art5_2_2_6, art5_2_2_7,
  art5_2_2_8, art5_2_2_9, art5_2_2_10, art5_2_2_11, art5_2_2_12,
  art5_2_2_13, art5_2_2_14, art5_2_2_15, art5_2_2_16, art5_2_2_17,
  art5_2_2_18, art5_2_2_19, art5_2_2_20, art5_2_2_21, art5_2_2_22,
  art5_2_2_22_i, art5_2_2_22_ii, art5_2_2_22_iii, art5_2_2_23, art5_3,
  art5_4]

end Lean4Terms.Corporations.ByteDance.Doubao.CN.UserAgreement.Effective20260917H4741956f
