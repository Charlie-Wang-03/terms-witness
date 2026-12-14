import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
open Lean4Terms.Agreements

-- 5.1 · 模型依赖
def art5_1 : Clause :=
  clause 3785 "5.1" "81b40d6beb1d243c" [
    express .provider .effect .user [.«依托生成式模型»],
    express .provider .possibility .user [.«依托其他模型或服务»]]

-- 5.1@3845 · 输出局限
def paragraph_3845 : Clause :=
  clause 3845 "5.1@3845" "3cd4cbb0321e4622" [
    express .user .effect .provider [.«认识模型局限»],
    express .provider .effort .user [.«提高准确可靠安全性和价值»],
    express .provider .possibility .user [.«输出不准确»]]
    (sources := [3785])

-- 5.1@3966 · 专业意见
def paragraph_3966 : Clause :=
  clause 3966 "5.1@3966" "a5a4959f5b106d90" [
    express .provider .possibility .user [.«提供特定领域技术服务»],
    express .provider .effect .user [.«不构成专业服务或意见»]
      { required := [.«提供领域技术服务»] }]

-- 5.1@4053 · 使用前提
def paragraph_4053 : Clause :=
  clause 4053 "5.1@4053" "8034353e9de90a35" [
    express .user .effect .provider [.«承认并同意输出约定»]
      { required := [.«使用»] }]
    (sources := [3785])

-- 5.1(1) · 重大影响
def art5_1_1 : Clause :=
  clause 4075 "5.1(1)" "0f7463eb8589c3c0" [
    express .user .advice .provider [.«咨询专业人员»]
      { required := [.«使用输出»],
        alternatives := [.«对本人重大影响», .«对最终用户重大影响»] }]
    (sources := [4053])

-- 5.1(2) · 适用性评估
def art5_1_2 : Clause :=
  clause 4175 "5.1(2)" "f3d2129de952e498" [
    express .user .duty .provider [.«评估准确性», .«评估适用性»]
      { required := [.«使用输出»] },
    express .user .duty .provider [.«事前人工审查»]
      { required := [.«情形需审查»],
        alternatives := [.«拟应用输出», .«拟传播输出»] }]
    (sources := [4053])

-- 5.1(3) · 决策依据
def art5_1_3 : Clause :=
  clause 4239 "5.1(3)" "19352a3c330edfc1" [
    express .user .ban .provider [.«依据输出行动», .«依据输出不行动»],
    express .otherUser .ban .user [.«依据输出行动», .«依据输出不行动»]
      { required := [.«最终用户»] },
    express .user .liability .provider [.«使用输出风险与责任»]
      { alternatives := [.«依据输出判断», .«依据输出行动»] },
    express .user .duty .provider [.«理性认识依法使用»]]
    (sources := [4053])

-- 5.1(4) · 立场与引用
def art5_1_4 : Clause :=
  clause 4390 "5.1(4)" "9bbe0992a1545995" [
    express .provider .possibility .user [.«输出不完整», .«输出不正确», .«输出冒犯»],
    express .provider .effect .user [.«非平台立场»]
      { required := [.«生成输出»] },
    express .provider .effect .user [.«引用不表示认可或关联»]
      { required := [.«输出引第三方»] }]
    (sources := [4053])

-- 5.1(5) · 使用风险
def art5_1_5 : Clause :=
  clause 4480 "5.1(5)" "617ddee7b302b144" [
    express .user .duty .provider [.«审慎判断内容»]
      { required := [.«使用»] },
    express .user .liability .provider [.«使用风险»]
      { required := [.«使用»] },
    express .user .effect .provider [.«本人或最终用户承担完整审查决策责任»]
      { required := [.«使用»] }]
    (sources := [4053])

def output : List Clause := [
  art5_1,
  paragraph_3845,
  paragraph_3966,
  paragraph_4053,
  art5_1_1,
  art5_1_2,
  art5_1_3,
  art5_1_4,
  art5_1_5]

end Lean4Terms.Corporations.ByteDance.TraeLite.CN.Terms.Effective20261218H6099b825
