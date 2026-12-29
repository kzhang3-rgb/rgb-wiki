# GGUF Radar：不运行模型，扫描 GGUF 恶意载荷与聊天模板投毒

> 它针对的是一类被低估的供应链风险：GGUF 不仅能带权重，还能带一个会被当程序执行的聊天模板；攻击者可在权重末尾藏载荷，或让模板诱导 Agent 执行命令。GGUF Radar 的定位是“静态扫描 + 可生成净化副本”，但扫描通过不等于安全。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`pyproject.toml`、ungh 文件清单（146 项）、Release 与元数据；**未安装、未扫描任何模型、未运行净化**）
- 适用范围：Python 3.10+；扫描本地 GGUF 与 Hugging Face 上的模型，检查 Safetensors / PyTorch 的聊天模板

## 核心结论

- **它是什么**：`Root0ne/gguf-radar` 是模型文件安全扫描器：**不运行模型或模板**，静态检查 GGUF 的隐藏载荷、异常结构与聊天模板；对 Safetensors/PyTorch 则检查聊天模板。对 Hugging Face 模型只下载所需的小块文件以缩短扫描时间。
- **能做什么**：README 给出 `scan`（扫描本地文件或 HF 仓库）、`sanitize`（用相同权重重建干净 GGUF）、`compare-template`（与原始模型模板比较）与导出模板等能力；对应 Python 包 `gguf-radar`。
- **为什需要**：GGUF 的聊天模板本身会在推理前格式化对话，可能被投毒来指挥模型或编码 Agent；权重文件尾部也可能夹带加载器不读取的隐藏数据。它检查的是这类“文件内容与模板行为”，不是模型输出质量或传统权重后门。
- **版本/热度**：ungh **1,053 Star / 118 Fork / 7 关注**；shields **1.1k / 119 Fork / 0 open Issue / 8 contributors / MIT**；创建 2026-11-27，最后推送 2026-12-21；文件 146 项；Release 共 11 个（列出 8 个），最新 v0.2.0（2026-12-12）。**注意**：`pyproject.toml` 写版本 **0.2.8**，而 ungh 最新 Release 显示 **v0.2.0**，本笔记未判断是发布滞后、标签策略还是元数据问题，使用前以官方 Release/PyPI 为准。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Root0ne/gguf-radar](https://github.com/Root0ne/gguf-radar) |
| GitHub 描述 | Checks LLM model files for hidden malware and poisoned chat templates without running them, and builds clean copies of GGUF files. |
| 许可 | **MIT**（根目录 `LICENSE`；`pyproject.toml` 亦指向 LICENSE 文件） |
| 主语言 | shields 顶层语言 **83.8%**（未显示名；文件以 `.py` 44、`.jinja` 46、`.md` 19 为主） |
| 统计（ungh） | **1,053 Star / 118 Fork / 7 关注**；shields：**1.1k Star / 119 Fork / 0 open Issue / 8 contributors** |
| 创建 / 更新 / 推送 | **2026-11-27T16:43:35Z / 2026-12-26T03:26:00Z / 2026-12-21T22:01:57Z** |
| 默认分支 / Release | `main`；**11 个 Release**，ungh 列出最新 `v0.2.0`（2026-12-12），此前 `v0.1.9`（12-03）、`v0.1.8`（12-02） |
| 版本 | `pyproject.toml` **0.2.8**（与 Release 展示不一致，待核） |
| 文件清单 | **146 项（ungh 下界）**：`tests/`（91）、根目录 13、`src/`（13）、`.github/`（10）、`docs/`（9）、`assets/`（4）、`scripts/`（4）、`examples/`（1）、`rules/`（1） |

## 功能与形态

**（一）静态检查。** 解析 GGUF 的元数据、张量边界与聊天模板；README 称不会执行被检查的模型或模板。对 Safetensors/PyTorch 也提取并检查聊天模板，防的是模板层提示注入。

**（二）净化副本。** `sanitize` 保留原权重、重建一个干净的 GGUF 文件；适合在确认异常后生成可复查的副本。但“干净副本”只代表工具移除了它识别出的问题，不能证明权重本身没有后门或有害行为。

**（三）本地与远程。** 支持扫描本地磁盘文件和 Hugging Face 仓库；对远程模型采用按需拉取小块，避免下载整个大模型。README 还提供模板对比与导出，用于人工审阅模板差异。

## 使用前需要注意

- **⚠️ 扫描通过 ≠ 安全**：它能发现隐藏载荷/模板投毒模式，不等于覆盖所有恶意 GGUF、权重后门、供应链替换或未来变种；不要把扫描结果当安全认证。
- **⚠️ 不可信模型仍要隔离**：静态解析本身也可能遇到畸形文件或解析器漏洞；对来源不明的模型，最好在隔离环境、限权账号下扫描，勿在含密钥的开发机直接加载模型或 Agent 模板。
- **⚠️ 净化保留权重**：`sanitize` 只清理非权重部分，若原权重被植入行为后门，净化后的模型仍可能有问题；仍需来源验证、哈希校验与行为评估。
- **⚠️ 版本口径不一致**：源码 `pyproject` 0.2.8 与最新可见 Release v0.2.0 不一致，且仓库很新（8 贡献者、不到一个月）；应从官方 Release/PyPI 核实版本与摘要，避免装到非预期构建。
- **⚠️ 未实测**：未安装包、未扫描样本、未检验检测率/误报率、未运行 `sanitize` 或比较模板。

## 什么时候会再看

- 下载第三方 GGUF 前要做基本静态体检，或需要比较模型聊天模板与原版差异时。
- 构建模型/数据集供应链安全流程，需要“扫描—净化—复检”的工程实现参考时。
- 给编码 Agent 接入本地 GGUF 模型，需要先查模板是否含诱导执行指令时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Root0ne/gguf-radar（GitHub）](https://github.com/Root0ne/gguf-radar)
- [项目 README](https://github.com/Root0ne/gguf-radar/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Root0ne/gguf-radar)

> 核验说明：以上基于 2026-12-29 的 README、pyproject 与元数据快照；未安装、未扫描、未净化任何模型，检测能力与版本一致性均未独立验证。
