# 火星编辑器（Mars Editor）：把 Markdown 转成公众号可粘贴内联样式富文本

> 针对微信公众号编辑器会丢弃 `<style>` 与 `class` 的特点，只生成内联 `style` 的 Markdown 编辑器；带实时预览、三档排版密度、本地图片 IndexedDB 存储、完整草稿备份与 PNG 长图导出。最适合“在本地写好，再整篇粘贴到公众号”的流程。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、ungh 文件清单（35 项）与元数据；**未安装依赖、未启动开发服务器、未实际粘贴到公众号后台**）
- 适用范围：现代浏览器；开发者可本地运行或部署到 Cloudflare Pages；数据主要保存在浏览器 IndexedDB

## 核心结论

- **它是什么**：`whyubel1eve/Mars-Editor-Web`（火星编辑器，package 名 `wechat-mp-editor`）是面向微信公众号排版的本地 Markdown 编辑器：把 Markdown 转成**内联样式富文本**，复制后在公众号编辑器粘贴，尽量保持与预览一致。
- **关键设计**：不产出 CSS 类，主题系统直接产出内联 `style` 字符串，因为微信编辑器只保留内联样式；图片以 data URI 内嵌，README 称实测粘贴到公众号后台可原样保留。
- **功能**：Markdown 实时预览与滚动同步；多套浅色/深色纸底主题；紧凑/标准/宽松三档密度；代码高亮、脚注、`==高亮==`；`IndexedDB` 存图片与草稿；导入 `.md/.markdown/.txt` 与备份 `.zip`；导出当前草稿、全部备份（草稿+原图+`manifest.json`）；导出 750px 宽正文 PNG 长图。
- **状态**：ungh **254 Star / 46 Fork / 1 关注**；shields **263 / 47 Fork / 2 open Issue / 1 contributor**；创建 2026-08-19，最后推送 **2026-09-10**；**无 Release、无 LICENSE 文件**，`package.json` 为 `private: true` 且未声明 license。技术栈 React 19 / TypeScript / Vite 7 / CodeMirror 6 / markdown-it / highlight.js。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [whyubel1eve/Mars-Editor-Web](https://github.com/whyubel1eve/Mars-Editor-Web) |
| GitHub 描述 | Markdown 写作，一键转成内联样式富文本，粘贴到微信公众号编辑器即可无损还原。 |
| 许可 | **未提供 LICENSE 文件，shields 显示 `not specified`**；package 标 `private`，默认保留所有权利，除非作者另行授权 |
| 主语言 | TypeScript（`.ts` 14、`.tsx` 7；shields 顶层语言 76.0%） |
| 统计（ungh） | **254 Star / 46 Fork / 1 关注**；shields：**263 Star / 47 Fork / 2 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-08-19T06:00:26Z / 2026-11-28T01:56:19Z / 2026-09-10T13:39:36Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **35 项（ungh 下界）**：`src/`（21）、根目录 9、`public/`（3）、`.claude/`（1）、`tools/`（1） |
| 包信息 | `package.json`：`wechat-mp-editor` 0.0.0、`private: true`、ESM；构建用 `vite`，测试页含 `wrangler` 部署依赖 |

## 功能与形态

**（一）粘贴保真路线。** 预览与复制的是同一套内联样式；复制操作走浏览器剪贴板写入富文本。README 保留 `tools/wechat-paste-test.html` 作为实测页，含 data URI 图片、https 远程图片、图文混排、外链四个用例，用于微信改行为后的回归测试。

**（二）本地优先的草稿与图片。** 草稿与图片放在浏览器 IndexedDB；因清浏览器数据会丢失，提供 Markdown、ZIP 备份与恢复；ZIP 读写自己实现，压缩委托浏览器 `CompressionStream`，不引第三方库；图片导出为 `![[名字]]` 引用。

**（三）长图导出。** 通过 `<foreignObject>` 序列化真实 DOM，以内联样式+data URI 生成 750px 宽的正文 PNG；长文与复杂字体/图片可能受浏览器渲染限制。

**（四）部署方式。** README 提到线上站点在 Cloudflare Pages 手动直传部署；推到 `main` 不会自动更新线上，需要本地执行 deploy 命令（本笔记不复制命令）。

## 使用前需要注意

- **⚠️ 未声明许可证**：仓库无 LICENSE、package 私有且 `license` 未填；复制、二次分发或商用前必须取得作者明确授权，不能因公开仓库即视为开源。
- **⚠️ 依赖微信编辑器行为**：内联样式、data URI、剪贴板格式都受微信后台实现影响；微信规则改变时粘贴可能丢样式/图片，README 的实测页正是为此准备，发布前应自测。
- **⚠️ 浏览器本地数据不保险**：IndexedDB 会因清缓存、隐私模式或无痕窗口丢失；重要草稿必须导出 ZIP 备份，避免只留浏览器存储。
- **⚠️ 项目久未更新**：最后推送 2026-09-10，仅 1 位贡献者、无 Release；依赖版本与微信现行编辑器兼容性未验证。
- **⚠️ 未实测**：未安装运行、未粘贴到公众号、未导出长图或恢复备份，README 的“无损”仅代表作者自测结论。

## 什么时候会再看

- 需要把 Markdown 写成公众号文章，并尽量保留排版与图片时。
- 想研究如何将 Markdown 主题转成内联样式剪贴板 HTML、或 ZIP+IndexedDB 本地草稿备份时。
- 微信编辑器改版导致粘贴样式丢失，需要回归测试页面排查时。

## 相关笔记

- [Obsidian Skills：Obsidian 官方 Agent 技能集](obsidian-skills-Obsidian官方Agent技能集.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [whyubel1eve/Mars-Editor-Web（GitHub）](https://github.com/whyubel1eve/Mars-Editor-Web)
- [项目 README](https://github.com/whyubel1eve/Mars-Editor-Web/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/whyubel1eve/Mars-Editor-Web)

> 核验说明：以上基于 2026-12-29 的 README、package.json 与 ungh / shields 快照；未安装运行、未向公众号粘贴，样式保真与数据恢复均未验证。
