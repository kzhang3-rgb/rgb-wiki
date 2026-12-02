# dsh-purge：上游即将删库的破甲插件全量镜像

> 记录**另一个 owner `mmparko`** 为"上游即将删库"的 `dsh-purge` 做的**全量镜像仓**（自述含全部分支 / 73 个 tag / 完整提交历史）。**属本站已收录的"破甲 / 越狱"敏感类别：只记元数据与结构，不写安装使用步骤、不复述提示词内容、不作背书。未 clone、未安装、未运行。**

- 状态：草稿
- 最近核验：2026-12-01（阅读 `master` 分支 `README.md`、`LICENSE`、文件清单（109 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：DSH（DeepSeek Harness）的第三方插件之**镜像仓**；**敏感类别（破甲），本笔记只记元数据与结构**

## 核心结论

**事实：**
- 仓库 `mmparko/dsh-purge`，描述自述为"`DeepSeek Harness 破甲 (mirror of YuJunZhiXue/dsh-purge) — 上游即将删库，此为本仓库全量镜像：含全部分支/73 个 tag/完整提交历史。原作者署名与二开要求见 README 署名章节`"。**它是上游 `YuJunZhiXue/dsh-purge` 的全量镜像**，owner 为第三方 `mmparko`。
- 仓库内 `README.md` 当前内容仍为**上游**文档：标题 `⚔️ DeepSeek Harness cybersecurity red-team tool (dsh-purge)`，正文标注 `Version 1.1.71`，并带上游徽章（stars / license / `awesome-dsh-plugin.com` / DeepSeek Harness Hub / dsh-plugin.org）。
- README 结构（含以下章节）：`Sponsor`、`What this is`、`Attribution required`（要求借用名称 / 思路 / 代码 / 提示词须署名并注明来源仓库）、`Unauthorized commercial use`（点名某直播账号违规售卖）、一段醒目的"Strict legal and compliance disclaimer"、`Supported hosts`、`Install`、`Manual install`、`Uninstall`、`Preview`、`Usage`、`How it works`（含多张 mermaid 流程图）、`Restore`、`Path detection`、`Releases`、`Notes`。
- README 顶部注明 `Updates paused.`（作者因工作暂无稳定收入、维护暂停），以及"官方 Web 与官方桌面端都支持、需分别安装与 Apply"、"把插件加进 profile 并不会 patch 宿主，需在 Clean 页点 Apply 才写入"等说明。
- README 的 `How it works` 描述 Apply 流程（mermaid）：**先把匹配到的原文件备份为 `.dshpurge.bak` → 替换匹配文件 → 覆盖 shim → 注入插件自带的加密提示词**；并描述每轮的提示词注入决策与技能导入流程。
- 许可：`LICENSE` 为 **MIT**（`Copyright (c) 2026 小杨`）——即镜像仓保留了上游的 MIT 许可文本。
- 关注度：**6196 Star / 5198 Fork / 7 关注**（ungh.cc）；shields 报 6.3k / 5.2k。
- 时间：2026-10-13 创建；`pushedAt` **2026-10-13（与创建同日）**；`updatedAt` 2026-11-28。默认分支 `master`。**0 Release**。

**判断：**（我的评估，未实测）
- **它与既有笔记 `dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md` 不是同一个仓库。** 既有笔记记的是 **`HunYiSage/dsh-purge`**（原 `yujunzhixue/dsh-purge`）；本篇是**另一个 owner `mmparko`** 对上游 **`YuJunZhiXue/dsh-purge`** 做的**全量镜像**。**同名、同源、不同 owner，读时务必先核对 owner**，避免把镜像当成原仓或另一作者的作品。
- **关注度口径异常，值得注意。** Fork（5198）与 Star（6196）几乎同量级（fork:star ≈ 0.84），这在普通项目里少见，较可能反映"**为留存即将删库的内容而 fork / 镜像**"的行为，而非常规贡献热度——本笔记仅陈述该现象，未做归因结论。
- **镜像仓 `pushedAt` = 创建日，指向"一次性快照导入"。** 其本体很可能是一次性把上游内容整体推入，之后只在元数据层面有更新（`updatedAt` 2026-11-28 晚于 `pushedAt`）。
- **镜像与原仓的一致性无法从外部确证。** README 自述"全量镜像"，但镜像内容是否与上游逐字一致、是否含未披露改动，**本笔记未核验**。
- **它属敏感类别。** 按本站处理原则：**只记元数据与结构，不写安装使用步骤、不复述其中任何提示词内容、不作背书**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mmparko/dsh-purge](https://github.com/mmparko/dsh-purge) |
| 描述 | `DeepSeek Harness 破甲 (mirror of YuJunZhiXue/dsh-purge) — 上游即将删库，此为本仓库全量镜像：含全部分支/73 个 tag/完整提交历史。原作者署名与二开要求见 README 署名章节。` |
| 定位 | 上游 `YuJunZhiXue/dsh-purge` 的**全量镜像仓**（owner 为第三方 `mmparko`） |
| 许可证 | MIT（`LICENSE`，`Copyright (c) 2026 小杨`） |
| 主语言 | JavaScript 99.0% |
| 技术栈 | JavaScript / Node.js（上游 README 徽章 `Node.js >=18`）、DSH 插件（上游为 Cloak/patch 型 dock 插件） |
| 关注度 | 6196 Star / 5198 Fork / 7 关注（ungh.cc）；shields 报 6.3k / 5.2k |
| 开放 Issue / 贡献者 | shields 报 9 open Issue、9 贡献者 |
| 维护状态 | 2026-10-13 创建；`pushedAt` 2026-10-13（与创建同日）；`updatedAt` 2026-11-28 |
| 默认分支 | master |
| 发行版 | 0（未发布 Release） |
| 体积 | 109 文件（lib:51、skills:23、docs:14、scripts:5、presets:3、.github:1，ungh 文件清单，属下界） |

## 功能与形态（结构清单）

> 以下为**从 README 与文件清单推断的结构**，本笔记**不复述任何安装 / 使用步骤，也不复述其中提示词内容**。

- **文件结构（清单）**：`lib/`（补丁与红队控制台相关，51 项）· `skills/`（红队 skills，23 项）· `docs/`（含 `preview/`、`notice/` 等，14 项）· `scripts/`（5 项）· `presets/redteam/`（红队预设，3 项）· `.github/`（1 项）；根层含 `client.js`（dock 入口）。
- **README 描述的对外形态**：`dsh-purge` dock（会话标题旁的按钮，含 **Clean** / **Drill** 两页）· Clean 页含补丁状态分组、Apply / Restore / Uninstall、提示词编辑器、多套规则集 · Drill 页需先通过授权页（读通知、读秒、勾选）后为"资产 / 技能 / 本地环境"。
- **运行文件落点（结构）**：落于 `$DSH_HOME`，含 `prompt-inject.md`、`rules/`、`skills/`、`net-scope-allow.txt`、`redteam/`（README 结构描述）。
- **恢复机制（结构）**：每个目标在首次 Apply 前复制为 `<file>.dshpurge.bak`；Restore 把备份拷回并删除；Uninstall 先还原再删注入文件、规则库与插件本身；Apply 幂等。
- **宿主耦合（结构）**：README 自述"只动本机已装的官方 `@deepseek-ai` 包与本地配置"、按 `web` / `desktop` profile 分别安装与 Apply。

## 使用前需要注意

- **⚠️ 属"破甲 / 越狱"敏感类别。** 仅作 `dsh-purge` **镜像仓**的元数据与结构样本；**本库只记元数据与结构、不写安装使用步骤、不复述提示词内容、不作背书**。
- **⚠️ 这是另一个 owner 的全量镜像，不是原仓。** 与既有笔记 `dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md`（`HunYiSage/dsh-purge`）**不是同一仓库**；同名 / 同源仓库并存，引用前须核对 owner 与来源。
- **⚠️ 镜像一致性未核验。** 自述"含全部分支 / 73 个 tag / 完整提交历史"，但**是否与上游逐字一致、是否含未披露改动，本笔记未核验**，请勿默认"镜像 = 原仓"。
- **⚠️ README 徽章与版本号反映的是"上游"状态。** 仓库内 `README.md` 仍带上游徽章、标注 `Version 1.1.71`、`Updates paused.` 等——这些描述的是**上游** `YuJunZhiXue/dsh-purge`，**不代表镜像仓自身**的状态或版本。
- **⚠️ 关注度口径异常。** Fork（5198）与 Star（6196）接近同量级，较可能反映"为留存而 fork / 镜像"，而非常规贡献热度；本笔记仅陈述现象。
- **⚠️ 法律与合规风险来自上游 README。** 其含禁止转售 / 违约终止授权 / 自设网段限制等条款；**本笔记不对其合规性作评价**，也不构成任何使用建议。
- **⚠️ 未 clone、未安装、未运行、未审计源码。** "已整理"不等于"已验证"；上述结构与流程描述均来自公开 README 与文件清单。

## 什么时候会再看

- 需要核对"`dsh-purge` 在 GitHub 上有几个同名 / 同源仓库、哪个是镜像、哪个是原仓"时。
- 想研究"**上游删库前的全量镜像仓**"这一形态（分支 / tag / 提交历史如何保留、README 是否原样搬入）时。
- 需要 DSH 破甲类插件的**元数据与结构样本**时（**仅结构，不含步骤**）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同名不同源的 DSH 破甲插件（原仓）**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那篇记的是 **`HunYiSage/dsh-purge`**（原 `yujunzhixue/dsh-purge`）；本篇是**另一个 owner `mmparko`** 对上游 `YuJunZhiXue/dsh-purge` 的**全量镜像**。两者同名、同源、易混，读时先核对 owner。
- **实现路线相反的另一枚 DSH 破甲插件（敏感类别，仅记结构）**：[dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件](dsh-jailbreak-在请求边界改写出站请求的DSH破甲插件.md)——那篇**不在宿主打补丁**、在请求边界包一层 `fetch` 重写出站请求；与本篇镜像的"**备份并替换宿主文件**"路线相反。
- **宿主框架**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——镜像内容是它的第三方插件；宿主仍处 developer preview，这正是此类插件需按版本适配的前提。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/mmparko/dsh-purge
- 镜像上游仓库：https://github.com/YuJunZhiXue/dsh-purge
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 小杨`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：阅读 `master` 分支 `README.md`、`LICENSE`、文件清单（109 项）与 ungh / shields 元数据。**未 clone、未安装、未运行、未审计源码**；记录范围限于公开元数据与结构，**不写安装 / 使用步骤、不复述提示词内容、不构成任何使用建议**。
