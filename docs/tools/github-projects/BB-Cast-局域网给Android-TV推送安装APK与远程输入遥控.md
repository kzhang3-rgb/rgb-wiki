# BB Cast：局域网给 Android TV 推送安装 APK 与远程输入遥控

> 在 Android TV/电视盒上起一个局域网网页（6688 端口），手机/电脑浏览器即可推装 APK、同步中文输入、当方向键/触控遥控器。界面本地、仅更新检查联网且可关；但源码可用许可 **PolyForm Noncommercial 1.0.0**（商用需另授权），README 版本 1.1.6 与最新 Release 1.1.2 不一致，1 贡献者，局域网推装/遥控的访问控制未验证。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（21,308 字符）、`README.zh-CN.md` 文件信息、ungh 文件清单（204 项）、Release 与元数据；**未下载 APK、未在 Android TV 安装、未打开 6688 页面、未推送 APK 或发送按键**）
- 适用范围：Android 9+（`armeabi-v7a`、`arm64-v8a`）的 Android TV/电视盒；作者主要在 Sony TV（Android 12）测试；手机/电脑浏览器作为控制端需与 TV 同一局域网

## 核心结论

- **它是什么**：`imbbbbb/bb-cast` 是 Android TV 应用：在电视上启动本地 HTTP 页面（README 写端口 `6688`），手机/电脑浏览器打开后可 **推送安装 APK、向 TV 文本框打字、当遥控器**；推装/输入/遥控都在本地网络，唯一联网是检查新版本且可关。
- **功能面（README 自述）**：推送并安装——手机选 APK（含微信重命名的 `.apk.1`）或电脑拖拽，支持多文件；上传前本地检查 ABI（32/64 位）并阻止不兼容包；TV 弹出“接收 xx.apk？”确认后上传并调起 Android 安装确认；两端保留历史/进度/结果/失败原因；已装应用可一键打开。远程输入——TV 文本框聚焦时出现 BB Cast 键盘，页面切到 Input，手机输入（含中文）实时写入 TV；也可用遥控/触屏在 BB Cast 键盘用拼音/英文/符号，地球键切回系统键盘。远程控制——方向键、OK、Back、Home、Menu、音量、静音、TV 设置、待机，方向/音量长按连发；Trackpad 半透明点光标（滑动移动、点击确认等）。
- **工程与热度**：ungh **477 Star / 25 Fork / 0 关注**；shields **501 Star / 26 Fork / 0 open Issue / 1 contributor / `license not identifiable by github` / 顶层语言 38.4% / last_commit=last sunday / created=november**；创建 2026-11-30，2026-12-20 推送与更新；**204 项文件**（`.xml` 56、`.kt` 31、`.h` 19、`.cpp` 17、`.mjs` 13、`.md` 11、`.js` 10、`.jpg` 9），`app/` 139、`tools/` 21、根 17、`site/` 14、`.github/` 8、`docs/` 3、`gradle/` 2；**4 个 Release**，最新 `v1.1.2`（2026-12-04 18:39，附件 12,104,632 B 下载 518 次 + 2,081 B 小文件），`v1.1.1`、`v1.1.0` 于 2026-12-01；有 `LICENSE`，无根 manifest。
- **版本与许可**：README 开头写 “Current version: `1.1.6`”，GitHub 最新 Release 仅 `v1.1.2`（12-04），但仓库 12-20 仍有推送，说明 1.1.3–1.1.6 可能只在源码/后续未建 Release 或文档超前；README 徽章明确 **PolyForm Noncommercial 1.0.0**、source-available、非商业免费、商业需另签许可；shields 无法识别此非 OSI 许可。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [imbbbbb/bb-cast](https://github.com/imbbbbb/bb-cast) |
| GitHub 描述 | Local-network APK installer, remote typing & web remote for Android TV / Android TV 局域网推送安装、远程输入与手机遥控 |
| 许可 | **PolyForm Noncommercial 1.0.0**（根 `LICENSE`、README 徽章）；**source-available 非标准开源**，免费仅限非商业，商业用途需另行授权；shields 显示 not identifiable |
| 主语言 | Kotlin/Android（`.kt` 31、XML 56）为主，含原生 C/C++（`.h` 19、`.cpp` 17）与 Web JS/mjs（13+10）；shields 顶层语言 38.4% |
| 统计（ungh） | **477 Star / 25 Fork / 0 关注**；shields：**501 Star / 26 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-11-30T09:17:08Z / 2026-12-20T03:07:07Z / 2026-12-20T14:19:34Z** |
| 默认分支 / Release | `main`；**4 个 Release**，最新 `v1.1.2`（2026-12-04 18:39），v1.1.1 / v1.1.0（2026-12-01）在前；最新 APK 约 12.1 MB |
| 文件清单 | **204 项（ungh 下界）**：`app/`（139）、`tools/`（21）、根 17、`site/`（14）、`.github/`（8）、`docs/`（3）、`gradle/`（2）；`.xml` 56、`.kt` 31、`.h` 19、`.cpp` 17、`.mjs` 13、`.js` 10 |
| 文档/文件 | `README.md` 21,308 字符、`README.zh-CN.md` 14,743 字符；`LICENSE`；`CHANGELOG.md`、`docs/` 3 项；官网 imbbbbb.github.io/bb-cast；`site/` 14 项；无根 manifest（Gradle 工程在 `app/`/`gradle/`） |

## 功能与形态

**（一）TV 端本地 Web 服务。** Android TV App 在 6688 端口提供网页；手机/电脑浏览器连接后是 Upload（上传推装）、Input（远程键盘）、Remote/Trackpad（遥控）等标签；不需要在手机装 App，也没有账号/云端配对。

**（二）APK 推装与 ABI 检查。** 手机/电脑选文件后，页面先在本地解析 APK 原生库，展示 TV 支持 32/64 位并拦截不兼容包；TV 端弹确认，用户接受后上传、调起系统安装器；网页与 TV 保存历史/进度/结果（ABI 不兼容、版本降级、签名冲突、空间不足、取消等）；安装完成可一键启动。

**（三）输入法与遥控。** 自绘 BB Cast 键盘在 TV 文本框聚焦时接管，手机输入拼音/中文同步到 TV；Trackpad 发送半透明光标；还支持 Sony IP control 与 ADB 调试两种开启远程模式（README 有设置章节），D-pad、音量长按重复、Home/Back/Menu/设置/待机等键值。

**（四）部署与发布。** 主要测试 Sony TV（Android 12），兼容 Android 9+ 两种 ABI；`site/` 与 GitHub Pages 为产品页；`.github/` 8 项可能做发布/站点；Release APK 约 12 MB，带 2 KB 小文件；README 含安装/首次设置/远程模式/故障排查/已知限制/安全/维护/贡献/许可。

## 使用前需要注意

- **⚠️ 非标准开源许可（商业需授权）**：PolyForm Noncommercial 1.0.0 只允许非商业用途；企业内部商用、收费部署、随产品分发、为客户部署等可能需商业许可；不是 MIT/Apache，shields 无法识别并不代表无许可；商用前读 `LICENSE`/联系作者。
- **⚠️ 局域网推装/遥控的攻击面**：网页服务让同网设备上传 APK、输入文本、发遥控键；若没有强认证/配对/CSRF 防护/来源限制，同一 Wi-Fi 的访客、被入侵的 IoT、恶意网页可能向 TV 推包或操作界面；README 摘录只称“本地网络”、未展示认证细节，需审计 `app/` 139 项与网络接口，别连不可信公共 Wi-Fi，不用时关服务。
- **⚠️ 侧载与系统安全**：功能核心是绕过应用商店推装 APK，必须开“未知来源/安装未知应用”，可能需 ADB/开发者选项或 Sony IP control；README 有 “Install or update blocked by Google Play Protect” 说明；只装可信签名 APK，校验哈希，警惕 `.apk.1` 来源不明、版本降级/签名冲突与恶意应用；Play Protect 拦截可能是安全信号而非都要绕过。
- **⚠️ 版本不同步/单人维护**：README 写当前 1.1.6，最新 Release 1.1.2（12-04），仓库 12-20 推送；1 贡献者、0 open Issue、477–501★、无 Release 的后续改动可能未经打包测试；APK 与 README 行为可能不同；无根 manifest 说明构建入口在 Gradle/app，源码审计/自建需对应 Android 工具链。
- **⚠️ 联网与隐私**：README 称唯一联网是检查更新且可关；但浏览器页面、输入法、TV 厂商远程服务（Sony IP control/ADB）、APK 内第三方库与站点/更新 URL 都可能联网；电视上显示的文本/接收的文件会留在设备；关闭更新检查需自行确认，公共网络下应隔离。
- **⚠️ 兼容性/电视厂商差异**：主要测 Sony TV Android 12，其他品牌 Android TV/Google TV/电视盒的输入法替换、安装确认弹窗、IP control/ADB 权限可能不同；Android 9 最低、ABI 仅 32/64 位 ARM；Google TV 与 AOSP 电视盒未验证。
- **⚠️ 未实测**：未下载 APK、未在 TV 安装、未连接 6688、未推装/输入/遥控；功能、认证与稳定性均未验证。

## 什么时候会再看

- 需要给 Android TV/电视盒侧载 APK、用手机中文输入和当遥控器，且能接受非商业许可时。
- 研究“TV 端本地 Web 服务 + 手机浏览器做外设 + ABI 检查/preflight + 自定义输入法”的工程方案时。
- 评估局域网推装/遥控的认证、公共 Wi-Fi 风险与侧载安全时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [PhoneBox：把旧 Android 手机变成电脑桌面副屏与触控面板](PhoneBox-把旧Android手机变成电脑桌面副屏与触控面板.md)

## 参考来源

- [imbbbbb/bb-cast（GitHub）](https://github.com/imbbbbb/bb-cast)
- [项目 README](https://github.com/imbbbbb/bb-cast/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/imbbbbb/bb-cast/blob/main/README.zh-CN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/imbbbbb/bb-cast)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未下载安装或连接设备，权限、安全与兼容性均未独立验证。
