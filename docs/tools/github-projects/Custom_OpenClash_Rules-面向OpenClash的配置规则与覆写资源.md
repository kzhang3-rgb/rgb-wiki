# Custom_OpenClash_Rules：面向 OpenClash 的配置、规则与覆写资源

> 记录这个围绕 OpenClash 维护的**配置 / 订阅转换模板 / 规则 / 覆写模块 / 脚本**资源库；也记下三个使用前要点：**README 含大量法律免责与中国境内使用限制声明**、**授权是 CC BY-SA 4.0**、以及**它只提供资源、不提供节点 / 机场**。**本库按敏感类别只记元数据与结构，不作使用建议。**

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 全文 + 文件清单（393 项）与顶层文档、根 `LICENCE`（**英式拼写**）、ungh.cc / shields.io 元数据；**未 clone、未导入任何配置、未运行任何脚本、未部署任何设备**）
- 适用范围：**OpenWrt / ImmortalWrt + OpenClash** 插件（`vernesong/OpenClash`）；不提供其他客户端或操作系统的通用配置支持

## 核心结论

**项目自述（事实）**：描述为 `面向 OpenClash 用户的配置、订阅转换模板、YAML、规则、覆写模块、脚本与中文教程。`——**围绕 OpenClash 维护的配置与扩展资源仓库**。

**五个最该记住的点：**

1. **"只需 OpenClash，无需套娃"**：README 强调所有配置方案**只需 OpenClash 一个插件**，无需叠加其他代理 / DNS 插件。
2. **四类资源 + Wiki**：**项目 Wiki**（中文，解释"为什么这样配"）、`cfg/`（订阅转换模板 + YAML + 远程覆写模块）、`rule/`（`.list` 源 → 生成 Classical / Domain / IP-CIDR YAML 与 MRS）、`overwrite/`（单功能与 YAML 覆写模块）、`shell/`（OpenClash 安装 / 更新 / CPU 架构检测）。
3. **订阅转换模板已内置进 OpenClash `dev`**：README 称 OpenClash `dev` 版**已内置本项目全部 8 个模板**（标准 / 轻量 / 极简 GFW / 重度分流 + 对应 `_Fallback` 故障转移版）；旧版可手动填远程地址。
4. **DNS 泄漏防护有前提**：README 明确——**Fake-IP、流量接管、DNS 设置均按 Wiki 生效、且终端 DNS 请求与流量都经过 OpenClash** 时才有效，**"实际结果必须通过检测验证，不能仅以配置完成作为结论"**。
5. **项目边界声明很硬**：**不提供代理服务器 / 节点 / 订阅、不运营"机场"**；**不面向中华人民共和国境内提供**，严禁境内使用，学习研究后 **24 小时内删除**；仅用于 **OpenWrt + OpenClash 技术学习**。

**我的判断（未经实测）**：这是"**把 OpenClash 的使用经验整理成可复用资源**"的典型仓库——**结构清晰**（Wiki 讲原理、各目录给落地文件）、**数据链讲得明白**（`.list` 源 → 工作流生成多格式派生文件 → 供订阅转换或 Rule Provider 使用），并**大方注明第三方依赖来源**（OpenClash、mihomo、ACL4SSR、blackmatrix7、v2fly、HaGeZi、DNSCrypt 等）。但要看清几点：**它属于代理 / 分流 / 软路由这一敏感类别**，本库**只记元数据与结构、不作使用建议**；**README 与"特别声明"用大段篇幅交代法律边界与中国境内使用限制**；**授权是 CC BY-SA 4.0**（署名 + 相同方式共享）；**6,882★ / 1,425🍴 但 0 Release**（走仓库文件与 Wiki，不发版本包）；**DNS 泄漏防护的效果 README 自己要求"必须检测验证"**，不能只凭配置完成下结论。所有内容**均照录 README，我未 clone、未导入、未运行、未部署**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Aethersailor/Custom_OpenClash_Rules](https://github.com/Aethersailor/Custom_OpenClash_Rules) |
| 描述 | `面向 OpenClash 用户的配置、订阅转换模板、YAML、规则、覆写模块、脚本与中文教程。` |
| 项目 Wiki | <https://github.com/Aethersailor/Custom_OpenClash_Rules/wiki>（**仅中文**） |
| 许可证 | **CC BY-SA 4.0**（根目录许可文件名为 **`LICENCE`**〔英式拼写〕，20,130 字节；README 底部标 CC BY-SA 4.0）；**第三方项目 / 规则 / 数据 / 图片 / 商标 / 子模块不因收录而自动改用该许可** |
| 主语言 | **Shell 48.0%**（shields.io `languages/top`，2026-11-24）；文件构成 393 项中 `.yaml` 122、`.png` 77、`.list` 35、`.mrs` 33、`.md` 32、`.conf` 23、`.sh` 9 |
| 技术栈 | OpenClash / **mihomo（Clash.Meta）** 配置与规则格式（YAML / MRS）；Shell 脚本（OpenWrt / ImmortalWrt，OPKG / APK）；GitHub Actions 生成派生规则；Sub-Store 扩展脚本 |
| 关注度 | **6,882 Star / 1,425 Fork / 25 关注**（ungh.cc，2026-11-24）；shields 报 6.9k Star / 1.4k Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**22 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2024-01-04 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-24（ungh）——**持续维护中** |
| 默认分支 | `main` |
| 发行版 | **0 Release**（不发版本包；资源直接取自仓库文件与 Wiki） |
| 体积 | **393 文件**（ungh 文件清单，属下界）。目录：`rule`=182、`wiki`=88、`cfg`=28、`overwrite`=26、`script`=11、`shell`=10、`workers`=9、`py`=7；顶层含 `README.md`(24.3 KB) / `LICENCE`(20.1 KB) / `SECURITY.md`(3.5 KB) / `mkdocs.yml`；含 `.gitmodules`（子模块） |

## 使用前需要注意

- **⚠️ 敏感类别：代理 / 分流 / 软路由**：本篇**只记录元数据与结构，不作使用建议**；涉及网络分流与规则接管，**适用法律与平台规则责任由使用者自负**。
- **⚠️ README 含大量法律免责与中国境内使用限制声明**：明确**不提供节点 / 订阅 / "机场"**、**不面向中国境内提供**、严禁境内使用、**学习研究后 24 小时内删除**、严禁在本项目 Issue 披露订阅 / Token / 节点凭据等敏感信息。
- **⚠️ DNS 泄漏防护"必须检测验证"**：README 强调只有在 **Fake-IP / 流量接管 / DNS 设置均生效且终端 DNS 经 OpenClash** 时才有效，**不能以"配置完成"作结论**；客户端 DoH / 私有 DNS、未接管流量、固件差异都会超出方案范围。
- **⚠️ 授权是 CC BY-SA 4.0（署名 + 相同方式共享）**：可复制 / 分发 / 修改 / 商用，但须**适当署名、标明修改、并以相同方式共享演绎作品**；**第三方内容仍适用各自许可**（README 明确不因收录而自动转为 CC BY-SA）。
- **⚠️ 许可文件名是英式拼写 `LICENCE`**：检索许可文件时**注意 `LICENCE` / `LICENSE` 两种拼写**，别因找不到 `LICENSE` 误判为无许可。
- **⚠️ 0 Release、无版本包**：维护方式是**直接更新仓库文件与 Wiki**；引用具体配置 / 规则时**建议锁定提交（commit）而非"最新"**，以免随上游变动。
- **⚠️ 脚本会改系统配置**：`shell/` 脚本可能**临时切换软件源、覆盖重装插件、改 UCI 设置、触发 OpenClash 内置更新**——**运行前须先读目录说明**；含 Git 子模块与第三方覆写方案，**再分发前核对上游许可**。

## 什么时候会再看

- 需要"**OpenClash 的成套配置 / 订阅转换模板 / 规则文件 / 覆写模块**"，想先看结构与数据链时
- 想参考"**把使用经验整理成 Wiki + 多格式派生规则 + 上游依赖致谢**"的资源库组织方式时
- 想对照其他"分流规则 / 代理客户端"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Shadowrocket-Rules](Shadowrocket-Rules-小火箭分流规则配置.md)：同为"**分流规则**"资源，但面向 iOS 的 Shadowrocket；可对照"iOS 规则订阅"与"OpenWrt / OpenClash 资源库"两种形态。
- [FreeSubsCheck](FreeSubsCheck-自动爬取并校验的免费节点订阅仓库.md)：那边是"**节点订阅**"的爬取与校验（本项目明确**不提供节点 / 订阅**），可对照两者边界。
- [bowel](bowel-macOS上原生Go渲染的mihomo客户端.md)、[B-box](B-box-基于sing-box换Flutter新界面的安卓客户端.md)：分别是 macOS / Android 上的 **mihomo / sing-box 客户端**，与本项目"OpenWrt + OpenClash 配置资源"形成不同平台对照。
- [Linux-Router](Linux-Router-把Debian设备变成路由器的Web控制台.md)：同属"**软路由**"范畴，可对照"把设备变成路由器"与"在 OpenWrt 上配 OpenClash"两条路径。
- [mistgate](mistgate-自建小规模VPN车队面板.md)、[Paolujichang](Paolujichang-记录跑路机场的社区众包名单仓库.md)、[vps-xray-reality](vps-xray-reality-Xray节点部署技能.md)：同属网络代理相关项目，**均按敏感类别只记结构**，可放在一起了解生态，**不作使用建议**。
- [bgscan](bgscan-终端里的多协议IP扫描与隧道验证器.md)：同为网络代理相关工具——那是**终端里的多协议 IP 扫描 / 隧道验证 / Xray 出口测速**，本篇是 **OpenClash 的配置 / 规则 / 覆写资源**；**均按敏感类别只记结构，不作使用建议**。
- **同为"OpenWrt / 软路由"敏感类别，交付物不同**：[gl-country：GL iNet 路由器改区域码的教程仓库](gl-country-GL-iNet路由器改区域码教程.md)——那是一份**单文件硬件改机教程**（直接改写 flash 区域码，无源码、无许可证）；本篇是**软件侧配置 / 规则 / 覆写资源**（CC BY-SA 4.0）。可对照"固件数据改写"与"配置资源分发"两类，本库对两者都只记元数据与结构。

## 参考来源

- GitHub 仓库：<https://github.com/Aethersailor/Custom_OpenClash_Rules>
- 项目 Wiki：<https://github.com/Aethersailor/Custom_OpenClash_Rules/wiki>
- 元数据来源：ungh.cc（`repos` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
