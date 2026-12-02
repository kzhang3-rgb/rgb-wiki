# iPhoneMirror：Windows 上的 iPhone 投屏与反控

> 记录这个在 Windows 上用 **USB 或局域网 AirPlay** 采集 iPhone 画面与系统声音、并支持多设备 / OBS / 蓝牙反控的工具；也记下三个使用前要点：**GPL-3.0**、**依赖 Apple 私有协议、未做商业签名（呈现为公开预览版）**、以及**官方仅支持 Windows 10/11 x64**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（GPL-3.0，35,147 字节）、`CHANGELOG.md` 与顶层文件、`docs/` 下文档名、文件清单（2,041 项）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未构建、未安装、未连接任何 iPhone、未运行**）
- 适用范围：**Windows 10 / 11 x64**（README 称 Windows ARM64 因 USB 内核驱动与无线运行库缺 ARM64 版本而不受支持）；需要 Apple USB 支持（Microsoft Store 版 Apple Devices 或含 Apple Mobile Device Support 的 iTunes 桌面版）

## 核心结论

**项目自述（事实）**：描述为 `Local Windows iPhone/iPad mirroring over USB and AirPlay with D3D11 preview, multi-device sessions, OBS output, and a standalone driver manager.`。README 定位——"面向 Windows 10/11 x64 的本地 iPhone/iPad 投屏与蓝牙、USB / 无线反向控制工具"，目标是**不依赖云端中转**，把 USB 有线采集与局域网 AirPlay 接收统一到同一套预览 / 音频 / 截图 / 独立窗口 / OBS / 多设备会话能力里。

**四个最该记住的点：**

1. **双通道共存**：USB 私有 Screen Capture 与局域网 AirPlay 共用同一套设备、预览、声音、OBS 工作流；**每台设备独立会话 / 独立窗口**，可同时运行。
2. **本地原生渲染**：C++ 核心负责 Apple 私有 USB 协议、QuickTime / CoreMedia 解析、H.264 解码、D3D11 渲染、WASAPI 音频；WPF（C#）主程序负责 UI；独立无线宿主处理 AirPlay 并经命名管道传帧；媒体**不经项目云端中转，USB 场景不依赖网络**。
3. **按机型适配外形**：按 Apple `ProductType` 识别机型族（刘海屏 / mini / Max / 灵动岛 / iPad 各系列），匹配圆角与裁切（README 注明这是"基于公开外观与画面比例的视觉拟合，并非 Apple 公布的工业尺寸数据"）。
4. **反控与输出**：可选 **BLE HID 鼠标 / 键盘**控制（配合 iOS 辅助触控，无需在手机装 App 或越狱，**但不能注入多指触控**）；整洁独立窗口可直接给 OBS；另有独立 `iPhoneMirror.Driver.exe` 驱动管理器。

**我的判断（未经实测）**：这是"把 iPhone 画面低成本搬进 Windows"的一个较完整实现，**本地 / 局域网、无云端中转、无越狱**是关键定位，工程拆分（C++ 核心 / WPF UI / 无线宿主 / 驱动管理器）也较清晰。必须注意三点：它**依赖 Apple 私有 Screen Capture 协议**，README 自己声明"未来 iOS 更新可能需要适配"；**当前是公开预览版、未做商业 Authenticode 签名**，Windows 可能报 SmartScreen / "未知发布者"；**官方仅 Windows x64**（Linux / 鸿蒙为社区移植，由他人独立维护）。授权为 **GPL-3.0（强 copyleft）**。所有功能与描述**均照录 README，我未安装、未连接设备、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [RayrenSX/iPhoneMirror](https://github.com/RayrenSX/iPhoneMirror) |
| 描述 | `Local Windows iPhone/iPad mirroring over USB and AirPlay with D3D11 preview, multi-device sessions, OBS output, and a standalone driver manager.` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，35,147 字节；GPLv3 全文，README 徽章标 GPL-3.0-only） |
| 主语言 | **C# 59.4%**（shields.io `languages/top`，2026-11-24）；文件构成 2,041 项中 `.png` 633、`.cs` 513、`.md` 248、`.py` 126、`.ps1` 93、`.cpp` 67、`.xaml` 61、`.h` 59 |
| 技术栈 | **C++ 核心**（Apple 私有 USB 协议、QuickTime / CoreMedia、H.264、D3D11、WASAPI）+ **WPF / C# 主程序** + 独立无线宿主（AirPlay）+ `iPhoneMirror.Driver.exe` 驱动管理器；附 Python / PowerShell 辅助脚本 |
| 关注度 | **2,054 Star / 157 Fork / 11 关注**（ungh.cc，2026-11-24）；shields 报 2.1k Star / 157 Fork |
| 开放 Issue / 贡献者 | **6 开放 Issue**、**6 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-11 创建**；`pushedAt` 2026-11-18、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "last wednesday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新为预发布 `v1.8.5-pre6` 2026-11-17；完整版 `v1.8.3` 2026-09-06） |
| 体积 | **2,041 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md` / `README.ja.md` / `LICENSE` / `CHANGELOG.md` / `SECURITY.md` / `CONTRIBUTING.md` / `THIRD_PARTY_NOTICES.md` / `CMakeLists.txt` / `build.ps1` |

## 使用前需要注意

- **⚠️ 依赖 Apple 私有协议**：USB 走 Apple 私有 Screen Capture 协议，README 明示"可能随未来 iOS 更新而需要适配"——**升级 iOS 后可能临时不可用**。
- **⚠️ 未做商业签名（公开预览版）**：README 提示 Windows 可能显示 SmartScreen / "未知发布者"，**安装包签名 / 公证情况我未核验**；建议用 Release 内的 `SHA256SUMS.txt` 校验下载文件完整性。
- **⚠️ 授权为 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源，闭源商用需另评估。
- **⚠️ 官方仅 Windows x64**：Windows ARM64 不受支持；Linux / 鸿蒙为**社区移植**（由各自作者独立维护，功能与发布以其项目为准）。
- **⚠️ 需装 Apple USB 组件 + 可能改防火墙**：目标机需 Apple Devices 或 iTunes 的 Apple Mobile Device Support；安装版会在管理员模式下为无线宿主创建本地子网防火墙规则（卸载时删除），便携版不自动改防火墙。
- **⚠️ 反控能力有边界**：蓝牙控制受 iOS 辅助触控与 Windows 蓝牙外设模式限制，**不能注入多指触控**；且项目不含视频编辑器。装 / 用前请自行判断在受管设备上的合规边界。

## 什么时候会再看

- 想把 iPhone / iPad 画面与声音投到 Windows（USB 或局域网），并需要多设备 / OBS / 本地无云端时
- 想参考"**C++ 核心 + WPF UI + 独立无线宿主**"的 Windows 桌面采集 / 渲染工程拆分时
- 想对照其他"投屏 / 远程 / 媒体镜像"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [OneNAS](OneNAS-聚合NAS服务的移动客户端.md)：同为"把外部设备 / 服务的内容在本机聚合呈现"的客户端，且都强调**本地 / 局域网、不经项目云端**——可对照两者在"聚合对象"（NAS 服务 vs iPhone 画面）与"平台"（Android vs Windows）上的取舍。
- [Android-Dex](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md)：同为"**把手机画面搬到桌面**"的镜像类工具（那是个闭源二进制分发项目），可对照开源 / 闭源与协议来源的差异。
- [crossdesk](crossdesk-轻量跨平台远程桌面与MCP远控服务端.md)：同属"跨设备画面传输 / 远控"，可对照"投屏镜像"与"远程桌面"两种形态。
- **同为"把手机搬进电脑侧"，宿主平台相反**：[nectarlink](nectarlink-把安卓手机与电脑合成一体.md)——那是把**安卓手机的画面 / 通知 / 通话 / 剪贴板**整合进电脑（含 60fps 投屏、手机当摄像头 / 麦克风），本篇是**在 Windows 上投屏并反控 iPhone**；可对照"安卓侧整合"与"iPhone 侧镜像反控"两条路径。
- **同样"把 iPhone 画面与控制搬到电脑"，有没有 Agent 是分水岭**：[pinky](pinky-让任意MCP-Agent操作iPhone与安卓手机.md)——本篇是**人手动投屏反控**；那篇是在镜像与控制之上加了一整层 **MCP 网关 + 审批 + 录屏记录**，且覆盖 Android 与 iOS 16+。可对照"人操作镜像"与"Agent 代为操作"的风险差别。

## 参考来源

- GitHub 仓库：<https://github.com/RayrenSX/iPhoneMirror>
- README / Release：仓库 `main` 分支 `README.md` / `README.en.md` / `README.ja.md` 与 Releases 页
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
