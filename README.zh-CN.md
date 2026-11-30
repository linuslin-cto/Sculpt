<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-%E9%80%92%E5%BD%92%E6%99%BA%E8%83%BD%E4%BD%93%E8%A3%85%E5%85%B7%E5%8C%96-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>雕琢装具，冻结权重。</b> · <a href="#为什么不只微调">微调对比</a><br/>
  Go 实现的<i>递归智能体装具化</i> —— 改进模型外围的系统，并记住什么真正有效。离线零 Key 即可证明 <b>+100 pt</b> · <a href="#实证">实证</a>。
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.pt-BR.md">Português (BR)</a> ·
  <a href="docs/README.md">文档</a> · <a href="docs/i18n/README.md">i18n</a>
</p>

<p align="center">
  <a href="https://github.com/linuslin-cto/Sculpt/stargazers"><img src="https://img.shields.io/github/stars/linuslin-cto/Sculpt?style=social" alt="Stars" /></a>
  <a href="https://github.com/linuslin-cto/Sculpt/network/members"><img src="https://img.shields.io/github/forks/linuslin-cto/Sculpt?style=social" alt="Forks" /></a>
  <a href="https://github.com/linuslin-cto/Sculpt/issues"><img src="https://img.shields.io/github/issues/linuslin-cto/Sculpt" alt="Issues" /></a>
  <a href="https://github.com/linuslin-cto/Sculpt/discussions"><img src="https://img.shields.io/github/discussions/linuslin-cto/Sculpt" alt="Discussions" /></a>
  <a href="https://github.com/linuslin-cto/Sculpt/commits/main"><img src="https://img.shields.io/github/last-commit/linuslin-cto/Sculpt" alt="Last commit" /></a>
  <a href="https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0"><img src="https://img.shields.io/github/v/release/linuslin-cto/Sculpt?display_name=tag" alt="Release" /></a>
  &nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-34A853?logo=apache&logoColor=white" alt="License" /></a>
  <a href="SECURITY.md"><img src="https://img.shields.io/badge/security-private%20advisories-0F766E" alt="Security" /></a>
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20%E7%A7%8D%E8%AF%AD%E8%A8%80-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="本地 CI" /></a>
  <a href="#架构"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Mermaid 架构" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="#实证"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#实证"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#实证"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#实证"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#实证"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#实证"><b>离线闭环 · 无需 API Key</b></a>
</p>

<p align="center">
  <a href="#实证">实证</a> ·
  <a href="#状态">状态</a> ·
  <a href="#安装">安装</a> ·
  <a href="#快速开始">快速开始</a> ·
  <a href="#架构">架构</a> ·
  <a href="#布局">布局</a> ·
  <a href="#引用">引用</a>
</p>

---

> **一句话：** 权重不动。每道任务用 **提出 → 探测 → 组合** 雕出更好装具，再把证据折进领域 **library**，指导下一次。

**装具（harness）** 是包在模型外面、让它能充当智能体的那一整套系统：
提示词、工具、记忆、技能、脚本、编排…… · [架构](#架构)

**装具化（harnessing）** 是在**不改模型权重**的前提下，优化这套外围系统 · [微调对比](#为什么不只微调) · [实证](#实证)。

**Sculpt** 把 [Harness²](https://github.com/google-research/harness2) 风格的
**递归智能体装具化**（[论文](https://arxiv.org/abs/2610.14224)）落到 Go：
类型化缝合面、快速测试、可续跑 CLI，以及可度量的基线 → 精炼 **Δ** · [实证](#实证) · [EVAL](docs/EVAL.zh-CN.md) · [快速开始](#快速开始)。

| 层级 · [架构](#架构) | 发生什么 |
|------|----------|
| **任务级** | 同一任务上对比式 **提出 → 探测 → 组合** —— 改进环路**不见真值** · 离线优先：`make check` · [架构](#架构) · [盲选择](docs/API_CONTRACT.zh-CN.md#盲选择) |
| **装具化级** | 将被采纳装具与有证据的经验写入按领域划分的 **library**，指导后续任务 · 离线优先：`make check` · [Library](docs/API_CONTRACT.zh-CN.md#library) |

### 头条结果

峰值与 Δ：[实证](#实证) · 离线优先：`make self-evolution` · `make check` · [FAQ](docs/FAQ.zh-CN.md) · 评分约定：[EVAL](docs/EVAL.md)。

| 信号 | 数值 |
|------|------|
| 离线自进化（确定性） | **基线 0% → 精炼 100%（+100 pt）** · 100/100 · [实证](#实证) |
| Live DeepSeek 修复冒烟 | 同 Δ 约定下 **100/100** · 离线优先：`make check` · [实证](#实证) |
| 方法论文峰值（定性） | WorkBuddy **+11.5** · JobBench **+4.5** · LAB Partial **+11.8 pp** · 离线优先：`make check` · [EVAL](docs/EVAL.zh-CN.md) |

### 为什么不只微调？

权重保持冻结——改装具而非模型 · [实证](#实证) · [Library](docs/API_CONTRACT.md#library) · 方法：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

| 路径 · [实证](#实证) | 动权重？ | 适配新领域的成本 |
|------|----------|------------------|
| 微调 / RL | 是 | 高 — 数据、算力、重新部署 · 离线优先：`make check` · `make help` · [实证](#实证) |
| 只改 Prompt | 否 | 低 — 但脆弱、无记忆 · 离线优先：`make check` · [Library](docs/API_CONTRACT.zh-CN.md#library) |
| **Sculpt 装具化** | **否** | **把证据折进领域 library 复用** · 离线优先：`make check` · [实证](#实证) · [Library](docs/API_CONTRACT.zh-CN.md#library)  · [FAQ](docs/FAQ.zh-CN.md) |

装具化一列可离线验证：[实证](#实证) · `make self-evolution` · `make check` · 不动权重即可 **+100 pt**。

## 为什么选 Sculpt

对比路径：[微调对比](#为什么不只微调) · 离线证明：[实证](#实证) · `make self-evolution` · `make check` · `make help` · 评分：[EVAL](docs/EVAL.zh-CN.md) · 方法：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

| 能力 · [架构](#架构) | 为什么重要 |
|------|------------|
| **权重冻结** | 增益全部来自模型*外围*系统 · 离线优先：`make check` · `make help` · [微调对比](#为什么不只微调) |
| **盲选** | 改进器不见阅卷器 —— 无真值泄漏 · `core/selection` · 离线优先：`make check` · [FAQ](docs/FAQ.zh-CN.md) · [布局](#布局) · [盲选择](docs/API_CONTRACT.zh-CN.md#盲选择) |
| **Go 原生** | `BenchmarkAdapter` 缝合面、单二进制 CLI、秒级测试 · 离线优先：`make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [快速开始](#快速开始) · [布局](#布局) |
| **双递归模式** | 并行（`agg`）更宽探索 · 串行（`seq`）更深精炼 · 离线优先：`make check` · [架构](#并行更宽--串行更深) · [FAQ](docs/FAQ.zh-CN.md#并行和串行有何区别) |
| **显式预算** | `R=4k` rollout · `P=3k` 改进会话 · 离线优先：`make check` · [FAQ](docs/FAQ.zh-CN.md) · [预算恒等](docs/API_CONTRACT.zh-CN.md#预算恒等) |
| **基准就绪** | JobBench · LAB · WorkBuddy-Bench · 离线 demo · [基准](#基准) · [EVAL](docs/EVAL.zh-CN.md) · [实证](#实证) |
| **离线优先** | 零 API Key 证明 **+100 pt**（`make self-evolution` · `make check` · `make help`） · [FAQ](docs/FAQ.zh-CN.md) · [实证](#实证) · [阅读顺序](docs/papers/README.md#suggested-reading-order) |

## 架构

约定：[API](docs/API_CONTRACT.zh-CN.md) · 包树：[布局](#布局) · 离线优先：`make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md) · 流程：[端到端流水线](#端到端流水线) · 方法：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

### 端到端流水线

Propose→Probe→Compose 流程：[架构](#架构) · 离线优先：`make self-evolution` · `make check` · `make help` · 契约：[API](docs/API_CONTRACT.md) · 方法对照：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

```mermaid
flowchart LR
  subgraph Task["任务级 · PPC · R=4k / P=3k"]
    H0["基线装具 H₀"] --> EXE["执行器 A"]
    EXE --> E0["参考执行 e⁰"]
    E0 --> PROP["提出<br/>不变性 + 领域编辑"]
    PROP --> PROBE["探测<br/>同一任务 · 无真值"]
    PROBE --> COMP["组合<br/>行为对比"]
    COMP --> Hstar["采纳装具 H*"]
  end

  subgraph Level["装具化级 · domain library"]
    Hstar --> REFL["反思 + 经验"]
    REFL --> LIB["领域库 R"]
    LIB -.->|"指导下一轮 Propose"| PROP
  end

  Q["任务 qₜ"] --> EXE
  Hstar --> OUT["交付物 + summary.json"]
```

预算随 `--k` 缩放：**R=4k** 次 rollout · **P=3k** 次改进器会话（[API 约定](docs/API_CONTRACT.zh-CN.md)）· 离线优先：`make self-evolution` · `make check` · [实证](#实证)。

### 并行更宽 · 串行更深

模式 FAQ：[并行 vs 串行](docs/FAQ.zh-CN.md#并行和串行有何区别) · 离线优先：`make self-evolution` · `make check` · `make help` · 配方：[实验](#实验)。

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["并行 · agg"]
    P1["K 通用 + K 领域候选"] --> P2["同一任务上探测"]
    P2 --> P3["从对比中组合"]
  end
  subgraph Seq["串行 · seq"]
    S1["PPC 第 1 步"] --> S2["PPC 第 2 步"]
    S2 --> S3["… 直到 K"]
  end
```

标志 `--modes` · 命名空间 `agg` / `seq` · 离线优先：`make self-evolution` · `make check` · [FAQ · 并行和串行](docs/FAQ.zh-CN.md#并行和串行有何区别) · [API 约定](docs/API_CONTRACT.md)。

### 包结构

树 ↔ 目录：[布局](#布局) · 模块：[`go.mod`](go.mod) · 离线优先：`make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

```mermaid
flowchart TB
  CLI["cmd/sculpt*"] --> SCH["core/schedule"]
  SCH --> REC["core/recursion"]
  REC --> PROP["core/proposer"]
  REC --> SEL["core/selection"]
  REC --> TREE["core/tree"]
  REC --> LED["core/ledger"]
  SCH --> LIB["core/library"]
  CLI --> JUD["core/judge + eval + report"]
  SCH --> BENCH["benchmarks/*"]
  BENCH --> SUB["substrate<br/>OpenCode / Codex"]
  DEMO["demo"] --> SCH
  DEMO --> PROP
  DEMO --> LED
```

见 [布局](#布局) · 模块 [`go.mod`](go.mod) · 离线优先 `demo`（`make self-evolution` · `make check`）→ SCH · PROP · LED · [实证](#实证)。

### 八个可编辑组件

Sculpt 读写并校验的装具表面（与方法论文对齐） · [架构](#架构) · [论文笔记](docs/papers/README.md)：

| 上下文 (c1–c4) · [架构](#架构) | 工具环 (c5–c6) | 编排 (c7–c8) |
|--------|--------|------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · 离线优先：`make check` · [布局](#布局) · [EVAL](docs/EVAL.zh-CN.md) |

```mermaid
flowchart LR
  subgraph C["上下文 · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["工具环 · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["编排 · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

实现位于 `core/tree` — 见 [布局](#布局) · 离线优先：`make self-evolution` · `make check` · 方法面 c1–c8 · [EVAL](docs/EVAL.md) · 对照：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

## 目录

文档入口：[docs/README.md](docs/README.md) · [FAQ](docs/FAQ.zh-CN.md) · [论文笔记 · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [离线优先](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help`。

- [为什么不只微调？](#为什么不只微调)
- [为什么选 Sculpt](#为什么选-sculpt)
- [架构](#架构)
- [实证](#实证)
- [状态](#状态)
- [安装](#安装)
- [快速开始](#快速开始)
- [基准](#基准)
- [实验](#实验)
- [布局](#布局)
- [国际化](#国际化)
- [相关链接](#相关链接)
- [引用](#引用)
- [社区](#社区)
- [贡献](#贡献)
- [许可证](#许可证)
- [免责声明](#免责声明)

## 实证

离线复现：`make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.zh-CN.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.zh-CN.md) · [离线优先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order) · 表：[基准](#基准)。

评测形态对齐研究 demo · [实证](#实证) · [EVAL](docs/EVAL.zh-CN.md)：

1. **基线失败** —— 只加正数的 `scripts/summarize.py` 漏掉贷方。 · [FAQ](docs/FAQ.zh-CN.md#scriptssummarizepy-在哪里)
2. **任务级 PPC** —— 提出 · 探测 · 组合，不读 `reference_answer.txt`。 · [盲选择](docs/API_CONTRACT.zh-CN.md#盲选择)
3. **装具化级** —— 采纳装具与经验写入 `library/`，供后续任务使用。 · [Library](docs/API_CONTRACT.zh-CN.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| 阶段 · [EVAL](docs/EVAL.zh-CN.md) | 离线约定 |
|------|----------|
| 基线装具 | **0%** · 离线优先：`make check` · [EVAL](docs/EVAL.zh-CN.md) |
| 一次 PPC 之后 | **100%** · 离线优先：`make check` · [EVAL](docs/EVAL.zh-CN.md) |
| Δ | **+100 pt** · 离线优先：`make self-evolution` · `make check` · [EVAL](docs/EVAL.zh-CN.md) · [Adoption](docs/API_CONTRACT.zh-CN.md#adoption) |

方法论文 live 峰值（定性目标，非 CI 门禁）：WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** — [EVAL](docs/EVAL.zh-CN.md) · [FAQ](docs/FAQ.zh-CN.md) · `make self-evolution` · `make check` · [SUPPORT · 离线优先](SUPPORT.md#offline-first)。

## 状态

本地门禁：`make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [离线优先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · 已发布：[CHANGELOG](CHANGELOG.md)。

| 能力 · [实证](#实证) | 状态 |
|------|------|
| 离线 demo + Propose–Probe–Compose | ✅ 可用 · [实证](#实证) |
| tree · ledger · recursion · selection · schedule · library · judge | ✅ 可用 · 离线优先：`make check` · [布局](#布局) |
| 断点续跑 / 选择失败 / rejudge-merge | ✅ 有测试 · 离线优先：`make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#resume断点续跑) |
| 自进化评测（`make self-evolution` · `make check` · `TestSelfEvolution*`） | ✅ 离线 **+100 pt** · [实证](#实证) · [Adoption](docs/API_CONTRACT.zh-CN.md#adoption) |
| Live DeepSeek 修复冒烟 | ✅ **100/100** · 离线优先：`make check` · [实证](#实证) |
| CLI：`sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ 可用 · 离线优先：`make check` · [快速开始](#快速开始) |
| JobBench / LAB / WorkBuddy 适配器 | ✅ 已接线 · 离线后：`make check` · [基准](#基准) |
| OpenCode / Codex 在线 Execute | ⏳ 需 checkout + 凭证 · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| 本地 CI（`make ci-local` · sculpt-check · `scripts/ci-local.*`） | ✅ 可用 · 离线优先：`make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.zh-CN.md) |
| Dependabot（gomod / Actions / 安全更新） | ✅ 已启用 · 离线优先：`make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository（`CITATION.cff`） | ✅ 可用 · [引用](#引用) |
| 多语言 README + FAQ | ✅ 8 种语言 · FAQ 概要 ×8 · 离线优先：`make check` · （[i18n](docs/i18n/README.md)） |
| Method paper notes | ✅ 离线优先：`make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| 架构 Mermaid（×4） | ✅ PPC · modes · packages · c1–c8 · 离线优先：`make check` · [架构](#架构) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · 离线优先：`make check` |
| Discussions · 安全策略 | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · 离线优先：`make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ 等待 token `workflow` 权限 · 离线优先：`make check` · [FAQ](docs/FAQ.zh-CN.md#为什么我-fork-上的-actions-ci-不跑) · 本地：`make ci-local` |

## 安装

完整指南：[docs/SETUP.zh-CN.md](docs/SETUP.zh-CN.md) · [FAQ](docs/FAQ.zh-CN.md) · [`--dry-run`/`--seed`](docs/FAQ.zh-CN.md) · 离线优先：`make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order) · 目标：`make help` · [Makefile](Makefile)。

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# 可选：安装 CLI 到 GOPATH/bin（@latest 或 @v0.1.0）
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**依赖：** Go **1.22+** · `PATH` 上的 Python **3.x**（demo 会在**每次 run 的 harness 内**生成 `scripts/summarize.py`，不在仓库根目录 · [FAQ](docs/FAQ.zh-CN.md#scriptssummarizepy-在哪里)） · 可选在线路径：OpenCode / Codex + `SCULPT_*` / 供应商密钥 · [SETUP](docs/SETUP.zh-CN.md)。

详见 [docs/SETUP.zh-CN.md](docs/SETUP.zh-CN.md) · [FAQ](docs/FAQ.zh-CN.md) · `make self-evolution` · `make check` · [离线优先](SUPPORT.md#offline-first) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。复制 [`.env.example`](.env.example) → `.env` —— 切勿提交密钥。

## 快速开始

零 Key 路径：`make self-evolution` · `make check` · `make help` · [实证](#实证) · [离线优先](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.zh-CN.md) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order) · 线上：[SETUP](docs/SETUP.zh-CN.md)。

```bash
# 确定性 Propose–Probe–Compose（离线优先；默认 --bench demo）
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# 预览任务流
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# 自进化打分：精炼结果 + 基线 → Δ
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --modes parallel
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

就绪检查：

```bash
go run ./cmd/sculpt-check --bench demo --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
# or: make check   # demo bench
```

### CLI 一览

| 命令 · [SETUP](docs/SETUP.zh-CN.md) | 作用 |
|------|------|
| `sculpt-demo` | 离线 Propose–Probe–Compose · [实证](#实证) |
| `sculpt` | 基准 / 在线 runner · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `sculpt-judge` | 精炼 + 基线打分 · 离线优先：`make self-evolution` · `make check` · [EVAL](docs/EVAL.zh-CN.md) |
| `sculpt-report` | 输出 Δ 报告 · 离线优先：`make self-evolution` · `make check` · [EVAL](docs/EVAL.zh-CN.md) |
| `sculpt-check` | 就绪检查 · 离线就绪：`make check` · [SETUP](docs/SETUP.zh-CN.md) |

所有 CLI 均支持 `--help`，可查看参数与续跑语义 · [SETUP](docs/SETUP.zh-CN.md) · [续跑](docs/API_CONTRACT.zh-CN.md#resume断点续跑)。

便捷目标（GNU Make）：`make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [本地 CI](scripts/README.md) · [实证](#实证)。

零 Key 路径：`make self-evolution` · `make check` · [实证](#实证) · [SUPPORT · 离线优先](SUPPORT.md#offline-first) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

## 基准

评分与 Δ：[EVAL](docs/EVAL.zh-CN.md) · 离线优先：`make self-evolution` · `make check` · `make help` · 线上配置：[SETUP](docs/SETUP.zh-CN.md) · 峰值：[实证](#实证) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

| 基准 · [EVAL](docs/EVAL.zh-CN.md) | 别名 | 侧重 |
|------|------|------|
| 离线 demo | `demo` | 确定性账本 / PPC · `make self-evolution` · `make check` · [实证](#实证) · [离线优先](SUPPORT.md#offline-first) |
| JobBench | `jb` | 专业工作 · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) · [EVAL](docs/EVAL.zh-CN.md) |
| LAB | `lab` | 法律工作 · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) · [EVAL](docs/EVAL.zh-CN.md) |
| WorkBuddy-Bench | `wb` | 办公 · Web · 代码 · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) · [EVAL](docs/EVAL.zh-CN.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| 参数 · [SETUP](docs/SETUP.zh-CN.md) | 含义 |
|------|------|
| `--k K` | 递归预算（`R=4k` 次 rollout，`P=3k` 次改进会话） · 离线优先：`make self-evolution` · `make check` · [FAQ](docs/FAQ.zh-CN.md#r4k--p3k-是什么意思) |
| `--modes parallel,sequential` | `agg` / `seq` 命名空间 · 离线优先：`make self-evolution` · `make check` · [FAQ](docs/FAQ.zh-CN.md) · [架构](#架构) |
| `--substrate oc \| cx` | OpenCode 或 Codex · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `--only-domains …` | 限制领域 · 离线优先：`make self-evolution` · `make check` · [架构](#架构) |
| `--max-tasks N` | 每领域上限 · 离线优先：`make self-evolution` · `make check` · [架构](#架构) |
| `--dry-run` | 仅预览任务流 · 离线优先：`make self-evolution` · `make check` · [SETUP](docs/SETUP.zh-CN.md) · [FAQ](docs/FAQ.zh-CN.md) |

评判与报告必须复用同一 bench、substrate、`--k`、modes 与 seed · 离线优先：`make self-evolution` · `make check` · [EVAL](docs/EVAL.zh-CN.md)。

## 实验

模式 FAQ：[并行和串行](docs/FAQ.zh-CN.md#并行和串行有何区别) · 离线优先：`make self-evolution` · `make check` · `make help` · [架构](#架构) · 图示：[并行更宽 · 串行更深](#并行更宽--串行更深) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

| 选项 · [架构](#架构) | 行为 |
|------|------|
| `--k 1` | 一次 Propose–Probe–Compose · 离线优先：`make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md#r4k--p3k-是什么意思) |
| `--k K --modes parallel` | 更宽的候选探测，再组合 · 离线优先：`make self-evolution` · `make check` · [FAQ](docs/FAQ.zh-CN.md) · [架构](#架构) |
| `--k K --modes sequential` | 连续 `K` 步更深精炼 · 离线优先：`make self-evolution` · `make check` · [FAQ](docs/FAQ.zh-CN.md) · [架构](#架构) |
| `--substrate cx` | 使用 Codex · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |

示意图 + FAQ：[架构 · 模式](#并行更宽--串行更深) · [并行和串行](docs/FAQ.zh-CN.md#并行和串行有何区别)。

| 环境变量 · [API](docs/API_CONTRACT.zh-CN.md#env) | 作用 |
|----------|------|
| `SCULPT_PHASE_WIDTH` | 提出/rollout 并发（默认 `2`） · 离线后：`make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | 传输重试（默认 `2`） · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `SCULPT_IMPROVER_MODEL` | 改进器模型 id（OpenCode 需带 provider 前缀） · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `SCULPT_SOLVER_MODEL` | 在线执行求解模型 · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `SCULPT_JUDGE_MODEL` | Live judge 模型 id · 离线后：`make check` · [SETUP](docs/SETUP.zh-CN.md) |
| `SCULPT_RUNS_DIR` | 覆盖 runs 根目录 · 离线优先：`make self-evolution` · `make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#env) |

完整列表与 提供商密钥：[docs/SETUP.zh-CN.md](docs/SETUP.zh-CN.md) · 模板 [`.env.example`](.env.example)。线上密钥请先走 `make self-evolution` · `make check` · [离线优先](SUPPORT.md#offline-first)。

重复同一命令即可 **续跑**（[API 契约](docs/API_CONTRACT.zh-CN.md#resume断点续跑)）。更换模型或任务选择时请换新的输出目录 · [Env](docs/API_CONTRACT.zh-CN.md#env)。

## 布局

模块根：[go.mod](go.mod) · 约定：[API](docs/API_CONTRACT.zh-CN.md) · 树：[包结构](#包结构) · 离线优先：`make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

| 路径 · [架构](#架构) | 职责 |
|------|------|
| `core/tree` | c1–c8 装具表面 · 离线优先：`make self-evolution` · `make check` · `make help` · [架构](#架构) |
| `core/spec` | BenchSpec + 适配器缝合面 · 离线优先：`make self-evolution` · `make check` · [基准](#基准) |
| `core/ledger` | `R=4k` / `P=3k` 预算恒等式 · 离线优先：`make self-evolution` · `make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#预算恒等) |
| `core/recursion` | 并行 + 串行 PPC · 离线优先：`make self-evolution` · `make check` · [架构](#架构) |
| `core/selection` | 盲选 + 反思 · 离线优先：`make self-evolution` · `make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#盲选择) |
| `core/schedule` | 命名空间 · 任务流 · 领域 · 离线优先：`make self-evolution` · `make check` · [架构](#架构) |
| `core/library` | 按领域的经验库 · 离线优先：`make self-evolution` · `make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#library) |
| `core/judge` · `eval` · `report` | 打分与 Δ · 离线优先：`make self-evolution` · `make check` · [EVAL](docs/EVAL.zh-CN.md) |
| `demo` | 确定性适配器 / 提出器 · 离线优先（`make self-evolution` · `make check`）· [实证](#实证) |
| `runs/` | 本地输出目录（已 gitignore — 勿提交） · 离线优先：`make self-evolution` · `make check` · [API 契约](docs/API_CONTRACT.zh-CN.md#env) |
| [`.env.example`](.env.example) | 提供商密钥 + `SCULPT_*` 模板（复制为 `.env`） · 离线后：`make check` |
| `benchmarks/*` | jb · lab · wb · 发现 · 离线后：`make check` · [基准](#基准) |
| `substrate` | OpenCode / Codex 表面（直播；`make self-evolution` · `make check` 之后） · [SETUP](docs/SETUP.zh-CN.md) |
| `cmd/sculpt*` | CLI（默认 `--bench demo` = 离线优先；`make check`） · [SETUP](docs/SETUP.zh-CN.md) |
| [`go.mod`](go.mod) | 模块 `github.com/linuslin-cto/Sculpt` · Go **1.22** · 离线优先：`make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · 离线优先：`make check` |
| [`.gitattributes`](.gitattributes) | Linguist：优先统计 Go，而非 Markdown 文档 · 离线优先：`make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | 本地 CI（`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`） · 离线优先：`make check` |
| 社区元文件 | 离线优先：`make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub「Cite this repository」 · 离线优先：`make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Issue / PR 模板 · CODEOWNERS · Dependabot · 离线优先：`make check` |
| [`docs/`](docs/README.md) | 安装 · 评测 · FAQ · 路线图 · 发版 · i18n · 论文笔记 · 离线优先：`make check` |

## 国际化

语言与翻译规则：[docs/i18n](docs/i18n/README.md) · [术语表](docs/i18n/glossary.md) · FAQ 概要 ×8 · 离线优先：[SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · 覆盖面：[状态](#状态)。

| 语言 · [i18n](docs/i18n/README.md) | 入口 |
|------|------|
| English | 离线优先：`make check` · `make help` · [README.md](README.md) |
| 简体中文 | 离线优先：`make check` · `make help` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | 离线优先：`make check` · [README.ja.md](README.ja.md) |
| 한국어 | 离线优先：`make check` · [README.ko.md](README.ko.md) |
| Español | 离线优先：`make check` · [README.es.md](README.es.md) |
| Français | 离线优先：`make check` · [README.fr.md](README.fr.md) |
| Deutsch | 离线优先：`make check` · [README.de.md](README.de.md) |
| Português (BR) | 离线优先：`make check` · [README.pt-BR.md](README.pt-BR.md) |

贡献指南：[docs/i18n/README.md](docs/i18n/README.md) · 术语表：[glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md)。

**约定：** 命令、路径、flags 与 `SCULPT_*` 名称保持英文，不要翻译 · [i18n](docs/i18n/README.md)。
状态表以 **多语言 README · 8 种语言** · **架构 Mermaid（×4）** · 离线优先（`make self-evolution` · `make check`）跟踪覆盖 · [状态](#状态) · [架构](#架构) · [实证](#实证)。

## 相关链接

方法：[arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · 笔记：[docs/papers](docs/papers/README.md) · 阅读顺序：[建议阅读顺序](docs/papers/README.md#suggested-reading-order) · 文档入口：[docs/README.md](docs/README.md) · 规划：[ROADMAP](docs/ROADMAP.md)。

- 离线优先：[SUPPORT · 离线优先](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.zh-CN.md#where-are-the-method-paper-notes) · [阅读顺序](docs/papers/README.md#suggested-reading-order)
- 方法研究：[Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- 发布：[v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [全部 releases](https://github.com/linuslin-cto/Sculpt/releases)
- Go 文档：[pkg.go.dev/github.com/linuslin-cto/Sculpt](https://pkg.go.dev/github.com/linuslin-cto/Sculpt)
- 项目文档：[文档索引](docs/README.md) · [SETUP](docs/SETUP.zh-CN.md) · [EVAL](docs/EVAL.zh-CN.md) · [API 约定](docs/API_CONTRACT.zh-CN.md) · [FAQ](docs/FAQ.zh-CN.md) · [论文笔记](docs/papers/README.md) · [路线图](docs/ROADMAP.md) · [发版](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [变更日志](CHANGELOG.md) · [支持](SUPPORT.md) · [安全](SECURITY.md) · [行为准则](CODE_OF_CONDUCT.md) · [维护者](MAINTAINERS.md) · [本地 CI](scripts/README.md)

## 引用

机器可读：[CITATION.cff](CITATION.cff) · 离线优先：[SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md#how-do-i-cite-sculpt--harness) · 笔记：[docs/papers](docs/papers/README.md) · 阅读顺序：[建议阅读顺序](docs/papers/README.md#suggested-reading-order) · 发版：[RELEASING](docs/RELEASING.md)。

仓库内论文笔记：[英文 Markdown](docs/papers/2610.14224_en.md) · [中文整理](docs/papers/Harness2_zh-CN.md)。
GitHub「Cite this repository」见 [CITATION.cff](CITATION.cff)。

若使用递归装具化方法，请引用原作（[arXiv:2610.14224](https://arxiv.org/abs/2610.14224)）：

<details>
<summary>BibTeX</summary>

```bibtex
@article{xu2026harness2,
  title   = {Harness$^2$: Recursive Agent Harnessing for an Open World},
  author  = {Xu, Ruiyao and Chen, Yanfei and CuiZhu, Zhongying and Dalvi Mishra, Bhavana and Ming, Yifei and Yu, Han and Han, Rujun and Lee, Chen-Yu and Pfister, Tomas},
  journal = {arXiv preprint arXiv:2610.14224},
  year    = {2026},
  url     = {https://arxiv.org/abs/2610.14224}
}
```

</details>

## 社区

支持入口：[SUPPORT.md](SUPPORT.md) · 离线优先：`make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · 维护者：[MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

若 Sculpt 对你的智能体栈有帮助，欢迎 [⭐ Star](https://github.com/linuslin-cto/Sculpt)；缺陷/想法用 [Issues](https://github.com/linuslin-cto/Sculpt/issues)，提问用 [Discussions](https://github.com/linuslin-cto/Sculpt/discussions)（见 [SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [离线优先](SUPPORT.md#offline-first)）。翻译贡献见 [docs/i18n](docs/i18n/README.md)。维护者：[MAINTAINERS.md](MAINTAINERS.md)。安全报告：[SECURITY.md](SECURITY.md)（私密 advisory，勿开公开 Issue）。

## 贡献

提 PR 前：`make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md) · 指南：[CONTRIBUTING.md](CONTRIBUTING.md) · 漏洞：[SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

见 [CONTRIBUTING.md](CONTRIBUTING.md)。文档翻译请遵循 [docs/i18n/README.md](docs/i18n/README.md)。
第一小时：`make self-evolution` · `make check` · `make help` · [离线优先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。提 PR 前：`make ci-local`（或 `scripts/ci-local.sh` / `.ps1`；见 `make help`）。

## 许可证

条款：[LICENSE](LICENSE) · 第三方：[NOTICE](NOTICE) · 离线优先：[SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · 方法笔记：[papers](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。

Apache **2.0**（`Apache-2.0`）—— 见 [LICENSE](LICENSE) · [NOTICE](NOTICE)。离线优先：`make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md)。

上游方法、基准与第三方 runner 保留各自许可证 · [NOTICE](NOTICE) · [相关链接](#相关链接)。
[harness2](https://github.com/google-research/harness2) 研究代码**不**作为 Sculpt 产品表面再分发 · [相关链接](#相关链接) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)。

## 免责声明

Sculpt 是受已发表研究启发的独立开源项目 · 离线优先：[SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.zh-CN.md) · [相关链接](#相关链接) · [引用](#引用) · [论文笔记](docs/papers/README.md#sculpt--harness²) · [阅读顺序](docs/papers/README.md#suggested-reading-order)。
它**不是** Google 官方产品，亦与 Google Research 无隶属关系 · [引用](#引用)。
见 [NOTICE](NOTICE) 与 [LICENSE](LICENSE)（`Apache-2.0`）。
