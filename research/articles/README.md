# 企业与专题研究的证据

[剪映素材](commercial-assets/report.md)、[通知与回应机会](notice-opportunity/report.md)和[火山引擎账单](account-cutoff/report.md)均为条件性研究。相邻的 evidence.json 把每份留存版本的指纹、证据位置和自建定理关联起来。资料定位还包括帮助理解上下文的条款。仅讨论评价标准的数学命题可以没有合同前提。

[百度综合报告](baidu/report.md)和[百度网盘专项报告](baidu-netdisk/report.md)同时使用独立协议对象和同目录下的选段模型。来源分层和有限枚举的重放方法见[百度企业研究](../inventory/README.md#百度企业研究)。

在根目录执行 `uv run --frozen python research/articles/check.py`。脚本核对版本与证据指纹，按依赖顺序加载剪映修订研究和企业模型，逐项检查命题与公理。单独打开一个研究文件时，可能尚未构建其中引用的研究模块。

核验不要求下载协议全文。解释、实际平台行为及法律效果须分别复核。提出不同解释时，可通过[贡献指南](../../CONTRIBUTING.md)提供公开版本、条号与能改变结论的条件。
