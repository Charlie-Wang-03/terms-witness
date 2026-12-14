import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
open Lean4Terms.Agreements

-- 4.1 · 行为总则
def art4_1 : Clause :=
  clause 4970 "4.1" "dfc34fd295e1f74b" []
    (reason := "规范标题")

-- 4.1.1 · 工具干预与未经授权处理
def art4_1_1 : Clause :=
  clause 4983 "4.1.1" "889005aa3a9e3d37" [
    express .user .ban .provider [.«工具干扰», .«工具破坏», .«工具修改», .«工具影响», .«自动接入», .«自动收集», .«自动处理信息»]]

-- 4.1.2 · 系统安全行为总则
def art4_1_2 : Clause :=
  clause 5086 "4.1.2" "fcfe1fd2620b2765" [
    express .user .ban .provider [.«危害系统安全», .«危害网络安全»]]

-- 4.1.2(1) · 非法侵入和网络损害
def art4_1_2_1 : Clause :=
  clause 5155 "4.1.2(1)" "1546ffe0d7075212" [
    express .user .ban .provider [.«非法侵入», .«干扰网络», .«窃取数据»]]
    (sources := [5086])

-- 4.1.2(2) · 提供专用侵害工具
def art4_1_2_2 : Clause :=
  clause 5192 "4.1.2(2)" "4e237ac7e8c4bb85" [
    express .user .ban .provider [.«提供专用侵害工具»]]
    (sources := [5086])

-- 4.1.2(3) · 明知情况下的协助
def art4_1_2_3 : Clause :=
  clause 5245 "4.1.2(3)" "61eab5260068843d" [
    express .user .ban .provider [.«技术帮助», .«推广帮助», .«结算帮助»]
      { required := [.«明知他人危害»] }]
    (sources := [5086])

-- 4.1.2(4) · 未许可的数据和账号访问
def art4_1_2_4 : Clause :=
  clause 5288 "4.1.2(4)" "a4c9518330d9aeb3" [
    express .user .ban .provider [.«使用未许可数据», .«进入未许可服务器», .«进入未许可账号»]]
    (sources := [5086])

-- 4.1.2(5) · 未获授权的系统变更
def art4_1_2_5 : Clause :=
  clause 5316 "4.1.2(5)" "ecd81c6ea2b9a48e" [
    express .user .ban .provider [.«删除存储信息», .«修改存储信息», .«增加存储信息»]
      { required := [.«未许可进入系统»] }]
    (sources := [5086])

-- 4.1.2(6) · 未许可探查或测试
def art4_1_2_6 : Clause :=
  clause 5356 "4.1.2(6)" "5db341d7ba8a054b" [
    express .user .ban .provider [.«尝试探查», .«尝试扫描», .«尝试测试», .«其他破坏»]
      { excluded := [.«相关许可»] }]
    (sources := [5086])

-- 4.1.2(7) · 破坏运行及传播有害程序
def art4_1_2_7 : Clause :=
  clause 5404 "4.1.2(7)" "5d1743de03426be3" [
    express .user .ban .provider [.«试图干扰运行», .«试图破坏运行», .«故意传播有害程序», .«其他干扰网络服务»]]
    (sources := [5086])

-- 4.1.2(8) · 通信标记伪造
def art4_1_2_8 : Clause :=
  clause 5463 "4.1.2(8)" "b8398d9d186ef483" [
    express .user .ban .provider [.«伪造通信标记»]]
    (sources := [5086])

-- 4.1.2(9) · 反向分析与还原
def art4_1_2_9 : Clause :=
  clause 5486 "4.1.2(9)" "1181e50330a49e65" [
    express .user .ban .provider [.«反向分析», .«反汇编», .«编译软件», .«尝试发现源码»]]
    (sources := [5086])

-- 4.1.2(10) · 恶意注册
def art4_1_2_10 : Clause :=
  clause 5541 "4.1.2(10)" "0b2743978e62074c" [
    express .user .ban .provider [.«恶意注册», .«非官方渠道注册获取», .«非手动注册», .«频繁批量超量注册获取»]]
    (sources := [5086])

-- 4.1.2(11) · 违规兜底
def art4_1_2_11 : Clause :=
  clause 5653 "4.1.2(11)" "6a242759f953ec40" [
    express .user .ban .provider [.«其他可能违规违约侵权»]]
    (sources := [5086])

-- 4.1.3 · 平台信息利用总则
def art4_1_3 : Clause :=
  clause 5694 "4.1.3" "956fb3363cdc66f3" []
    (reason := "书面许可例外与自行或协助方式由各子项继承")

-- 4.1.3(1) · 不正当竞争与来源混淆
def art4_1_3_1 : Clause :=
  clause 5749 "4.1.3(1)" "9bfd8dcfb2bddaf9" [
    express .userOrThird .ban .provider [.«不正当竞争利用»]
      { excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(2) · 加工后在站外展示
def art4_1_3_2 : Clause :=
  clause 5814 "4.1.3(2)" "b9aabfb59fb07ce4" [
    express .userOrThird .ban .provider [.«站外展示»]
      { required := [.«擅自编辑或编排»],
        excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(3) · 干预信息呈现
def art4_1_3_3 : Clause :=
  clause 5867 "4.1.3(3)" "218082ddc1ebb89f" [
    express .userOrThird .ban .provider [.«技术修改», .«劫持», .«导流», .«遮挡», .«插入», .«弹窗», .«妨碍正常使用»]
      { required := [.«技术或识别手段»],
        excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(4) · 不正当获取或传播
def art4_1_3_4 : Clause :=
  clause 5942 "4.1.3(4)" "2d3c77e703d519e4" [
    express .userOrThird .ban .provider [.«盗取内容», .«监视内容», .«复制内容», .«传播内容», .«展示内容», .«镜像内容», .«上传内容», .«下载内容», .«使用内容»]
      { required := [.«不正当手段»],
        excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(5) · 隐去或修改来源标记
def art4_1_3_5 : Clause :=
  clause 6022 "4.1.3(5)" "c39e1298ec8a9044" [
    express .userOrThird .ban .provider [.«使用内容», .«传播内容»]
      { required := [.«隐改来源标记»],
        excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(6) · 以未授权信息作统计
def art4_1_3_6 : Clause :=
  clause 6082 "4.1.3(6)" "bd2512a963ad6286" [
    express .userOrThird .ban .provider [.«统计分析»]
      { required := [.«未经授权获取»],
        excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(7) · 商用及第三方利用
def art4_1_3_7 : Clause :=
  clause 6135 "4.1.3(7)" "06c9e2e0b5fea1b2" [
    express .userOrThird .ban .provider [.«销售内容», .«商用内容», .«提供给第三人», .«允许第三人使用»]
      { excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(8) · 干扰展示数据
def art4_1_3_8 : Clause :=
  clause 6189 "4.1.3(8)" "5ed1c9a59f4a957d" [
    express .userOrThird .ban .provider [.«干扰展示数据», .«篡改数据»]
      { excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

-- 4.1.3(9) · 其他非法利用
def art4_1_3_9 : Clause :=
  clause 6236 "4.1.3(9)" "67bb399a40f9d592" [
    express .userOrThird .ban .provider [.«非法获取内容», .«非法使用内容»]
      { excluded := [.«书面许可»] } (ways := [.direct, .assist])]
    (sources := [5694])

def security : List Clause := [
  art4_1,
  art4_1_1,
  art4_1_2,
  art4_1_2_1,
  art4_1_2_2,
  art4_1_2_3,
  art4_1_2_4,
  art4_1_2_5,
  art4_1_2_6,
  art4_1_2_7,
  art4_1_2_8,
  art4_1_2_9,
  art4_1_2_10,
  art4_1_2_11,
  art4_1_3,
  art4_1_3_1,
  art4_1_3_2,
  art4_1_3_3,
  art4_1_3_4,
  art4_1_3_5,
  art4_1_3_6,
  art4_1_3_7,
  art4_1_3_8,
  art4_1_3_9]

end Lean4Terms.Corporations.ByteDance.Hongguo.CN.UserAgreement.Effective20260813H5a39740a
