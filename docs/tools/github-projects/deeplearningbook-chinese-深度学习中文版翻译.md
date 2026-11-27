# deeplearningbook-chinese：《深度学习》/"花书" 中文翻译

> 需要《深度学习》/"花书"中文版快速查阅（免费 PDF / 在线站点），或研究"开源翻译 + 出版社出版 + 版权取舍"这类案例时看这篇。

- 状态：草稿
- 最近核验：2026-11-27（阅读了仓库根 `README.md`（6,420 B）、各章 `README.md` 占位、`01-files.txt` 目录清单与 ungh.cc / shields.io 元数据快照；**未 clone、未运行任何脚本、未下载 PDF、未逐章核对译文质量**）
- 适用范围：想读《深度学习》/"花书"中译版的读者；研究中文翻译类开源仓库的样本；无需安装环境（读 PDF / 网页即可）

## 核心结论

这是 exacity 团队对 Ian Goodfellow 等《Deep Learning》（业界俗称 "花书"）的中文翻译项目，由 4 位译者分工完成 20 章，并与人民邮电出版社合作出版了纸质版。仓库交付的是**书稿**（LaTeX 源码 + 转换出的 Markdown + PDF 电子版 + 在线站点），不是软件。

**项目自述（事实）**：README 原文写明"在众多网友的帮助和校对下，中文版终于出版了。尽管还有很多问题，但**至少 90% 的内容是可读的，并且是准确的**"。译者分工（README 原文）：第 1、4、7、10、14、20 章及第 12.4、12.5 节由 `@swordyork` 负责；第 2、5、8、11、15、18 章由 `@liber145` 负责；第 3、6、9 章由 `@KevinLee1110` 负责；第 13、16、17、19 章及第 12.1 至 12.3 节由 `@futianfan` 负责。README 还称"由于版权原因，我们不再更新此初版 PDF 文件，请大家以最终的纸质版为准。（**但源码会一直更新**）"。

**我的判断（未经实测）**：README 自称"90% 可读且准确"，但我**未逐章通读译文**，无法评估实际翻译质量；"源码会一直更新"与实际状态不符——`master` 分支最后推送停在 2019-12-03（见下），距今约 6 年未动。叠加**无许可证 + 原书版权边界 + 已停更**三点，它更适合**个人学习参考**，不宜再分发或商用。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [exacity/deeplearningbook-chinese](https://github.com/exacity/deeplearningbook-chinese) |
| 描述 | Deep Learning Book Chinese Translation（《深度学习》/"花书"中文翻译） |
| 许可证 | **无**（shields.io 显示 `license=not specified`，仓库未见 `LICENSE` 文件）；README 声明"可用于学习研究目的，不得用于任何商业行为"（核验于 2026-11-27） |
| 主语言 | 抓取结果未给出语言名称；shields.io 显示最大语言占比 `99.7%`；仓库文件以 LaTeX（`.tex`）与 Markdown（`.md`）为主（核验于 2026-11-27） |
| 关注度 | **ungh.cc**：38,009 Star、9,156 Fork、2,157 关注；**shields.io**：38k Star、9.2k Fork、65 开放 Issue、15 位贡献者（核验于 2026-11-27，**两源数值并存记录**） |
| 维护状态 | 默认分支 `master`；2016-12-07 创建，最后推送 **2019-12-03**（已停更）；元数据 `updatedAt` 为 2026-11-24（属仓库元信息刷新，非内容更新）（核验于 2026-11-27） |
| 发行版 | Release **首次抓取失败（未核实）**，补抓得 **7 个**，最新为 `v0.5-beta`（核验于 2026-11-27） |
| 文件数 | 161（核验于 2026-11-27） |
| 话题（topics） | 未核实 |

## 功能与形态

**定位**：中文翻译项目，交付物是"书"。仓库不提供可执行的软件，无构建 / 部署流程。

**译文形态**（据 README 与目录判断）：

- **PDF**：README 首推"请直接下载 PDF 阅读"，对应 Release `v0.5-beta` 的 `dlbook_cn_v0.5-beta.pdf`；README 明确"不打算提供 EPUB 等格式"。
- **在线站点**：由 Markdown 转换生成的网页，入口为 https://exacity.github.io/deeplearningbook-chinese ，README 的致谢表里每章都链到该站点对应页。
- **Markdown**：`docs/_posts/` 下每章一个 `.md`（如 `docs/_posts/2016-12-01-Chapter1_introduction.md`），由 `scripts/convert2md.sh` 从 LaTeX 转换生成；README 称"原则是不直接修改 md 文件"。
- **LaTeX 源码**：每章一个 `.tex`（如 `Chapter1/introduction.tex`、`Chapter7/regularization.tex`），另有 `dlbook_cn.tex` 主编译文件、`math_symbol.tex`、`notation.tex`、`terminology.tex` 等辅助文件与 `Makefile`。
- **HTML**：README 建议读者自行用 `pdf2htmlEX` 将 PDF 转为 HTML。

**内容组织**：根目录 `README.md` 即总目录 + 校对致谢表（20 章 + 参考文献）；每章目录含 `.tex`、`annotations.txt`（校对建议）与 `README.md`。注意：各章 `README.md` 经实测**只是占位标题**（内容仅一行"第X章笔记"，7~8 字节），并非章节正文，正文在 `.tex` / `docs/_posts/*.md` 中。

**其他**：README 提到因版权不提供图片与 `bib`；稿费捐赠情况记录在仓库 `donation.pdf` 中（README 称捐给"杉树公益"）。

```text
Chapter1..Chapter20/    每章 .tex（译稿源码）+ annotations.txt（校对建议）+ README.md（占位）
docs/_posts/            由脚本从 LaTeX 转换出的每章 .md
docs/                   Jekyll 站点（_layouts / _includes / _sass / assets）
scripts/convert2md.sh    LaTeX → Markdown 转换脚本
dlbook_cn.tex, Makefile LaTeX 主编译入口
```

## 使用前需要注意

- **⚠️ 无许可证**：仓库没有 `LICENSE` 文件，shields.io 显示 `license=not specified`。这意味着默认"保留所有权利"，任何再分发 / 商用前都应先回源确认授权（核验于 2026-11-27）。
- **⚠️ 原书版权边界**：README 明确"由于版权问题，我们不能将图片和 `bib` 上传"、"可用于学习研究目的，不得用于任何商业行为"，并称"出于版权原因，我们不再更新此初版 PDF 文件"。翻译是原书的演绎作品，译文权利仍受原作者与出版社约束。
- **⚠️ 已停更**：README 声称"源码会一直更新"，但 `master` 分支最后推送为 2019-12-03（核验于 2026-11-27），实际约 6 年未更新，把它的内容当作已定稿版本看待更合适。
- **⚠️ 数据口径不一致**：Star / Fork 在 ungh.cc（38,009 / 9,156）与 shields.io（38k / 9.2k）两源有差异，本笔记并存记录，具体数字随时可能变化（核验于 2026-11-27）。
- **⚠️ 部分字段未核实**：Release 首次抓取失败，补抓为 7 个；仓库话题（topics）与主语言名称未取到，均记为"未核实"。
- **⚠️ 内容是译文而非软件**：不涉及构建、部署或代码审计，价值在译文与阅读体验；各章 `README.md` 只是占位，别误当作章节正文。

## 什么时候会再看

- 需要《深度学习》/"花书"中文版随时查阅（免费 PDF / 在线站点）时。
- 想研究"民间开源翻译 + 出版社出版 + 版权取舍"这类中文技术书翻译案例时。
- 想参考其 LaTeX → Markdown 转换脚本与 Jekyll 站点组织，做同类书稿工程化时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为中文翻译成品，但许可写法不同**：[SystemDesign：系统设计面试内幕指南（中文翻译）](SystemDesign-系统设计面试内幕指南中译.md)——那是系统设计面试书的中译稿（声明 BSD-3-Clause + 译者非商业声明），本篇是深度学习教材的中译稿（**无许可证**）；可对照两类"翻译稿 + 许可证口径"的处理差异。
- **同为中文成体系学习资料，一译一著**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——那是浙大团队**原创**的大模型基础教材（PDF 分发、CC BY-NC-ND 4.0），本篇是《深度学习》的**翻译**稿（无许可证）；可对照"原创教材"与"翻译教材"在内容组织与许可上的取舍。
- **把书中原理落地成可运行代码**：[LLMs-from-scratch：从零手写并训练一个 GPT 式 LLM 的官方配套代码仓库](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md)——本篇讲深度学习原理（偏"读"），那篇是可运行 notebook（偏"动手写"）；想弄清"书里那一节对应代码里哪一段"时两篇对着看。

## 参考来源

- 项目仓库与 README：https://github.com/exacity/deeplearningbook-chinese
- 在线站点（README 提供）：https://exacity.github.io/deeplearningbook-chinese
- PDF 电子版（README 提供，Release `v0.5-beta`）：https://github.com/exacity/deeplearningbook-chinese/releases/download/v0.5-beta/dlbook_cn_v0.5-beta.pdf
- 原书官方站点（README 引用）：https://www.deeplearningbook.org/
- 元数据（Star / Fork / 时间 / Issue 等）：ungh.cc 与 shields.io（核验于 2026-11-27）

以上信息核验于 2026-11-27。
