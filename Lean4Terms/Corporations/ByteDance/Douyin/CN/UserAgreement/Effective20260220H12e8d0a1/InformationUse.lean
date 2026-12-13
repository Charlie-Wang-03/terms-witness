import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
open Lean4Terms.Agreements

-- 5.1 · 工具干预与未经授权处理
def art5_1 : Clause :=
  clause 5430 "5.1" "8ea9b382ae222afa" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具影响», .«自动接入»,
        .«自动收集», .«自动处理信息»]]

-- 5.2 · 系统安全行为总则
def art5_2 : Clause :=
  clause 5523 "5.2" "138afda7de6fb406" [
    express .user .ban .provider [.«危害系统安全», .«危害网络安全»]]

-- 5.2(1) · 非法侵入和网络损害
def art5_2_1 : Clause :=
  clause 5582 "5.2(1)" "95086b65ed48915e" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»]]
    (sources := [5523])

-- 5.2(2) · 提供专用侵害工具
def art5_2_2 : Clause :=
  clause 5619 "5.2(2)" "e4317af1d8be8147" [
    express .user .ban .provider [.«提供专用侵害工具»]]
    (sources := [5523])

-- 5.2(3) · 明知情况下的协助
def art5_2_3 : Clause :=
  clause 5672 "5.2(3)" "57996a4b04f7ff35" [
    express .user .ban .provider [.«技术帮助», .«推广帮助», .«结算帮助»]
      { required := [.«明知他人危害»] }]
    (sources := [5523])

-- 5.2(4) · 未许可的数据和账号访问
def art5_2_4 : Clause :=
  clause 5715 "5.2(4)" "6b2c0792b4584730" [
    express .user .ban .provider [.«使用未许可数据», .«进入未许可服务器», .«进入未许可账号»]]
    (sources := [5523])

-- 5.2(5) · 未获授权的系统变更
def art5_2_5 : Clause :=
  clause 5743 "5.2(5)" "44c7c8b5c5653c57" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«未许可进入系统»] }]
    (sources := [5523])

-- 5.2(6) · 未许可探查或测试
def art5_2_6 : Clause :=
  clause 5783 "5.2(6)" "0fd6db0748f62727" [
    express .user .ban .provider [.«尝试探查», .«尝试扫描», .«尝试测试», .«其他破坏»]
      { excluded := [.«相关许可»] }]
    (sources := [5523])

-- 5.2(7) · 破坏运行及传播有害程序
def art5_2_7 : Clause :=
  clause 5827 "5.2(7)" "64d844f6bdaa9130" [
    express .user .ban .provider [.«试图干扰运行», .«试图破坏运行», .«故意传播有害程序», .«其他干扰网络服务»]]
    (sources := [5523])

-- 5.2(8) · 通信标记伪造
def art5_2_8 : Clause :=
  clause 5882 "5.2(8)" "4e75f9809f36d1fc" [
    express .user .ban .provider [.«伪造通信标记»]]
    (sources := [5523])

-- 5.2(9) · 反向分析与还原
def art5_2_9 : Clause :=
  clause 5905 "5.2(9)" "8fd33ab98d37c21a" [
    express .user .ban .provider [.«反向分析», .«反汇编», .«编译软件», .«尝试发现源码»]]
    (sources := [5523])

-- 5.2(10) · 恶意注册
def art5_2_10 : Clause :=
  clause 5944 "5.2(10)" "45ea0e04e3c7abb5" [
    express .user .ban .provider [.«恶意注册»]]
    (sources := [5523])

-- 5.2(11) · 其他系统风险
def art5_2_11 : Clause :=
  clause 5974 "5.2(11)" "ef8bf8aa999f216c" [
    express .user .ban .provider [.«其他网络安全风险»]]
    (sources := [5523])

-- 5.3 · 平台信息利用总则
def art5_3 : Clause :=
  clause 6003 "5.3" "d1ab2d5ad43cd404" [] (reason := "书面许可例外与自行或协助方式由各子项继承")

-- 5.3(1) · 不正当竞争与来源混淆
def art5_3_1 : Clause :=
  clause 6052 "5.3(1)" "8dcb8a9e2fbf351e" [
    express .userOrThird .ban .provider [.«不正当竞争利用»]
      { excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(2) · 加工后在站外展示
def art5_3_2 : Clause :=
  clause 6109 "5.3(2)" "9f771e23b6333986" [
    express .userOrThird .ban .provider [.«站外展示»]
      { required := [.«擅自编辑或编排»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(3) · 干预信息呈现
def art5_3_3 : Clause :=
  clause 6154 "5.3(3)" "e9131703f06e2545" [
    express .userOrThird .ban .provider [.«技术修改», .«劫持», .«导流», .«遮挡», .«插入», .«弹窗»,
        .«妨碍正常使用»]
      { required := [.«技术或识别手段»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(4) · 不正当获取或传播
def art5_3_4 : Clause :=
  clause 6221 "5.3(4)" "0f93158d4be69df9" [
    express .userOrThird .ban .provider [.«盗取内容», .«监视内容», .«复制内容», .«传播内容», .«展示内容»,
        .«镜像内容», .«上传内容», .«下载内容», .«使用内容»]
      { required := [.«不正当手段»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(5) · 隐去或修改来源标记
def art5_3_5 : Clause :=
  clause 6297 "5.3(5)" "518f3cc0102040da" [
    express .userOrThird .ban .provider [.«使用内容», .«传播内容»]
      { required := [.«隐改来源标记»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(6) · 以未授权信息作统计
def art5_3_6 : Clause :=
  clause 6341 "5.3(6)" "0a6fbe0db76014e5" [
    express .userOrThird .ban .provider [.«统计分析»]
      { required := [.«未经授权获取»],
        excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(7) · 商用及第三方利用
def art5_3_7 : Clause :=
  clause 6390 "5.3(7)" "9cc036437f2e9f97" [
    express .userOrThird .ban .provider [.«销售内容», .«商用内容», .«提供给第三人», .«允许第三人使用»]
      { excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(8) · 干扰展示数据
def art5_3_8 : Clause :=
  clause 6440 "5.3(8)" "49634cce33baf806" [
    express .userOrThird .ban .provider [.«干扰展示数据», .«篡改数据»]
      { excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.3(9) · 其他非法利用
def art5_3_9 : Clause :=
  clause 6479 "5.3(9)" "efbfa748109fbd4b" [
    express .userOrThird .ban .provider [.«非法获取内容», .«非法使用内容»]
      { excluded := [.«书面许可»] }
      (ways := [.direct, .assist])]
    (sources := [6003])

-- 5.4 · 风险处置与免预告终止
def art5_4 : Clause :=
  clause 6505 "5.4" "ed29c1789c9d08cd" [
    express .provider .power .user [.«无预警处置», .«终止服务», .«依法追责»]
      { alternatives := [.«有理由认为违规», .«有理由认为可能违规», .«信息受到不利影响», .«用户权益受损»] }]

def informationUse : List Clause := [
  art5_1, art5_2, art5_2_1, art5_2_2, art5_2_3,
  art5_2_4, art5_2_5, art5_2_6, art5_2_7, art5_2_8,
  art5_2_9, art5_2_10, art5_2_11, art5_3, art5_3_1,
  art5_3_2, art5_3_3, art5_3_4, art5_3_5, art5_3_6,
  art5_3_7, art5_3_8, art5_3_9, art5_4]

end Lean4Terms.Corporations.ByteDance.Douyin.CN.UserAgreement.Effective20260220H12e8d0a1
