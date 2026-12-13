import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
open Lean4Terms.Agreements

-- @0 · 标题与欢迎语
def paragraph_0 : Clause :=
  clause 0 "@0" "6aa2792b9a7570a9" []
    (reason := "标题与欢迎语")

-- @38 · 标题与欢迎语
def paragraph_38 : Clause :=
  clause 38 "@38" "2c35524736f91540" []
    (reason := "标题与欢迎语")

-- @49 · 运营剪映及关联版本
def paragraph_49 : Clause :=
  clause 49 "@49" "1acebd55e30c1945" [
    express .provider .effect .user [.«运营剪映及关联版本», .«提供客户端网站及接口», .«提供模板发布»]]

-- 1.1 · 平台规则同等效力
def art1_1 : Clause :=
  clause 286 "1.1" "19eb583807453f21" [
    express .parties .effect .provider [.«平台规则同等效力»],
    express .user .duty .provider [.«依素材许可使用»]
      { required := [.«使用剪映素材»] },
    express .provider .duty .user [.«提供或通知规则»]
      { required := [.«发布或修改规则»] }]
    (needs := ["素材许可@H", "平台规则"])

-- 1.2 · 阅读协议
def art1_2 : Clause :=
  clause 564 "1.2" "1b4703b4428c0781" [
    express .user .duty .provider [.«阅读协议», .«理解条款»]
      { required := [.«使用前»] },
    express .minor .duty .provider [.«监护人陪同阅读», .«取得监护人同意»]
      { required := [.«使用前»] }]

-- 1.3 · 接受协议
def art1_3 : Clause :=
  clause 759 "1.3" "068adb21e128152a" [
    express .user .effect .provider [.«接受协议»]
      { required := [.«使用服务»] },
    express .user .permission .provider [.«不使用»]
      { required := [.«不同意协议»] }]

-- 1.4 · 交由关联方或第三方运营
def art1_4 : Clause :=
  clause 830 "1.4" "6f846764c0faa1fe" [
    express .provider .power .user [.«交由关联方或第三方运营»]
      { required := [.«运营需要»] },
    express .user .duty .provider [.«阅读专项说明»]
      { required := [.«使用相关服务»] },
    express .user .effect .provider [.«受相关规则约束»]
      { required := [.«接受相关服务»] }]
    (needs := ["相关服务规则"])

-- 1.5 · 反馈
def art1_5 : Clause :=
  clause 1017 "1.5" "b39b4f3d65d6e64d" [
    express .user .permission .provider [.«反馈», .«邮件联系»]
      { required := [.«疑问意见建议»] }]

-- 2.1 · 官网访问
def art2_1 : Clause :=
  clause 1114 "2.1" "77cda35dad4e4762" [
    express .user .permission .provider [.«官网访问», .«授权市场下载», .«授权平台接口使用»],
    express .provider .possibility .user [.«预装客户端»],
    express .provider .disclaimer .user [.«保证官方版本», .«保证正常使用»]
      { required := [.«非正规来源»] },
    express .provider .disclaimer .user [.«损失赔偿»]
      { required := [.«非官方版致损»],
        excluded := [.«法律另有规定»] }]

-- 2.1@1369 · 限基础试用
def art2_1_1369 : Clause :=
  clause 1369 "2.1@1369" "4e95016d928944df" [
    express .provider .effect .user [.«限基础试用», .«不支持登录备份识别导出»]
      { required := [.«演示版»] }]
    (needs := ["功能展示"])

-- 2.2 · 自备终端
def art2_2 : Clause :=
  clause 1538 "2.2" "dcf3b1425e26f23e" [
    express .user .duty .provider [.«自备终端», .«承担网络费用»]
      { required := [.«使用服务»] },
    express .user .duty .provider [.«联网»]
      { required := [.«使用全部功能»] }]

-- 2.3 · 按终端安装官方版
def art2_3 : Clause :=
  clause 1609 "2.3" "26e62fce454db05b" [
    express .user .duty .provider [.«按终端安装官方版»]]

-- 2.4 · 合法使用
def art2_4 : Clause :=
  clause 1663 "2.4" "a087dd25ecc494ca" [
    express .user .permission .provider [.«合法使用»]
      { required := [.«个人使用», .«非商业»] },
    express .provider .power .user [.«撤销许可»],
    express .provider .effect .user [.«保留未授权权利», .«许可非独占», .«许可不可转让»],
    express .user .ban .provider [.«未授权使用», .«改编», .«复制», .«传播», .«爬虫», .«垂直搜索», .«镜像», .«交易»]
      { excluded := [.«事先明示书面授权»] }]

-- 2.5 · 修改服务
def art2_5 : Clause :=
  clause 1795 "2.5" "cf06c5ea5a0aae2f" [
    express .provider .possibility .user [.«修改服务», .«升级服务», .«中止服务», .«终止服务», .«增加服务», .«替换软件包»]
      { required := [.«运营安全合规或体验需要»] },
    express .user .permission .provider [.«选择更新», .«卸载»],
    express .provider .possibility .user [.«无特别通知更新»]
      { required := [.«安全及一致性需要»] }]

def service : List Clause := [
    paragraph_0,
    paragraph_38,
    paragraph_49,
    art1_1,
    art1_2,
    art1_3,
    art1_4,
    art1_5,
    art2_1,
    art2_1_1369,
    art2_2,
    art2_3,
    art2_4,
    art2_5]

end Lean4Terms.Corporations.ByteDance.Jianying.CN.UserAgreement.Updated20250829H5fe246ae
