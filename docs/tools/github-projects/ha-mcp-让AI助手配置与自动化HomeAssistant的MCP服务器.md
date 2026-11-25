# ha-mcp：让 AI 助手配置与自动化 Home Assistant 的 MCP 服务器

> 记录一个把 Home Assistant（下称 HA）暴露成 MCP 工具、让 Claude / ChatGPT 等 AI 助手用自然语言控制智能家居并改自动化配置的服务器：自述 **89 个 `ha_*` 工具**、支持 **HA 官方 Add-on** 与 **stdio / Streamable-HTTP** 等多种接入、MIT 许可。第一句先记三件事：**它是宿主为 HA 的"外挂"（需要一个长期访问令牌，或走官方 Add-on 自动连接）**；**写能力默认可达、改的是真实家庭自动化配置，没有强制 dry-run/确认**；**默认 HTTP 入口绑定 `0.0.0.0`**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `master` 上的 README、SECURITY.md、LICENSE、`pyproject.toml` 的 `[project.scripts]`、`src/ha_mcp/read_only.py` 头部，以及 ungh.cc 的元数据 / Release / 文件清单与 shields.io 徽章；**未 clone、未安装、未运行、未接任何 MCP 客户端**）
- 适用范围：需要一台 **Home Assistant** 实例（官方 Add-on 或自托管）与一个**长期访问令牌（long-lived access token）**；AI 客户端需支持 MCP（和/或 MCP resources）；面向**本机/局域网单人使用**为主，暴露到公网另有 OAuth/OIDC 入口。

## 核心结论

**事实：它是一个 MCP 服务器，把 HA 的能力包装成工具给 AI 用。** README 自称 "The Unofficial and Awesome Home Assistant MCP Server"，徽章写 `tools-89`、工具清单标题为 "Complete Tool List (89 tools)"，工具命名统一为 **`ha_*`** 前缀，覆盖搜索、控制、管理、监控、系统五类：实体搜索、任意 service 调用、状态查询、自动化 / 脚本 / 助手（helper） / 仪表盘 / 区域 / 分组 / 日历 / 蓝图增删改、历史与统计、摄像头快照、自动化执行轨迹（trace）、备份/恢复、更新与 Add-on 管理、设备/实体注册表等（逐条见下表与 README 工具表）。

**事实：接入方式分三档，且与 HA 的部署形态绑定。** ①**官方 HA OS Add-on**：从 Add-on Store 添加本仓库后安装 "Home Assistant MCP Server"，启动后在日志里拿到一个 **MCP URL**，"**无需令牌/凭据配置——Add-on 自动连接 HA**"；②**本地脚本一键装**（macOS `install-macos.sh` / Windows `install-windows.ps1`，面向 Claude Desktop）；③**远程访问**：已有 Nabu Casa 或反代时，装 **Webhook Proxy** Add-on 把 MCP 流量经既有通道转发，"无需单独隧道或端口转发"。另有 `Dockerfile` / `docker-compose.yml`、以及 Dev 通道的 pip / uvx / Docker 安装说明。

**事实：传输与入口看 `[project.scripts]`（`pyproject.toml`）。** 命令行入口共五个：`ha-mcp`（stdio）、`ha-mcp-web`（Streamable-HTTP）、`ha-mcp-oauth`、`ha-mcp-oidc`、`ha-mcp-smoke-test`。README 面向 **15+ 个客户端**提供 Setup Wizard（点名 **Claude Code、Gemini CLI、ChatGPT、Open WebUI、VSCode、Cursor** 等）。**"技能"（Agent Skills）被打包成 MCP resources（`skill://` URIs）**，支持 resources 的客户端可自动发现；仅支持工具的客户端则通过 `ha_list_resources` / `ha_read_resource` 暴露。

**事实：有只读模式与工具级收紧，但不是默认开启。** `src/ha_mcp/read_only.py` 显示：开启 `Settings.read_only_mode`（Web UI 的 Tools 标签开关、Add-on 的 `read_only_mode` 选项、或环境变量 `READ_ONLY_MODE`）或走 `/readonly` 端点时，会**在列表期隐藏写工具、在调用期用结构化的 `READ_ONLY_MODE` 错误拦截所有写操作**（未标注 `readOnlyHint=true` 的工具按"可写"处理，失败即关闭 fail-closed）。SECURITY.md 另提"可用 ha-mcp 的工具安全策略（tool security policies）或直接禁用工具"来限制 agent 能做什么。

**判断：它的差异化在"覆盖面 + 官方 Add-on + 技能包"，而不是"最小依赖"。** 相比只做设备控制的同类，它以 89 个工具覆盖到自动化/仪表盘/助手/备份/排障这些"配置层"操作，并配官方 Add-on 与一套领域技能（`homeassistant-ai/skills`）来减少"滥用模板 / 选错 helper"。**代价与风险是：它默认能改真实 HA 配置，安全边界几乎完全等于"你给它的那个令牌 + 你的网络"。这些数字与默认行为本笔记未运行验证。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [homeassistant-ai/ha-mcp](https://github.com/homeassistant-ai/ha-mcp) |
| 描述定位 | 用 Claude / ChatGPT 等 AI 助手配置并自动化 Home Assistant 的 MCP 服务器；自述 89 个 `ha_*` 工具，覆盖搜索/控制/管理/监控/系统 |
| 许可证 | **MIT**（`LICENSE`，1,062 字符，`Copyright (c) 2024 Julien`；shields.io 亦显示 MIT。注：README 徽章链接写作 `LICENSE.md`，但 `master` 上实际文件名为 `LICENSE`） |
| 主语言 | Python **96.5%**（shields.io top 语言） |
| 关注度 | **8,085 Star、474 Fork、27 关注、8 个开放 Issue、104 位贡献者**（2026-11-24 核验；ungh.cc 同为 8,085/474/27，shields.io 显示 forks 476） |
| 维护状态 | **2025-09-14 创建**；`pushed_at` 2026-11-23（**活跃**，当日仍有提交）；**默认分支 `master`** |
| 发行版 | ungh 返回 **30 条 Release**（可能被截断，按下界看待）；最新**稳定 tag `v9.2.0`**，另有 5 个 `.dev` 预发布（最新 `v9.3.0.dev3695`，2026-11-23）；Release 附件含多平台二进制 `ha-mcp-linux` / `ha-mcp-macos-arm64` / `ha-mcp-windows.exe` / `ha-mcp.mcpb` |
| 仓库根目录要点 | `README.md`、`LICENSE`、`SECURITY.md`、`PRIVACY.md`、`CHANGELOG.md`、`CONTRIBUTING.md`、`pyproject.toml`、`Dockerfile`、`docker-compose.yml`、`hacs.json`、`repository.yaml`、`server.json`；目录 `src/ha_mcp/`、`homeassistant-addon/`、`homeassistant-addon-webhook-proxy/`、`scripts/`（各平台安装脚本）、`docs/`、`tests/`；ungh 文件清单 **2,826 个文件**（可能不完整，仅作下界） |

## 工具与能力

按 README 工具表的分类归纳（**不是全部 89 条**；命名约定：**读**多为 `ha_get_*` / `ha_list_*` / `ha_search_*`，**写**多为 `ha_config_set_*` / `ha_config_remove_*` / `ha_set_*` / `ha_remove_*`）：

| 类别 | 代表性工具 | 读 / 写 |
| --- | --- | --- |
| 搜索与发现 | `ha_search_entities`、`ha_deep_search`、`ha_get_overview`、`ha_get_state` | 读 |
| 服务与设备控制 | `ha_call_service`、`ha_bulk_control`、`ha_call_event`、`ha_list_services` | 写（调用 service） |
| 自动化 / 脚本 / 场景 | `ha_config_get_*`、`ha_config_set_*`、`ha_config_remove_*` | 读 / 写 |
| 助手 / 分组 / 区域 / 日历 / 蓝图 / 标签 | `ha_config_*`、`ha_set_area_or_floor`、`ha_import_blueprint`、`ha_config_set_label` | 读 / 写 |
| 仪表盘 | `ha_config_get_dashboard`、`ha_config_set_dashboard`、`*_dashboard_resource` | 读 / 写 |
| 历史与排障 | `ha_get_history`、`ha_get_automation_traces`、`ha_get_logs`、`ha_eval_template` | 读（含模板求值） |
| 备份与系统 | `ha_backup_create`、`ha_backup_restore`、`ha_restart`、`ha_reload_core`、`ha_check_config`、`ha_get_updates`、`ha_manage_addon` | 写 / 维护 |
| 注册表 | `ha_get_device`、`ha_update_device`、`ha_remove_device`、`ha_set_entity`、`ha_get_entity_exposure` | 读 / 写 |
| HACS | `ha_hacs_search`、`ha_hacs_repository_info`、`ha_hacs_add_repository`、`ha_hacs_download` | 读 / 写 |
| 文件（**beta**） | `ha_list_files`、`ha_read_file`、`ha_write_file`、`ha_delete_file` | 读 / 写 |
| 自定义集成（**beta**） | `ha_manage_custom_tool`、`ha_install_mcp_tools` | 写 |

**注 1：五个"文件/YAML"工具需额外装 HA 自定义组件 `ha_mcp_tools`（beta）。** README 说明标准 HA API 不暴露文件系统与 YAML 编辑，故这些能力（`ha_config_set_yaml`、`ha_list_files`、`ha_read_file`、`ha_write_file`、`ha_delete_file`）依赖该组件，并需开特性开关 `HAMCP_ENABLE_FILESYSTEM_TOOLS=true`（文件工具）与 `ENABLE_YAML_CONFIG_EDITING=true`（YAML 编辑），以及 `HAMCP_ENABLE_CUSTOM_COMPONENT_INTEGRATION=true`（安装器工具）。组件可用 **HACS**（推荐）或手动拷贝 `custom_components/ha_mcp_tools/` 安装。其余工具无需该组件。

**注 2：README 顶部标了一条破坏性变更——`ha_config_set_yaml` 自 v7.3.0 起被移到 beta。**

## 使用前需要注意

- ⚠️ **默认写能力可达真实家庭自动化，且无强制 dry-run/确认。** 工具集含 `ha_config_set_automation` / `ha_config_set_script` / `ha_config_set_dashboard` / `ha_restart` / `ha_reload_core` / `ha_backup_restore` 等会改真实配置的操作。SECURITY.md 的威胁模型明确把"**已鉴权的 MCP 客户端视为可信主体（trusted principal）**"，并把提示注入（prompt injection）导致的误调工具归为**客户端侧**责任、而非服务端漏洞——也就是说服务器**不会**在每次写操作前替你拦一道确认。要收紧，应主动开**只读模式**（`READ_ONLY_MODE` / Add-on 选项 / Web UI 开关）、用**工具安全策略**或直接**禁用**对应工具。
- ⚠️ **权限边界 = 你给的令牌。** SECURITY.md 原话：ha-mcp **不增加也不限制** HA 权限，"若配置的是 admin 令牌，ha-mcp 就能执行 admin 级操作"，且"ha-mcp 期望管理员令牌；非 admin 令牌非官方支持"。因此能从 AI 侧做多大的破坏，取决于令牌授予了什么。请按需最小化令牌权限。
- ⚠️ **HTTP 入口默认绑定 `0.0.0.0`，暴露到公网风险高。** SECURITY.md 写明 HTTP 入口（`ha-mcp-web` 等）默认绑 `0.0.0.0`、**面向 LAN 可达**；标准模式**仅凭"高熵 `MCP_SECRET_PATH` 路径保密"鉴权**（任何能到达该路径的对端都被当可信），**不是**面向公网的设计；且 **Host/Origin（DNS-rebinding）防护默认关闭**。要只本机访问应设 `MCP_HOST=127.0.0.1`（或 Docker 层 `-p 127.0.0.1:...`）；要面向互联网必须走 **OAuth / OIDC 入口 + 终止 TLS 的反向代理**。内置组件系统的 IPv6 监听另有回环/链路本地等限制。
- ⚠️ **"文件读写 + YAML 编辑"是把双刃剑（且是 beta）。** 装上 `ha_mcp_tools` 组件并开开关后，AI 可读写/删除 `www/`、`themes/`、`custom_templates/` 等目录文件、编辑 `configuration.yaml`。SECURITY.md 说明标准模式下的 `python_transform` 与自定义仪表盘卡 JS 被当作"来自可信客户端的可信代码"，其沙箱"只是防误操作、不是安全边界"。是否启用这些能力应自行权衡。
- ⚠️ **平台耦合与网络假设。** Add-on 形态依赖 HA Supervisor 内部网络（`http://supervisor`，**纯 HTTP、无 TLS**），该隔离由 **HA OS 平台**保证而非本项目；自托管/容器部署时网络与令牌安全需自行负责。标准模式还是**单租户**：共享同一 `MCP_SECRET_PATH` 的客户端权限完全相同、无 per-client 隔离（per-token 隔离只在 OAuth 模式）。
- ⚠️ **本笔记只读 README / SECURITY.md / LICENSE / 配置与少量源码，未 clone、未安装、未运行、未接入任何 MCP 客户端**；文中工具数（89 条）、客户端数（15+）、默认行为与安全表述均来自 README / SECURITY.md 自述与代码注释，**未经实测**。

## 什么时候会再看

- 想用自然语言让 AI 管理或自动化 Home Assistant（建/改自动化、脚本、仪表盘、助手，做备份或排障）时；
- 想参考"**给家庭自动化平台接 MCP 时如何做安全默认**"（只读模式、工具安全策略、路径保密 + OAuth/OIDC、Host/Origin 守卫、令牌最小化）的做法时；
- 想比较不同"智能家居 / 家居自动化 MCP"（HA 与其它平台）在覆盖面与接入形态上的差异时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [zigbee2mqtt](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)：那是**把 Zigbee 设备桥进 Home Assistant（及其它平台）的底层网关**（走 MQTT）；本篇是**给 HA 接 MCP、让 AI 用自然语言改 HA 配置**的服务器——一个在"设备接入层"、一个在"AI 操作层"，两者常出现在同一套 HA 自建方案里前后串联。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是一根 **DIY 魔杖**（ESP32-S3 + IMU + 端侧手势模型），**可接 Home Assistant（MQTT 自动发现）**——属"自造设备进入 HA"的一例；本篇是"给 HA 接 MCP 让 AI 改配置"。可对照"**自造硬件也变成一个 HA 设备**"与"**AI 操作 HA**"两条路径。

## 参考来源

- 项目仓库与 README：https://github.com/homeassistant-ai/ha-mcp ；README 原始文件：https://raw.githubusercontent.com/homeassistant-ai/ha-mcp/master/README.md
- 安全策略与威胁模型：https://raw.githubusercontent.com/homeassistant-ai/ha-mcp/master/SECURITY.md
- 许可证（MIT，Copyright (c) 2024 Julien）：https://raw.githubusercontent.com/homeassistant-ai/ha-mcp/master/LICENSE
- 命令行入口（stdio / Streamable-HTTP / OAuth / OIDC）：https://raw.githubusercontent.com/homeassistant-ai/ha-mcp/master/pyproject.toml
- 只读模式实现说明：https://raw.githubusercontent.com/homeassistant-ai/ha-mcp/master/src/ha_mcp/read_only.py
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/homeassistant-ai/ha-mcp 、https://ungh.cc/repos/homeassistant-ai/ha-mcp/releases 、https://ungh.cc/repos/homeassistant-ai/ha-mcp/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/homeassistant-ai/ha-mcp.json 等

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未接任何 MCP 客户端。
