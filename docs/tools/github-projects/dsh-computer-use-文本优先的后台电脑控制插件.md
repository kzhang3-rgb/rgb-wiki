# dsh-computer-use：文本优先的后台电脑控制插件

> 一枚给 DeepSeek Harness（DSH）用的**文本优先**电脑控制插件：用 Playwright/CDP 驱动 Chromium、用无障碍树（AX）+ Vision OCR 驱动 macOS，**后台定位到正确的进程与窗口、不抢前台、不移动物理鼠标**；以 Universal 2 已签名 / 公证的 `.app` 分发，内含可直接装进 DSH 的 bundle。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（121 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：用 macOS 14+ 做 DSH 电脑操作（computer use）的读者；想参考"**文本优先感知 + 后台窗口控制 + ref 固定动作**"这类 computer-use 设计的工程师；注意本项目**仅面向 macOS**，且含**私有 API（SkyLight）**路径

## 核心结论

**事实：**
- 这是一枚 **DSH 电脑控制插件**，自述定位"Text-first browser and background macOS control for DSH"，中文说明"**为 DSH 提供文本优先的电脑控制：后台操作 Chromium 与 macOS，不抢前台、不移动鼠标**"。
- **两个面**：Chromium（Playwright、CDP accessibility / DOM、frames、tabs、可选 OCR）与 macOS（**优先 Accessibility 树**、语义空隙用 Vision OCR、独立窗口捕获）。
- **文本优先的核心主张**：每个动作都返回"**新鲜的、有界的文本观察**"；模型基于 **role / name / value / state / geometry 与稳定的 snapshot ref** 工作，而非假设自己能看截图；README 明说 **UI 与 OCR 字符串是显式的不可信数据**。
- **后台 macOS 控制**：全程携带 PID、WindowServer 窗口 ID、AX 窗口 frame 与元素身份；偏好语义 AX 动作而非坐标输入；支持把指针 / 键盘事件直接路由到目标进程 / 窗口；用"点击穿透的软件光标"，**定向动作不移动物理指针**；动作后观察仍**钉在原目标**上；私有能力不可用时回退到公开 CoreGraphics 或 **fail closed**。
- **平台边界写得很直白**：ScreenCaptureKit 是公开 API；**可选的后台输入路径动态加载私有 SkyLight 符号**，面向 Developer ID 分发、**不适合 Mac App Store**；README 明说"私有 API 不被 Apple 支持、可能在 macOS 版本间变化"。
- **macOS 26 Stage Manager 已知问题**：被收纳（shelved）的窗口可能只以小的 WindowServer 缩略图呈现，为它构造 capture filter 可能**在 SkyLight 内中止**；插件会**先检测几何不匹配、保留 AX 观察、返回显式警告**，且**绝不用缩略图拉伸伪造整窗截图**。
- **DSH 集成**：内嵌包在 `package.json` 声明 DSH bundle；`cordis.patch.yml` 安装 Host 运行时并把 **`computer_observe` / `computer_action`** 注册进 DSH **全局工具层**（每个 agent preset 继承）；安装 / 修复 / 升级后**须重启运行中的 DSH Host**。
- **工具契约**：`computer_observe` 返回 `interactive` / `full` / `changes` 快照（`browser` 与 `desktop`，支持查询过滤与 `auto | always | never` OCR）；`computer_action` **每次只做一个动作**并返回动作后的语义状态；ref 与坐标动作依赖最新 `snapshot_id`，**过期目标 fail closed**；文件上传被限制在 DSH 会话工作区（fenced）。
- **安装与分发**：Homebrew cask（`brew tap zrui-c/tap` …）或官方 DMG；Homebrew Cask 与 DMG 装的是**同一份 Universal 2、Developer ID 签名、Apple 公证**的应用；用户**不需要 Xcode / Swift / 源码**，但 **DSH 与 Google Chrome 必须先装好**。首次需授权 **辅助功能（Accessibility）**与**屏幕录制（Screen Recording）**。
- **构建要求**：macOS 14+、Xcode/Swift 5.9+、Node.js 22+、pnpm 11+、DSH、Google Chrome；`pnpm run build` 产出 `native/macos-helper/dist/DSH Computer Use.app`；默认 Universal 2。
- **许可 Apache-2.0**（`Copyright 2026 zrui`）；主语言 **Swift 52.7%**。README 注明"本独立项目不被 Apple 背书"，"DeepSeek"名称仅用于描述与 DSH 的兼容性。

**判断：**（我的评估，未实测）
- **它的差异化在"文本优先 + 后台不抢指针"，而非"能不能控制电脑"。** 多数 computer-use 方案走"截图 + 坐标点击"，会**移动物理光标、抢走前台**；本项目反过来——**先无障碍树、后坐标，定向事件直达目标窗口，动作后观察钉在原目标**。对"人在用电脑、Agent 在旁边干活"的场景，这个取舍是它最值得记的一点。
- **"返回文本而非截图"降低了不可观测性，但也转移了负担。** 模型拿到的是 role / name / value / state / geometry + snapshot ref，不用猜截图；代价是**观察有界**（AX 遍历上限、`maxNodes`、深度截断），README 明确"可能仍漏掉控件，应缩小视野或再次观察，别猜 ref"。
- **私有 API 是真门槛，且项目自己承认不稳。** 后台输入路径**动态加载私有 SkyLight 符号**、明确"不适合 Mac App Store"，并给出 macOS 26 Stage Manager 下**可能中止于 SkyLight** 的具体失败模式与"fail closed / 不伪造截图"的处置——这说明它**要么走签名公证分发、要么接受随系统更新漂移**。
- **平台锁定很硬。** 只面向 **macOS 14+**，且需要 **Google Chrome** 与 DSH 同时在场；Windows / Linux 用户**不适用**。加上 Swift 占主语言、构建要 Xcode，二次开发门槛不低。
- **体量与维护属"中等偏高"。** **121 个文件**（native 44 / src 19 / tests 18 / scripts 8 / docs 7 / .github 6 / documentation 3）、**18 项测试**目录（README 列有 `pnpm run test` 与 `test:native`）——工程面明显大于纯插件的几文件项目；但**仅 1 个 Release（`v0.3.0`，2026-08-14）**、**1 位贡献者**、`pushedAt` **2026-10-07**、**4 个 open Issue**，属"活跃期偏早期"。
- **可信度：** README 把平台边界、私有 API 风险、已知失败模式都摊开写了，还区分了"公开 API vs 私有符号"，属"讲得比较透明"的一类；但本文**未安装、未运行**，以上行为描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ZRui-C/dsh-computer-use](https://github.com/ZRui-C/dsh-computer-use) |
| 描述 | `Text-first browser & background macOS control for DeepSeek Harness (DSH): target the right process and window without taking the user's pointer. 为 DSH 提供文本优先的电脑控制：后台操作 Chromium 与 macOS，不抢前台、不移动鼠标。` |
| 许可证 | Apache-2.0（`Copyright 2026 zrui`） |
| 主语言 | Swift 52.7% |
| 技术栈 | 原生 macOS helper（**Swift / AppKit**：Accessibility、ScreenCaptureKit、CoreGraphics，可选私有 SkyLight）+ JS/TS 侧插件（DSH Cordis `cordis.patch.yml`、Playwright / CDP）；pnpm 构建、Universal 2 打包、Developer ID 签名 + 公证 |
| 关注度 | 43 / 2 / 1（ungh.cc）；shields 报 stars 43、forks 2 |
| 开放 Issue / 贡献者 | shields 报 4 个 open Issue、1 位贡献者 |
| 维护状态 | 2026-08-14T11:01:13Z 创建；`pushedAt` 2026-10-07T17:25:30Z（`updatedAt` 2026-11-08T02:21:27Z） |
| 默认分支 | `main` |
| 发行版 | 1 个 Release（最新 `v0.3.0`，2026-08-14） |
| 体积 | 121 文件（ungh 文件清单，属下界；native 44、src 19、tests 18、scripts 8、docs 7、.github 6、documentation 3） |

## 功能与形态

- **感知面**：Chromium 用 Playwright / CDP 的 accessibility / DOM / frames / tabs（可选 OCR）；macOS 用 **Accessibility 树优先 + Vision OCR 补语义空隙 + 独立窗口捕获**。
- **动作面**：Chromium 支持 ref 固定导航、指针、键盘、表单、滚动、拖拽、上传；macOS 用 AX 动作、定向 SkyLight/CoreGraphics，**仅在无目标时才用全局 HID**。
- **后台控制**：穿透软件光标、定向事件直达目标进程 / 窗口、动作后观察钉住原目标、私有能力缺失时回退公开 CoreGraphics 或 fail closed。
- **工具契约**：`computer_observe`（`interactive` / `full` / `changes` 快照，可选查询过滤与 OCR）与 `computer_action`（每次一个动作，返回动作后语义状态；依赖最新 `snapshot_id`）；文件上传 fenced 在 DSH 会话工作区。
- **DSH 集成**：内嵌包声明 DSH bundle，`cordis.patch.yml` 把两枚工具注册进**全局工具层**、被所有 agent preset 继承；setup center 检测旧版"仅依赖"安装并**修复缺失的 bundle 注册**。
- **安装分发**：Homebrew cask 或官方 DMG，均为同一份 **Universal 2、签名、公证**App；首次授权辅助功能 + 屏幕录制。
- **可配项（README 提及）**：`computer-use-host` 配置上的 `ocrLanguages`（Vision 语言标识有序列表，如 `["zh-Hans","en-US"]`），同时作用于桌面捕获、显示回退与浏览器 OCR。

## 使用前需要注意

- **⚠️ 仅面向 macOS，且前置依赖明确**：要求 **macOS 14+**，并需 **DSH 与 Google Chrome 先装好**；Windows / Linux 用户不适用。iOS / 其他平台无对应路径。
- **⚠️ 含私有 API（SkyLight），不适合 Mac App Store**：后台输入路径**动态加载私有 SkyLight 符号**，README 明说面向 Developer ID 分发、私有 API 不被 Apple 支持、**可能在 macOS 版本间变化**——升级系统前需假设可能失效。
- **⚠️ 需要高危系统授权**：安装后要授 **辅助功能（Accessibility）**与**屏幕录制（Screen Recording）**权限——这是能让程序"读屏 + 替你操作"的能力，属高敏感授权，且安装 / 修复 / 升级后**须重启 DSH Host**。
- **⚠️ 有已知会中止的系统行为**：**macOS 26 Stage Manager** 下被收纳窗口可能导致 SkyLight 内中止；插件以"检测几何不匹配 + 保留 AX 观察 + 警告 + 不伪造整窗截图"应对，但**该路径下的整窗截图能力受限属预期**。
- **⚠️ 观察是有界的，别猜 ref**：AX 遍历上限 64 层、至多 2,000 节点（host 侧 `maxNodes` 默认仍为 250，README 原文如此），深度 / 节点截断会置 `truncated` 并告警；README 建议"缩小视野或再次观察，而非猜 ref"。
- **⚠️ 版本实测面有限**：README 称开发依赖面向 DSH **`0.2.1-alpha.1`**，更早的 `0.1.0-rc.6` peer 区间仍被接受，但明确"这不代表中间每个 DSH 版本或每个 macOS 运行时都被测过"。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未审计源码**；上述行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ README 中徽章与相对图片链接（如 `docs/assets/*.png`）已改写为纯文本或省略**；关注度数据为 **2026-12-02 快照**。

## 什么时候会再看

- 想在 macOS 上让 DSH **后台驱动浏览器与桌面应用、又不打断自己用电脑**时。
- 想参考"**文本优先（AX + OCR + snapshot ref）替代截图坐标**"的 computer-use 设计，以及"**定向事件直达目标窗口、动作后观察钉住原目标**"这类后台控制细节时。
- 需要评估"**走私有 API 换后台能力**"的代价（签名公证分发、随 macOS 漂移、Stage Manager 已知失败模式）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——dsh 的"developer preview、会有破坏性变更"是这类贴宿主工具层（`cordis.patch.yml` + 全局工具注册）的插件必须逐版适配的前提。
- **同属"给 computer-use Agent 的驱动与沙箱"，落点不同**：[cua：面向计算机操作 Agent 的驱动与沙箱](cua-面向计算机操作Agent的驱动与沙箱.md)——那篇是**通用的计算机操作驱动 / 沙箱**；本插件是**绑定 DSH 的 Mac 端 computer use**（后台不抢指针 + 私有 SkyLight 路径）。可对照"**通用底座**"与"**宿主专用能力**"两种定位。
- **同属"让 Agent 操作电脑 / 修电脑"，目标相反**：[computer-repair-skill：让 Agent 当电脑维修助手的技能包](computer-repair-skill-让Agent当电脑维修助手的技能包.md)——那是一个**诊断 / 修复导向**的技能包；本插件是**操作导向**的驱动层。可对照"**让 Agent 用电脑**"与"**让 Agent 修电脑**"两种用途。
- **相关对照**：[agent-desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)——一句话值得记住的取舍：它让 AI Agent **不用截图、不做像素匹配**就能操作桌面 App——把操作系统的**无障碍树（accessibility tree）**读成 JSON，给**每个可操作元素一个 ref**…。
- **同为"给 Agent 的操作层"，本篇管桌面、那篇管手机**：[pinky](pinky-让任意MCP-Agent操作iPhone与安卓手机.md)——本篇是**绑定 DSH、仅 macOS、后台不抢指针**的电脑控制插件；那篇是**跨三平台、面向 iPhone / Android 的 MCP 网关**，且把审批放在 Agent 之外的网关里。可对照"操作本机桌面"与"操作真实手机"两类权限面。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-02）：https://github.com/ZRui-C/dsh-computer-use
- 许可证文件：`LICENSE`（Apache-2.0，`Copyright 2026 zrui`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读了 `main` 分支 `README.md`、`LICENSE`、文件清单（121 项）及 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
