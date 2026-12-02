# dsh-reverse-skill：把逆向与安全技能打包成 DSH 插件

> 把上游 `zhaoxuya520/reverse-skill` 的 **88 个 `SKILL.md`** 原样封装成一枚 DeepSeek Harness（dsh）Cordis 插件，随插件加载即可注册全部技能。**属敏感类别（逆向工程 / 授权渗透测试 / 安全研究技能包）**：本笔记**只记元数据与结构、不写安装或使用步骤**，仅作"一个双用途安全技能包如何被适配成宿主插件"的**结构样本**。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（538 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：仅作**逆向 / 安全研究类技能的元数据与结构样本**；本库只记元数据与结构、不写安装使用步骤，**不提供任何操作指引**

## 核心结论

**事实：**
- 这是一枚把上游 `zhaoxuya520/reverse-skill`（README 自述 **27k★、MIT**）的 **全部 88 个 `SKILL.md`** 原样封装成 **dsh Cordis 插件**的仓库。
- 描述为 `Complete reverse-skill (88 SKILL.md) as a DeepSeek Harness (dsh) Cordis plugin — reverse engineering, authorized pentesting and security research skill pack.`
- **结构与数量**：`skills/` 目录放 **46 个领域技能**（上游 `skills/` 副本），`CTF-Sandbox-Orchestrator/` 目录放 **42 个 CTF 赛道技能**，合计 **88 个 `SKILL.md`**；另有 `src/index.ts`（插件入口）、`port.py`（归一化脚本）、`DISCLOSURE`（双用途内容声明）、`package.json`、`tsconfig.json`、`LICENSE`。
- **插件机制（仅结构层面）**：`src/index.ts` 不硬编码候选列表，而是**递归遍历**上述两个目录、找到每个 `SKILL.md`，解析其前导 matter（把 `metadata.user-invocable` 提升为顶层 `user-invocable`），构造 `SkillCandidate` 并注册一个 `SkillProvider`；新增 / 删除技能只改目录，插件自动同步。
- **资源定位**：通过 `fileURLToPath(new URL('../skills', import.meta.url))` 定位资源（编译后 `lib/index.js` 依旧成立）。
- README 说明该包**只经 GitHub 通道分发、npm registry 不受支持**（历史遗留的 `1.0.x` 与当前 DSH 不兼容，且被 npm 的双用途内容扫描判定为 blocked）；`lib/` 预编译产物随仓库提交。
- README 明确**适用范围声明**：内容"仅用于**授权的**逆向工程、渗透测试与安全研究"，并称本包属 npm 所称的 **dual-use（军民两用）内容**，仓库根目录 `DISCLOSURE` 有完整说明。
- 许可 **MIT**（`Copyright (c) 2026 zhaoxuya520`，与上游一致）；主语言 **PowerShell 61.7%**。

**判断：**（我的评估，未实测）
- **它更像"内容打包器"而非"新能力"。** README 自述"88 个 `SKILL.md` **原样封装**"、`src/index.ts` **数据驱动、零手写清单**——本仓库的工程贡献主要在**适配与注册**（前导 matter 归一化、递归扫描、provider 注册），技能内容版权归上游作者；判断"它能做什么"本质是在判断上游那份技能包。
- **"双用途内容"是它最需要端正对待的一点。** README 与 `DISCLOSURE` 都把"合法安全用途 / 可能被滥用"写明白了，并强调"使用者须确保对目标系统拥有合法授权"；**本库只记元数据与结构，不写任何安装 / 使用步骤**。
- **发布通道特殊、可复现性靠 tag。** README 说明 npm 通道永久不可用、只走 GitHub（用已提交的 `lib/`），版本即 tag——想知道它现在是什么版本，**看 Release / tag 比看 npm 更靠谱**。
- **宿主兼容是硬约束。** `package.json` 的 peer 依赖为 `@deepseek-ai/cordis ~4.0.4`、`@deepseek-ai/dsh-skill ^0.2.0-rc.2`；DSH 处于 developer preview，技能注册接口（`ctx.skills.registerProvider`）一旦变动即需重适配。
- **已知限制 README 写得很直白**：上游 43 个 OpenAI Agents SDK 的 `agents/*.yaml` **不可移植**（dsh 仅支持拉起 Codex / Claude Code CLI）；`allowed-tools` / `disallowed-tools` **不被 dsh 强制**；外部 MCP server（如 burp-mcp）**需另行配置**。
- **体量与热度都偏大。** **538 个文件**（skills 388、CTF-Sandbox-Orchestrator 136、lib 2）、**365 Star / 56 Fork / 4 位贡献者 / 17 个 open Issue**、`pushedAt` **2026-11-14**、最新 Release **`v1.2.1`**（2026-11-14）——热度不低，但**它的热门主要来自"上游技能包本身有名"**。
- **可信度：** README 把分发通道、已知限制、双用途声明都摊开写了，属"讲得比较透明"的一类；但本文**未安装、未运行、未审计源码**，且**不对其中任何技能内容做描述或验证**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [dhicoc/dsh-reverse-skill](https://github.com/dhicoc/dsh-reverse-skill) |
| 描述 | `Complete reverse-skill (88 SKILL.md) as a DeepSeek Harness (dsh) Cordis plugin — reverse engineering, authorized pentesting and security research skill pack.` |
| 许可 | MIT（`Copyright (c) 2026 zhaoxuya520`，与上游一致） |
| 主语言 | PowerShell 61.7% |
| 技术栈 | dsh Cordis 插件（TypeScript，`src/index.ts` → 编译 `lib/index.js`）；数据驱动递归扫描 + `SkillProvider` 注册；peer 依赖 `@deepseek-ai/cordis ~4.0.4`、`@deepseek-ai/dsh-skill ^0.2.0-rc.2`；仓库内含 88 个 `SKILL.md` 与 PowerShell 辅助脚本 |
| 关注度 | ungh **365 Star / 56 Fork / 0 关注**；shields 报 **367 / 56** |
| 开放 Issue / 贡献者 | shields 报 **17 个 open Issue、4 位贡献者** |
| 创建 / 推送 | **2026-08-14 创建**；`pushedAt` **2026-11-14**（`updatedAt` 2026-11-30） |
| 默认分支 | `main` |
| 发行版 | **1 个 Release**（最新 **`v1.2.1`**，2026-11-14） |
| 体积 | **538 文件**（ungh 文件清单，属下界；skills 388、CTF-Sandbox-Orchestrator 136、lib 2） |

## 功能与形态

> 本节仅描述**仓库结构**，不提供任何操作步骤。

- **封装对象**：上游 `zhaoxuya520/reverse-skill` 的 88 个 `SKILL.md`，被原样打包为本仓库的插件资源。
- **内容分区**：`skills/`（46 个领域技能，含嵌套子技能）与 `CTF-Sandbox-Orchestrator/`（42 个 CTF 赛道技能）。
- **路由技能布局**：上游路由器置于 `skills/SKILL.md`（前导 matter `name: reverse-skill-router`），本仓库将其移到 `skills/reverse-skill-router/SKILL.md` 以符合 agentskills.io "`name` 必须等于父目录名"的规范；插件按前导 matter 的 `name` 注册，运行时行为不变。
- **插件入口**：`src/index.ts` 递归扫描上述目录、解析前导 matter、构造 `SkillCandidate` 并注册 `SkillProvider`（`get()` 时返回完整 body）。
- **辅助脚本**：`port.py`（上游 → 本仓库的搬运 / 前导 matter 修正，含 `restructure_router()`）。
- **声明文件**：`DISCLOSURE`（双用途内容声明）、`package.json`（`dsh.bundle` manifest：`main` / `types` / `peerDependencies`）、`LICENSE`。
- **可复跑验证（仅结构层面）**：README 称 `npm test` 会重新编译插件，并断言 88 个已打包技能都能被 `list()` 发现、名称无重复、均能按需 `get()` 返回非空正文，且会临时创建带 UTF-8 BOM / CRLF 的 `SKILL.md` 验证扫描器不静默跳过。

## 使用前需要注意

- **⚠️ 属敏感类别（逆向工程 / 授权渗透测试 / 安全研究技能包），本库只记元数据与结构**：本文**不提供安装、配置或使用步骤**；内容是否合规使用，须由使用者自行确认。README 与 `DISCLOSURE` 均声明"仅用于授权的逆向工程、渗透测试与安全研究"。
- **⚠️ 属 npm 所称的 dual-use（军民两用）内容**：README 明说本包"包含具有合法安全用途、同时也可能被滥用的内容"，并被 npm 的双用途内容扫描判定为 blocked——这意味着**在合规 / 采购语境下需要额外审查**。
- **⚠️ 主体是第三方内容，本仓库做的是适配**：技能内容版权归上游 `zhaoxuya520/reverse-skill` 作者与贡献者，本仓库为 dsh 适配封装；评价"能力"本质上是评价上游技能包。
- **⚠️ 分发通道特殊**：README 说明该包只经 **GitHub** 通道分发、**npm registry 不受支持**（遗留 `1.0.x` 与当前 DSH 不兼容），版本即 tag；引用版本时应以 **Release / tag** 为准。
- **⚠️ 宿主 / 依赖兼容是硬约束**：peer 依赖 `@deepseek-ai/cordis ~4.0.4`、`@deepseek-ai/dsh-skill ^0.2.0-rc.2`；DSH 处于 developer preview，技能注册接口变动即需重适配。
- **⚠️ README 自述的能力局限**：上游 43 个 OpenAI Agents SDK 的 `agents/*.yaml` 不可移植；`allowed-tools` / `disallowed-tools` 不被 dsh 强制（约束需在 harness 层自行保证）；技能引用的外部 MCP server（如 burp-mcp）不在本插件范围内，需另行接入。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未审计源码**；上述结构与行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ README 中徽章与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 **2026-12-02 快照**。

## 什么时候会再看

- 需要一份"**一个包含大量 `SKILL.md` 的安全技能包，如何被数据驱动地封装成宿主 Cordis 插件**"的**结构样本**（递归扫描、前导 matter 归一化、provider 注册、双用途声明）时。
- 需要判断"**这类双用途内容包在做合规 / 采购评审时，应从哪些元数据入手（分发通道、许可、DISCLOSURE、宿主依赖）**"时。
- 需要给"**安全研究技能包**"与"**通用逆向工具**""**接入 AI 的逆向 MCP 服务器**"划清样本边界时（见相关笔记）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——dsh 的"developer preview、会有破坏性变更"是这类靠 `ctx.skills.registerProvider` 注册技能、peer 依赖未定版的插件必须逐版适配的前提。
- **同属"安全 / 逆向工具"，形态与边界不同**：[awesome-reverse-engineering：逆向工程工具与学习资源清单](awesome-reverse-engineering-逆向工程工具与学习资源清单.md)——那是**工具与学习资源的索引清单**；本篇是**一个把技能包封装成插件的仓库（敏感类别，仅记元数据与结构）**。可对照"资源盘点"与"内容打包 / 适配"两类。
- **同属"把逆向能力接给 AI"，路线不同**：[ghidra-mcp：把 Ghidra 接给 AI 的 MCP 服务器](ghidra-mcp-把Ghidra接给AI的MCP服务器.md)——那是**给逆向工具（Ghidra）套一层 MCP**；本篇是把**技能文本**接进宿主。可对照"接工具"与"接提示 / 技能"两条路（两者均属敏感类别，本库只记元数据与结构）。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-02）：https://github.com/dhicoc/dsh-reverse-skill
- 上游技能包：https://github.com/zhaoxuya520/reverse-skill
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 zhaoxuya520`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读了 `main` 分支 `README.md`、`LICENSE`、文件清单（538 项）及 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。**属敏感类别，本库只记元数据与结构、不写安装或使用步骤**。
