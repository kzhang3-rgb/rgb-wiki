# dsh-client-ui-skin-claude：给 DeepSeek Harness Web 界面换上 Claude 风格皮肤

> 记录一枚**给 DeepSeek Harness（dsh）Web GUI 换皮的插件**（`PAKIKNOWLEDGE/dsh-client-ui-skin-claude`）：把 dsh 的网页界面重映射成 **Claude / Anthropic 的设计语言**——暖黑画布（`#141413`）+ 陶橙点缀（`#d97757`）+ 暖白（`#faf9f5`）、大圆角输入框、细滚动条，并内置 Anthropic 字体切换（Sans UI / Serif 正文 / Mono 代码），跟随原生亮 / 暗主题。三条先记住：**它只是一层"皮肤插件"，靠 DSH 的 `bundle` / `cordis.patch.yml` 挂载，不碰宿主源码**；**字体文件（Anthropic 三个 `.ttf`）是 Anthropic 专有字体、仅供个人使用、不适用 MIT，且 npm 包不分发它们**；**未安装、未运行，观感与兼容性未验证**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 全文（82 行）、`README.en.md`、`LICENSE`、`package.json`、`skin.json`、`cordis.patch.yml`、文件清单（16 项）与 ungh / shields 元数据；**未安装 DSH、未安装本插件、未运行、未查看任何实际界面 / 截图原图**）
- 适用范围：**服务于 DeepSeek Harness（dsh）的 `web` profile**；`peerDependencies` 为 `react ^18.2.0` 与 `@deepseek-ai/cordis ^4.0.1`；安装走 `dsh plugin` 命令，装后需重启 `dsh web`

## 核心结论

**一句话定位（API 描述）**：**"Claude-style skin for DeepSeek Harness (dsh) Web GUI — warm-black canvas, Anthropic clay accent, serif UI"**（README 中文：**"Claude 风格的 DSH Web 界面皮肤：暖黑画布、陶橙点缀，内置 Anthropic 字体切换，跟随原生亮/暗主题"**）。

**① 它是一个"纯换皮"的 DSH 插件，不动宿主源码。** 形态是 dsh 官方插件形状：`package.json` 里声明 `dsh.bundle.patch = ./cordis.patch.yml` 与 `dsh.client.platform = web`；`cordis.patch.yml` 只做一件事——往 web 插件花名册里 `insert` 一行 `id: ui-skin-claude` / `name: '@pakiknowledge/dsh-client-ui-skin-claude'`。真正的界面改造在 `lib/`（`index.js` + `client.js`）里，通过**重映射 dsh 的设计 token**实现，`skin.json` 自述"全部通过 dsh 设计 token 重映射，跟随原生亮/暗主题"。

**② 配色与字体是两大卖点。** `skin.json` 给出的品牌色板：**暖黑 `#141413`、陶橙 `#d97757`、暖白 `#faf9f5`**；皮肤 id `claude`、名称"Claude 深色"、`accent` `#d97757`、`bodyAttr` `data-dsh-claude`、tags 含 `claude / anthropic / dark / warm-black / clay / minimal`。**字体有三种模式**（`fontModes`：`anthropic` / `skin` / `system`）：**Anthropic 原生（默认）** = UI 用 Anthropic Sans、对话正文用 Anthropic Serif、代码用 Anthropic Mono；**皮肤衬线** = 保留原衬线 UI（如 Georgia）；**系统默认** = 不覆盖 dsh 字体。在 **设置 → 常规 → 字体风格** 里切换，立即生效并存入浏览器 `localStorage`。

**③ 字体文件是 Anthropic 专有字体，且不适用 MIT。** 仓库 `fonts/` 下放三个 `.ttf`（`AnthropicSansWebText.ttf`、`AnthropicSerifWebText.ttf`、`AnthropicMonoVariable.ttf`）；`LICENSE` 末尾专门声明：**这些是 Anthropic 的专有字体、从 Anthropic 的网页产品中提取，仅供个人使用，不受 MIT 覆盖，权利归 Anthropic；npm 包不分发这些文件**。即"代码 MIT、字体另有约束"，两者要分开看。

**④ 安装与"互斥"机制。** 安装（README 两条）：`dsh plugin --profile web add @pakiknowledge/dsh-client-ui-skin-claude`（npm，推荐）或 `dsh plugin --profile web add github:PAKIKNOWLEDGE/dsh-client-ui-skin-claude`（走 GitHub）；装完重启 `dsh web` 再刷新页面。**同一时刻只能启用一个皮肤**——切换要手动编辑 `~/.dsh/cordis.patch.yml`（加 `ui-skin-claude` 的 insert 行、并给当前启用皮肤加 `disabled: true`），配置 watcher 几秒内热加载。README 另提示：**若之前单独装过 `dsh-anthropic-fonts`，建议先卸载**，避免两套字体变量互相覆盖。

**⑤ 体量极小、增长也小。** 仓库仅 **16 个文件**：`README.md` / `README.en.md` / `LICENSE` / `package.json` / `skin.json` / `cordis.patch.yml` / `lib/{index,client}.js` / `fonts/*.ttf` ×3 / `docs/{dark,light}.png` / `preview/{dark,light}.png` / `.gitignore`；**主语言 JavaScript 100%**；版本 `0.2.1`；**15 Star / 3 Fork / 0 关注**（ungh，2026-11-27）/ shields 同期同值；**2 开放 Issue、3 位贡献者**；**2026-08-14 创建**、pushed **2026-09-01**、`updatedAt` 2026-10-30；`main`；**0 Release**（tags 端点 404，tag 总数**未核实**）。

**⑥ 许可证口径不一致。** `LICENSE` 为 **MIT**（Copyright (c) 2026 PAKIKNOWLEDGE and contributors / Isilsolme and contributors），但 **shields / GitHub 报 `not identifiable by github`**（大概率因文件掺杂了字体声明段）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [PAKIKNOWLEDGE/dsh-client-ui-skin-claude](https://github.com/PAKIKNOWLEDGE/dsh-client-ui-skin-claude) |
| 描述（API） | "Claude-style skin for DeepSeek Harness (dsh) Web GUI — warm-black canvas, Anthropic clay accent, serif UI" |
| 包名 / 版本 | `@pakiknowledge/dsh-client-ui-skin-claude`，`0.2.1`（`type: module`，`main: lib/index.js`） |
| 许可证 | 代码 **MIT**（`LICENSE`）；**字体另计**：`fonts/*.ttf` 为 Anthropic 专有字体、**仅供个人使用、不受 MIT 覆盖**；shields / GitHub 报 `not identifiable` |
| 主语言 | shields 顶层语言 **JavaScript 100%** |
| 关注度 | **15 Star / 3 Fork / 0 关注**（ungh，2026-11-27）/ shields 同期同值；**2 开放 Issue、贡献者 3 人** |
| 创建 / 最近推送 | **2026-08-14 创建**；`pushedAt` **2026-09-01**、`updatedAt` 2026-10-30 |
| 默认分支 / Release / 文件数 | `main`；**0 Release**（tags 端点 404）；**16 个文件** |
| 宿主与依赖 | **DeepSeek Harness（dsh）web profile**；`peerDependencies`：`react ^18.2.0`、`@deepseek-ai/cordis ^4.0.1` |
| 插件接线 | `package.json` 声明 `dsh.bundle.patch = ./cordis.patch.yml`、`dsh.client.platform = web`；`cordis.patch.yml` 仅 insert `ui-skin-claude` |
| 皮肤元数据（`skin.json`） | id `claude`、名称"Claude 深色"、`accent` `#d97757`、`bodyAttr` `data-dsh-claude`、色板暖黑 `#141413` / 陶橙 `#d97757` / 暖白 `#faf9f5`、`fontModes` = `anthropic` / `skin` / `system` |

## 功能与形态

**它做了什么（README 特性）**

| 项 | 内容 |
| --- | --- |
| 画布 / 点缀 | 暖黑（`#141413`）画布 + Anthropic 陶橙（`#d97757`）点缀 |
| 字体模式 | Anthropic 原生（默认）/ 皮肤衬线 / 系统默认，三选一 |
| 细节 | 细滚动条、陶橙选中 / 焦点、胶囊徽章 |
| 主题 | 亮 / 暗双主题，跟随系统切换 |
| 切换入口 | 字体：**设置 → 常规 → 字体风格**（存 `localStorage`）；皮肤：编辑 `~/.dsh/cordis.patch.yml` |

**安装 / 切换 / 卸载（README 三步）**

- 安装：`dsh plugin --profile web add @pakiknowledge/dsh-client-ui-skin-claude`；或 `dsh plugin --profile web add github:PAKIKNOWLEDGE/dsh-client-ui-skin-claude`；装完重启 `dsh web`。
- 切换皮肤：编辑 `~/.dsh/cordis.patch.yml`，在 `dsh-skin managed` 段之外 insert `id: ui-skin-claude` / `name: '@pakiknowledge/dsh-client-ui-skin-claude'`，并给当前启用皮肤加 `disabled: true`。
- 卸载：删 `~/.dsh/cordis.patch.yml` 里的 `ui-skin-claude` insert 行 → `dsh plugin --profile web remove @pakiknowledge/dsh-client-ui-skin-claude` → 重启 `dsh web`。

**仓库文件（16 项，全貌）**

`README.md`、`README.en.md`、`LICENSE`、`package.json`、`skin.json`、`cordis.patch.yml`、`lib/index.js`、`lib/client.js`、`fonts/AnthropicSansWebText.ttf`、`fonts/AnthropicSerifWebText.ttf`、`fonts/AnthropicMonoVariable.ttf`、`docs/dark.png`、`docs/light.png`、`preview/dark.png`、`preview/light.png`、`.gitignore`。

## 使用前需要注意

- **⚠️ ① 字体是 Anthropic 专有资产，不能当 MIT 内容用。** 三个 `.ttf` 是"从 Anthropic 网页产品里提取的专有字体"，`LICENSE` 明写**仅供个人使用、不受 MIT 覆盖、权利归 Anthropic**。**若要分发 / 商用，请自行确认字体授权**；npm 包本身不分发这些文件（需自行从仓库 `fonts/` 下载安装）。
- **⚠️ ② 许可证口径不一致。** 代码为 **MIT**，但 shields / GitHub 报 `not identifiable by github`；叠加字体声明后，**"这个仓库整体能不能自由用"需要按"代码 / 字体"分开判断**。
- **⚠️ ③ 强绑定 DSH 的 developer preview。** 插件走 `@deepseek-ai/cordis ^4.0.1` 与 dsh 的 `bundle` / patch 语义（[deepseek-harness](deepseek-harness-DeepSeek开源Agent框架.md) 仍处 developer preview，会有破坏性变更），**宿主一改接口皮肤就可能失效**；`pushedAt` 停在 **2026-09-01**。
- **⚠️ ④ 同一时刻只能启用一个皮肤。** 切换需**手动编辑 `~/.dsh/cordis.patch.yml`**（非图形化），且要保证其它皮肤 `disabled: true`；否则可能冲突。
- **⚠️ ⑤ 与旧字体插件互斥。** README 提示若装过 `dsh-anthropic-fonts`，**建议先卸载**，避免两套字体变量互相覆盖。
- **⚠️ ⑥ 未验证边界。** 本笔记**未安装 DSH、未安装本插件、未运行、未查看实际界面**；配色 / 字体观感、亮暗主题跟随、热加载与互斥行为**均为 README / 配置文件自述**，未独立复现。
- **⚠️ ⑦ 小体量、单一生态。** **15 Star / 3 Fork / 3 位贡献者 / 0 Release**（2026-11-27 快照）；除 DSH 生态外无复用价值，且除 README 所述外无第三方长期使用记录。

## 什么时候会再看

- 想给 **DeepSeek Harness（dsh）Web 界面换皮**、或想照它的思路（**重映射设计 token**，而非改宿主源码）自己写一枚 dsh 皮肤时。
- 想参考"**插件互斥 / 启用切换靠编辑 `cordis.patch.yml`**"这种 DSH 生态的接线与治理方式时。
- 想对照"**给 Agent 宿主做 UI 层扩展**"的几种形态时（见下"相关笔记"）。
- 想复盘"**代码 MIT、但随仓字体另有授权**"这类"一句话许可、两套权利"的边界时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它是给这个宿主做的插件**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那是**官方自己做的、插件化扩展的 Agent 框架**（底层 Cordis）；本篇是**跑在它 web profile 上的一枚"换皮"插件**。看本篇要理解 DSH 的 profile / bundle / patch 语义，先看宿主那篇。
- **同属"DSH 生态的标准 Cordis 插件"，改造对象不同**：[dsh-pixluna：把 PixLuna 图片能力移植成 DSH 插件的图像工具](dsh-pixluna-把PixLuna图片能力移植成DSH插件的图像工具.md)——那篇给宿主**加"能力"**（模型可调用的工具，`inject = ['tools']`）；本篇给宿主**换"外观"**（重映射设计 token 的皮肤）。可对照"**加能力**"与"**改外观**"两类插件。
- **它在插件生态里的位置**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那是**"有哪些 dsh 插件"的目录**（收集、分类、隔离验证、定时同步），本篇是这类目录可能收录的**某一枚具体插件**。一个回答"有什么"，一个回答"这一枚是什么"。
- **同为"给现成 AI 编码客户端做界面层定制"，侵入性相反**：[antigravity2-cn：给 Antigravity 2.0 做零依赖中文汉化的注入包](antigravity2-cn-给Antigravity-2.0做零依赖中文汉化的注入包.md)——那是给 Antigravity **换"语言"（解包重写 `app.asar` 的汉化）**、直接改官方闭源客户端安装包（可一键还原）；本篇是给 DeepSeek Harness **换"外观"（重映射设计 token 的皮肤）**、作为插件挂载、不改宿主源码。可对照"**注入式汉化**"与"**插件式换皮**"两类客户端定制的侵入性差异。
- **相关对照**：[dsh-usage-stats：DSH 用量热力图与 Token 看板](dsh-usage-stats-DSH用量热力图与Token看板.md)——一枚 DeepSeek Harness（DSH）社区插件：把持久化会话日志聚合成 GitHub 风格热力图、Token / 缓存命中 / 账户余额看板，并在设置页里管工作区别名。
- **相关对照**：[dsh-catgirl-plugin：省 token 的人格运行时插件](dsh-catgirl-plugin-省token的人格运行时插件.md)——记录一个把"猫娘人格"从 system prompt 挪到本地渲染层、再靠裁剪工具 schema 省 token 的 DSH 插件：**人格留在界面，智能留给模型**。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/PAKIKNOWLEDGE/dsh-client-ui-skin-claude
- 配置文件：`package.json`（`0.2.1`）、`skin.json`（色板 / 字体模式 / bodyAttr）、`cordis.patch.yml`（插件 insert 行）
- 许可证：`LICENSE`（代码 MIT，Copyright (c) 2026 PAKIKNOWLEDGE and contributors / Isilsolme and contributors；**含 Anthropic 专有字体声明：仅供个人使用、不受 MIT 覆盖**）
- 字体文件（仓库 `fonts/`，仅个人使用）：`AnthropicSansWebText.ttf`、`AnthropicSerifWebText.ttf`、`AnthropicMonoVariable.ttf`
- 元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数；tags 404）：ungh.cc 镜像与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装 DSH、未安装本插件、未运行、未查看任何实际界面 / 截图原图、未审计脚本**；**配色 / 字体观感、主题跟随、热加载与皮肤互斥行为均为 README / 配置文件自述，本笔记未独立验证**；代码 `LICENSE` 为 MIT 但 shields / GitHub 报 `not identifiable`，且**随仓字体为 Anthropic 专有、仅供个人使用、不受 MIT 覆盖**。
