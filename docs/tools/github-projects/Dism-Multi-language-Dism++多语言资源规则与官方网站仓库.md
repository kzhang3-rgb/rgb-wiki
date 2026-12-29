# Dism-Multi-language：Dism++ 多语言资源、规则与官方网站仓库

> `Chuyu-Team/Dism-Multi-language` 是 Windows 工具 **Dism++** 的资源与发布仓库：语言 XML、`Data.xml` 清理/优化规则、官网与帮助文档、崩溃统计后台，以及主程序 Release 二进制。它不是常规应用源码仓，主程序只以约 3.7 MB 的 Release 包出现；热度高但版本停留在 2023 年。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md`（1,902 字符）、ungh 文件清单（220 项）、Release 与元数据；**未下载 Release 二进制、未在 Windows 上运行 Dism++、未验证任何清理/优化规则**）
- 适用范围：Dism++ 主程序为 Windows 工具；本仓为多语言资源/官网/规则，不提供 Linux/macOS 版本

## 核心结论

- **它是什么**：README 开门见山：“Dism++ resource files for supporting translation to various languages”，开发默认语言是简体中文。仓库承载 `Data.xml`（提供清理与优化规则）、`Languages/`（16 种语言 XML）、`www.chuyu.me/`（官网及帮助文档）、`chuyu-analysis/`（崩溃统计后台）与 `RCMake/`（资源编译相关）。
- **热度与状态**：ungh **21,011 Star / 1,253 Fork / 219 关注**；shields **21k / 1.3k Fork / 331 open Issue / 32 contributors / MIT**；创建 2016-11-26，2026-12-28 仍有元数据更新、最后 push 2026-10-09；**220 项文件**（`.png` 58、`.md` 38、`.xml` 32、`.jpg` 19、`.js` 17、`.css` 14、`.html` 13、`.php` 4）。
- **发布版本**：**4 个 Release**，最新 `v10.1.1002.2`（**2023-03-26**）附件约 3.77 MB、累计 1,859,011 次下载；前一版 `v10.1.1002.1`（2021-08-29）另有约 96.6 MB 的附加包，最早可见 `v10.1.1001.10`（2020-01-18）。仓库 2026 年仍在更新资源，主程序版本已三年多未发。
- **定位提醒**：`Data.xml` 是清理/优化*规则*，真正的系统删除/修改由 Dism++ 可执行程序完成；本仓清单里看不到 C#/C++ 主程序源码或构建脚本，主程序只在 Release 分发二进制。这不是可审计的 Dism++ 源码仓。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Chuyu-Team/Dism-Multi-language](https://github.com/Chuyu-Team/Dism-Multi-language) |
| GitHub 描述 | Dism++ Multi-language Support & BUG Report |
| 许可 | **MIT**（根目录 `LICENSE`） |
| 主语言 | 资源为主；shields 顶层语言 34.7%；`.xml` 32、`.php` 4、`.js` 17、`.css` 14、`.html` 13，另有大量 PNG/JPG |
| 统计（ungh） | **21,011 Star / 1,253 Fork / 219 关注**；shields：**21k Star / 1.3k Fork / 331 open Issue / 32 contributors** |
| 创建 / 更新 / 推送 | **2016-11-26T06:45:37Z / 2026-12-28T14:31:00Z / 2026-10-09T08:19:25Z** |
| 默认分支 / Release | `master`；**4 个 Release**，最新 `v10.1.1002.2`（2023-03-26） |
| 文件清单 | **220 项（ungh 下界）**：`www.chuyu.me/`（176）、`Languages/`（19）、根目录 11、`RCMake/`（7）、`chuyu-analysis/`（6）、`.github/`（1） |
| 主要资产 | Release：多语言资源包/主程序 3.7–3.8 MB、附加 cab 约 95–97 MB；源码树：`Data.xml`、`Languages/*.xml`、官网静态/文档、语言 XML |

## 功能与形态

**（一）翻译资源（`Languages/`）。** README 列出 16 个界面翻译：保加利亚语、捷克语、德语、英语、西班牙语、法语、匈牙利语、意大利语、日语、韩语、波兰语、葡萄牙语、俄语、土耳其语、简体中文、繁体中文，每个 XML 对应一组贡献者；官网和帮助文档另有 9 种语言版本（`www.chuyu.me/`）。

**（二）清理与优化规则（`Data.xml`）。** README 说该文件“provides cleanup and optimization rules”；仓库里有 RCMake（编译资源/脚本）与 `chuyu-analysis/` 崩溃统计后台。规则本身是声明式数据，但会驱动主程序删除文件、改注册表/系统组件，影响范围取决于主程序实现与规则内容——本笔记未审计。

**（三）网站、文档与社区。** `www.chuyu.me/` 占 176 项，是官网与帮助文档的静态资源；README 有各语言贡献者名单、中文/英文/德文等文档分支信息。GitHub Issue 数 331 是历史积累，README/Issue 也承载中文用户反馈。

**（四）发布历史。** 最新 Release 是 2023-03 的 10.1.1002.2，之后没有新 Release；较旧版本附件含 96 MB 级 cab（可能用于 Windows 更新/组件），但未下载，不判断具体内容。MIT 许可覆盖仓库资源；主程序二进制是否有独立许可/EULA 仍需看 Release。

## 使用前需要注意

- **⚠️ 不是 Dism++ 源码仓**：README 与文件清单显示这个仓库以语言包、规则 XML、官网与脚本为主，而非完整应用源码；因此“有 2.1 万 Star、MIT”不等于 Dism++ 主程序可被独立审计或自由再构建。下载 Release 二进制时需核对来源/签名与哈希。
- **⚠️ 高权限系统工具风险**：Dism++ 类工具以管理员权限清理、优化、修改 Windows 组件/注册表/启动项；错误规则或第三方修改版可能导致应用/驱动/启动异常。使用前备份系统与重要数据，逐条核对清理项。
- **⚠️ 版本陈旧与未关闭 Issue**：最新 Release 已 3 年多（2023-03），331 个 open Issue，不应假定适配最新 Windows 11/Server 版本；中文 README 也提醒不要用于商业分发/内置修改（需以原文为准）。
- **⚠️ 下载物大、缺少构建链**：96 MB 级附件与 3.7 MB 主程序并不仅由源码构建；未核验数字签名、是否含捆绑/推广、是否有已知漏洞或恶意改动。
- **⚠️ 未实测**：未下载二进制、未运行 Dism++、未验证翻译完整/规则效果/崩溃统计后台。

## 什么时候会再看

- 需要 Dism++ 各语言界面 XML、清理/优化规则或官网帮助文档源文件，做翻译/文档/规则维护时。
- 对比“应用主体不在这、仓库只放资源/规则/发布物”的 Windows 工具维护方式时。
- 评估老旧系统清理工具在最新 Windows 上的适用性与风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Chuyu-Team/Dism-Multi-language（GitHub）](https://github.com/Chuyu-Team/Dism-Multi-language)
- [项目 README](https://github.com/Chuyu-Team/Dism-Multi-language/blob/master/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Chuyu-Team/Dism-Multi-language)

> 核验说明：以上基于 2026-12-29 的 README、文件清单、Release 元数据与 shields；未下载或运行，功能、规则效果、二进制安全与主程序兼容性均未验证。
