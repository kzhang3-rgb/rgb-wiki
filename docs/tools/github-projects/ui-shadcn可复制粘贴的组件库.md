# shadcn/ui：把组件源码交到你手里的可定制组件集合

> 一个把"组件代码交到你手里"写进自我定位的前端项目：**它的 README 只有一句话级别的自述，真正形态要看仓库结构——是一个 monorepo（`apps/`、`packages/`、`templates/`、`skills/`）**。本笔记只依据这段极短的 README、文件清单与元数据，**未安装、未生成任何组件、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（469 字符，全文极短）、文件清单（6,411 项，ungh 下界）、许可信息（`LICENSE.md` 见于清单，README 声明 MIT）、ungh.cc / shields.io 元数据；**未安装、未运行 CLI、未生成或使用任何组件、未复现**）
- 适用范围：想要一套"复制进自己代码库、可随意修改"的前端组件集合的开发者；README 的用法入口指向官方文档站，**本笔记未打开核实其内容**

## 核心结论

**项目自述（事实）**：

- 官方描述（API 原文）：**"Composable, accessible components with thoughtful defaults. Build your own component library with code you can customize, extend, and make your own."**
- README 原话：**"A set of beautifully designed components that you can customize, extend, and build on... Use this to build your own component library"**，并强调 **"Open Source. Open Code."**
- README 给出的唯一用法入口是文档站 **https://ui.shadcn.com/docs**。
- 许可为 **MIT**（README "License" 段指向 `LICENSE.md`）。
- 仓库确为 **monorepo**：文件清单顶层以 **`apps/`（5,081 项）、`packages/`（979 项）、`templates/`（268 项）、`skills/`（31 项）** 为主，另有 `.github/`（actions 与 issue 模板）。

**我的判断（未经实测）**：

- "把源码复制进你的项目、由你独占"这一分发方式，是它与"装成依赖的黑盒组件库"最大的定位差异；**但这只有 README 的一句话支撑，具体组件清单与 API 细节本笔记未核实**（未验证）。
- 文件清单里同时存在 `packages/`、`templates/`，且 release tag 形如 `shadcn@4.23.1`、`@shadcn/react@0.3.0`，**推测走 npm 分发并按包拆分**；**README 中并未证实**（自述 / 推测）。
- 该仓库 Star 极高，但 **README 内容与它的知名度不成比例地短**，很多常见说法（组件种类、CLI 行为、与 Tailwind 的关系等）**无法从这批材料核实**（未复现）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [shadcn-ui/ui](https://github.com/shadcn-ui/ui)（owner `shadcn-ui`、repo `ui`，规范名与输入一致） |
| 描述（API） | Composable, accessible components with thoughtful defaults. Build your own component library with code you can customize, extend, and make your own. |
| 许可证 | **MIT**（`LICENSE.md`；README "License" 段声明） |
| 关注度 | **129,118 Star / 11,446 Fork / 418 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 741 开放 Issue / 468 贡献者（shields.io，2026-11-27） |
| 创建 / 最近推送 | 2023-01-04 创建 / 2026-11-25 推送 |
| 默认分支 / Release / 文件数 | `main` / 30 Release（**达 ungh 30 条上限，视为"至少 30"**），最新 `shadcn@4.23.1`（2026-11-25）/ 文件清单 6,411 项（ungh 下界） |
| 形态 / 分发方式 | monorepo（`apps` / `packages` / `templates` / `skills`）；文档站 <https://ui.shadcn.com/docs>；release tag 形如 `shadcn@4.x` 与 `@shadcn/react@0.x`（**是否即 npm 包名，README 未证实**） |
| 语言 | 顶层语言占比 86.4%（shields.io，**未核实语言名**） |

## 功能与形态

README 极短：只有一句组件定位、一张 hero 图（`apps/v4/public/opengraph-image.png`）、文档链接、贡献指南入口与 MIT 许可声明。**没有安装命令、组件清单或 CLI 说明**。

从文件清单看，仓库是典型的 monorepo：`apps/`（5,081 项，含文档站目录 `apps/v4`）、`packages/`（979 项）、`templates/`（268 项，项目模板）、`skills/`（31 项）、`.github/`（含 `.github/workflows/` 的发布、镜像校验等流程与 issue 模板）。`.changeset/` 的存在进一步印证"按包发布 + 变更集管理"的 monorepo 工作流。

release tag 的形态（`shadcn@4.23.1`、`@shadcn/react@0.3.0`）说明它把不同包分别打版本。语言占比 86.4% 表明是单一主语言为主，但**具体语言名未核实**。

仓库另有 `RELEASING.md`、`SECURITY.md`、`CONTRIBUTING.md` 等治理文件。以上均来自文件清单，不代表 README 逐条确认。

## 使用前需要注意

- **⚠️ README 极短（469 字符）**：本笔记的"形态"判断多来自文件清单与元数据，**具体组件、CLI 命令与用法均未在 README 中证实**，请以官方文档站为准自行核实。
- **⚠️ 用法入口在外部站点**：README 只给 <https://ui.shadcn.com/docs>，**本笔记未打开该站核实**其安装 / 使用说明。
- **⚠️ Release 只到 30 条上限**：ungh 对 releases 的返回上限为 30 条，**只能确认"至少 30 条"**，最新 tag 为 `shadcn@4.23.1`。
- **⚠️ 开放 Issue 数量大（741）**：反映反馈/贡献活跃度，**不代表软件质量好坏**，请勿据此判断。
- **⚠️ 语言占比只有百分比**：shields 未随附语言名，**语言名未核实**。
- **⚠️ 本笔记未做任何运行验证**：**未安装、未运行任何命令、未生成或使用任何组件、未复现**；功能与形态均以该极短 README、文件清单与元数据为准。

## 什么时候会再看

- 需要一个"**可整份拷进自己仓库、随改随用**"的前端组件集合，而非锁定版本的依赖时。
- 想参考它"**monorepo + 按包发布（`shadcn@4.x` / `@shadcn/react@0.x`）+ 模板与文档站同仓**"的仓库组织方式时。
- 想核实它当前支持的组件、CLI 与主题定制能力时——**需直接看官方文档站与本仓库 `apps/`、`packages/`**，本笔记不足以判断。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- GitHub 仓库：<https://github.com/shadcn-ui/ui>
- 官方文档：<https://ui.shadcn.com/docs>
- 原文：`README.md`（469 字符）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行 CLI、未生成或使用任何组件、未复现**；功能与形态均以该极短 README、文件清单与元数据为准。
