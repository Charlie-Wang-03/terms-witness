import Lean4Terms.Domains.Terms.Agreement

namespace Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19

open Lean4Terms.Agreements

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_177 : Clause :=
  clause 177 "@177" "1fa7c72ed683b916" [] (reason := "帮助页操作或积分栏目标题")

-- 平台 · 以下为帮助页操作说明，非现行产品保证
def paragraph_182 : Clause :=
  clause 182 "@182" "bfa1bc171dfdf68d" [
    express .provider .effect .user [.«不编辑修改用户上传文档»],
    express .user .permission .provider [.«在线阅读»],
    express .user .possibility .provider [.«上传获得虚拟积分»],
    express .user .duty .provider [.«登录后下载»] { required := [.«拟下载文档»] },
    express .user .duty .provider [.«支付标价积分»] { required := [.«下载他人标价文档»] }] (needs := ["文库现行产品规则"])

-- 导航 · 页面跳转或界面定位文字
def paragraph_497 : Clause :=
  clause 497 "@497" "50e4b0b3153129cc" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_504 : Clause :=
  clause 504 "@504" "d820e6d45b2251ad" [] (reason := "帮助页操作或积分栏目标题")

-- 登录 · 有账号直接登录，无账号先注册
def paragraph_511 : Clause :=
  clause 511 "@511" "fe69bc07266bd4c5" [
    express .user .permission .provider [.«直接登录使用»] { required := [.«已有百度账号»] },
    express .user .duty .provider [.«先注册账号»] { required := [.«拟上传文档»], excluded := [.«已有百度账号»] }]

-- 封禁 · 禁止两项功能
def paragraph_562 : Clause :=
  clause 562 "@562" "8e047503e350098e" [
    express .user .ban .provider [.«上传文档», .«下载文档»] { required := [.«文库账号被封禁»] }]

-- 入口 · 提交附件和填写简介两步
def paragraph_587 : Clause :=
  clause 587 "@587" "b034129606afa015" [
    express .user .permission .provider [.«点击分享进入提交附件和简介»]]

-- 附件 · 上传步骤标题
def paragraph_684 : Clause :=
  clause 684 "@684" "a9390987eb79dd28" [] (reason := "上传步骤标题")

-- 提交 · 选择文件再确认
def paragraph_702 : Clause :=
  clause 702 "@702" "323d9bf7e926dff7" [
    express .provider .effect .user [.«自动上传»] { required := [.«已选本地附件并开始上传»] }]

-- 格式 · 列举当时支持的文档类型
def paragraph_775 : Clause :=
  clause 775 "@775" "1a7874791a5fea4c" [
    express .provider .effect .user [.«支持所列办公文档及文本格式»]]

-- 批量 · 总量严格小于二十，单位沿用页面
def paragraph_880 : Clause :=
  clause 880 "@880" "3e90324b4fea3383" [
    express .user .permission .provider [.«批量提交附件»] { required := [.«附件数至多十», .«总附件小于二十M»] }]

-- 分拆 · 超过才建议，等于的处理未写
def paragraph_935 : Clause :=
  clause 935 "@935" "13bf46843d99fb8c" [
    express .user .advice .provider [.«分拆上传»] { required := [.«单份文档超过二十M»] }]

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_992 : Clause :=
  clause 992 "@992" "15d9b099c724ce7c" [] (reason := "帮助页操作或积分栏目标题")

-- 标题 · 默认可改，长度及非空限制
def paragraph_1009 : Clause :=
  clause 1009 "@1009" "17bb7f50a5f3e90a" [
    express .provider .effect .user [.«标题默认为附件名»],
    express .user .permission .provider [.«修改文档标题»],
    express .user .duty .provider [.«标题非空且至多二十汉字»] { required := [.«拟上传文档»] }]

-- 简介 · 必填长度限制
def paragraph_1060 : Clause :=
  clause 1060 "@1060" "fbd23425c8ecd59b" [
    express .user .duty .provider [.«简介非空且至多一百汉字»] { required := [.«拟上传文档»] }]

-- 分类 · 推荐合适分类
def paragraph_1125 : Clause :=
  clause 1125 "@1125" "9b6d863ad5a8623c" [
    express .user .advice .provider [.«选择合适分类»]]

-- 售价 · 上传时选定
def paragraph_1182 : Clause :=
  clause 1182 "@1182" "46d83abd5fd93e33" [
    express .user .permission .provider [.«设置财富值售价»] { required := [.«拟上传文档»] }]

-- 免费 · 免费建议与奖励说明
def paragraph_1223 : Clause :=
  clause 1223 "@1223" "ee81b0f1f00e362c" [
    express .user .advice .provider [.«设置免费»],
    express .provider .possibility .user [.«奖励财富值»] { required := [.«设置免费»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_1263 : Clause :=
  clause 1263 "@1263" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_1268 : Clause :=
  clause 1268 "@1268" "7585c4a48e42ad9e" [] (reason := "帮助页操作或积分栏目标题")

-- 查询 · 全文检索及按类型查找
def paragraph_1275 : Clause :=
  clause 1275 "1" "63cf8062aefa54f7" [
    express .user .permission .provider [.«全文或按类型查找»]]

-- 自查 · 登录后查已传文档
def paragraph_1332 : Clause :=
  clause 1332 "2" "b2b86ecda9492e51" [
    express .user .permission .provider [.«在个人文库查看上传文档»] { required := [.«已登录»] }]

-- 通过 · 可见需已上传且获认可
def paragraph_1395 : Clause :=
  clause 1395 "2@1395" "f0421255042e7d4c" [
    express .provider .effect .user [.«已通过且他人可见»] { required := [.«上传成功», .«获其他用户认可»] }]

-- 提交 · 后台自动提交中不可见
def paragraph_1436 : Clause :=
  clause 1436 "2@1436" "b295659f10b56142" [
    express .provider .effect .user [.«提交中且他人不可见»] { required := [.«上传成功», .«后台提交中»] }]

-- 续传 · 仅附件可补
def paragraph_1476 : Clause :=
  clause 1476 "2@1476" "105650d3b964f717" [
    express .provider .effect .user [.«显示提交中»] { required := [.«仅提交附件»] },
    express .user .permission .provider [.«继续完成提交»] { required := [.«仅提交附件»] }]

-- 拒绝 · 未获认可不可见
def paragraph_1526 : Clause :=
  clause 1526 "2@1526" "e67d08ca71b38a22" [
    express .provider .effect .user [.«未通过且他人不可见»] { required := [.«已提交», .«未获认可»] }]

-- 再交 · 仅名称说明不符可改
def paragraph_1564 : Clause :=
  clause 1564 "2@1564" "68e08680d6d8f495" [
    express .user .permission .provider [.«修改后重新提交»] { required := [.«仅名称说明不合规»] }]

-- 附件 · 附件不符建议换文档
def paragraph_1600 : Clause :=
  clause 1600 "2@1600" "103d8761c25638b8" [
    express .user .advice .provider [.«改传高质量文档»] { required := [.«附件不合规»] }]

-- 他人 · 按用户名查看
def paragraph_1633 : Clause :=
  clause 1633 "3" "525a14ff252f7e52" [
    express .user .permission .provider [.«按用户名查看他人文档»]]

-- 目录 · 依分类查找
def paragraph_1666 : Clause :=
  clause 1666 "4" "859b68f413864cc3" [
    express .user .permission .provider [.«按分类查找»]]

-- 导航 · 页面跳转或界面定位文字
def paragraph_1701 : Clause :=
  clause 1701 "4@1701" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_1706 : Clause :=
  clause 1706 "4@1706" "f027521af6432a4d" [] (reason := "帮助页操作或积分栏目标题")

-- 修改 · 提交成功后的可改项目
def paragraph_1713 : Clause :=
  clause 1713 "4@1713" "00233793991111e7" [
    express .user .permission .provider [.«修改标题简介分类及标价»] { required := [.«提交成功»] }]

-- 文字 · 详情页和已通过列表两途径
def paragraph_1749 : Clause :=
  clause 1749 "1@1749" "cb5ee093a3c8f32c" [
    express .user .permission .provider [.«从详情或已通过列表修改标题简介»] { required := [.«已登录», .«本人上传文档»] }] (sources := [1713])

-- 分类 · 详情修改分类
def paragraph_1889 : Clause :=
  clause 1889 "2@1889" "e51e1b07e0d64c9c" [
    express .user .permission .provider [.«详情修改分类»] { required := [.«已登录», .«本人上传文档»] }] (sources := [1713])

-- 价格 · 下载区改价
def paragraph_1948 : Clause :=
  clause 1948 "3@1948" "c2c2daec89169a47" [
    express .user .permission .provider [.«下载区修改标价»] { required := [.«已登录», .«本人上传文档»] }] (sources := [1713])

-- 导航 · 页面跳转或界面定位文字
def paragraph_2004 : Clause :=
  clause 2004 "3@2004" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_2009 : Clause :=
  clause 2009 "3@2009" "6b06544f286c2028" [] (reason := "帮助页操作或积分栏目标题")

-- 阅读 · 升级介绍
def paragraph_2016 : Clause :=
  clause 2016 "3@2016" "b86bfcff6a10b784" [] (reason := "升级介绍")

-- 书签 · 登录才可自动记录
def paragraph_2050 : Clause :=
  clause 2050 "3@2050" "f1723711984ca985" [
    express .user .permission .provider [.«使用书签»] { required := [.«已登录»] },
    express .provider .effect .user [.«自动记录阅读页»] { required := [.«已登录», .«点击书签»] }]

-- 翻页 · 按钮或键盘
def paragraph_2116 : Clause :=
  clause 2116 "3@2116" "6d4439c7e6966465" [
    express .user .permission .provider [.«按钮或键盘翻页»]]

-- 缩放 · 页面称无法显示比例
def paragraph_2174 : Clause :=
  clause 2174 "3@2174" "ce9ae2a49a40346c" [
    express .provider .effect .user [.«无法显示缩放比例»]]

-- 双页 · 默认单页可切换
def paragraph_2204 : Clause :=
  clause 2204 "3@2204" "3e3fec886eaab3d9" [
    express .provider .effect .user [.«通常默认单页»],
    express .user .permission .provider [.«切换双页阅读»]]

-- 全屏 · 阅读模式
def paragraph_2248 : Clause :=
  clause 2248 "3@2248" "421fcace0d1183db" [
    express .user .permission .provider [.«全屏阅读»]]

-- 检索 · 每三页一组
def paragraph_2292 : Clause :=
  clause 2292 "3@2292" "5f038faf10845dac" [
    express .user .permission .provider [.«按三页一组检索及翻查»]]

-- 翻屏 · 滑块操作
def paragraph_2371 : Clause :=
  clause 2371 "3@2371" "a053617733ccaf8c" [
    express .user .permission .provider [.«滑块翻屏»]]

-- 导航 · 页面跳转或界面定位文字
def paragraph_2408 : Clause :=
  clause 2408 "3@2408" "1d989c91fc6e57d9" [] (reason := "页面跳转或界面定位文字")

-- 系列 · 底部链接
def paragraph_2420 : Clause :=
  clause 2420 "3@2420" "4464451acc3b2853" [
    express .user .permission .provider [.«查看系列文档»]]

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_2472 : Clause :=
  clause 2472 "3@2472" "7473694c996c796c" [] (reason := "帮助页操作或积分栏目标题")

-- 字体 · 仅文本阅读器
def paragraph_2513 : Clause :=
  clause 2513 "3@2513" "8cdbc031a306dc5e" [
    express .provider .effect .user [.«三档字体默认中等»] { required := [.«文本文档»] }]

-- 颜色 · 仅背景可选
def paragraph_2548 : Clause :=
  clause 2548 "3@2548" "b5a2ac5fd2c97555" [
    express .user .permission .provider [.«五色背景选择»] { required := [.«文本文档»] },
    express .provider .effect .user [.«不提供字体颜色选择»] { required := [.«文本文档»] }]

-- 目录 · 并非所有文本有目录
def paragraph_2599 : Clause :=
  clause 2599 "3@2599" "be7d7c434aae132e" [
    express .user .permission .provider [.«按目录跳页»] { required := [.«文本文档», .«有目录»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_2662 : Clause :=
  clause 2662 "3@2662" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_2667 : Clause :=
  clause 2667 "3@2667" "0234069b5388743d" [] (reason := "帮助页操作或积分栏目标题")

-- 评价 · 按同一用户标识和文档限一次
def paragraph_2674 : Clause :=
  clause 2674 "3@2674" "33f040c6deee0f6e" [
    express .user .ban .provider [.«重复评价同一文档»] { required := [.«同一用户标识已评»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_2729 : Clause :=
  clause 2729 "3@2729" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_2734 : Clause :=
  clause 2734 "3@2734" "afe63f655a637f96" [] (reason := "帮助页操作或积分栏目标题")

-- 保存 · 下接下载所需条件
def paragraph_2741 : Clause :=
  clause 2741 "3@2741" "d7023244391cfd4f" [
    express .user .permission .provider [.«下载文档»] { required := [.«已登录», .«财富值足额»], excluded := [.«文库账号被封禁»] }]

-- 登录 · 两项必要条件
def paragraph_2779 : Clause :=
  clause 2779 "1@2779" "a647121922689f94" [
    express .user .duty .provider [.«登录并保持账号未封禁»] { required := [.«拟下载文档»] }] (sources := [2741])

-- 积分 · 至少等于标价
def paragraph_2806 : Clause :=
  clause 2806 "2@2806" "ce074662dda467e8" [
    express .user .duty .provider [.«保持财富值不低于标价»] { required := [.«拟下载文档»] },
    express .provider .effect .user [.«扣除标价财富值»] { required := [.«下载他人标价文档»] }] (sources := [2741])

-- 导航 · 页面跳转或界面定位文字
def paragraph_2890 : Clause :=
  clause 2890 "2@2890" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_2895 : Clause :=
  clause 2895 "2@2895" "9fcc6155d897399c" [] (reason := "帮助页操作或积分栏目标题")

-- 文辑 · 对所有用户分享，标题简介建议
def paragraph_2908 : Clause :=
  clause 2908 "2@2908" "8ba2ee835a5f1e3d" [
    express .provider .effect .user [.«文辑公开分享»],
    express .user .advice .provider [.«标题介绍丰富客观»]]

-- 修改 · 创建后仅限列明操作
def paragraph_3024 : Clause :=
  clause 3024 "2@3024" "fd855ce4dc2ed590" [
    express .user .permission .provider [.«修改文辑介绍分类及添加文档»] { required := [.«文辑创建者»] },
    express .user .ban .provider [.«删除文辑»] { required := [.«文辑创建者»] }]

-- 创建 · 登录且至少二级
def paragraph_3060 : Clause :=
  clause 3060 "2@3060" "5a04635566c5bf93" [
    express .user .permission .provider [.«创建文辑»] { required := [.«已登录», .«文库至少二级»] }]

-- 资料 · 关键词可选
def paragraph_3131 : Clause :=
  clause 3131 "2@3131" "c805bc432378628e" [
    express .user .duty .provider [.«填写标题介绍分类»] { required := [.«创建文辑»] },
    express .user .permission .provider [.«填写关键词»] { required := [.«创建文辑»] }]

-- 链接 · 至少三份且均为文库链接
def paragraph_3170 : Clause :=
  clause 3170 "2@3170" "54156cb7ca0e18e8" [
    express .user .duty .provider [.«至少三个文档链接»] { required := [.«提交文辑»] },
    express .user .ban .provider [.«使用非文库链接»] { required := [.«提交文辑»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_3208 : Clause :=
  clause 3208 "2@3208" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3213 : Clause :=
  clause 3213 "2@3213" "cc0e97cbcd13fc7a" [] (reason := "帮助页操作或积分栏目标题")

-- 评分 · 此处标题说文辑但正文写同份文档，不直接认定同一对象
def paragraph_3220 : Clause :=
  clause 3220 "2@3220" "4db5a9556020c156" [
    express .user .permission .provider [.«在文辑页评分»],
    express .user .ban .provider [.«重复给同份文档评分»]] (needs := ["评分对象口径"])

-- 导航 · 页面跳转或界面定位文字
def paragraph_3274 : Clause :=
  clause 3274 "2@3274" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3279 : Clause :=
  clause 3279 "2@3279" "a69a8af96154da8e" [] (reason := "帮助页操作或积分栏目标题")

-- 增补 · 创建者可添加
def paragraph_3290 : Clause :=
  clause 3290 "2@3290" "5a2e77285f3c251a" [
    express .user .permission .provider [.«链接添加文档»] { required := [.«文辑创建者»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_3331 : Clause :=
  clause 3331 "2@3331" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3336 : Clause :=
  clause 3336 "2@3336" "8ca221339d7cb0a8" [] (reason := "帮助页操作或积分栏目标题")

-- 阅读 · 阅读页添加路径
def paragraph_3347 : Clause :=
  clause 3347 "2@3347" "a65b0183bd212c10" [
    express .user .permission .provider [.«阅读页添加文档»] { required := [.«文辑创建者»] }] (sources := [3290])

-- 导航 · 页面跳转或界面定位文字
def paragraph_3379 : Clause :=
  clause 3379 "2@3379" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3384 : Clause :=
  clause 3384 "2@3384" "7e36fec3284a1dfb" [] (reason := "帮助页操作或积分栏目标题")

-- 编辑 · 创建者修改后重交
def paragraph_3391 : Clause :=
  clause 3391 "2@3391" "3280c057dace31aa" [
    express .user .permission .provider [.«修改后重交文辑»] { required := [.«文辑创建者»] }] (sources := [3024])

-- 导航 · 页面跳转或界面定位文字
def paragraph_3440 : Clause :=
  clause 3440 "2@3440" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3445 : Clause :=
  clause 3445 "2@3445" "4f743fcb70840abf" [] (reason := "帮助页操作或积分栏目标题")

-- 积分 · 经验值与财富值是两套量
def paragraph_3457 : Clause :=
  clause 3457 "2@3457" "c0b9f23a38c89e41" [] (reason := "经验值与财富值是两套量")

-- 等级 · 经验决定等级
def paragraph_3476 : Clause :=
  clause 3476 "2@3476" "ebc514dfad65bbe6" [
    express .provider .effect .user [.«依经验值确定等级头衔»]]

-- 消费 · 财富用于下载
def paragraph_3532 : Clause :=
  clause 3532 "2@3532" "ad355cb389f72b7a" [
    express .user .permission .provider [.«以财富值下载文档»]]

-- 兑换 · 页面给出比例及周份数，非当前承诺
def paragraph_3571 : Clause :=
  clause 3571 "2@3571" "b6d163be2b8663a4" [
    express .provider .effect .user [.«每周四百份额度»],
    express .user .permission .provider [.«二百百度Hi积分兑十财富»] { required := [.«有兑换名额», .«距上次兑换满足十天», .«积分足额»] }]

-- 间隔 · 每人十天一次
def paragraph_3661 : Clause :=
  clause 3661 "2@3661" "5927800347cfda9c" [
    express .user .ban .provider [.«十天内重复兑换同一礼品»]] (sources := [3571])

-- 预告 · 未来渠道非已开放
def paragraph_3680 : Clause :=
  clause 3680 "2@3680" "cbc6a7c189ca2889" [
    express .provider .possibility .user [.«增加财富消费渠道»]]

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3708 : Clause :=
  clause 3708 "2@3708" "b4056b3370f6df0b" [] (reason := "帮助页操作或积分栏目标题")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_3723 : Clause :=
  clause 3723 "2@3723" "1e4e01d22a8e405d" [] (reason := "帮助页操作或积分栏目标题")

-- 激活 · 按表头次序记录两类积分
def paragraph_3743 : Clause :=
  clause 3743 "2@3743" "1f95670673e421bf" [
    express .provider .effect .user [.«经验加二十», .«财富加二»] { required := [.«新用户完成激活»] }]

-- 登录 · 仅每日首次
def paragraph_3766 : Clause :=
  clause 3766 "2@3766" "9cbafa0dfddb2eae" [
    express .provider .effect .user [.«经验加二»] { required := [.«当日首次登录»] }]

-- 上传 · 须能被他人看见
def paragraph_3787 : Clause :=
  clause 3787 "2@3787" "d43484f7be72b5cc" [
    express .provider .effect .user [.«每份经验加二»] { required := [.«上传成功», .«其他用户可见»] }]

-- 非零 · 经验及财富分别封顶，超五百段与财富上限关系待核
def paragraph_3809 : Clause :=
  clause 3809 "2@3809" "b15673c9c81b8d2d" [
    express .provider .effect .user [.«每次经验加一每份最多五十», .«每次财富加标价每份最多二百»] { required := [.«他人下载», .«文档标价非零»] },
    express .provider .effect .user [.«每次财富加标价及额外一分»] { required := [.«他人下载», .«文档标价非零», .«下载序号大于五百至六百»] },
    express .provider .effect .user [.«自下不扣不加»] { required := [.«自己下载自己资源», .«文档标价非零»] }] (needs := ["超五百奖励与封顶关系"])

-- 免费 · 序数从一计，五百未超过五百
def paragraph_3986 : Clause :=
  clause 3986 "2@3986" "e67db75fc8f2ad4e" [
    express .provider .effect .user [.«每次经验加一每份最多五十»] { required := [.«他人下载», .«免费文档»] },
    express .provider .effect .user [.«财富加一»] { required := [.«他人下载», .«免费文档», .«下载序号一至二百»] },
    express .provider .effect .user [.«财富加二»] { required := [.«他人下载», .«免费文档», .«下载序号大于五百至六百»] },
    express .provider .effect .user [.«自下不扣不加»] { required := [.«自己下载自己资源», .«免费文档»] }]

-- 评价 · 财富列而非经验列
def paragraph_4143 : Clause :=
  clause 4143 "2@4143" "2f1b30d9e457ad2f" [
    express .provider .effect .user [.«每次财富加一每日最多五»] { required := [.«评价文档»] }]

-- 创建 · 两类分别日封顶
def paragraph_4161 : Clause :=
  clause 4161 "2@4161" "cc90ef997d226af7" [
    express .provider .effect .user [.«每次经验加二每日最多十», .«每次财富加二每日最多十»] { required := [.«创建文辑», .«文库至少二级»] }] (sources := [3060])

-- 收藏 · 超一百次后区分一次和逐次
def paragraph_4206 : Clause :=
  clause 4206 "2@4206" "87995e46b52e657e" [
    express .provider .effect .user [.«一次经验加五十»] { required := [.«收藏超过一百次»], excluded := [.«已获该次奖励»] },
    express .provider .effect .user [.«每增一次财富加一最多五百»] { required := [.«收藏超过一百次», .«新增收藏»] }]

-- 评分 · 按地址与文辑去重
def paragraph_4282 : Clause :=
  clause 4282 "2@4282" "1bff503d846c56d5" [
    express .provider .effect .user [.«每次财富加一每日最多五»] { required := [.«评价文辑»], excluded := [.«同一IP已评该文辑»] },
    express .user .ban .provider [.«重复给同一文辑打分»] { required := [.«同一IP已评该文辑»] }]

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_4320 : Clause :=
  clause 4320 "2@4320" "845353dd63762f61" [] (reason := "帮助页操作或积分栏目标题")

-- 删除 · 经验和财富均扣除
def paragraph_4337 : Clause :=
  clause 4337 "2@4337" "6b554b5da06f51a4" [
    express .provider .effect .user [.«扣除文档全部经验收益», .«扣除文档全部财富收益»] { required := [.«文档上线后被删除»] }]

-- 下载 · 限他人文档
def paragraph_4376 : Clause :=
  clause 4376 "2@4376" "85c9cfbd4f443d65" [
    express .provider .effect .user [.«扣除标价财富值»] { required := [.«他人文档下载成功»] }]

-- 删除 · 管理员删除，经验和财富均扣除
def paragraph_4400 : Clause :=
  clause 4400 "2@4400" "a65df0dc44a66b4d" [
    express .provider .effect .user [.«扣除文辑全部经验收益», .«扣除文辑全部财富收益»] { required := [.«管理员删除文辑»] }]

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_4441 : Clause :=
  clause 4441 "2@4441" "e7d9604bc5794411" [] (reason := "帮助页操作或积分栏目标题")

-- 等级 · 帮助页第1级区间含起点
def paragraph_4460 : Clause :=
  clause 4460 "2@4460" "53a86112e7646772" [
    express .provider .effect .user [.«文库等级1»] { required := [.«经验一至五十»] }] (sources := [3476])

-- 等级 · 帮助页第2级区间含起点
def paragraph_4473 : Clause :=
  clause 4473 "2@4473" "74aad5af3ffa1b5b" [
    express .provider .effect .user [.«文库等级2»] { required := [.«经验五十一至五百»] }] (sources := [3476])

-- 等级 · 帮助页第3级区间含起点
def paragraph_4488 : Clause :=
  clause 4488 "2@4488" "9a33a02ca36a4ac6" [
    express .provider .effect .user [.«文库等级3»] { required := [.«经验五百零一至一千»] }] (sources := [3476])

-- 等级 · 帮助页第4级区间含起点
def paragraph_4505 : Clause :=
  clause 4505 "2@4505" "2dafa960c3d4d396" [
    express .provider .effect .user [.«文库等级4»] { required := [.«经验一千零一至二千五»] }] (sources := [3476])

-- 等级 · 帮助页第5级区间含起点
def paragraph_4523 : Clause :=
  clause 4523 "2@4523" "2e2fc8b49bb3de8e" [
    express .provider .effect .user [.«文库等级5»] { required := [.«经验二千五百零一至五千»] }] (sources := [3476])

-- 等级 · 帮助页第6级区间含起点
def paragraph_4541 : Clause :=
  clause 4541 "2@4541" "76c3cdd2f9c52bdf" [
    express .provider .effect .user [.«文库等级6»] { required := [.«经验五千零一至九千»] }] (sources := [3476])

-- 等级 · 帮助页第7级区间含起点
def paragraph_4559 : Clause :=
  clause 4559 "2@4559" "bc4615dd2e3ff933" [
    express .provider .effect .user [.«文库等级7»] { required := [.«经验九千零一至一万三千»] }] (sources := [3476])

-- 等级 · 帮助页第8级区间含起点
def paragraph_4578 : Clause :=
  clause 4578 "2@4578" "7ecce86d9b46e632" [
    express .provider .effect .user [.«文库等级8»] { required := [.«经验一万三千零一至一万九千»] }] (sources := [3476])

-- 等级 · 帮助页第9级区间含起点
def paragraph_4598 : Clause :=
  clause 4598 "2@4598" "49fc0482b83305de" [
    express .provider .effect .user [.«文库等级9»] { required := [.«经验一万九千零一至二万六千»] }] (sources := [3476])

-- 等级 · 帮助页第10级区间含起点
def paragraph_4618 : Clause :=
  clause 4618 "2@4618" "8fd37d4c0c52370e" [
    express .provider .effect .user [.«文库等级10»] { required := [.«经验二万六千零一以上»] }] (sources := [3476])

-- 头衔 · 文库头衔系列说明，未来预告无具体开放条件
def paragraph_4633 : Clause :=
  clause 4633 "2@4633" "7aa8b0f97d5bb041" [] (reason := "文库头衔系列说明，未来预告无具体开放条件")

-- 导航 · 页面跳转或界面定位文字
def paragraph_4673 : Clause :=
  clause 4673 "2@4673" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_4678 : Clause :=
  clause 4678 "2@4678" "fd63979d3f0a25e7" [] (reason := "帮助页操作或积分栏目标题")

-- 标价 · 标价入账的一般描述，另核封顶
def paragraph_4685 : Clause :=
  clause 4685 "2@4685" "cf4074c7165ce351" [
    express .user .permission .provider [.«设置财富值售价»] { required := [.«分享本人文档»] },
    express .provider .effect .user [.«标价财富转入作者账户»] { required := [.«他人下载»] }] (sources := [3809, 3986])

-- 收益 · 合理标价的效果预期，不设奖励保证
def paragraph_4751 : Clause :=
  clause 4751 "2@4751" "a21b5b58df4b09bc" [] (reason := "合理标价的效果预期，不设奖励保证")

-- 定价 · 可选0、1、2、5、8、10、20分，之后可改
def paragraph_4786 : Clause :=
  clause 4786 "2@4786" "0ef2218c1475b55b" [
    express .user .permission .provider [.«选择规定七档标价»] { required := [.«拟上传文档»] },
    express .user .permission .provider [.«上传后改价»] { required := [.«上传成功»] }]

-- 建议 · 免费也可获系统奖励
def paragraph_4845 : Clause :=
  clause 4845 "2@4845" "106e83c1ce361247" [
    express .user .advice .provider [.«设置免费»],
    express .provider .possibility .user [.«奖励财富值»] { required := [.«他人下载», .«免费文档»] }] (sources := [3986])

-- 导航 · 页面跳转或界面定位文字
def paragraph_4893 : Clause :=
  clause 4893 "2@4893" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_4898 : Clause :=
  clause 4898 "2@4898" "1b188d82ebe13261" [] (reason := "帮助页操作或积分栏目标题")

-- 转换 · 自动转换供浏览
def paragraph_4908 : Clause :=
  clause 4908 "2@4908" "c0d763a4fbd49007" [
    express .provider .effect .user [.«自动转换附件»] { required := [.«上传文档»] }]

-- 风险 · 未列失败率
def paragraph_4968 : Clause :=
  clause 4968 "2@4968" "44fc4f1e65787ec4" [
    express .provider .possibility .user [.«格式转换失败»]]

-- 失败 · 拒绝通过并显示位置
def paragraph_5037 : Clause :=
  clause 5037 "2@5037" "7ad0724ed3baf3ea" [
    express .provider .effect .user [.«拒绝通过且个人中心显示未通过»] { required := [.«转换失败»] }]

-- 重提 · 暂不建议重交，技术解决后另通知
def paragraph_5104 : Clause :=
  clause 5104 "2@5104" "62d9c88d0e036b6b" [
    express .user .advice .provider [.«换文档暂缓重提»] { required := [.«转换失败»] },
    express .provider .duty .user [.«第一时间通知用户»] { required := [.«技术已解决转换失败»] },
    express .user .permission .provider [.«重新提交未通过文档»] { required := [.«技术已解决转换失败»] }]

-- 导航 · 页面跳转或界面定位文字
def paragraph_5187 : Clause :=
  clause 5187 "2@5187" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 导读 · 帮助页操作或积分栏目标题
def paragraph_5192 : Clause :=
  clause 5192 "2@5192" "0bab0ca3722b558c" [] (reason := "帮助页操作或积分栏目标题")

-- 故障 · 可能下载失败或不能使用的原因引语
def paragraph_5200 : Clause :=
  clause 5200 "2@5200" "21ae3341d1b6ed08" [] (reason := "可能下载失败或不能使用的原因引语")

-- 余额 · 可能原因
def paragraph_5232 : Clause :=
  clause 5232 "1@5232" "5fbbdf33cd843abc" [
    express .user .possibility .provider [.«下载失败或无法使用»] { excluded := [.«财富值足额»] }] (sources := [5200])

-- 工具 · 可能原因
def paragraph_5241 : Clause :=
  clause 5241 "2@5241" "82176ed8f14b7efa" [
    express .user .possibility .provider [.«下载失败或无法使用»] { required := [.«使用所列下载工具或内核»] }] (sources := [5200])

-- 频率 · 可能原因
def paragraph_5283 : Clause :=
  clause 5283 "3@5283" "c2d5b067f6233597" [
    express .user .possibility .provider [.«下载失败或无法使用»] { required := [.«下载过快被限制»] }] (sources := [5200])

-- 安全 · 可能原因
def paragraph_5299 : Clause :=
  clause 5299 "4@5299" "9f15fb5349de3700" [
    express .user .possibility .provider [.«下载失败或无法使用»] { required := [.«杀毒软件修改已下载文档»] }] (sources := [5200])

-- 导航 · 页面跳转或界面定位文字
def paragraph_5316 : Clause :=
  clause 5316 "4@5316" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 协议 · 帮助页内协议起点
def paragraph_5321 : Clause :=
  clause 5321 "4@5321" "bf6261048f855e21" [] (reason := "帮助页内协议起点")

-- 进入 · 知道协议另核，异议可不进入
def paragraph_5326 : Clause :=
  clause 5326 "4@5326" "c0d58107bc9aa685" [
    express .user .advice .provider [.«阅读知道及文库协议»],
    express .user .permission .provider [.«选择不进入»] { required := [.«对任一条有异议»] },
    express .user .effect .provider [.«同意遵守前述协议并服从管理»] { required := [.«进入文库»] }] (needs := ["知道协议"])

-- 标准 · 合格文档表标题
def paragraph_5418 : Clause :=
  clause 5418 "4@5418" "448626f0250ecb76" [] (reason := "合格文档表标题")

-- 栏名 · 内容列
def paragraph_5426 : Clause :=
  clause 5426 "4@5426" "49315fe1d1992515" [] (reason := "内容列")

-- 栏名 · 说明列
def paragraph_5429 : Clause :=
  clause 5429 "4@5429" "98fe588fb5059610" [] (reason := "说明列")

-- 栏名 · 示例列
def paragraph_5436 : Clause :=
  clause 5436 "4@5436" "aaa38fb5a7955e55" [] (reason := "示例列")

-- 标题 · 文档标题行
def paragraph_5448 : Clause :=
  clause 5448 "4@5448" "22da6b49bd17d27a" [] (reason := "文档标题行")

-- 文档 · 建议清楚反映内容，特殊字符原则限制
def paragraph_5453 : Clause :=
  clause 5453 "4@5453" "61314de9e7b1c751" [
    express .user .advice .provider [.«清楚准确拟定文档标题»],
    express .user .ban .provider [.«文档标题含特殊字符»] { excluded := [.«特殊字符例外»] }]

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5505 : Clause :=
  clause 5505 "4@5505" "28697e6b436497b0" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«单个字母数字或标点»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5522 : Clause :=
  clause 5522 "4@5522" "137a29816967d263" [] (sources := [5505]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5550 : Clause :=
  clause 5550 "4.B" "ecc8e2b0169b60d7" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«第开头接页面所述编码组合»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5577 : Clause :=
  clause 5577 "4@5577" "cefb03631b20f2eb" [] (sources := [5550]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5702 : Clause :=
  clause 5702 "4.C" "c80a7c6bba30403f" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«标题含所定义网址»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5753 : Clause :=
  clause 5753 "4@5753" "a82ad25249c776c6" [] (sources := [5702]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5844 : Clause :=
  clause 5844 "4.D" "c740691743efb82b" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«含新建文档模式»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5861 : Clause :=
  clause 5861 "4@5861" "841b1bbe4d24ba16" [] (sources := [5844]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5893 : Clause :=
  clause 5893 "4.E" "3e542351b78fe157" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«全部由非字母编码字符组成»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5926 : Clause :=
  clause 5926 "4@5926" "3f2d61c3ca3b4348" [] (sources := [5893]) (reason := "对应格式的样例，不新增判断条件")

-- 标记 · 样例后的孤立编号，未补写缺项
def paragraph_5948 : Clause :=
  clause 5948 "4(2)" "a3bef1330369be28" [] (reason := "样例后的孤立编号，未补写缺项")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_5952 : Clause :=
  clause 5952 "4(2).F" "9bc8e0a04b4a1998" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«含篇章英文缩略前至多两字符后数字»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_5991 : Clause :=
  clause 5991 "4@5991" "ea70cf20ad293837" [] (sources := [5952]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_6038 : Clause :=
  clause 6038 "4(2).G" "3589efb38279bcfe" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«同一字母组成英文串»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6053 : Clause :=
  clause 6053 "4@6053" "ab7fb9cc9f6896f3" [] (sources := [6038]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_6077 : Clause :=
  clause 6077 "4(2).H" "2a71e0edf37ef2d9" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«附件或复件开头»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6095 : Clause :=
  clause 6095 "4@6095" "f90227e04c157a47" [] (sources := [6077]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_6113 : Clause :=
  clause 6113 "4(2).I" "43d9336f19e177ee" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«单一汉字»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6121 : Clause :=
  clause 6121 "4@6121" "c93ead3cc9b2ffca" [] (sources := [6113]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_6130 : Clause :=
  clause 6130 "4(2).J" "9743877a3466a7ec" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«无空格英文串»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6142 : Clause :=
  clause 6142 "4@6142" "9f7673c0394e7a1b" [] (sources := [6130]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文档不规范示例，未断言一定拒绝
def paragraph_6166 : Clause :=
  clause 6166 "4(2).K" "e33c2dbda6c9d0a8" [
    express .provider .effect .user [.«文档标题属不规范示例»] { required := [.«数字加文字标题»] }] (sources := [5453])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6181 : Clause :=
  clause 6181 "4@6181" "0235ef8dada91403" [] (sources := [6166]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑标题行
def paragraph_6195 : Clause :=
  clause 6195 "4@6195" "0e0e3121a3868762" [] (reason := "文辑标题行")

-- 文辑 · 建议清楚反映内容，特殊字符原则限制
def paragraph_6200 : Clause :=
  clause 6200 "4@6200" "fcec20aa9cad0fa0" [
    express .user .advice .provider [.«清楚准确拟定文辑标题»],
    express .user .ban .provider [.«文辑标题含特殊字符»] { excluded := [.«特殊字符例外»] }]

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6252 : Clause :=
  clause 6252 "4@6252" "28697e6b436497b0" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«单个字母数字或标点»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6269 : Clause :=
  clause 6269 "4@6269" "137a29816967d263" [] (sources := [6252]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6297 : Clause :=
  clause 6297 "4(2).B" "2ba1635bd2ffdbae" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«标题含所定义网址»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6348 : Clause :=
  clause 6348 "4@6348" "260a42b89def531c" [] (sources := [6297]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6438 : Clause :=
  clause 6438 "4(2).C" "722d2e41006dc15d" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«全部由非字母编码字符组成»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6471 : Clause :=
  clause 6471 "4@6471" "3f2d61c3ca3b4348" [] (sources := [6438]) (reason := "对应格式的样例，不新增判断条件")

-- 标记 · 样例后的孤立编号，未补写缺项
def paragraph_6493 : Clause :=
  clause 6493 "4(2)@6493" "a3bef1330369be28" [] (reason := "样例后的孤立编号，未补写缺项")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6497 : Clause :=
  clause 6497 "4(2).D" "69c98adacabf2f26" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«同一字母组成英文串»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6512 : Clause :=
  clause 6512 "4@6512" "ab7fb9cc9f6896f3" [] (sources := [6497]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6536 : Clause :=
  clause 6536 "4(2).E" "633a3abe732daf1b" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«单一汉字»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6544 : Clause :=
  clause 6544 "4@6544" "c93ead3cc9b2ffca" [] (sources := [6536]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6553 : Clause :=
  clause 6553 "4(2).F@6553" "3dfa856644e5cb98" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«无空格英文串»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6565 : Clause :=
  clause 6565 "4@6565" "9f7673c0394e7a1b" [] (sources := [6553]) (reason := "对应格式的样例，不新增判断条件")

-- 标题 · 文辑不规范示例，未断言一定拒绝
def paragraph_6589 : Clause :=
  clause 6589 "4(2).G@6589" "619689767f1e26fb" [
    express .provider .effect .user [.«文辑标题属不规范示例»] { required := [.«数字加文字标题»] }] (sources := [6200])

-- 示例 · 对应格式的样例，不新增判断条件
def paragraph_6604 : Clause :=
  clause 6604 "4@6604" "0235ef8dada91403" [] (sources := [6589]) (reason := "对应格式的样例，不新增判断条件")

-- 简介 · 文档和文辑简介行
def paragraph_6618 : Clause :=
  clause 6618 "4@6618" "f0d55d44f480c360" [] (reason := "文档和文辑简介行")

-- 简介 · 合格标准
def paragraph_6628 : Clause :=
  clause 6628 "4@6628" "c99c8a65212f160e" [
    express .user .duty .provider [.«简明介绍主要内容»] { required := [.«填写文档或文辑简介»] }]

-- 相关 · 不合格示例
def paragraph_6652 : Clause :=
  clause 6652 "4@6652" "6db1f4ade352dba5" [
    express .provider .effect .user [.«简介不规范»] { required := [.«简介不相关»] }] (sources := [6628])

-- 广告 · 不合格示例
def paragraph_6663 : Clause :=
  clause 6663 "4(2).B@6663" "a81aa9dd55873dc6" [
    express .provider .effect .user [.«简介不规范»] { required := [.«简介含广告链接或违法内容»] }] (sources := [6628])

-- 联系 · 不合格示例
def paragraph_6691 : Clause :=
  clause 6691 "4(2).C@6691" "e5d42f84b7d7ff8c" [
    express .provider .effect .user [.«简介不规范»] { required := [.«简介含联系方式»] }] (sources := [6628])

-- 附件 · 附件行
def paragraph_6711 : Clause :=
  clause 6711 "4@6711" "6a03057db8050a43" [] (reason := "附件行")

-- 标准 · 版式及内容
def paragraph_6716 : Clause :=
  clause 6716 "4@6716" "95b2dd3dbea9f8ea" [
    express .user .duty .provider [.«清晰排版且不含违反知道原则的非法内容»] { required := [.«提交附件»] }] (needs := ["知道原则"])

-- 附件 · 不合格示例
def paragraph_6748 : Clause :=
  clause 6748 "4@6748" "1c94cf81c3b6d59b" [
    express .provider .effect .user [.«附件不规范»] { required := [.«大量无意义字符»] }] (sources := [6716])

-- 附件 · 不合格示例
def paragraph_6761 : Clause :=
  clause 6761 "4(2).B@6761" "9cb3a70a92abdad0" [
    express .provider .effect .user [.«附件不规范»] { required := [.«色情广告或其他违法内容»] }] (sources := [6716])

-- 附件 · 不合格示例
def paragraph_6787 : Clause :=
  clause 6787 "4(2).C@6787" "07574b90d9e7d84c" [
    express .provider .effect .user [.«附件不规范»] { required := [.«标题简介内容不相关»] }] (sources := [6716])

-- 附件 · 不合格示例
def paragraph_6814 : Clause :=
  clause 6814 "4(2).D@6814" "8d3906e512ea88f2" [
    express .provider .effect .user [.«附件不规范»] { required := [.«过简无分享价值»] }] (sources := [6716])

-- 附件 · 不合格示例
def paragraph_6837 : Clause :=
  clause 6837 "4(2).E@6837" "ecc1359be897ba0c" [
    express .provider .effect .user [.«附件不规范»] { required := [.«无意义拆分多次上传»] }] (sources := [6716])

-- 附件 · 不合格示例
def paragraph_6859 : Clause :=
  clause 6859 "4(2).F@6859" "93f46a8540a6b37f" [
    express .provider .effect .user [.«附件不规范»] { required := [.«含企业通讯录或个人信息»] }] (sources := [6716])

-- 后果 · 风险与确定拒绝分列
def paragraph_6875 : Clause :=
  clause 6875 "4@6875" "9db0a25abf94abfa" [
    express .user .possibility .provider [.«上传不成功»] { required := [.«文档不规范或不标准»] },
    express .provider .possibility .user [.«发现后删除»] { required := [.«发现不规范或不标准文档»] }]

-- 禁限 · 有效规范另核
def paragraph_6924 : Clause :=
  clause 6924 "1@6924" "b3352f71224a3355" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含法律规范禁限内容»] }] (needs := ["中国法律法规及有效规范"])

-- 禁限 · 不通过的列举事由
def paragraph_6978 : Clause :=
  clause 6978 "@6978" "a1467669e455c2cf" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含反对宪法基本原则内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_6994 : Clause :=
  clause 6994 "@6994" "31a48b4e3883591f" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含危害国安泄密颠覆破坏统一内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7025 : Clause :=
  clause 7025 "@7025" "e5a8155a88c40ef7" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含损害国家荣誉利益内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7038 : Clause :=
  clause 7038 "@7038" "d96a83a368f3c155" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含民族仇恨歧视破坏团结内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7060 : Clause :=
  clause 7060 "@7060" "57e1ab6592a5a664" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含违反宗教政策邪教迷信内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7082 : Clause :=
  clause 7082 "@7082" "4da0915b506e8f0d" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含谣言扰乱秩序内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7104 : Clause :=
  clause 7104 "@7104" "08a6a1e627019059" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含色情赌博暴恐教唆犯罪内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7133 : Clause :=
  clause 7133 "@7133" "c7d95e1b5315ae15" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含侮辱诽谤侵权内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7154 : Clause :=
  clause 7154 "@7154" "a06be4f778a5d2f6" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含煽动非法集会等扰序内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7182 : Clause :=
  clause 7182 "@7182" "120007b3acf17904" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含非法民间组织名义活动内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7197 : Clause :=
  clause 7197 "@7197" "8e3f8f1ad4672932" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含虚假有害胁迫侵私骚扰等内容»] }] (sources := [6924])

-- 禁限 · 不通过的列举事由
def paragraph_7246 : Clause :=
  clause 7246 "@7246" "8414314c1e33c79a" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档含其他禁限内容»] }] (sources := [6924])

-- 广告 · 包括垃圾信息
def paragraph_7289 : Clause :=
  clause 7289 "2@7289" "62de3ac61fe96a28" [
    express .provider .effect .user [.«文档不通过»] { alternatives := [.«文档含广告», .«文档含垃圾信息»] }]

-- 广告 · 含暗示性推广
def paragraph_7307 : Clause :=
  clause 7307 "2@7307" "5ed7eeeb9f03f61e" [
    express .user .ban .provider [.«文档包含任何形式广告»]] (sources := [7289])

-- 显示 · 不可显示或乱码
def paragraph_7380 : Clause :=
  clause 7380 "3@7380" "b5092fc2febe9dcd" [
    express .provider .effect .user [.«文档不通过»] { alternatives := [.«文档乱码», .«文档无法正常显示»] }]

-- 自因 · 文档自身问题影响浏览
def paragraph_7397 : Clause :=
  clause 7397 "3@7397" "e87429eb89a72fd7" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档本身问题不保正常浏览»] }] (sources := [7380])

-- 转换 · 正常内容亦可能失败
def paragraph_7432 : Clause :=
  clause 7432 "3@7432" "00ac14e77e0d9a7c" [
    express .provider .effect .user [.«文档不通过»] { required := [.«文档内容正常», .«不可抗因素致转换无法正常显示»] }] (sources := [7380])

-- 原则 · 其他不符合外部原则
def paragraph_7479 : Clause :=
  clause 7479 "4@7479" "5fb89694013a58b5" [
    express .provider .effect .user [.«文档不通过»] { required := [.«其他不符知道文库原则»] }] (needs := ["知道原则", "文库原则"])

-- 导航 · 页面跳转或界面定位文字
def paragraph_7504 : Clause :=
  clause 7504 "4@7504" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 权利 · 版权提示标题
def paragraph_7509 : Clause :=
  clause 7509 "4@7509" "ffb1be42f9d8f22f" [] (reason := "版权提示标题")

-- 上传 · 未授权且无权利人或不侵权例外
def paragraph_7514 : Clause :=
  clause 7514 "4@7514" "7a9151072b94a11b" [
    express .user .ban .provider [.«上传可能侵权文档»] { excluded := [.«获得授权», .«本人合法权利人», .«不侵害第三方权益»] }]

-- 责任 · 用户上传权利纠纷及损失分列
def paragraph_7572 : Clause :=
  clause 7572 "1@7572" "72a16262945410c6" [
    express .provider .effect .user [.«不编辑修改用户上传文档»],
    express .user .ban .otherUser [.«侵犯知识产权或其他合法权益»],
    express .user .liability .provider [.«上传文档责任»] { alternatives := [.«上传文档权利纠纷», .«上传文档侵权»] },
    express .user .duty .userOrThird [.«全额赔偿百度或第三方»] { required := [.«因上传争议或侵权致损»] }]

-- 复制 · 可能侵权且未获同意
def paragraph_7713 : Clause :=
  clause 7713 "1)" "ab7b005d6a37ba8d" [
    express .user .ban .provider [.«上传发布擅自复制修改改编翻译汇编等内容»] { required := [.«可能侵害著作权»], excluded := [.«著作权人同意»] }]

-- 引用 · 适当引用另须署名及不侵权
def paragraph_7787 : Clause :=
  clause 7787 "2)" "30f76920efa0c873" [
    express .user .permission .provider [.«适当引用已发表作品»] { required := [.«介绍评论研究等目的», .«合理范围»] },
    express .user .duty .provider [.«注明作者姓名作品名称»] { required := [.«引用他人已发表作品»] },
    express .user .ban .provider [.«侵害著作权人或其他权利人权益»]]

-- 保证 · 保证违反后平台有权处理
def paragraph_7870 : Clause :=
  clause 7870 "2@7870" "f749011c78791c1e" [
    express .user .duty .provider [.«保证上传文档合法不侵权»] { required := [.«向文库上传»] },
    express .provider .power .user [.«删除相关文档», .«暂停或终止服务»] { required := [.«违反上传保证»] }]

-- 合段 · 异议后删除、解决申请后可恢复、通知后应合理处理
def paragraph_7965 : Clause :=
  clause 7965 "3@7965" "4583feded06a747b" [
    express .provider .power .user [.«删除相关文档»] { required := [.«上传文档侵权», .«第三方向百度提出异议»] },
    express .provider .power .user [.«恢复被删除内容»] { required := [.«内容已删除», .«双方相关法律问题解决», .«据此提出恢复申请»] },
    express .external .duty .provider [.«按步骤事先发出权利通知»] { required := [.«权利人发现文库侵害其权益»] },
    express .provider .duty .external [.«依法采取移除等合理措施»] { required := [.«收到权利通知»] }] (needs := ["百度权利保护声明"])

-- 导航 · 页面跳转或界面定位文字
def paragraph_8210 : Clause :=
  clause 8210 "3@8210" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 使用 · 使用条款标题
def paragraph_8215 : Clause :=
  clause 8215 "3@8215" "4c756f7a46f573ec" [] (reason := "使用条款标题")

-- 授权 · 仅据帮助页，不另加公开前提
def paragraph_8220 : Clause :=
  clause 8220 "3@8220" "15916a79ffeb0afa" [
    express .provider .permission .user [.«永久非独占使用», .«再许可», .«全球免费不可撤销地修改复制发行表演展览网络传播改编翻译汇编»] { required := [.«向文库上传»] }]

-- 盈利 · 许可及合理使用均排除禁令，后果须违反
def paragraph_8324 : Clause :=
  clause 8324 "2@8324" "62fb1dbb6a0ecba8" [
    express .user .ban .provider [.«自行或交第三方营利使用文库所得信息»] { excluded := [.«事先许可», .«符合法定合理使用»] },
    express .userOrThird .liability .provider [.«违法使用后果»] { required := [.«违反文库盈利使用限制»] }] (needs := ["法定合理使用条件"])

-- 观点 · 不担保内容
def paragraph_8413 : Clause :=
  clause 8413 "3@8413" "e297e0a90de63c72" [
    express .provider .effect .user [.«文档不代表百度观点»],
    express .provider .disclaimer .user [.«文档真实完整准确合法保证»]]

-- 账号 · 财富与账号都受限，发现才可封禁
def paragraph_8471 : Clause :=
  clause 8471 "4@8471" "0e5f596e97f6e073" [
    express .user .duty .provider [.«保管文库账号密码»],
    express .user .liability .provider [.«信息遗失不利后果»] { required := [.«自身原因遗失账号密码等»] },
    express .user .ban .provider [.«转让出售文库账号», .«转让出售财富值»],
    express .provider .power .user [.«立即封禁文库账号»] { alternatives := [.«发现转售文库账号», .«发现转售财富值»] }]

-- 暂停 · 公告与免责各有条件
def paragraph_8577 : Clause :=
  clause 8577 "5" "0b92ba6d8955bb84" [
    express .provider .duty .user [.«事先公告»] { required := [.«维护升级等需暂停»] },
    express .provider .disclaimer .user [.«暂停期间损失责任»] { alternatives := [.«硬件故障导致暂停», .«其他不可抗力导致暂停»] },
    express .provider .disclaimer .user [.«调整致文档信息丢失责任»] { required := [.«文库调整致丢失»] }]

-- 更新 · 帮助页保留修改权
def paragraph_8685 : Clause :=
  clause 8685 "6" "1cc78ffbd577adc2" [
    express .provider .power .user [.«随时修改帮助条款»],
    express .user .effect .provider [.«同意遵守全部帮助条款及最新版»] { required := [.«使用文库»] }]

-- 法律 · 补充与优先分别记录
def paragraph_8798 : Clause :=
  clause 8798 "7" "2c75f326b400e3db" [
    express .parties .effect .provider [.«参照国家法律法规»] { required := [.«协议未涉及»] },
    express .provider .priority .user [.«国家法律法规优先»] { required := [.«协议与法律法规冲突»] } (takesPriority := ["国家法律法规"])] (needs := ["国家法律法规"])

-- 解释 · 帮助页最终解释权
def paragraph_8847 : Clause :=
  clause 8847 "7@8847" "40b92e2dafdb81fe" [
    express .provider .power .user [.«最终解释本协议»]]

-- 导航 · 页面跳转或界面定位文字
def paragraph_8863 : Clause :=
  clause 8863 "7@8863" "20ed6c6757829756" [] (reason := "页面跳转或界面定位文字")

-- 咨询 · 指向投诉吧
def paragraph_8868 : Clause :=
  clause 8868 "7@8868" "5840d17a3a6ab68a" [
    express .user .advice .provider [.«到文库投诉吧投诉»] { required := [.«有疑问»] }] (needs := ["百度文库投诉吧"])

def agreement : Agreement where
  version := "baidu-wenku-helpterms-cn-52beaa1997f0141c"
  operator := "百度（帮助页使用的称谓，经营主体及现行版本待核）"
  clauses := [
    paragraph_177, paragraph_182, paragraph_497, paragraph_504,
    paragraph_511, paragraph_562, paragraph_587, paragraph_684,
    paragraph_702, paragraph_775, paragraph_880, paragraph_935,
    paragraph_992, paragraph_1009, paragraph_1060, paragraph_1125,
    paragraph_1182, paragraph_1223, paragraph_1263, paragraph_1268,
    paragraph_1275, paragraph_1332, paragraph_1395, paragraph_1436,
    paragraph_1476, paragraph_1526, paragraph_1564, paragraph_1600,
    paragraph_1633, paragraph_1666, paragraph_1701, paragraph_1706,
    paragraph_1713, paragraph_1749, paragraph_1889, paragraph_1948,
    paragraph_2004, paragraph_2009, paragraph_2016, paragraph_2050,
    paragraph_2116, paragraph_2174, paragraph_2204, paragraph_2248,
    paragraph_2292, paragraph_2371, paragraph_2408, paragraph_2420,
    paragraph_2472, paragraph_2513, paragraph_2548, paragraph_2599,
    paragraph_2662, paragraph_2667, paragraph_2674, paragraph_2729,
    paragraph_2734, paragraph_2741, paragraph_2779, paragraph_2806,
    paragraph_2890, paragraph_2895, paragraph_2908, paragraph_3024,
    paragraph_3060, paragraph_3131, paragraph_3170, paragraph_3208,
    paragraph_3213, paragraph_3220, paragraph_3274, paragraph_3279,
    paragraph_3290, paragraph_3331, paragraph_3336, paragraph_3347,
    paragraph_3379, paragraph_3384, paragraph_3391, paragraph_3440,
    paragraph_3445, paragraph_3457, paragraph_3476, paragraph_3532,
    paragraph_3571, paragraph_3661, paragraph_3680, paragraph_3708,
    paragraph_3723, paragraph_3743, paragraph_3766, paragraph_3787,
    paragraph_3809, paragraph_3986, paragraph_4143, paragraph_4161,
    paragraph_4206, paragraph_4282, paragraph_4320, paragraph_4337,
    paragraph_4376, paragraph_4400, paragraph_4441, paragraph_4460,
    paragraph_4473, paragraph_4488, paragraph_4505, paragraph_4523,
    paragraph_4541, paragraph_4559, paragraph_4578, paragraph_4598,
    paragraph_4618, paragraph_4633, paragraph_4673, paragraph_4678,
    paragraph_4685, paragraph_4751, paragraph_4786, paragraph_4845,
    paragraph_4893, paragraph_4898, paragraph_4908, paragraph_4968,
    paragraph_5037, paragraph_5104, paragraph_5187, paragraph_5192,
    paragraph_5200, paragraph_5232, paragraph_5241, paragraph_5283,
    paragraph_5299, paragraph_5316, paragraph_5321, paragraph_5326,
    paragraph_5418, paragraph_5426, paragraph_5429, paragraph_5436,
    paragraph_5448, paragraph_5453, paragraph_5505, paragraph_5522,
    paragraph_5550, paragraph_5577, paragraph_5702, paragraph_5753,
    paragraph_5844, paragraph_5861, paragraph_5893, paragraph_5926,
    paragraph_5948, paragraph_5952, paragraph_5991, paragraph_6038,
    paragraph_6053, paragraph_6077, paragraph_6095, paragraph_6113,
    paragraph_6121, paragraph_6130, paragraph_6142, paragraph_6166,
    paragraph_6181, paragraph_6195, paragraph_6200, paragraph_6252,
    paragraph_6269, paragraph_6297, paragraph_6348, paragraph_6438,
    paragraph_6471, paragraph_6493, paragraph_6497, paragraph_6512,
    paragraph_6536, paragraph_6544, paragraph_6553, paragraph_6565,
    paragraph_6589, paragraph_6604, paragraph_6618, paragraph_6628,
    paragraph_6652, paragraph_6663, paragraph_6691, paragraph_6711,
    paragraph_6716, paragraph_6748, paragraph_6761, paragraph_6787,
    paragraph_6814, paragraph_6837, paragraph_6859, paragraph_6875,
    paragraph_6924, paragraph_6978, paragraph_6994, paragraph_7025,
    paragraph_7038, paragraph_7060, paragraph_7082, paragraph_7104,
    paragraph_7133, paragraph_7154, paragraph_7182, paragraph_7197,
    paragraph_7246, paragraph_7289, paragraph_7307, paragraph_7380,
    paragraph_7397, paragraph_7432, paragraph_7479, paragraph_7504,
    paragraph_7509, paragraph_7514, paragraph_7572, paragraph_7713,
    paragraph_7787, paragraph_7870, paragraph_7965, paragraph_8210,
    paragraph_8215, paragraph_8220, paragraph_8324, paragraph_8413,
    paragraph_8471, paragraph_8577, paragraph_8685, paragraph_8798,
    paragraph_8847, paragraph_8863, paragraph_8868]

end Lean4Terms.Corporations.Baidu.Wenku.CN.HelpTerms.Observed20261215H52beaa19
