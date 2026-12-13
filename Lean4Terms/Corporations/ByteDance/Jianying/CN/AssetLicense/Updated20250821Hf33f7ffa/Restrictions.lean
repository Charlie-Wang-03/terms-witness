import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
open Lean4Terms.Agreements

-- @4016 · 禁止用途限制一般许可
def paragraph_4016 : Clause :=
  clause 4016 "@4016" "ba12692310688114" [
    express .user .effect .provider [.«禁止用途限制一般许可»]
      { required := [.«使用素材»] }]
    (sources := [1846, 3644])

-- 5(1) · 再许可
def art5_1 : Clause :=
  clause 4053 "5(1)" "3aa445b508a1df2a" [
    express .user .ban .provider [.«再许可», .«转售素材», .«出租素材», .«出借素材», .«转让素材», .«赠送素材», .«分发素材», .«转移许可»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(2) · 用作商标标识
def art5_2 : Clause :=
  clause 4103 "5(2)" "d6675d1f9f724274" [
    express .user .ban .provider [.«用作商标标识», .«用作商号»]
      { required := [.«使用素材»],
        excluded := [.«免费字体»] }]
    (sources := [4016])

-- 5(3) · 删除权属声明
def art5_3 : Clause :=
  clause 4158 "5(3)" "2f1c0776b811172f" [
    express .user .ban .provider [.«删除权属声明»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(4) · 独立商品化展示
def art5_4 : Clause :=
  clause 4214 "5(4)" "9d6de89ecd20834f" [
    express .user .ban .provider [.«独立商品化展示»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(5) · 模型训练
def art5_5 : Clause :=
  clause 4295 "5(5)" "4d17b50a1d11925d" [
    express .user .ban .provider [.«模型训练»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(6) · 单独使用素材
def art5_6 : Clause :=
  clause 4317 "5(6)" "35b20b93e48436f8" [
    express .user .ban .provider [.«单独使用素材», .«作为同类作品主体»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(7) · 不当方式使用素材
def art5_7 : Clause :=
  clause 4358 "5(7)" "38ecea0e7f667318" [
    express .user .ban .provider [.«不当方式使用素材»]
      { required := [.«使用素材»],
        alternatives := [.«公司认定不当», .«法律认定不当», .«可能侵害第三人»] }]
    (sources := [4016])

-- 5(8) · 不利或冒犯人物使用
def art5_8 : Clause :=
  clause 4443 "5(8)" "9d9727cc2f052e25" [
    express .user .ban .provider [.«不利或冒犯人物使用»]
      { required := [.«含人物素材»] }]
    (sources := [4016])

-- 5(8).(i) · 成人制品使用
def art5_8_i : Clause :=
  clause 4501 "5(8).(i)" "998ba6bde75978ee" [
    express .user .ban .provider [.«成人制品使用»]
      { required := [.«含人物素材»] }]
    (sources := [4443])

-- 5(8).(ii) · 烟草广告
def art5_8_ii : Clause :=
  clause 4523 "5(8).(ii)" "df20b1afcdf4ffa0" [
    express .user .ban .provider [.«烟草广告»]
      { required := [.«含人物素材»] }]
    (sources := [4443])

-- 5(8).(iii) · 成人场所或约会广告
def art5_8_iii : Clause :=
  clause 4534 "5(8).(iii)" "bf01432d203d9c7b" [
    express .user .ban .provider [.«成人场所或约会广告»]
      { required := [.«含人物素材»] }]
    (sources := [4443])

-- 5(8).(iv) · 政治背书
def art5_8_iv : Clause :=
  clause 4572 "5(8).(iv)" "22613b8552f3f62e" [
    express .user .ban .provider [.«政治背书»]
      { required := [.«含人物素材»] }]
    (sources := [4443])

-- 5(8).(v) · 医疗保健美容敏感广告
def art5_8_v : Clause :=
  clause 4587 "5(8).(v)" "4fe33f494dcd1792" [
    express .user .ban .provider [.«医疗保健美容敏感广告»]
      { required := [.«含人物素材»] }]
    (sources := [4443])

-- 5(8).(vi) · 诽谤等不当使用
def art5_8_vi : Clause :=
  clause 4657 "5(8).(vi)" "765376172297d0a4" [
    express .user .ban .provider [.«诽谤等不当使用»]
      { required := [.«含人物素材»] },
    express .user .ban .provider [.«暗示违法或患病»]
      { required := [.«含肖像»] },
    express .user .ban .provider [.«造成代言误认»]
      { alternatives := [.«含肖像», .«含声音»] }]
    (sources := [4443])

-- 5(9) · 竞争性使用
def art5_9 : Clause :=
  clause 4799 "5(9)" "7a6d7aefedeb54b8" [
    express .user .ban .provider [.«竞争性使用», .«提供竞争性下载销售»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(10) · 新闻编辑
def art5_10 : Clause :=
  clause 4872 "5(10)" "faf96f9614758527" [
    express .user .ban .provider [.«新闻编辑»]
      { required := [.«使用素材»],
        excluded := [.«按规定署名»] }]
    (sources := [4016])

-- 5(11) · 出版封面印刷
def art5_11 : Clause :=
  clause 4951 "5(11)" "77f5b8abddaa52d7" [
    express .user .ban .provider [.«出版封面印刷», .«影视节目制作», .«营利表演»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(12) · 造成重新分发
def art5_12 : Clause :=
  clause 5011 "5(12)" "cd326fa365e7273d" [
    express .user .ban .provider [.«造成重新分发», .«造成重新使用», .«允许提取素材», .«允许访问素材», .«允许复制素材»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(13) · 逆向工程
def art5_13 : Clause :=
  clause 5091 "5(13)" "0e7e039579009a1f" [
    express .user .ban .provider [.«逆向工程», .«反编译», .«反汇编»]
      { required := [.«含源代码»] }]
    (sources := [4016])

-- 5(14) · 开放移动下载
def art5_14 : Clause :=
  clause 5139 "5(14)" "7f58fa34576ccc79" [
    express .user .ban .provider [.«开放移动下载», .«开放移动导出», .«开放移动分发», .«点对点共享»]
      { required := [.«使用素材»] }]
    (sources := [4016])

-- 5(15) · 误导作品来源
def art5_15 : Clause :=
  clause 5200 "5(15)" "cb6e3327d30f432e" [
    express .user .ban .provider [.«误导作品来源»]
      { required := [.«使用素材»] },
    express .user .ban .provider [.«站外使用素材», .«站外编辑素材»]
      { required := [.«使用付费素材»] }]
    (sources := [4016])

-- 5(16) · 垃圾营销
def art5_16 : Clause :=
  clause 5291 "5(16)" "4d99cb6779fa725c" [
    express .user .ban .provider [.«垃圾营销»]
      { required := [.«含素材»] }]
    (sources := [4016])

-- 5(17) · 损害权利人利益
def art5_17 : Clause :=
  clause 5328 "5(17)" "d00e8fc60ddee1a1" [
    express .user .ban .provider [.«损害权利人利益», .«导致不正当竞争投诉»]
      { required := [.«含素材»] }]
    (sources := [4016])

def restrictions : List Clause := [
    paragraph_4016,
    art5_1,
    art5_2,
    art5_3,
    art5_4,
    art5_5,
    art5_6,
    art5_7,
    art5_8,
    art5_8_i,
    art5_8_ii,
    art5_8_iii,
    art5_8_iv,
    art5_8_v,
    art5_8_vi,
    art5_9,
    art5_10,
    art5_11,
    art5_12,
    art5_13,
    art5_14,
    art5_15,
    art5_16,
    art5_17]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.AssetLicense.Updated20250821Hf33f7ffa
