import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 6.1 · 确保数据合法取得
def art6_1 : Clause :=
  clause 6454 "6.1" "3c0ad79795b4eb62" [
    express .user .duty .provider [.«确保数据合法取得», .«确保不侵权», .«遵守个人信息规则», .«遵守跨境规则»]
      { required := [.«处理客户数据»] },
    express .user .liability .provider [.«承担来源内容责任»]
      { required := [.«处理客户数据»] }]

-- 6.2 · 确保有权存储处理
def art6_2 : Clause :=
  clause 6666 "6.2" "a5ba418bdbcbfb35" [
    express .user .duty .provider [.«确保有权存储处理», .«确保合法», .«遵守第三方合同»]
      { required := [.«处理客户数据»] },
    express .user .ban .provider [.«非法目的使用数据»]]

-- 6.3 · 取得个人同意
def art6_3 : Clause :=
  clause 6763 "6.3" "4f2b94e1c7a762bb" [
    express .user .duty .provider [.«取得个人同意», .«具备传输授权»]
      { required := [.«客户数据含个人信息»] },
    express .provider .power .user [.«删除相关数据», .«暂停服务», .«冻结账号», .«注销账号»]
      { required := [.«授权不足», .«导致不当处理», .«合理判断»] },
    express .provider .disclaimer .user [.«采取措施责任»]
      { required := [.«授权不足», .«导致不当处理», .«合理判断»] }]

-- 6.4 · 删除客户数据
def art6_4 : Clause :=
  clause 6926 "6.4" "26b5df31a65a17cb" [
    express .user .permission .provider [.«删除客户数据», .«更改客户数据»],
    express .user .duty .provider [.«谨慎操作»]
      { required := [.«数据删除或更改»] },
    express .user .liability .provider [.«承担操作后果»]
      { required := [.«数据删除或更改»] },
    express .provider .noDuty .user [.«恢复数据»]
      { required := [.«数据删除或更改»] }]

-- 6.5 · 备份客户数据
def art6_5 : Clause :=
  clause 7046 "6.5" "7001739e8bf58931" [
    express .user .duty .provider [.«备份客户数据»]
      { required := [.«存有客户数据»] },
    express .provider .duty .user [.«依法备份»]
      { required := [.«特定服务», .«法定备份»] },
    express .provider .effect .user [.«责任限于法定或事先约定范围»]]

-- 6.6 · 任意使用客户数据
def art6_6 : Clause :=
  clause 7142 "6.6" "2d04f21a9c128c6a" [
    express .provider .ban .user [.«任意使用客户数据»]
      { excluded := [.«提供服务必需», .«客户授权»] },
    express .provider .duty .user [.«合理期限内删除或匿名化»]
      { required := [.«服务提供后»] }]

-- 6.7 · 收集或产生运营数据
def art6_7 : Clause :=
  clause 7238 "6.7" "15ba7816a15588d2" [
    express .provider .possibility .user [.«收集或产生运营数据»]
      { required := [.«提供服务»] },
    express .provider .permission .user [.«优化产品服务»]
      { required := [.«运营数据»] }]

-- 6.8 · 单独数据约定优先
def art6_8 : Clause :=
  clause 7347 "6.8" "196831554ced0726" [
    express .provider .priority .user [.«单独数据约定优先»]
      { required := [.«另签数据协议»] }
      (takesPriority := ["个人信息和数据保护承诺函", "数据委托处理协议"])]
    (needs := ["个人信息和数据保护承诺函", "数据委托处理协议"])

-- 7.1 · 权利归提供方或合法权利人
def art7_1 : Clause :=
  clause 7429 "7.1" "fb5ffaa920c7c9d3" [
    express .parties .effect .provider [.«权利归提供方或合法权利人»],
    express .parties .ban .provider [.«复制对方资料», .«传播对方资料», .«转让对方资料», .«展示对方资料», .«出售对方资料», .«许可他人使用资料»]
      { excluded := [.«权利人明示同意»] }]

-- 7.2 · 具有原权或合法授权
def art7_2 : Clause :=
  clause 7568 "7.2" "ff64638e0ca08f2f" [
    express .user .duty .provider [.«具有原权或合法授权», .«确保合法», .«确保不侵权»]
      { required := [.«处理客户内容»] },
    express .user .duty .provider [.«为平台抗辩», .«赔偿损失»]
      { required := [.«客户内容引发索赔»] }]

-- 7.3 · 为用户抗辩
def art7_3 : Clause :=
  clause 7786 "7.3" "b2330152c1085234" [
    express .provider .duty .user [.«为用户抗辩», .«赔偿损失»]
      { required := [.«服务直接侵权致损», .«已实付», .«依约使用», .«遭第三方索赔»],
        excluded := [.«通知后继续使用致损», .«外部修改导致», .«标准实施导致», .«组合导致»] },
    express .user .duty .provider [.«提供通知», .«必要协助»]
      { required := [.«抗辩中»] },
    express .user .ban .provider [.«单方和解»]
      { required := [.«抗辩中»] }]

-- 7.4 · 复制服务资料
def art7_4 : Clause :=
  clause 8105 "7.4" "7fe740af5ddc841b" [
    express .user .ban .provider [.«复制服务资料», .«模仿», .«修改», .«翻译», .«改编», .«出租», .«出售», .«转许可», .«网络传播», .«发布服务资料», .«转让服务资料», .«逆向工程», .«反汇编», .«反编译», .«尝试发现源码算法»]
      { excluded := [.«平台明示许可»] }]

-- 7.5 · 不含知识产权转让
def art7_5 : Clause :=
  clause 8290 "7.5" "5e641992cb5fdc9e" [
    express .provider .effect .user [.«不含知识产权转让», .«不含专利许可», .«未授权使用品牌»]
      { required := [.«购买服务»] }]

def dataAndRights : List Clause := [
    art6_1,
    art6_2,
    art6_3,
    art6_4,
    art6_5,
    art6_6,
    art6_7,
    art6_8,
    art7_1,
    art7_2,
    art7_3,
    art7_4,
    art7_5]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
