import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
open Lean4Terms.Agreements

-- 12.1 · 协议生效
def art12_1 : Clause :=
  clause 10804 "12.1" "0cb79a036365a110" [
    express .parties .effect .provider [.«协议生效»]
      { alternatives := [.«点击确认», .«双方认可签章等同意»] },
    express .parties .effect .provider [.«协议届满»]
      { required := [.«最后一项服务到期»] }]

-- 12.2 · 开通日起算服务
def art12_2 : Clause :=
  clause 10903 "12.2" "d471372a17001584" [
    express .parties .effect .provider [.«开通日起算服务»]
      { required := [.«开通与生效不同日»] }]
    (needs := ["订单"])

-- 12.3 · 使用权限终止
def art12_3 : Clause :=
  clause 10979 "12.3" "9dfdec64eadba144" [
    express .user .effect .provider [.«使用权限终止»]
      { required := [.«到期»],
        alternatives := [.«未续订», .«未另签», .«明确不再合作»] }]

-- 12.4 · 追缴欠费
def art12_4 : Clause :=
  clause 11080 "12.4" "2b2fc55366630173" [
    express .provider .power .user [.«追缴欠费», .«追究违约责任»]
      { required := [.«到期终止», .«终止前责任»] }]

-- 12.5 · 提前三十工作日通知
def art12_5 : Clause :=
  clause 11146 "12.5" "a3ce4e45b2c08558" [
    express .user .duty .provider [.«提前三十工作日通知»]
      { required := [.«希望变更»] },
    express .parties .duty .provider [.«签署变更或补充协议»]
      { required := [.«协商一致变更»] }]

-- 12.6 · 修订条款
def art12_6 : Clause :=
  clause 11218 "12.6" "cfe12f756bcac988" [
    express .provider .power .user [.«修订条款»]
      { alternatives := [.«政策法律变化», .«技术进步», .«产品变化», .«其他正当理由»] },
    express .provider .duty .user [.«公布修订», .«合理通知»]
      { required := [.«修订»] },
    express .parties .effect .provider [.«并入修订»]
      { required := [.«修订公布»] },
    express .user .permission .provider [.«查阅新版»]
      { required := [.«修订»] },
    express .user .permission .provider [.«停止使用»]
      { required := [.«反对修订»] },
    express .user .effect .provider [.«推定接受修订»]
      { required := [.«修订», .«继续使用»] }]

-- 12.7 · 保留十五日
def art12_7 : Clause :=
  clause 11428 "12.7" "20448fe99ddb093d" [
    express .provider .duty .user [.«保留十五日»]
      { required := [.«部分或全部服务终止»],
        excluded := [.«另定保留期限»] },
    express .provider .priority .user [.«专门期限优先»]
      { required := [.«部分或全部服务终止», .«另定保留期限»] }
      (takesPriority := ["专用条款", "服务规则"]),
    express .user .duty .provider [.«期满前迁移备份或删除»]
      { required := [.«部分或全部服务终止»] },
    express .provider .duty .user [.«自动清除客户数据», .«自动清除客户内容», .«清除缓存», .«清除备份»]
      { required := [.«保留期届满»] }]
    (needs := ["专用条款", "服务规则"])

-- 12.8 · 提前终止的条件列举
def art12_8 : Clause :=
  clause 11644 "12.8" "7407dcf35f382808" []
    (reason := "提前终止的条件列举")

-- 12.8(1) · 提前终止
def art12_8_1 : Clause :=
  clause 11671 "12.8(1)" "e751979d6f86a8f0" [
    express .parties .power .provider [.«提前终止»]
      { required := [.«双方协商一致»] },
    express .parties .duty .provider [.«至少提前三十日书面提出»]
      { required := [.«请求协商终止»] }]

-- 12.8(2) · 提前终止服务
def art12_8_2 : Clause :=
  clause 11735 "12.8(2)" "699ff6519493dda3" [
    express .provider .power .user [.«提前终止服务», .«提前终止»]
      { required := [.«严重违约»] }]

-- 12.8(3) · 提前终止
def art12_8_3 : Clause :=
  clause 11808 "12.8(3)" "ff245a2ade789b0d" [
    express .parties .power .provider [.«提前终止»]
      { alternatives := [.«法律依据», .«合同其他终止依据»] }]

-- 12.8@11842 · 终止前权利义务保留
def art12_8_11842 : Clause :=
  clause 11842 "12.8@11842" "5537d2096359f9ef" [
    express .parties .effect .provider [.«终止前权利义务保留»]
      { required := [.«协议终止»] }]

-- 12.9 · 永久提供
def art12_9 : Clause :=
  clause 11870 "12.9" "a26826c6302f9431" [
    express .provider .disclaimer .user [.«永久提供»],
    express .provider .power .user [.«变更形式», .«变更规格», .«变更功能», .«变更价格», .«变更计费»]
      { alternatives := [.«升级», .«经营策略调整», .«技术法规政策变化»] }]

-- 12.9@11976 · 提前通知
def art12_9_11976 : Clause :=
  clause 11976 "12.9@11976" "a0c47d5d6db7a2c3" [
    express .provider .effort .user [.«提前通知»]
      { alternatives := [.«终止服务前», .«实施变更前»] },
    express .user .permission .provider [.«协商过渡»]
      { required := [.«收到通知», .«认为必要»] },
    express .user .effect .provider [.«接受终止或变更»]
      { alternatives := [.«通知生效前未停用», .«生效后继续使用»] }]
    (sources := [11870])

-- 13.1 · 适用大陆法
def art13_1 : Clause :=
  clause 12135 "13.1" "d994e984443a83e6" [
    express .parties .effect .provider [.«适用大陆法»]]

-- 13.2 · 友好协商
def art13_2 : Clause :=
  clause 12191 "13.2" "b98555af368eb537" [
    express .parties .duty .provider [.«友好协商»]
      { required := [.«争议»] },
    express .parties .permission .provider [.«海淀法院诉讼»]
      { required := [.«协商不成»] }]

-- 14.1 · 提供有效联系方式
def art14_1 : Clause :=
  clause 12278 "14.1" "cc95ecde0e113e3c" [
    express .user .duty .provider [.«提供有效联系方式»],
    express .user .duty .provider [.«及时更新联系方式»]
      { required := [.«联系方式变更»] },
    express .user .liability .provider [.«承担未及时送达后果»]
      { required := [.«未更新», .«未及时送达»] }]

-- 14.2 · 可用公告电子或纸质渠道
def art14_2 : Clause :=
  clause 12348 "14.2" "228098131526a063" [
    express .provider .effect .user [.«可用公告电子或纸质渠道», .«所给联系方式视为有效»],
    express .user .duty .provider [.«及时查阅通知»]]

-- 14.2(1) · 视为送达
def art14_2_1 : Clause :=
  clause 12588 "14.2(1)" "1b3f31367b32cf5f" [
    express .provider .effect .user [.«视为送达»]
      { required := [.«网页公告», .«已公布»],
        excluded := [.«另有说明»] }]
    (sources := [12348])

-- 14.2(2) · 视为送达
def art14_2_2 : Clause :=
  clause 12621 "14.2(2)" "875914d88372dcc9" [
    express .provider .effect .user [.«视为送达»]
      { required := [.«电子通知», .«发送成功»] }]
    (sources := [12348])

-- 14.2(3) · 视为送达
def art14_2_3 : Clause :=
  clause 12677 "14.2(3)" "071da8f940e6f30e" [
    express .provider .effect .user [.«视为送达»]
      { required := [.«纸质通知», .«交邮后第三自然日»] }]
    (sources := [12348])

-- 15.1 · 控制受控或共同控制界定关联方
def art15_1 : Clause :=
  clause 12718 "15.1" "890bee0578845943" [
    express .parties .effect .provider [.«控制受控或共同控制界定关联方»]]

-- 15.2 · 刊例价按公开未优惠标准
def art15_2 : Clause :=
  clause 12839 "15.2" "152629b2dc3ba750" [
    express .provider .effect .user [.«刊例价按公开未优惠标准», .«不含专属协商价格»]]

-- 15.3 · 其余条款有效
def art15_3 : Clause :=
  clause 12973 "15.3" "a503d055f69a5d2e" [
    express .parties .effect .provider [.«其余条款有效»]
      { required := [.«部分条款无效»] }]

-- 15.4 · 保证数据保密知识产权及法律争议条款存续
def art15_4 : Clause :=
  clause 13030 "15.4" "c0035dad63e98440" [
    express .parties .effect .provider [.«保证数据保密知识产权及法律争议条款存续»]
      { required := [.«协议终止»] },
    express .parties .effect .provider [.«排除间接损失限制»]
      { required := [.«违反数据保密或知识产权»] }]
    (sources := [10073])

-- 15.5 · 转让合同权义
def art15_5 : Clause :=
  clause 13118 "15.5" "74ad623603f9bb8d" [
    express .provider .power .user [.«转让合同权义», .«无需用户同意»]
      { required := [.«不影响用户权义»] },
    express .provider .power .user [.«委托第三方»]
      { required := [.«不影响用户权义», .«受托方有资质»] },
    express .provider .duty .user [.«提前三十天通知»]
      { required := [.«转让合同权义»] },
    express .external .effect .provider [.«承继协议约束»]
      { alternatives := [.«受让», .«受托»] }]
    (sources := [12348])

-- 15.5@13280 · 历史链接栏
def art15_5_13280 : Clause :=
  clause 13280 "15.5@13280" "7382b53807e77a9e" []
    (reason := "历史链接栏")

-- @13288 · 旧版入口
def paragraph_13288 : Clause :=
  clause 13288 "@13288" "815e459a0bb8e653" []
    (needs := ["2024年6月版本"])
    (reason := "旧版入口")

-- @13310 · 旧版入口
def paragraph_13310 : Clause :=
  clause 13310 "@13310" "76661d8e25504266" []
    (needs := ["2023年5月版本"])
    (reason := "旧版入口")

-- @13331 · 旧版入口
def paragraph_13331 : Clause :=
  clause 13331 "@13331" "a459efb24c709cb8" []
    (needs := ["2022年6月版本"])
    (reason := "旧版入口")

-- @13353 · 旧版入口
def paragraph_13353 : Clause :=
  clause 13353 "@13353" "cb49c98967cc583f" []
    (needs := ["2021年11月版本"])
    (reason := "旧版入口")

def termAndNotices : List Clause := [
    art12_1,
    art12_2,
    art12_3,
    art12_4,
    art12_5,
    art12_6,
    art12_7,
    art12_8,
    art12_8_1,
    art12_8_2,
    art12_8_3,
    art12_8_11842,
    art12_9,
    art12_9_11976,
    art13_1,
    art13_2,
    art14_1,
    art14_2,
    art14_2_1,
    art14_2_2,
    art14_2_3,
    art15_1,
    art15_2,
    art15_3,
    art15_4,
    art15_5,
    art15_5_13280,
    paragraph_13288,
    paragraph_13310,
    paragraph_13331,
    paragraph_13353]

end Lean4Terms.Corporations.ByteDance.Volcengine.CN.ProductsAndServices.Effective20261203He3912308
