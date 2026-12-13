import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- 7.1 · 投诉
def art7_1 : Clause :=
  clause 8976 "7.1" "b453a605402adcc5" [
    express .user .permission .provider [.«投诉», .«举报»]
      { required := [.«发现违规»] },
    express .provider .duty .user [.«受理并及时处理»]
      { required := [.«收到举报»] }]
    (needs := ["投诉举报制度"])

-- 7.2 · 发起侵权通知
def art7_2 : Clause :=
  clause 9073 "7.2" "85b15994b57e77be" [
    express .user .permission .provider [.«发起侵权通知»]
      { required := [.«发现侵权»] },
    express .user .duty .provider [.«提交权利证据»]
      { required := [.«发起通知»] },
    express .provider .duty .user [.«依法及时处理侵权投诉»]
      { required := [.«收到侵权通知»] },
    express .user .duty .provider [.«提交反通知», .«提交权利证据»]
      { required := [.«遭投诉且被处理», .«不认可处理»] },
    express .provider .duty .user [.«依法及时处理申诉»]
      { required := [.«收到反通知»] }]
    (needs := ["侵权投诉指引"])

-- 8.1 · 警示
def art8_1 : Clause :=
  clause 9329 "8.1" "e99c5b14866d29a7" [
    express .provider .power .user [.«警示», .«拒绝发布», .«停止传输», .«删除内容», .«短期禁发», .«限制账号功能», .«终止服务», .«永久关闭账号»]
      { required := [.«违反协议»] },
    express .user .liability .provider [.«承担处置损失»]
      { required := [.«违规处置致损»] },
    express .provider .power .user [.«不恢复»]
      { alternatives := [.«已删除内容», .«已删除用户信息»] }]

-- 8.2 · 限制参与
def art8_2 : Clause :=
  clause 9520 "8.2" "d063c049cca9e7e2" [
    express .provider .power .user [.«限制参与», .«取消资格», .«取消或撤回奖励»]
      { required := [.«参与活动作弊»] },
    express .provider .power .user [.«要求返还奖品或等值现金»]
      { required := [.«参与活动作弊», .«已领奖»] }]

-- 8.3 · 公告处理结果
def art8_3 : Clause :=
  clause 9608 "8.3" "eaa390ac50f13a66" [
    express .provider .power .user [.«公告处理结果», .«决定恢复账号»],
    express .provider .duty .user [.«保存记录»]
      { required := [.«涉嫌违法犯罪»] },
    express .provider .power .user [.«报告主管部门», .«配合调查»]
      { required := [.«涉嫌违法犯罪»] }]

-- 8.4 · 采取必要措施
def art8_4 : Clause :=
  clause 9694 "8.4" "de62652bf3e63391" [
    express .provider .power .user [.«采取必要措施»]
      { required := [.«侵权致第三方维权»] },
    express .user .duty .provider [.«全额赔偿»]
      { alternatives := [.«用户行为致平台赔偿», .«用户行为致处罚», .«用户行为致经济商誉损失»] }]

-- 9.1 · 共同保护原则
def art9_1 : Clause :=
  clause 9886 "9.1" "957f208f2035b789" []
    (reason := "共同保护原则")

-- 9.2 · 提供个人信息
def art9_2 : Clause :=
  clause 9908 "9.2" "027fa6121c47ce01" [
    express .user .possibility .provider [.«提供个人信息»]
      { required := [.«使用服务»] }]

-- 9.3 · 处理相关信息
def art9_3 : Clause :=
  clause 9978 "9.3" "bd7b87aeccb17585" [
    express .provider .effect .user [.«处理相关信息»]
      { alternatives := [.«功能需要», .«法律要求»] },
    express .user .permission .provider [.«拒绝处理»]
      { excluded := [.«基本功能所需», .«法律要求»] },
    express .provider .possibility .user [.«无法提供对应服务»]
      { required := [.«拒绝处理»] }]

-- 9.4 · 个性化推荐
def art9_4 : Clause :=
  clause 10101 "9.4" "833fbae0273a7c9a" [
    express .provider .possibility .user [.«个性化推荐»],
    express .provider .duty .user [.«保证选择控制权»]
      { required := [.«个性化推荐»] }]

-- 9.5 · 保障浏览
def art9_5 : Clause :=
  clause 10169 "9.5" "5e74a037a1fe95f1" [
    express .provider .duty .user [.«保障浏览», .«保障修改», .«保障删除», .«保障撤回授权», .«采取安全保护措施»]]

-- 9.6 · 个人信息处理细则另见政策
def art9_6 : Clause :=
  clause 10250 "9.6" "ca743e516071cde7" []
    (needs := ["隐私政策@Y"])
    (reason := "个人信息处理细则另见政策")

-- 10.1 · 推送信息
def art10_1 : Clause :=
  clause 10294 "10.1" "8bf7e2765f3d4a1c" [
    express .provider .possibility .user [.«推送信息», .«发布广告»],
    express .provider .power .user [.«任意页面展示商业信息»]]

-- 10.2 · 履行广告义务
def art10_2 : Clause :=
  clause 10404 "10.2" "7ffa96429a81067f" [
    express .provider .duty .user [.«履行广告义务», .«提供法定维权协助»],
    express .user .advice .provider [.«谨慎甄别广告»],
    express .user .liability .provider [.«承担广告交易损失»]
      { required := [.«广告交易致损»],
        excluded := [.«法律另有规定»] }]

def remedies : List Clause := [
    art7_1,
    art7_2,
    art8_1,
    art8_2,
    art8_3,
    art8_4,
    art9_1,
    art9_2,
    art9_3,
    art9_4,
    art9_5,
    art9_6,
    art10_1,
    art10_2]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
