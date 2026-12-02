# ClipBoardLine：跨 macOS 与 Windows 的剪贴板收纳与本地库

> 一个把"你复制的一切"收成三条货架（图片 / 文本 / 链接）并配一个本地 Library 的跨平台工具：macOS 走 Swift 原生版、Windows 走独立的 Electron 版，两端共享一条本地 OCR / 视觉搜索。最该先记清的是——**剪贴板历史与图片 OCR 都会碰到敏感内容（密码、隐私），数据只落在本机、无云同步**，且**许可与第三方依赖都有"随分发保留"的边界**。

- 状态：草稿
- 最近核验：2026-11-27（读了 `main` 分支 `README.md` 全文（约 35 KB）、根 `LICENSE`（MIT + 名字/图标附加条款）、`windows/README.md`（约 19 KB）开头部分、完整文件清单（424 个文件）与 ungh.cc / shields.io 元数据；**未 clone、未下载安装包、未安装、未运行、未做任何 OCR、剪贴板、跨设备或搜索测试**）
- 适用范围：**macOS 14 或更高**（Apple 芯片与 Intel，Swift 原生版）+ **Windows x64**（独立 Electron 版）；**两端数据各自本地存储、互不迁移，无云同步**；README 未给出 Linux 客户端

## 核心结论

**项目自述（事实）**：ClipBoardLine 自述为 "A place for everything you copy."——把图片、文本、链接分别挂在**三条可独立开关的货架**上，并把要长期保留的东西存进一个**本地 Library**。官方仓库描述为 "ClipBoardLine: macOS and Windows clipboard shelves and local library, inspired by Tendedero with shared OCR search, folders, tags and image tools."。README 明确：**macOS 版是 Swift / AppKit / SwiftUI / Vision / Core ML 原生构建（macOS 14+，Apple 芯片与 Intel）**，**Windows 版是一套独立的 Electron 版（x64）**；两者共享"OCR 搜索、文件夹、标签与图片工具"，并在功能矩阵中写明"**macOS and Windows data stores are separate; cross-device sync and automatic migration between them are not provided.**"（两端数据分离，不提供跨设备同步或自动迁移）。README 另声明它是 Alejandro Buján 的 **Tendedero（MIT）的修改版 fork，基于上游 1.5.0**，使用自己的名称与美术，未获原作者背书。

**我的判断（未经实测）**：真正的卖点是"**剪贴板历史 + 本地 OCR / 视觉搜索 + 本地 Library**"三合一，且**本地优先**（无账号、无云同步，OCR 与图像视觉搜索都在设备端跑）。但要把它当"密码/隐私保险箱"是错的——README 自己写着 **"Local storage is not a password vault. Choose what you copy and retain."**；只要能被复制，它就可能看到。另有两处**需要按"据实写明"处理的边界**：其一，根 `LICENSE` 虽是 MIT，但带一条"名字与图标"附加条款（沿袭上游 Tendedero），因此 GitHub / shields 许可证徽章识别为 `not identifiable by github`，**不能当成"标准 MIT"或"无许可证"**；其二，README 正文的版本口径（"Feature reference — 1.7.3"、"已发布 1.7.2"）明显**落后于实际 Release**（素材显示最新为 `windows-1.7.9-build72`）。功能、性能、OCR 效果与跨平台一致性**我均未复现**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | orkunisitmak/clipboardline（README 正文另自称合并后的仓库为 `orkunisitmak/clipboardline-desktop`，**两源不一致，并存**） |
| 描述 | "ClipBoardLine: macOS and Windows clipboard shelves and local library, inspired by Tendedero with shared OCR search, folders, tags and image tools." |
| 归属 | 仓库 owner `orkunisitmak`；README 自述为 Alejandro Buján 的 Tendedero 之修改版 fork（基于上游 1.5.0）；根 `LICENSE` 仍署 "Copyright (c) 2026 Alejandro Buján"，fork 者身份素材未单列（**未核实**） |
| 许可证 | 根 `LICENSE` = **MIT 标准全文 + 一条附加条款**：MIT 不授予 **Tendedero 名字与图标**（含 `scripts/make-icon.swift` 生成的图标与 `docs/` 图片）任何权利，修改/再分发版**必须换名换图标**且不得暗示与作者有关。因含附加文字，GitHub / shields 徽章识别为 `not identifiable by github`。第三方依赖各自带许可：Electron（MIT）、ONNX Runtime、Tesseract（Tesseract.js / Core 为 Apache-2.0，英/土 traineddata 保留上游语言数据许可），见 `windows/assets/licenses/` 与 `THIRD_PARTY_NOTICES.md` |
| 主语言 | shields.io `languages/top` = **64.0%**（本次素材未记录该语言名，**未核实**；文件清单显示 macOS 侧为 Swift 源码 `Sources/Tendedero/*.swift`、Windows 侧为 JavaScript `.cjs`，二者并存） |
| 技术栈 | macOS：**Swift + AppKit + SwiftUI + Vision + Core ML**，用 **Sparkle** 更新；Windows：**Electron（Node.js `.cjs`）+ ONNX Runtime + Tesseract**（英/土本地 OCR）；两端本地 Library 图像搜索都用原始 **MobileCLIP-S2** 模型 |
| 关注度 | **369 Star / 109 Fork / 3 Watcher**（ungh.cc，2026-11-27 快照）；shields.io 同期显示 **376 stars / 112 forks**；开放 Issue **10**、贡献者 **18**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-19 创建**；`pushedAt` **2026-11-21**、`updatedAt` **2026-11-21**；`last-commit` 徽章显示 "today"（**活跃**） |
| 默认分支 | `main` |
| 发行版 | **27 个 Release**（ungh.cc）；最新 **`windows-1.7.9-build72`**（README 正文仍以"1.7.3 candidate / 已发布 1.7.2"叙述，存在**版本滞后**；两端共用同一产品版本号，构建计数器各自独立） |
| 体积 / 目录 | `main` 分支 **424 个文件**；顶层以 `Sources/Tendedero/*.swift`（macOS 源码与本地化 `Resources/<lang>.lproj/`）、`windows/`（Electron 版源码、原生脚本与大量 `.cjs` 测试）、`Tests/`、`docs/`（含演示视频与截图）、`scripts/`、`contracts/`（JSON 行为契约）为主 |
| 官网 / 文档 | 演示与截图站（README 指向）：https://orkunisitmak.github.io/clipboardline/#demo ；Windows 使用说明见仓库内 `windows/README.md`，跨平台范围见 `docs/parity-1.7.3.md` |

> 口径说明：关注度为 **2026-11-27 快照**（ungh.cc 与 shields.io，两者 Star / Fork 略有时间差）。本次**只用 ungh.cc / shields.io，未调用 api.github.com**；**未 clone、未安装、未运行**。

## 功能与形态

- **三条独立货架**：图片 (Images)、文本 (Texts)、链接 (Links) 各为一条横向货架，可单独开关、切换活动货架、只看已钉选 (pinned-only) 与翻页浏览历史。
- **截图与剪贴板采集**：即时处理截图（可另监视最多 3 个图片文件夹）；**剪贴板里的图片与文本各为一个独立开关（macOS 需 opt-in，Windows 默认关）**；**独立链接采集默认开启**；文本与链接采集静默进架，不自动弹窗。
- **本地 Library**：一个可缩放的普通窗口，支持网格与列表两种视图、文件夹/标签侧栏、自动保存的可编辑检视器（Inspector）；可新建笔记、改标题与内容，把图片/文本/链接一起整理；全屏可选。
- **钉选、命名、归档、标签**：Pin 与 Favorites 是同一动作；钉选、文件夹归属或标签会让条目**超越普通历史过期时间**长期保留；支持嵌套虚拟文件夹与多标签，命名+钉选支持连续批量流程。
- **一条货架搜索**：居中搜索框在**当前可见的所有货架**上检索——文本、链接详情、标题、笔记、标签**以及图片中识别出的文字**；隐藏的货架不参与。
- **OCR 与视觉搜索（本地）**：macOS 走 **Apple Vision**，Windows 用打包的**英/土 Tesseract**；两端都用原始 **MobileCLIP-S2** 模型做**离线** Library 视觉搜索，含文本/视觉/组合三种模式与类型、日期、域名、标签、文件夹、钉选等筛选。README 提示"视觉描述在英文下效果最好"。
- **带上下文的链接卡片**：单独的网址进 Links，一段含网址的正文保持为文本；可选增强会补上网站或 YouTube 的标题、作者与缩略图，并可在浏览器中打开。
- **无边框预览与图片编辑**：`Space` 预览图片/可编辑文本/链接；图片缩放从"适配初始视图"到 400%，支持捏合、滚轮、拖拽平移；标记工具（笔、半透明马克、矩形、椭圆、箭头、直线、文字）与**非破坏性裁剪**共用同一工具栏，原图与可编辑标注都会保留。
- **复制、粘贴、拖拽与导出**：按顺序批量复制、拖多张、导出副本，或显式"粘贴回上一个应用的可编辑字段"；**粘贴是独立权限**（macOS 需"辅助功能"授权 ⌘Enter；Windows 用 Ctrl+Enter 经原生桥还原目标字段，安全字段或已变更目标会被拒绝）。
- **历史与恢复**：图片/文本/链接可分别设保留期（1/3/7/15/30 天，默认 30 天；Windows 另有 Keep forever）；重复复制的等价文本只刷新一条而不堆叠；`S` 下架并选中下一个，临时副本进可回收的 Library 废纸篓，`Backspace` 可在本次会话内撤销最近的上架移除。
- **键盘驱动**：Actions 命令面板搜索组织、导航、图片编辑、Library 视图、设置与更新等动作；macOS 用 ⌘/⌥/⌃/⇧，Windows 用 Ctrl/Alt。全局默认为：macOS `⌃⌥T` 显隐货架、`⌃⌥S` 带搜索打开货架；Windows `Ctrl+Alt+T` / `Ctrl+Alt+S` / `Ctrl+Alt+A` 截屏。
- **屏幕录制（Windows 1.7.3 candidate）**：`.mp4`/`.mov` 导入或监视文件夹采集，带封面与时长、在预览内播放、`M`/Actions 裁剪；README 称其**原生验收尚待通过**，正式发布前必须过线。
- **签名更新**：macOS 用 **Sparkle** 签名公共 feed，Windows 用自带签名安装包 feed；README 称更新**无需 GitHub 账号或 token**，检查可在启动后与运行时每小时进行、失败 5 分钟重试，**下载与安装都需要你点一次**。
- **九种语言**：两端共用同一套语言目录（含系统语言选择），OCR 语言固定为英语/土耳其语，与界面语言分开。

## 使用前需要注意

- **⚠️ 剪贴板历史会记录你复制的敏感内容。** 监听剪贴板意味着它能看见你复制的一切（含密码、验证码、隐私片段）。README 有一组明确的"不采集"声明——**只有"整条内容恰为一张 Luhn 校验通过的银行卡号或一个 IBAN"时才永不保存**，且会跳过被标记为隐藏/临时/自动生成的剪贴板内容、跳过 Finder 文件复制、并抑制它自己产生的复制；但"**仅包含**"与"整条**就是**"是两码事，**含密码的正文仍会被留存**，请按"复制过的一切都可能被这个进程看到"来评估。
- **⚠️ 图片 OCR 会把图中文字解析出来。** 搜索与"从图片复制识别文本"依赖 OCR，意味着**图片内容会在你本机被识别成文字**。README 称识别、视觉嵌入与搜索查询**全在本机、不上传图片或查询文本**；但该 App **我未安装、未运行、未抓包**，若对"某类截图里的文字被解析"有顾虑，请自行评估或关闭本地索引。
- **⚠️ 本地存储与同步边界要提前想清。** 历史、文件夹、标签、笔记、缩略图与搜索索引**都存本机**，ClipBoardLine **不提供云同步**，macOS 与 Windows 数据**互不迁移**；不要把"跨设备同步"当成已具备的能力。它也不是密码库。
- **⚠️ 许可证需据实写明。** 根 `LICENSE` 是 **MIT 全文 + 一条"名字与图标"附加条款**（沿袭上游 Tendedero），因此 GitHub / shields 徽章显示 `not identifiable by github`——**不能因徽章"未识别"就当成"无许可证"或"标准 MIT"**；修改或再分发版**必须换名换图标**。
- **⚠️ 含第三方依赖许可，需随分发保留。** Windows 版捆绑 Electron、ONNX Runtime、Tesseract 等，各自许可文本列在 `windows/assets/licenses/`（`LICENSE-Electron.txt`、`LICENSE-ONNXRuntime.txt`、`LICENSE-Tesseract-core-and-data.txt`、`LICENSE-Tesseract-js.txt` 等）与 `THIRD_PARTY_NOTICES.md`。**若你要再分发，这些声明与许可文本必须随分发一并保留**。
- **⚠️ 未验证签名与公证。** README 明写：**macOS 构建用项目自有证书、未经 Apple Developer ID / 公证**；**Windows 安装包没有 Authenticode 发布者证书**；更新签名与哈希只证明"项目更新通道"，**不等于 Apple / Microsoft 的发布者认证**。首次打开可能需要系统放行，请按 README 走正常系统批准，**不要关闭系统保护**。
- **⚠️ 文档与实际可用版本可能不一致。** README 正文停在"1.7.3 candidate / 已发布 1.7.2"，而素材显示最新 Release 为 `windows-1.7.9-build72`；部分能力（如 Windows 屏幕录制）**原生验收仍标为 pending**。以你实际安装到的版本与对应 Release 说明为准。

## 什么时候会再看

- 想找"**剪贴板历史 + 本地 OCR/视觉搜索 + 本地 Library 三合一**"的跨平台工具，需要对照其隐私取舍（本地优先、无云同步、不采集清单）时。
- 想复盘"**源码 MIT 但名字/图标另设条款 → GitHub 徽章识别为 not identifiable**"这类许可边界该怎么记时。
- 想参考"**同一产品拆成两套技术栈（macOS Swift 原生 + Windows Electron），用 JSON 契约与原生验收保证跨平台一致性**"的工程做法时（`contracts/*.json`、`scripts/check-cross-platform-parity.py`）。
- 想核验"**剪贴板工具的敏感内容边界到底声明到什么程度**"（银行卡号 Luhn、IBAN、隐藏/临时剪贴板标记）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本篇的直接上游与灵感来源**：[tendedero：把截图与剪贴板挂在屏幕顶端的 macOS 小应用](tendedero-把截图与剪贴板挂在屏幕顶端的macOS小应用.md)——ClipBoardLine 自述为 Tendedero 的修改版 fork（基于上游 1.5.0）；对照点是**同样的"挂线"隐喻与同样的 MIT + 名字/图标条款**，前者只做 macOS 一件事，本篇扩到了本地 Library、OCR 搜索与 Windows 端。可对照"**从单一小工具长出跨平台产品**"的演进，以及**同一个许可边界在两篇里的一致表述**。
- **同为 macOS 与 Windows 的菜单栏效率工具，但"单点工具 ←→ 一站式工具箱"**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)——它也含剪贴板历史并同时覆盖 macOS/Windows；对照点是**"把剪贴板等能力打包进一个大工具箱"与"把它做成一个专门产品"**的两种取舍，以及**两者许可口径的差异**（本篇源码 MIT 但徽章"未识别"，kitty-tools 素材记为未声明许可证）。
- **同为"本地优先 + 本地搜索/OCR"的桌面应用**：[ai-image-manager：本地优先的 AI 照片管理器](ai-image-manager-本地优先的AI照片管理器.md)——它同样强调本地存储与本机识别；对照点是**"把本机图片做本地索引与检索"这套做法在两个不同用途的 App 里如何落地**，以及各自的隐私边界声明。
- **同属"挂在桌面顶部 / 常驻的 Windows 效率挂件"**：[BrimDeck：给 Windows 11 顶部加一个"灵动岛"的桌面工具](BrimDeck-给Windows11顶部加一个灵动岛的桌面工具.md)——那是在 Windows 11 顶部聚合一排桌面信息（AI 用量、音乐控制等）的常驻挂件；本篇是把剪贴板收纳与本地库扩到 macOS + Windows 两端的工具。可对照"**顶部常驻挂件**"与"**专门的剪贴板产品**"两种形态，以及两者对"数据留在本机"的表述。

## 参考来源

- 仓库主页与 README 全文（约 35 KB，核验日期 2026-11-27）：https://github.com/orkunisitmak/clipboardline
- 许可证（MIT + 名字/图标条款）：https://raw.githubusercontent.com/orkunisitmak/clipboardline/main/LICENSE
- Windows 使用说明（约 19 KB）：https://raw.githubusercontent.com/orkunisitmak/clipboardline/main/windows/README.md
- 第三方依赖许可清单：https://raw.githubusercontent.com/orkunisitmak/clipboardline/main/windows/THIRD_PARTY_NOTICES.md
- 演示与截图站（README 指向）：https://orkunisitmak.github.io/clipboardline/#demo
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-27
- 徽章值（stars / forks / issues / contributors / languages·top / last-commit / created-at / license）：shields.io，2026-11-27

以上信息核验于 2026-11-27。
