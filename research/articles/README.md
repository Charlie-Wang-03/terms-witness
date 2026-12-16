# 企业与专题研究的证据

[剪映素材](commercial-assets/report.md)、[通知与回应机会](notice-opportunity/report.md)和[火山引擎账单](account-cutoff/report.md)均为条件性研究。相邻的 evidence.json 把每份留存版本的指纹、证据位置和自建定理关联起来。资料定位还包括帮助理解上下文的条款。仅讨论评价标准的数学命题可以没有合同前提。

[百度综合报告](baidu/report.md)和[百度网盘专项报告](baidu-netdisk/report.md)同时使用独立协议对象和同目录下的选段模型。来源分层和有限枚举的重放方法见[百度企业研究](../inventory/README.md#百度企业研究)。

[百度搭子专项报告](baidu-dumate/report.md)的[证据](baidu-dumate/evidence.json)连接个人订阅、隐私政策与服务协议。构建项目后运行 `uv run --frozen python research/articles/baidu-dumate/replay.py`，逐行比较 Python 枚举和 Lean 结果。输入依次为许可覆盖、训练用途、经营者身份、材料范围、技术保护、排队时关闭、使用时关闭。0、1、2 分别表示否定、未知、肯定。首项输出对应第 3.3.8 条，随后按分开理解、合并理解各列原判断、排队检查、仅经营者检查、每次使用检查和同时保留保护条件的结果。加 `--search-only` 只运行枚举。

[百度通知专项](baidu-notice/report.md)和[智能云专项](baidu-cloud/report.md)共用[证据](baidu-notice/evidence.json)和[证明](baidu-notice/Notice.lean)。从[初筛表](baidu-notice/search.md)查局部输入与成对规则，再按[复核表](baidu-notice/review.md)核对原文和排除条件。构建项目后运行 `uv run --frozen python research/articles/baidu-notice/replay.py --check`，核对全部局部输入、配对统计及指定例外。运行 `uv run --frozen python research/articles/baidu-notice/controls.py`，逐行核对双重告知、届满和绑定的三值组合，调价算例取第 0 至 10 日，改正算例取第 0 至 7 个工作日且发送不晚于接到、接到不晚于核查。两个脚本都不读取私有语料。

从根目录执行 `python scripts/clean_gate.py --research baidu-dumate` 这样的[研究专项](../../docs/maintenance.md#verification)，按报告或证明核对版本、证据指纹、定理和公理依赖。需要重放所有专题证明时执行 `uv run --frozen python research/articles/check.py`。单独打开一个研究文件时，可能尚未构建其中引用的研究模块。

核验不要求下载协议全文。解释、实际平台行为及法律效果须分别复核。提出不同解释时，可通过[贡献指南](../../CONTRIBUTING.md)提供公开版本、条号与能改变结论的条件。
