import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
open Lean4Terms.Agreements

-- 5.1 · 模型依赖
def art5_1 : Clause :=
  clause 4352 "5.1" "81b40d6beb1d243c" [
    express .provider .effect .user [.«依托生成式模型»],
    express .provider .possibility .user [.«依托其他模型或服务»]]

-- 5.1@4412 · 输出局限
def paragraph_4412 : Clause :=
  clause 4412 "5.1@4412" "3cd4cbb0321e4622" [
    express .user .effect .provider [.«认识模型局限»],
    express .provider .effort .user [.«提高准确可靠安全性和价值»],
    express .provider .possibility .user [.«输出不准确»]]
    (sources := [4352])

-- 5.1@4533 · 使用前提
def paragraph_4533 : Clause :=
  clause 4533 "5.1@4533" "8034353e9de90a35" [
    express .user .effect .provider [.«承认并同意输出约定»]
      { required := [.«使用»] }]
    (sources := [4352])

-- 5.1(1) · 重大影响
def art5_1_1 : Clause :=
  clause 4555 "5.1(1)" "0f7463eb8589c3c0" [
    express .user .advice .provider [.«咨询专业人员»]
      { required := [.«使用输出»],
        alternatives := [.«对本人重大影响», .«对最终用户重大影响»] }]
    (sources := [4533])

-- 5.1(2) · 适用性评估
def art5_1_2 : Clause :=
  clause 4655 "5.1(2)" "f3d2129de952e498" [
    express .user .duty .provider [.«评估准确性», .«评估适用性»]
      { required := [.«使用输出»] },
    express .user .duty .provider [.«事前人工审查»]
      { required := [.«情形需审查»],
        alternatives := [.«拟应用输出», .«拟传播输出»] }]
    (sources := [4533])

-- 5.1(3) · 决策依据
def art5_1_3 : Clause :=
  clause 4719 "5.1(3)" "19352a3c330edfc1" [
    express .user .ban .provider [.«依据输出行动», .«依据输出不行动»],
    express .otherUser .ban .user [.«依据输出行动», .«依据输出不行动»]
      { required := [.«最终用户»] },
    express .user .liability .provider [.«使用输出风险与责任»]
      { alternatives := [.«依据输出判断», .«依据输出行动»] },
    express .user .duty .provider [.«理性认识依法使用»]]
    (sources := [4533])

-- 5.1(4) · 立场与引用
def art5_1_4 : Clause :=
  clause 4870 "5.1(4)" "9bbe0992a1545995" [
    express .provider .possibility .user [.«输出不完整», .«输出不正确», .«输出冒犯»],
    express .provider .effect .user [.«非平台立场»]
      { required := [.«生成输出»] },
    express .provider .effect .user [.«引用不表示认可或关联»]
      { required := [.«输出引第三方»] }]
    (sources := [4533])

def output : List Clause := [
  art5_1,
  paragraph_4412,
  paragraph_4533,
  art5_1_1,
  art5_1_2,
  art5_1_3,
  art5_1_4]

end Lean4Terms.Corporations.ByteDance.Coze.CN.Terms.Updated20240510H786ba6b8
