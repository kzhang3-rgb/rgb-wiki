# google-qr-sms-helper：把 Google 扫码验证降级回短信验证的 Chrome 扩展

> 记录一个 **Chrome/Edge/Brave 扩展（Manifest V3）**（`havenicec/google-qr-sms-helper`）：它针对 Google 桌面端登录时**强制弹出的跨设备二维码验证**页面，把它"降级"回传统的**输入手机号 + 收 6 位短信验证码**流程。**本笔记按"规避平台风控 / 账号环境"这一类敏感类目处理，只记元数据与结构，不记录其具体端点、载荷与操作步骤**。三条先记住：**它通过伪装设备环境与注入回退状态来让 Google 身份后端走短信分支，属于改动第三方平台验证流程的工具，使用可能违反 Google 服务条款并危及账号安全**；**仓库极新（2026-10-26 创建、两天后停止推送）、仅 1 位贡献者、0 Release，但已有约 5.8k–6.9k Star**；**未安装、未运行、未审计代码**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（5,362 字符）、文件清单（7 项）与 ungh / shields 元数据；**未安装扩展、未加载到浏览器、未运行、未审计 `background.js` / `content.js` / `ua_spoof.js` 代码**）
- 适用范围：面向需要完成 Google 账号验证、且希望避开扫码流程的桌面浏览器用户（README 提到的典型场景是给 Antigravity / Gemini 类工具完成账号授权）；**按敏感类目仅作事实与结构记录，不含任何操作指引**

## 核心结论

**项目自述（事实）**：

- 定位是"把 Google 桌面端强制跨设备扫码验证一键降级回传统的输入手机号接收 6 位短信 / 语音验证码流程"，自述面向 Chrome / Edge / Brave。
- 形态是 **Manifest V3 浏览器扩展**，通过"加载已解压的扩展程序"安装；README 自述版本号 **1.1.0**，许可 **MIT**。
- 机制（按仓库结构与自述概括，不展开细节）：在 Google 的二维码验证页面上，**解码页面二维码 → 后台向 Google 身份后端注入一个"非 Android 设备回退"状态 → 把请求环境伪装成移动端（iPad Mini）→ 重定向到短信 / 语音方式选择页**；其中"伪装"通过 `declarativeNetRequest` 覆盖请求头实现。
- 文件构成（共 7 项）：`manifest.json`（MV3 配置）、`background.js`（请求头伪装与回退状态注入）、`content.js`（悬浮面板 + 二维码识别 + 跳转）、`ua_spoof.js`（`navigator` 属性对齐）、`assets/cloud-shell-verify.png`、`LICENSE`、`README.md`。
- README 强调一个前提：应先在 Google Cloud Console 经 Cloud Shell 唤出原生验证窗口完成一次验证，账号权限"全局解锁"后，再回第三方工具登录。

**我的判断（未经实测）**：

- 这属于"**改动第三方平台身份验证流程**"的工具：它主动伪装设备环境、向 Google 身份后端注入状态、改写请求头。**这类做法与平台服务条款大概率冲突，使用可能导致账号被限制或封禁**；README 甚至引导使用"任意国家 / 地区的接码平台号码"来收验证码，本身也涉及账号风控问题。**是否使用、以及由此产生的账号与合规后果，需自行判断并承担**。
- 关注度与可信度不匹配：**约 5.8k–6.9k Star 很高，但 2026-10-26 创建、`pushed` 停在 2026-10-28（创建后两天）、仅 1 位贡献者、0 Release、54 个开放 Issue**（核验于 2026-11-27）。**高 Star 主要来自话题热度，不代表经过检验或长期维护**（未经实测）。
- 作为浏览器扩展，它需要注入 Google 相关页面并改写请求头，**实际获得的页面操作能力不小**；而仓库只有三个 JS 文件、无测试、无审计记录，**无法从文件层面确认其不含额外行为**（未审计代码）。
- README 说去 Releases 下载 zip，但元数据显示 **0 Release**；**README 与仓库现状可能不一致**，需自行到 Releases 页确认（未经实测）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [havenicec/google-qr-sms-helper](https://github.com/havenicec/google-qr-sms-helper)（规范名与输入一致） |
| 描述（API） | "Chrome Extension (MV3) to switch Google's mandatory QR code verification back to standard 6-digit SMS verification via iPad Mini profile & [3,null,4] RPC fallback." |
| 许可证 | **MIT**（`LICENSE`）；shields 亦报 MIT |
| 主语言 | shields `languages/top` 报 **100.0%**（**未核实具体语言名**；从文件看应为 JavaScript） |
| 关注度 | **5,798 Star / 967 Fork / 8 关注**（ungh，2026-11-27）/ **6.9k Star / 1.1k Fork**（shields 同期）；两源不一致 |
| 开放 Issue / 贡献者 | **54 开放 Issue / 1 贡献者**（shields） |
| 创建 / 最近推送 | **2026-10-26 创建**；`pushedAt` **2026-10-28**、`updatedAt` 2026-11-25 |
| 默认分支 / Release / 文件数 | `main`；**0 Release**（ungh `/releases` 返回空数组；tags 未取 → **未核实**）；**7 个文件** |
| 形态 / 安装 | Manifest V3 扩展，`chrome://extensions/` 开发者模式"加载已解压的扩展程序"；README 自述版本 1.1.0 |
| 目标平台 | Chrome / Edge / Brave（README 自述） |
| 风险定性 | **规避平台风控 / 改动第三方身份验证流程**类工具（本笔记只记元数据与结构） |

## 功能与形态

按仓库文件与 README 自述，它由"配置 + 一个后台 Service Worker + 一个内容脚本 + 一个主世界脚本"组成，围绕 Google 的二维码验证页面工作：

- `manifest.json`：MV3 配置（声明权限、内容脚本与 DNR 规则）。
- `background.js`：承担对环境请求头的覆盖与向 Google 身份后端注入回退状态。
- `content.js`：在二维码页面上呈现悬浮控制面板、识别页面上的二维码、清理 URL 并触发跳转。
- `ua_spoof.js`：在主世界对齐 `navigator` 相关属性，配合设备伪装。

工作流（README 的示意）：用户在 Google 验证入口触发验证 → 页面渲染二维码 → 用户点击扩展按钮 → 扩展识别二维码并向 Google 后端请求"非 Android 回退"状态 → 携带移动端伪装跳转到验证方式选择页 → 用户选"短信 / 语音"并输入接收到的 6 位验证码完成验证。**本笔记不复述其中的端点、调用参数与数据包内容。**

## 使用前需要注意

- **⚠️ 本笔记按"规避平台风控 / 账号环境"敏感类目处理，只记元数据与结构。** 不记录任何端点、载荷、绕过步骤或操作指引；如涉及可能违反法律或平台规则的场景，请先确认授权与适用范围，并自行承担后果。
- **⚠️ 与 Google 服务条款大概率冲突，账号风险高。** 工具主动伪装设备环境、向 Google 身份后端注入状态、改写请求头，并引导使用第三方接码号完成验证；**可能导致 Google 账号被限制或封禁**。是否使用需自行判断。
- **⚠️ 未安装、未运行、未审计代码。** 本笔记只读了 `README.md`、文件清单与元数据；**三个 JS 文件的实际行为未审计**。作为会注入 Google 页面并改写请求头的扩展，其页面操作能力不小，**无法确认是否含额外行为**。
- **⚠️ 关注度与可信度不匹配。** 约 5.8k–6.9k Star，但 **2026-10-26 创建、`pushed` 停在 2026-10-28、1 位贡献者、0 Release、54 个开放 Issue**（核验于 2026-11-27）。高 Star ≠ 经检验或长期维护。
- **⚠️ README 与仓库现状可能不一致。** README 让用户去 Releases 下载 zip，但元数据显示 **0 Release**；装前请自行到 Releases 页确认。
- **⚠️ 依赖浏览器原生接口，且有环境前提。** README 称需 Chrome / Edge 88+（用到原生 `BarcodeDetector`）并需按它指定的入口进入验证页；这些前提与有效性**均为自述，本笔记未验证**。
- **⚠️ 主语言名未核实。** shields 只报 100.0%，未给出语言名。

## 什么时候会再看

- 需要作为"**平台风控与账号环境**"话题的样本，了解"绕过 / 降级第三方验证流程"的工具长什么样（仅结构层面）时。
- 需要核对它的易变数据（Star / Fork / Issue / 贡献者 / `pushed` / Release）是否变化时。
- 想观察这类"高 Star 但极新、单贡献者、0 Release"的工具是否长期维护或是否被平台封堵时。
- 需要与同类"账号环境 / 验证流程"类笔记做横向对照时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"规避平台风控 / 账号环境"类，处理对象不同**：[Claude-Guardian：Claude 账号防封与环境准备 Skill](Claude-Guardian-Claude账号防封与环境准备Skill.md)——那篇是给 Agent 用的"账号 / 网络出口 / 运行环境准备 + 分级授权"知识包（偏流程规范）；本篇是直接改动 Google 验证流程的浏览器扩展（偏工具）。两者都涉及"让账号环境过平台检查"，可对照"**流程约束**"与"**直接干预验证流程**"两条路线及其风险标注方式。
- **同属"管理账号身份与浏览器环境"**：[CCBaga：Claude 身份与浏览器环境管理工具](CCBaga-Claude身份与浏览器环境管理工具.md)——那是管理本地 Claude 身份并校验本机浏览器环境；本篇是针对 Google 登录验证环节做降级。可对照"**环境是否干净**"与"**特定验证环节怎么过**"。
- **同为"Chrome 扩展改变网页行为"，作用面不同**：[chrome-adblock](chrome-adblock-从Brave默认列表编译的Chrome拦截扩展.md)——那篇是**全局请求拦截 + 外观隐藏**（`declarativeNetRequest` + `scripting` + `<all_urls>`）；本篇是**针对一个特定验证流程**做降级改写。可对照"全局拦截"与"单点改流程"两类扩展的权限面与误伤风险。

## 参考来源

- GitHub 仓库：<https://github.com/havenicec/google-qr-sms-helper>
- 原文：`README.md`（5,362 字符，含安装与使用说明、FAQ、工作流示意与目录结构）、`LICENSE`（MIT）
- 文件清单（7 项）：`manifest.json`、`background.js`、`content.js`、`ua_spoof.js`、`assets/cloud-shell-verify.png`、`LICENSE`、`README.md`
- 元数据来源：ungh.cc（`repos` / `files`（7 项）/ `releases`（空））与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装扩展、未加载到浏览器、未运行、未审计其 JS 代码**；功能、机制、适用平台与有效性均为 `README.md` 自述，本笔记**未独立验证**；本笔记按"规避平台风控 / 账号环境"敏感类目处理，**只记元数据与结构、不含任何端点 / 载荷与操作指引**。
