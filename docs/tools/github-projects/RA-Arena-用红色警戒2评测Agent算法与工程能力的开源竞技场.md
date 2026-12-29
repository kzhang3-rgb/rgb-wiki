# RA Arena：用红色警戒 2 评测 Agent 算法与工程能力的开源竞技场

> 把《红色警戒 2：尤里的复仇》变成 Agent 算法评测环境：默认 VERA20K 无头主机，另有 Windows 原版 YR + CnCNet 兼容后端；只收 C++20 源码 + bot.json，1v1 天梯在 Linux x64 + cgroups 隔离复测。GPL-3.0，仅 23★、2 贡献者、6 个预发布；不分发游戏素材，需自备正版，评测含标准/海战/隐藏地图与 6 万帧上限。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（3,238 字符）、`README.en.md` 文件信息、`Cargo.toml` 摘录、ungh 文件清单（9,611 项）、Release 与元数据；**未 clone、未构建 C++/Rust/.NET、未提供游戏素材、未跑自测/天梯/隔离验收**）
- 适用范围：正式天梯 Linux x64；本地开发需 .NET 8 SDK、Rust 1.98.0、Python 3、C++20 工具链与自备正版游戏素材；Windows 兼容后端用原版 YR 1.001 + CnCNet Spawner，仅本机不排名

## 核心结论

- **它是什么**：`kwadraten/ra-arena`（RA Arena）用《红色警戒 2：尤里的复仇》的 RTS 对抗评测 Agent 的算法与工程能力；默认裁判是 **VERA20K 无头主机**，另有仅 Windows 的原版 YR 1.001 + CnCNet Spawner 本机兼容后端；非官方社区项目，与 EA、VERA20K 无隶属关系，**不分发零售游戏素材**。
- **赛制与提交面**：选手只提交 **C++20 源码 + 必需头文件 + `bot.json`**（公开定义 `examples/cpp-sdk/arena.toml`、C++ SDK、最小模板、提交规范、Bot 手册、进程协议 v2）；1v1 循环天梯限标准对战 `yr:battle` 与海战 `yr:navalwar`，固定 **8 张 1v1 地图**、必须对角出生；公开自测 4 张（冰天雪地、埃及之旅、海啸、深水炸弹），另 2 张标准+2 张海战仅隐藏评测；禁用尤里（国家 9），每选手只能单国（0..8）；单局上限 **60,000 帧**，无初始部队（`unitCount: 0`）、初始资金 10,000、全超武、无箱子、允许基地车重部署。
- **计分与基准**：正式对局用统一 Elo（1v1 按 N=2 归一化）；总榜外另分标准对战、海战、击杀分、终局存活榜（击杀+存活各 50%）；VERA20K 内置 AI 独立参赛同榜；陪练基准为 VERA20K 0.5.0 medium/brutal/Vera AI 与主办方 Ares，内置 native AI 有 **1.25× 采矿收入加成**；正式复测只在通过隔离验收的 Linux x64 上，VERA 无头锁步 + **cgroups 轻量隔离**；开发自测/Windows 兼容跑局不排名。
- **热度与发布**：ungh **23 Star / 2 Fork / 0 关注**；shields **23 Star / 2 Fork / 0 open Issue / 2 contributors / GPL-3.0 / 顶层语言 48.1% / `last_commit=invalid` / created=november**；创建 2026-11-24，2026-12-27 元数据更新、**2026-12-29 推送**；**9,611 项文件（ungh 下界）**（`.rs` 4,223、`.json` 1,984、`.md` 1,238、`.py` 1,184、`.ts` 116、`.cpp` 97、`.sav` 85、`.toml` 83），`third_party/` 8,307、`sparring/` 717、`bots/` 243、`tests/` 80、`engines/` 75、`dotnet/` 72、`examples/` 39、`tools/` 32、`protocol/` 18、`docs/` 16、根 11、`.github/` 1；**6 个 Release，全部 prerelease**，最新 `20261223`（2026-12-23 01:48，“RA Arena Season 2 Linux x64 20261223 · 对角出生点与赛后复盘”），前有 `20261220`、`20261220-a`（VERA20K 0.5.0）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [kwadraten/ra-arena](https://github.com/kwadraten/ra-arena) |
| GitHub 描述 | 一个拥有 Vera20k 和 CnCNet 双后端的红色警戒 AI 算法竞技场 |
| 许可 | **GPL-3.0**（根 `LICENSE`、README 徽章）；RA2/YR 游戏素材、CnCNet、VERA20K 与第三方组件有各自许可/版权，仓库不分发零售游戏素材 |
| 主语言 | Rust（`.rs` 4,223）、Python（1,184）、C++（97）、TypeScript（116）、C#（dotnet/ 72 项）等；shields 顶层语言 48.1% |
| 统计（ungh） | **23 Star / 2 Fork / 0 关注**；shields：**23 Star / 2 Fork / 0 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-11-24T12:08:47Z / 2026-12-27T21:15:42Z / 2026-12-29T03:07:54Z** |
| 默认分支 / Release | `main`；**6 个 Release（全部 prerelease）**，最新 `20261223`（2026-12-23），`20261220`（VERA20K 0.5.0）、`20261220-a`（出生点缺陷，已修复）在前；资产约 70–71 MB |
| 文件清单 | **9,611 项（ungh 下界）**：`third_party/`（8,307）、`sparring/`（717）、`bots/`（243）、`tests/`（80）、`engines/`（75）、`dotnet/`（72）、`examples/`（39）、`tools/`（32）、`protocol/`（18）、`docs/`（16）、根 11、`.github/`（1） |
| 清单/文档 | `README.md` 3,238 字符、`README.en.md` 6,151 字符、`README.ja.md`；`Cargo.toml`（workspace resolver 3；成员 `engines/vera/host`、`spike`、`live-replay`、`wasm-worker`；exclude `third_party/vera20k` 等；依赖路径 `vera20k-core`）；`examples/cpp-sdk/`、`docs/`、`AGENTS.md` |

## 功能与形态

**（一）双后端评测。** 默认 VERA20K 无头主机（纯 Linux x64，锁步、无窗口/GPU）用于正式天梯；Windows 可用原版 YR 1.001 + CnCNet Spawner 本地兼容后端做开发自测；两端复用同一 C++20 Bot 提交协议/`bot.json`，但 Windows 跑局不排名。

**（二）C++20 Bot 沙箱式提交。** 只提交源码与配置；主办方 Linux 裁判机不编译选手代码，只导入外部构建的 `linux-x64` 暂存产物；正式复测用 cgroups 轻量隔离；本地开发若受限容器无 cgroups v2 写权限，可显式 `--allow-unsandboxed-cpp` 仅对可信代码自测（不排名）；`docs/cpp-linux-deployment.md` 说明交接/隔离，`docs/cpp-windows-deployment.md` 为第一赛季历史方案。

**（三）地图/规则/榜单。** 标准对战与海战各 4 张（共 8 张，公开 4 张 + 隐藏 4 张），固定对角出生、单国、60k 帧上限、无箱/全超武/10k 开局；`examples/ladder/` 给最小模板、评测指南与参赛提示词；`sparring/` 717 项为陪练对局/配置；`results.jsonl`/`botWorkers` 记录结果；`ra-arena-vera verify --replay` 校验封口回放；可构建桌面观战器 `--mode spectate`。

**（四）工程构成。** `third_party/` 8,307 项（VERA20K 等上游）占仓库大部；`engines/` 75 项为 VERA host/spike/live-replay/wasm-worker；`dotnet/` 72 项为 .NET 8 裁判/工具；`bots/` 243、`sparring/` 717、`tests/` 80、`tools/` 32（构建 C++ bot、scrimmage、天梯自测地图/点位）。

## 使用前需要注意

- **⚠️ 需要自备正版游戏素材且不随仓库分发**：RA2/YR 素材在美国艺电（EA）等版权方许可下，README 明确不分发零售素材；运行 Windows 兼容后端/部分观战/开发测试需自备合法游戏目录（查找顺序 `--game`、`RA_ARENA_GAME_DIR`、`RA2_DIR`、`arena.local.json`），未经授权下载/分发游戏素材有版权风险。
- **⚠️ 运行不可信 Bot 的隔离边界**：C++ Bot 是本地可执行代码；正式天梯文档称使用 cgroups 轻量隔离并预构建产物，但这不等于强沙箱/虚拟机；本地 `--allow-unsandboxed-cpp` 会移除隔离，只应对可信源码使用；自测不要把陌生人的提交直接跑在主力机。
- **⚠️ 项目极新、全预发布、维护者少**：2026-11-24 创建，23★、2 贡献者、0 open Issue，6 个 Release 全 prerelease；`20261220-a` 因出生点配置缺陷被 `20261223` 替代，说明赛制/实现仍在快速试错；正式榜单、Elo、隐藏图与公平性未独立验证；`last_commit=invalid` 只是 shields 计算异常，仓库 12-29 仍推送。
- **⚠️ 基准与原生 AI 加成**：内置 native AI 采矿收入 1.25×，VERA 内置 AI 亦参赛同榜；不同国家/地图/随机种子/时代与无初始部队规则影响极大，Elo 只反映此特定规则集，不等于通用 Agent 能力；隐藏评测集只有 4 张图，易过拟合。
- **⚠️ 大型第三方/游戏素材与许可**：third_party 8,307 文件（VERA20K 等）、.sav 回放、大量 JSON/MD 使仓库巨大；GPL-3.0 只覆盖项目自有代码，VERA20K、CnCNet、.NET/Rust 依赖、游戏资产与回放数据可能另有许可/隐私（回放含玩家/对局记录）。
- **⚠️ 复杂度与复现门槛**：需 .NET 8 SDK、Rust 1.98.0、Python 3、C++20 工具链、cgroups v2、合法游戏资产；README 给出的命令是开发自测；本笔记未执行，不能确认当前版可一键跑通。
- **⚠️ 未实测**：未 clone、未编译、未运行 VERA 或 CnCNet、未参赛/自测/校验回放；所有规则、分数与隔离声明来自 README 前段。

## 什么时候会再看

- 想用 RTS 游戏作为 Agent/规划/对抗算法评测环境，参考 C++20 Bot 提交、天梯、隐藏集、回放校验时。
- 研究 VERA20K 无头锁步模拟 + .NET 裁判 + cgroups 隔离的评测基础设施时。
- 评估游戏 AI 基准的版权素材、原生 AI 加成、地图过拟合与不可信代码执行风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [kwadraten/ra-arena（GitHub）](https://github.com/kwadraten/ra-arena)
- [项目 README](https://github.com/kwadraten/ra-arena/blob/main/README.md)
- [项目 README（English）](https://github.com/kwadraten/ra-arena/blob/main/README.en.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/kwadraten/ra-arena)

> 核验说明：以上基于 2026-12-29 的 README 前段、Cargo.toml 摘录、文件清单、Release 与 ungh / shields 快照；未构建或运行对局，规则、评测公平性与安全隔离均未独立验证。
