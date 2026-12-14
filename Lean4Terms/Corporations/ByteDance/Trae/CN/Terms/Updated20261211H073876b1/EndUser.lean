import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
open Lean4Terms.Agreements

-- @8072 · 最终用户
def paragraph_8072 : Clause :=
  clause 8072 "@8072" "65a89155cc3d4a81" [
    express .otherUser .effect .user [.«视为最终用户»]
      { alternatives := [.«访问用户内容», .«使用用户内容»] },
    express .provider .effect .user [.«与最终用户无直接关系»],
    express .provider .disclaimer .user [.«开发者处理最终用户信息»]]
    (sources := [6722])

-- @8156 · 通知与同意
def paragraph_8156 : Clause :=
  clause 8156 "@8156" "8a7a058a36334cb4" [
    express .user .duty .otherUser [.«依法通知并获同意»]
      { alternatives := [.«使用», .«运营内容»] },
    express .user .duty .otherUser [.«事前明确通知», .«事前取得必要同意»]
      { alternatives := [.«收集最终用户信息», .«使用最终用户信息»] },
    express .user .duty .otherUser [.«通过隐私政策或单独同意取得同意», .«展示隐私政策或单独同意», .«准确说明收集使用及共享»]
      { required := [.«有最终用户»] }]
    (sources := [8072])

-- @8350 · 年龄适配
def paragraph_8350 : Clause :=
  clause 8350 "@8350" "507ce2ce20a959bc" [
    express .user .duty .otherUser [.«适合最终用户年龄»]
      { required := [.«用户内容»] },
    express .user .duty .otherUser [.«适合全年龄»]
      { required := [.«用户内容», .«不清楚最终用户年龄»] }]
    (sources := [8072])

-- @8403 · 数据责任
def paragraph_8403 : Clause :=
  clause 8403 "@8403" "aeeea08ad140fa0e" [
    express .user .duty .otherUser [.«保护最终用户数据»]
      { required := [.«有最终用户»] },
    express .user .liability .otherUser [.«最终用户数据责任»]
      { required := [.«有最终用户»] },
    express .user .duty .provider [.«及时通知平台», .«告知原因及补救预防措施»]
      { alternatives := [.«最终用户数据泄露», .«发生违约»] },
    express .user .duty .otherUser [.«及时响应行权»]
      { required := [.«最终用户依法行使个人信息或隐私权»] },
    express .user .duty .provider [.«遵守法律法规», .«要求最终用户守法»]]
    (sources := [8072])
    (needs := ["个人信息保护法"])

-- @8539 · 赔偿
def paragraph_8539 : Clause :=
  clause 8539 "@8539" "70292b8314d33d38" [
    express .user .duty .provider [.«赔偿公司相应损失»]
      { required := [.«用户违法行为导致»],
        alternatives := [.«向第三方赔偿», .«国家机关处罚», .«其他经济损失», .«商誉损失»] }]

def endUser : List Clause := [
  paragraph_8072,
  paragraph_8156,
  paragraph_8350,
  paragraph_8403,
  paragraph_8539]

end Lean4Terms.Corporations.ByteDance.Trae.CN.Terms.Updated20261211H073876b1
