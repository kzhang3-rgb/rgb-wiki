# Lean4-ts：用 TypeScript 实现的 Lean 4 子集编译器与解释器

> 一个用 TypeScript 手写 lexer、parser、依赖类型、模式匹配与求值器的 Lean 4 子集实现，带百余个 Lean 测试程序和大量研究/测试产物。**它更像教学/实验性编译器项目**：仓库无 LICENSE 文件（package 写 MIT）、仅 1 位贡献者、2026-04 后无推送，也没有证明助手内核或 mathlib 兼容性的证据。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/标题、`package.json`、ungh 文件清单（623 项）与元数据；**未安装依赖、未编译、未运行 Lean 样例，也未验证任何定理证明能力**）
- 适用范围：Node.js/TypeScript 开发环境（package 为 CommonJS、bin 为 CLI）；README 的示例源码结构以 `browser_test/` 展示，非浏览器内置解释器

## 核心结论

- **它是什么**：`lidangzzz/Lean4-ts` 是“A TypeScript implementation of Lean4”，提供 Lean 4 语言的词法分析、语法分析（AST）、解释/求值与编译编排；README 自述支持“substantial subset”，包含依赖类型（Pi/Sigma）、模式匹配、高阶函数与大量内置操作。
- **支持范围**：`def`/`theorem`/`axiom`/`constant`、`Type`/`Sort`/`Prop`、Lambda 与柯里化、通配/字面量/构造子/元组/数组/`N+K`/嵌套模式、`if`/`match`、归纳类型/结构/元组/数组/List、类型类、命名空间与 `open`、`#eval`/`#print`/`#check`/`#reduce`，以及算术/比较/布尔/List/Array/String/Nat 运算——均为 README 自述，未独立运行验证。
- **工程构成**：ungh **27 Star / 0 Fork / 0 关注**；shields **27 / 0 open Issue / 1 contributor / license not specified**；创建 2026-03-18，**最后推送 2026-04-03**（updatedAt 12-08 仅元数据变动）；**623 项文件**：`.md` 281、`.lean` 207、`.py` 100、`.ts` 仅 24；目录 `research/` 186、`comprehensive_tests/` 109、`test_programs/` 103、`test/` 100、`research_output/` 93、`src/` 17。
- **许可与发布**：仓库**无 LICENSE 文件**、shields 显示 `not specified`，但 `package.json` 写 `"license": "MIT"`，存在声明不一致；**0 Release**、无发布物；`lean4-compiler` 1.0.0、`commonjs`，devDependencies 为 Jest/ts-jest/ts-node/TypeScript 与类型包。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [lidangzzz/Lean4-ts](https://github.com/lidangzzz/Lean4-ts) |
| GitHub 描述 | A TypeScript implementation of Lean4 |
| 许可 | **根目录无 LICENSE，shields 显示 `not specified`；`package.json` 声明 MIT（二者不一致，使用前需向作者确认）** |
| 主语言 | TypeScript（`.ts` 24；shields 顶层语言 66.9%），但文件数量以研究文档/Lean 样例/Python 脚本为主 |
| 统计（ungh） | **27 Star / 0 Fork / 0 关注**；shields：**27 Star / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-03-18T04:44:53Z / 2026-12-08T10:16:48Z / 2026-04-03T21:46:22Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **623 项（ungh 下界）**：`research/`（186）、`comprehensive_tests/`（109）、`test_programs/`（103）、`test/`（100）、`research_output/`（93）、`src/`（17）、根目录 11、`tests/`（3）、`.claude/`（1） |
| 包信息 | `lean4-compiler` 1.0.0，`license: MIT`，`type: commonjs`，`bin.lean4-compiler`、`main: dist/index.js`；依赖仅 devDependencies（Jest、ts-jest、ts-node、typescript、@types） |

## 功能与形态

**（一）完整前端 + 求值链。** README 按其 `browser_test/src/` 描述模块：`lexer/`、`parser/`、`types/`、`evaluator/`、`elaborator/`、`compiler/` 与 CLI 入口；声称实现算术、比较、布尔、List/Array/String/Nat 等内建操作，可用于 `#eval` 或作为库调用。

**（二）模式匹配与依赖类型。** 这是项目主打的“Lean 味”：支持 Pi/Sigma 类型、归纳类型、结构、通配/字面量/构造子/元组/数组/`N+K`/嵌套模式以及类型类与命名空间。但 README 只给出功能列表和示例程序（factorial、fibonacci、Ackermann 等），未提供与官方 Lean 4 的兼容性测试报告。

**（三）测试与研究产物仓库。** 共有 100+ 个 `test_programs/` Lean 程序，另有 `test/`、`comprehensive_tests/`、`research/`、`research_output/` 与 100 个 `.py` 脚本（多为验证/研究辅助）。这些数量大但不等同于“全部通过”；未运行 Jest 或 Python 测试，无法判断其覆盖率与通过率。

**（四）边界。** README 明确是 “a substantial subset of Lean4”，不是完整 Lean 4 发行版；是否实现依赖类型检查的可靠性、证明项 kernel 检查、tactic 系统、宏/元编程、mathlib 兼容性均未给出。把它当“语言子集的编译器/解释器实验”而非经审计的定理证明器更稳妥。

## 使用前需要注意

- **⚠️ 许可不一致**：根目录无 LICENSE 文件，shields 无法识别；`package.json` 写 MIT 不能替代仓库许可文本。复制、修改或商用前需向作者确认；默认公开仓库不等于可自由使用。
- **⚠️ 不是官方 Lean 4 / 不保证证明正确性**：名称与 README 易让人误以为能替代 Lean 4；它自称子集实现，若用于数学证明/依赖类型研究，必须核对类型检查与 kernel 是否健全，不能直接信任其 `theorem` 处理。
- **⚠️ 项目活跃度低**：仅 27 Star、1 贡献者，最后推送 2026-04-03，已约 9 个月无代码更新；依赖版本（Jest/TypeScript）和 Node 兼容性未验证，可能过时。
- **⚠️ 文件结构庞杂**：623 项中 `.ts` 仅 24 个，却有 281 个 Markdown、207 个 Lean 与 100 个 Python；“研究/测试文件数量”不能当作实现成熟度或测试通过率。
- **⚠️ 未实测**：未安装依赖、未执行构建/测试、未运行 README 的 Lean 示例；所有语言特性均据 README 与文件清单，不保证可用或语义正确。

## 什么时候会再看

- 想读一个用 TypeScript 实现 Lean 4 子集（依赖类型、模式匹配、解释器）的教学/实验代码时。
- 需要评估“用 JS/TS 重写定理证明器前端”的可行性与工作量时。
- 研究编译器项目中研究文档、测试程序与源码比例失衡、许可缺失等工程信号时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [lidangzzz/Lean4-ts（GitHub）](https://github.com/lidangzzz/Lean4-ts)
- [项目 README](https://github.com/lidangzzz/Lean4-ts/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/lidangzzz/Lean4-ts)

> 核验说明：以上基于 2026-12-29 的 README、package.json 与 ungh / shields 快照；未安装、未编译、未测试，语言支持、证明可靠性与许可状态均未验证。
