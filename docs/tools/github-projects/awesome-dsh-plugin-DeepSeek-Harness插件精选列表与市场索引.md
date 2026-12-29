# awesome-dsh-plugin：DeepSeek Harness（DSH）插件精选列表与市场索引

> 把 DSH 社区插件编成可浏览目录，同时充当 dsh 插件市场的 format-1 index：`data/` 有约 1.8 万个 YAML，README 中英双语合计近 10 MB。适合找插件、理解 `dsh.bundle` 生态；但它是列表/索引仓库，不是插件本体，海量自动汇总数据的准确性要独立核对。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/标题、`package.json`、ungh 文件清单（18,091 项）与元数据；**未在 DSH 里添加索引源、未安装列表中的任何插件、未运行站点**）
- 适用范围：DeepSeek Harness（dsh）用户与插件开发者；README 称索引适用于 dsh 0.2.1+ 的 Discover 源，GitHub Pages/镜像站也可访问

## 核心结论

- **它是什么**：`awesome-dsh-plugin/awesome-dsh-plugin` 是 DSH 插件的 curated list，并同时作为插件市场索引（format-1 index）。README 说明 dsh 是 DeepSeek 的开源 Agent Harness，模型、工具、沙箱、会话存储、UI 甚至 agent loop 都可插件化；本列表收集可通过 `dsh plugin add` 安装、声明 `dsh.bundle` 清单的社区插件。
- **索引形态**：README 指引在 dsh 0.2.1+ 添加 npm/jsDelivr 托管的 `index.json` 作为 Discover 索引源；`Plugins → Discover → Index sources` 与 `plugin_market` Agent 工具可搜索同批条目。npm 已发布且有已知版本的插件会被索引，仅 GitHub 的条目仍按条目旁的命令安装。
- **体量**：ungh **27,227 Star / 12,935 Fork / 53 关注**；shields **27k / 13k Fork / 27 open Issue / 482 contributors / CC0-1.0**；创建 2026-08-13，最后推送 2026-12-28；**18,091 项文件**：`.yml` 17,908、`.mjs` 62、`.csv` 37、`.json` 23、`.py` 16、`.html` 16、`.md` 10；`data/` 17,899、`.agents/` 74、`scripts/` 62、`site/` 26。
- **文档巨大**：`README.md` **6,562,564 字符**、`README.zh.md` **3,551,831 字符**（中英双列表均内嵌完整条目）；无 Release；`package.json` 版本 0.1.0、`license: CC0-1.0`。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [awesome-dsh-plugin/awesome-dsh-plugin](https://github.com/awesome-dsh-plugin/awesome-dsh-plugin) |
| GitHub 描述 | A curated list of plugins for DeepSeek Harness (dsh) · DeepSeek Harness 插件精选列表 |
| 许可 | **CC0-1.0**（根目录 `LICENSE` 与 package 声明），但被收录插件的许可各自独立 |
| 主语言 | shields 顶层语言 56.7%（未显示名称；文件以 YAML 数据为主，代码为脚本/站点） |
| 统计（ungh） | **27,227 Star / 12,935 Fork / 53 关注**；shields：**27k Star / 13k Fork / 27 open Issue / 482 contributors** |
| 创建 / 更新 / 推送 | **2026-08-13T13:55:31Z / 2026-12-28T23:47:25Z / 2026-12-28T22:53:34Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **18,091 项（ungh 下界）**：`data/`（17,899）、`.agents/`（74）、`scripts/`（62）、`site/`（26）、`.github/`（13）、根目录 12、`design-mocks/`（3）、`.claude/`（2） |
| 包信息 | `awesome-dsh-plugin` 0.1.0，license CC0-1.0；devDependencies 含 `@deepseek-ai/dsh-plugin-market-index`、`dsh-trust-check`、`js-yaml`、`marked`、`semver` |
| 文档 | `README.md` 6.56M 字符；`README.zh.md` 3.55M 字符；另 `LICENSE`、`package.json` 与 `data/` 的 YAML |

## 功能与形态

**（一）人类可读的插件大全。** README 按主题分节（如 “AGI Architecture Exploration”“UI Enhancements”），每条列出插件简介、仓库/npm 链接与安装命令，并提供导航、贡献说明。中文版是完整对应目录，适合按关键词搜索后再去看插件本身。

**（二）机器可读的插件市场索引。** 同一份列表被编译成 format-1 `index.json` 并发布到 npm/jsDelivr，供 dsh Discover 与 `plugin_market` Agent 工具读取；README 说明该索引只覆盖 npm 上有已知版本的插件，GitHub-only 条目需要按文档里的命令安装。`data/` 的 17,899 个 YAML 与 `.yml` 总数一致，说明每插件一条数据。

**（三）配套脚本与徽章。** 仓库含 `scripts/`（mjs/py）、`site/`、`data/` 与 `.agents/`，可直接生成 README/站点/索引；README 有 Awesome、插件数量徽章与 `awesome-dsh-plugin.com` 网站。它是“列表 + 索引基础设施”项目，不是 DSH 核心代码。

**（四）推荐入口。** README 顶部还推荐可选安装 `dsh-market`（另一个插件市场 App）。列表本身对 `dsh-market`、各插件的安全性、质量与维护状态不作独立保证；`dsh-trust-check` 仅出现在 devDependencies，不代表条目已全部通过审查。

## 使用前需要注意

- **⚠️ 列表不是审计报告**：482 贡献者、1.8 万条数据，条目多为社区提交/自动汇总；“被收录”不等于安全、可用或已审阅。安装任意插件前要读其源码、权限、`dsh.bundle` 钩子、npm 发布者与依赖，尤其能执行 shell/MCP/读写凭据的插件。
- **⚠️ 索引内容与命令可信边界**：从 npm/jsDelivr 或站点加载的 `index.json` 会把条目推送到 dsh Discover 与 Agent 工具；索引被篡改可能诱导用户安装恶意包。优先核对官方域名/签名，不要把 README 或索引中的安装命令当作已批准指令。
- **⚠️ 许可**：本仓库 CC0-1.0 只适用于其整理内容，各插件、图标、截图与链接站点有各自许可；商用/二次分发需逐项核对。
- **⚠️ 体量与自动生成**：10 MB 的双语 README、1.8 万 YAML，浏览/解析/克隆成本高；自动汇总可能包含过时版本、失效链接或重复条目，安装命令与最新包状态需以插件仓库为准。
- **⚠️ 未实测**：未把索引添加到任何 dsh，未安装列表里的插件，未验证站点、镜像超时或索引条目的完整性、安全性。

## 什么时候会再看

- 浏览 DSH 社区插件、寻找某类扩展（UI/架构/工具）或评估生态规模时。
- 需要参考“README + YAML 数据 + 脚本生成站点 + npm format-1 市场索引”如何同时服务人与 Agent 时。
- 检查某个 DSH 插件是否在生态列表、或对比列表条目与官方仓库状态时。

## 相关笔记

- [dsh-market：DSH 可视化插件市场](dsh-market-DSH可视化插件市场.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [awesome-dsh-plugin/awesome-dsh-plugin（GitHub）](https://github.com/awesome-dsh-plugin/awesome-dsh-plugin)
- [项目 README](https://github.com/awesome-dsh-plugin/awesome-dsh-plugin/blob/main/README.md)
- [项目站点](https://awesome-dsh-plugin.com/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/awesome-dsh-plugin/awesome-dsh-plugin)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、文件清单与 ungh / shields 快照；未加载索引、未安装插件或访问站点，条目安全性、准确性与可用性均未验证。
