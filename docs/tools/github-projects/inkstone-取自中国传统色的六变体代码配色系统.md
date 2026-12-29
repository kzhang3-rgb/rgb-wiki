# 墨观 Inkstone：从 526 个中国传统色生成的六变体代码配色

> 它不是随便堆几套暗色主题，而是一套“语义色板 → 一致性校验 → 生成多编辑器主题”的配色工程：六个变体共享同一色相顺序，构建时会拒绝落出对比度/彩度预算的配色。适合在设计系统或主题工程中参考“传统色如何变成可用语法高亮”。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、ungh 文件清单（110 项）、Release 与元数据；**未安装到任何编辑器、未做视觉/无障碍实测**）
- 适用范围：VS Code / Cursor / Windsurf / VSCodium、Ghostty / Kaku 等终端、OpenCode、Zed、DSH 等（以 README 支持列表为准）

## 核心结论

- **它是什么**：`Konata9/inkstone`（墨观）是“从 526 个中国传统颜色长出来”的代码配色系统；不是简单主题文件合集，而是由同一语义色板生成 VS Code、Ghostty、Kaku、OpenCode、Zed 与 DSH 等多端主题的生成器。
- **六个变体**：墨与纸——玄墨（暗）、玄墨 Dimmed、宣纸（暖亮）、宣纸 Dimmed；海与瓷——沧海（暗）、青瓷（亮）。色相顺序统一为“朱 → 蓝 → 绿 → 橙 → 紫 → 青 → 绛”，关键词/错误/删除保留朱砂系，按钮/焦点/选中用各变体的交互蓝；Dimmed 降光但保持深色墨 ≥10.5:1。
- **工程约束**：构建会拒绝落在对比度区间或彩度预算外的配色；文档提供色板对照，展示各变体的画布、关键字、字符串、类型等色值；采用 MIT，便于参考其语义 token 与生成管线。
- **状态**：ungh **306 Star / 18 Fork / 2 关注**；shields **306 / 18 Fork / 1 open Issue / 3 contributors / MIT**；创建 2026-10-21，最后推送 2026-12-18；`package.json` 版本 0.6.0，最新 Release `v0.6.0`（2026-11-16）；共 6 个 Release，GitHub 资产十余个（主题/扩展包）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Konata9/inkstone](https://github.com/Konata9/inkstone) |
| GitHub 描述 | Theme from Chinese traditional color for IDE, Terminal, Agent, etc |
| 许可 | **MIT**（根目录 `LICENSE`，package.json 也是 MIT） |
| 主语言 | TypeScript（`.ts` 60；shields 顶层语言 62.6%），另有 JSON/Markdown 与多端主题产物 |
| 统计（ungh） | **306 Star / 18 Fork / 2 关注**；shields：**306 Star / 18 Fork / 1 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2026-10-21T02:09:59Z / 2026-12-23T05:59:47Z / 2026-12-18T15:56:54Z** |
| 默认分支 / Release | `main`；**6 个 Release**，最新 `v0.6.0`（2026-11-16），此前 v0.5.0、v0.4.0（2026-11-03） |
| 版本 | `package.json` **0.6.0**（与最新 Release 一致） |
| 文件清单 | **110 项（ungh 下界）**：`src/`（32）、`showcase/`（21）、`scripts/`（15）、`packages/`（13）、根目录 9、`site/`（9）、`docs/`（7）、`.github/`（3） |

## 功能与形态

**（一）设计体系先于主题。** 语义色板定义背景、关键字、字符串、类型、错误/删除、焦点/选中、UI 交互蓝等角色；六个变体只调整光线、饱和度与明度，保持相同色相顺序，因此多端主题不只是“调色盘复制”。

**（二）生成器与质量闸门。** `scripts/` 与 `packages/` 把语义色板编译成 VS Code、Ghostty、Kaku、OpenCode、Zed、DSH 等格式；README 称构建阶段检查对比度区间与彩度预算，不满足则拒绝生成。`showcase/` 与 `site/` 提供预览与官网文档。

**（三）色值公开。** README 直接列出六变体画布/关键字/字符串/类型的代表色（例如玄墨 `#14131a`、宣纸 `#f7f4ed`、沧海 `#0d1822`、青瓷 `#e8f0ec`），并链接 `docs/palette.md`；但屏幕观感、代码可读性与个人偏好仍需实际安装试用。

**（四）多端覆盖。** Release 附件按不同编辑器/终端格式分发；安装方式可能在市场（如 VS Code Marketplace 标识 `Konata9.inkstone`）或复制主题文件，细节以 README/文档为准，本笔记不复制操作步骤。

## 使用前需要注意

- **⚠️ 对比度声明不等于全场景无障碍**：README 给了深色墨 ≥10.5:1 等预算，但只覆盖其定义的角色/配色组合；色弱用户、特定显示器和语言语法 token 的辨识度仍需实测。
- **⚠️ 偏好与可读性主观**：传统色主题可能降低某些语义类别之间的区分度（如关键字与错误都来自红系）；长时间编码前先在自己的代码与终端里预览。
- **⚠️ 多端产物需分别安装与核对**：不同编辑器/终端对 token 名称、透明度与斜体粗体支持不同；Release 附件名在 ungh 中未显示，需以 GitHub Releases 页面为准。
- **⚠️ 工程较新**：创建不到三个月，3 贡献者；生成器/测试虽然存在，但未在外部项目大规模验证，先备份原主题/配置。
- **⚠️ 未实测**：未安装到任何 IDE/终端、未查看实际对比度计算脚本、未运行构建或验证生成产物。

## 什么时候会再看

- 想参考“一份语义色板生成 VS Code/终端/Agent 工具多端主题”的生成器与质量闸门设计时。
- 需要带中国传统色系、同时有暗/亮与 Dimmed 变体的代码配色时。
- 给 DSH、OpenCode 或终端选主题，希望知道其色板来源与工程约束时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Konata9/inkstone（GitHub）](https://github.com/Konata9/inkstone)
- [项目 README](https://github.com/Konata9/inkstone/blob/main/README.md)
- [项目官网](https://konata9.github.io/inkstone/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Konata9/inkstone)

> 核验说明：以上基于 2026-12-29 的 README、package.json、Release 与 ungh / shields 快照；未安装试用，配色效果、对比度声明与多端产出均未独立验证。
