# awesome-osint-arsenal：OSINT 与侦察工具集

> 记录它是一份自述"**753+ 工具 / 50 类 / 一键安装器**"的 OSINT 与安全工具"清单 + 安装脚本"集合，以及它必须先看清的两条边界：**仓库本身没有工具，只有一堆以 root 运行的第三方安装脚本**；**它把"教育/授权用途"的免责写死在 README 里**。最值得记的一点：**它把"清单"和"往你系统里装东西的脚本"捆在一起了**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 **README（约 207,718 字节）**、根 `LICENSE`（MIT 全文，1,068 字节）、完整文件清单（**14 个文件**）与 ungh.cc / shields.io 元数据；**未 clone、未运行任何安装脚本、未安装任何工具、未审计脚本内容**）
- 适用范围：面向 **Kali / Debian / Ubuntu / Parrot / Mint / Pop!_OS** 的 shell 安装脚本集合 + 一份超长 Markdown 清单 + `tools.json`；**部分支持 Arch / Manjaro / Fedora / RHEL**（自动探测、回退到 git/pip/go），Android 走 **Termux 子集**。定位是"给安全研究 / 授权测试用的工具索引与一键安装器"

## 核心结论

**项目自述（事实）**：README 顶部的口号是——

> **753+ tools · 50 categories · Multi-distro installers · Georgian OSINT · Termux support**
>
> *The most comprehensive OSINT and security toolkit on the internet — every tool with installation instructions or a verified link.*

徽章区标 **Tools 753+ / Categories 50 / Version 2.1 / Updated 2026-05-10**。它给两种用法：**一键全装** 或 **按栈单装**：

```bash
git clone https://github.com/rawfilejson/awesome-osint-arsenal && cd awesome-osint-arsenal && sudo bash install.sh
```

或分栈：`osint.sh`（OSINT）/ `redteam.sh`（红队）/ `blueteam.sh`（蓝队）/ `forensics.sh`（取证+逆向）/ `hardware.sh`（硬件+SDR）/ `labs.sh`（练习靶场）/ `termux.sh`（Android，无需 sudo）。

**三条最值得记的点：**

1. **"清单"与"安装器"是捆在一起的。** 仓库里除了超长 README 与 `tools.json`，主体就是 **9 个 `.sh` 脚本**（`install` / `osint` / `redteam` / `blueteam` / `forensics` / `hardware` / `labs` / `termux` / `extras`）。**这些脚本以 root 运行、会往你的系统里批量装第三方工具**——这才是它和"纯 awesome 清单"的最大区别。
2. **目录面极宽，且含大量"双重用途"类别。** README 的 50 类按主题分成几大块：侦察与发现、数据泄露与泄露库、暗网与隐私、攻击性安全（README 标 "Authorized Testing Only"）、情报与分析、监控与 Dorking、社区与平台、工具包与框架、硬件与操作系统、开发者与学习、快捷索引、红队/蓝队、取证与训练、知识补充，以及一个**国别专区**（第 50 类 "Georgian OSINT Arsenal"，README 标称 500 条资源，并附多个 `*.gov.ge` 类官网链接表）。
3. **免责写得很重、维护压力自曝。** README 顶部有 `[!WARNING]` 免责块，末尾有整节 **Legal Disclaimer**（合法/非法用途清单 + 适用法域）；同时有一段 `[!IMPORTANT]` 直白写：**"If nobody helps, parts of this list will go stale."**——贡献者只有 3 人，维护风险被作者自己点破。

**我的判断（未经实测）**：它更像一份**"工具索引 + 系统改造脚本"的混合体**——价值在"把 OSINT/安全工具按类别汇到一处、并给一键铺开的方式"，代价是**一键 `sudo bash install.sh` 的信任成本**。**我没有 clone、没有运行任何脚本、没有安装任何工具、没有审计脚本内容**；文中"收录哪些类别、怎么组织"照录自 README，未做独立验证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [rawfilejson/awesome-osint-arsenal](https://github.com/rawfilejson/awesome-osint-arsenal) |
| 描述（原文） | "OSINT & recon toolkit // 100+ tools, one-command installer, SOCMINT, GEOINT, network recon, dark web, forensics & more." |
| 归属 | **个人账号 `rawfilejson`**（README 带 Buy Me a Coffee 链接，个人项目） |
| 许可证 | **MIT**（根 `LICENSE`，1,068 字节，`Copyright (c) 2026 rawfilejson`）；README 另附整节 **Legal Disclaimer**（使用边界，非许可本身） |
| 主语言 | **Shell 100.0%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 / 内容形态 | **Bash 安装脚本**（`install/osint/redteam/blueteam/forensics/hardware/labs/termux/extras.sh`）+ 超长 **README**（207,718 字节）+ **`tools.json`**（399,604 字节，机读清单）+ 一张 logo PNG（390,658 字节） |
| 关注度 | **4,041 Star / 635 Fork / 31 Watcher**（ungh.cc，2026-11-24；同源 shields 报 **4k**）；开放 Issue **2**、贡献者 **3**（shields.io，2026-11-24） |
| 维护状态 | **2026-04-12 创建**；ungh `pushedAt` **2026-08-29**、`updatedAt` 2026-11-24；`last-commit` 徽章 "august"（**最近代码推送距今约 3 个月**，而 README 内 "Updated" 徽章停在 **2026-05-10**） |
| 默认分支 | `main` |
| 发行版 | **无 Release**（ungh `releases` 接口返回空数组，2026-11-24；未触及单页 30 条上限，故可确认当前无 Release） |
| 体积 / 目录 | `main` 分支 **14 个文件**：`README.md`、`CONTRIBUTING.md`、`LICENSE`、**9 个 `.sh` 脚本**、`tools.json`、`assets/osint_arsenal_logo.png` |
| 官网 / 文档 | 无独立站点；README 即文档（含安装指南、50 类目录、Quick Reference、Legal Disclaimer） |

## 它收录了什么（README 的 50 类，概括）

README 把 753+ 条目编成 **50 个编号类别**，再用折叠块归成若干"大块"。概括如下（**只记类别与组织，不复述任何手法或配方**）：

- **🔭 Reconnaissance & Discovery**（1–8）：用户名与社媒、邮箱、电话、域名/IP、地理定位与地图、图片与视频、人脸/人物检索、社媒监控；
- **💥 Data Breaches & Leaks**（9–11）：泄露库与泄露检索、吹哨平台、密码破解与凭据类工具；
- **🕶️ Dark Web & Privacy**（12–13）：暗网检索、匿名与隐私工具；
- **⚔️ Offensive Security（README 标 "Authorized Testing Only"）**（14–18）：Web 应用扫描、社工与钓鱼、漏洞扫描与利用、网络与无线、移动端攻击；
- **🧠 Intelligence & Analysis**（19–22）：AI 辅助 OSINT、金融与企业情报、车辆/房产/公共记录、元数据与数字取证；
- **👁️ Surveillance & Dorking**（23–26）：IP 摄像头/网络摄像头、Google Dorking、凭据与数据 Dorking、IP 追踪与地理链接；
- **🌐 Community & Platforms**（27–29）：Telegram OSINT、俄罗斯人物检索、社媒检索平台；
- **🧰 Toolkits & Frameworks**（30–33）：Termux 工具包、Kali OSINT 工具包、一体化框架、字典生成与爆破；
- **🖥️ Hardware & Operating Systems**（34–35）：硬件攻击工具、OSINT 专用操作系统；
- **👨‍💻 Developer & Learning**（36–39）：OSINT API、浏览器扩展、学习资源、同类 Awesome OSINT 仓库；
- **⚡ Quick Reference**（40–41）：一键安装脚本、Top 50 必装工具；
- **⚔️ Red Team & Blue Team**（42–44）：红队/攻击、蓝队/防御、威胁情报平台；
- **🔬 Forensics, Hardware & Training**（45–47）：数字取证与逆向、训练/靶场/CTF、漏洞赏金平台；
- **📚 Knowledge & Curated Additions**（48–49）：学习资源、补充工具；
- **🇬🇪 Country-Specific**（50）：**Georgian OSINT Arsenal**（README 标称 500 条资源，另附多张 `.gov.ge` 类官网链接速查表）。

> 以上仅为类别与组织方式；**本笔记不摘录其工具清单正文、不复述任何具体攻击手法、漏洞利用步骤或可操作配方**。

## 怎么用（README 自述）

- **一键全装**：`git clone … && cd awesome-osint-arsenal && sudo bash install.sh`；
- **按栈单装**：`sudo bash osint.sh`（或 `redteam.sh` / `blueteam.sh` / `forensics.sh` / `hardware.sh` / `labs.sh`）；
- **Android**：`bash termux.sh`（Termux 子集，无需 sudo）；
- **发行版**：Kali/Debian/Ubuntu/Parrot/Mint/Pop!_OS 走 apt（"primary target"）；Arch/Manjaro/Fedora/RHEL 自动探测并回退到 git/pip/go（`extras.sh` 为补充）；
- **机读清单**：仓库另附 `tools.json`（399,604 字节），疑似供程序读取的工具清单。

## 使用前需要注意

- **⚠️ 只做"教育 / 授权"用途，法律边界自负。** README 顶部 `[!WARNING]` 与末尾 **Legal Disclaimer** 明写：仓库仅供 **educational and authorized security research**；"未授权访问系统/账号、跟踪骚扰、凭据窃取、DDoS、隐私侵犯"被逐条列为非法；并点名 **GDPR / CCPA / CFAA / Computer Misuse Act** 及"你本地的对应法律"。**使用者须自行判断合规性与所在司法辖区的法律边界。**
- **⚠️ 一键脚本以 root 往系统里装一堆第三方工具，脚本我未审计、未运行。** `sudo bash install.sh` 会以 root 权限批量安装红队/取证/硬件等大量工具，**先用前请逐行阅读脚本**，并尽量在**一次性虚拟机或容器**里试，而不是日用主机。
- **⚠️ 类别里含大量"双重用途"内容。** 泄露库检索、密码破解、暗网、Dorking、金融/人物检索等类别天然易被滥用；**很多被收录的工具或服务本身另有自己的许可与使用条款**，转载/使用前自行核对。
- **⚠️ 维护风险被作者自己点破。** README 原文："**If nobody helps, parts of this list will go stale.**"；贡献者仅 **3** 人、开放 Issue **2**；**最近代码推送 2026-08-29，而 README 内 "Updated" 徽章停在 2026-05-10** —— **链接与安装命令可能已过时**。
- **⚠️ 数字口径不一致，易变，引用需注明来源与日期。** 仓库**描述**写 "100+ tools"，README **正文/徽章**写 "753+ tools / 50 categories"（本笔记按 README 自述记 **753+**，**未逐条清点**）；Star 亦易变（任务给定 **4035** vs ungh 2026-11-24 快照 **4041**）。
- **⚠️ 未 clone、未运行、未安装、未审计。** 我**没有 clone 仓库、没有运行任何 `.sh` 脚本、没有安装任何工具、没有审计脚本内容**，也没有独立验证任何条目；文中类别与用法均转述自 README。

## 什么时候会再看

- 想在某台 **Kali / 虚拟机**里快速铺开一套 OSINT / 安全工具栈时（先看它按栈分装的脚本）。
- 想找"**某类 OSINT 工具有哪些**"时（按 50 类导航；Georgian 专区可当"国别导入"的模板）。
- 想参考"**清单 + 一键安装器**"这种形态、以及它的**免责写法**（WARNING + Legal Disclaimer + 法域列举）时。
- 想对照"**纯索引清单**"与"**索引 + 会改你系统的脚本**"两类仓库的信任成本时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **被本篇收录（"用户名与社媒"类，且 `osint.sh` 会装它）**：[sherlock：按用户名跨平台查找社媒账号](sherlock-按用户名跨平台查找社媒账号.md)——本篇第 1 类正是"Username & Social Media OSINT"，`osint.sh` 说明里也点了 Sherlock；可对照"**清单里的一个工具**"与"**该工具本体**"。
- **对应本篇的 GEOINT 类（"地理定位与地图"）**：[geo-sleuth：根据照片定位拍摄地并展示推理过程的 Agent 技能](geo-sleuth-根据照片定位拍摄地并展示推理过程的Agent技能.md)——那是一个**具体的照片定位 Agent 技能**；本篇是**收录该类工具的索引**。可对照"**单点能力**"与"**分类目录**"。
- **同类"策展式安全清单"**：[the-book-of-secret-knowledge：信息安全与运维清单集](the-book-of-secret-knowledge-信息安全与运维清单集.md)——都是"人工策展、按主题分节"的清单型仓库；**区别在本篇还绑了 root 安装脚本**，可对照两者的信任面与维护方式。
- **被本篇 `forensics.sh`（取证/逆向栈）收录一类的底层工具**：[Ghidra：NSA 开源的软件逆向工程框架](ghidra-NSA开源的软件逆向工程框架.md)——README 的 `forensics.sh` 说明里点了 Ghidra / radare2；可对照"**清单把它列进去**"与"**框架本体**"。

## 参考来源

- 仓库主页与 README（约 207,718 字节；核验日期 2026-11-24）：https://github.com/rawfilejson/awesome-osint-arsenal
- 许可证：根 `LICENSE`（**MIT**，1,068 字节，`Copyright (c) 2026 rawfilejson`）；使用边界见 README 的 `[!WARNING]` 块与 "⚖️ Legal Disclaimer" 一节
- 安装与目录：README 的 "⚙️ Installation Guide"、"📋 Table of Contents"（50 类）、"🤝 Contributing & Issues" 等章节
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / watchers / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24

以上信息核验于 2026-11-24。**未 clone、未运行任何脚本、未安装任何工具、未审计脚本内容**；文中类别与用法均转述自 README，**未做独立验证**。
