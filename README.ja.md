<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-%E5%86%8D%E5%B8%B0%E7%9A%84%E3%82%A8%E3%83%BC%E3%82%B8%E3%82%A7%E3%83%B3%E3%83%88%E3%83%BB%E3%83%8F%E3%83%BC%E3%83%8D%E3%82%B9%E5%8C%96-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>ハーネスを彫る。重みは凍結。</b> · <a href="#なぜファインチューンだけではないのか">ファインチューン</a><br/>
  Go による<i>再帰的エージェント・ハーネス化</i> —— モデル周囲を磨き、うまくいった仕組みを記憶する。オフラインで API キーなしに <b>+100 pt</b> を実証 · <a href="#実証">実証</a>。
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
  <a href="docs/README.md">Docs</a> · <a href="docs/i18n/README.md">i18n</a>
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20%E8%A8%80%E8%AA%9E-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="ローカル CI" /></a>
  <a href="#アーキテクチャ"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Mermaid アーキテクチャ" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#実証"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#実証"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#実証"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#実証"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#実証"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#実証"><b>オフライン閉ループ · API キー不要</b></a>
</p>

<p align="center">
  <a href="#実証">実証</a> ·
  <a href="#ステータス">ステータス</a> ·
  <a href="#インストール">インストール</a> ·
  <a href="#クイックスタート">クイックスタート</a> ·
  <a href="#アーキテクチャ">アーキテクチャ</a> ·
  <a href="#レイアウト">レイアウト</a> ·
  <a href="#引用">引用</a>
</p>

---

> **一言：** 重みは固定。各タスクで **Propose → Probe → Compose** により良いハーネスを彫り、証拠をドメイン **library** に折り込む。

**ハーネス**は、モデルをエージェントとして動かす周囲の一式です —
プロンプト、ツール、メモリ、スキル、スクリプト、オーケストレーション · [アーキテクチャ](#アーキテクチャ)。

**ハーネス化**は、**モデル重みに触れず**その周囲を最適化することです · [ファインチューン](#なぜファインチューンだけではないのか) · [実証](#実証)。

**Sculpt** はオープンワールド向けの Go フレームワークです。設計時に見なかったタスクにも出会い、
重みを固定したまま二層の再帰でハーネスを改善します —
[Harness²](https://github.com/google-research/harness2)
（[論文](https://arxiv.org/abs/2610.14224)）と同じ方法です。

| レベル · [アーキテクチャ](#アーキテクチャ) | 何が起きるか |
|--------|----------------|
| **タスク** | 対照的な **Propose → Probe → Compose**：同一タスクで編集・プローブ・合成 — 改善ループに**真値フィードバックなし** · オフライン優先: `make check` · [アーキテクチャ](#アーキテクチャ) · [ブラインド選択](docs/API_CONTRACT.md#blind-selection) |
| **ハーネス化** | 採用ハーネスと根拠付き教訓をドメイン別 **library** に残し、次タスクを導く · オフライン優先: `make check` · [Library](docs/API_CONTRACT.md#library) |

### ヘッドライン結果

ピークと Δ: [実証](#実証) · オフライン優先: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ja.md) · 採点契約: [EVAL](docs/EVAL.md)。

| シグナル | 値 |
|----------|-----|
| オフライン自己進化（決定的） | **base 0% → refined 100%（+100 pt）** · 100/100 · [実証](#実証) |
| Live DeepSeek 修復スモーク | 同じ Δ 契約で **100/100** · オフライン優先: `make check` · [実証](#実証) |
| 方法論文ピーク（定性） | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · オフライン優先: `make check` · [EVAL](docs/EVAL.md) |

### なぜファインチューンだけではないのか？

重みは凍結のまま——ハーネスを適応 · [実証](#実証) · [Library](docs/API_CONTRACT.md#library) · 手法: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

| 手法 · [実証](#実証) | 重みを触る？ | 新ドメイン適応コスト |
|------|--------------|----------------------|
| Fine-tuning / RL | はい | 高 — データ・GPU・再デプロイ · オフライン優先: `make check` · [実証](#実証) |
| Prompt のみ | いいえ | 低 — 脆く、記憶なし · オフライン優先: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt ハーネス化** | **いいえ** | **証拠をドメイン library に再利用** · オフライン優先: `make check` · [実証](#実証) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.ja.md) |

ハーネス化の列はオフラインで検証可：[実証](#実証) · `make self-evolution` · `make check` · 重みに触れず **+100 pt**。

## なぜ Sculpt か

比較: [ファインチューン](#なぜファインチューンだけではないのか) · 実証: [実証](#実証) · `make self-evolution` · `make check` · `make help` · 採点: [EVAL](docs/EVAL.md) · 手法: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

| 能力 · [アーキテクチャ](#アーキテクチャ) | なぜ重要か |
|------|------------|
| **重みは凍結** | 改善はすべてモデル*周囲*から · オフライン優先: `make check` · [ファインチューン](#なぜファインチューンだけではないのか) |
| **盲目選択** | Improver（改善器）は採点器を見ない — 真値リークなし · `core/selection` · オフライン優先: `make check` · [レイアウト](#レイアウト) · [ブラインド選択](docs/API_CONTRACT.md#blind-selection) |
| **Go ネイティブ** | `BenchmarkAdapter` シーム、単一バイナリ CLI、秒単位のテスト · オフライン優先: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [クイックスタート](#クイックスタート) · [レイアウト](#レイアウト) |
| **2 つの再帰モード** | 並列（`agg`）は広く · 直列（`seq`）は深く · オフライン優先: `make check` · [アーキテクチャ](#並列は広く--直列は深く) · [FAQ](docs/FAQ.ja.md#parallel-vs-sequential) |
| **明示的予算** | `R=4k` rollouts · `P=3k` improver セッション · オフライン優先: `make check` · [FAQ](docs/FAQ.ja.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **ベンチ対応** | JobBench · LAB · WorkBuddy-Bench · オフライン demo · [ベンチマーク](#ベンチマーク) · [EVAL](docs/EVAL.md) · [実証](#実証) |
| **オフライン優先** | API キーなしで **+100 pt** を実証（`make self-evolution` · `make check` · `make help`） · [FAQ](docs/FAQ.ja.md) · [実証](#実証) · [読書順](docs/papers/README.md#suggested-reading-order) |

## アーキテクチャ

契約: [API](docs/API_CONTRACT.md) · パッケージ: [レイアウト](#レイアウト) · オフライン優先: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md) · 流れ: [エンドツーエンド・パイプライン](#エンドツーエンドパイプライン) · 手法: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

### エンドツーエンド・パイプライン

Propose→Probe→Compose の流れ: [アーキテクチャ](#アーキテクチャ) · オフライン優先: `make self-evolution` · `make check` · `make help` · 契約: [API](docs/API_CONTRACT.md) · 手法マップ: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

```mermaid
flowchart LR
  subgraph Task["タスクレベル · PPC · R=4k / P=3k"]
    H0["ベースハーネス H₀"] --> EXE["実行器 A"]
    EXE --> E0["参照実行 e⁰"]
    E0 --> PROP["Propose<br/>不変 + ドメイン編集"]
    PROP --> PROBE["Probe<br/>同一タスク · 真値なし"]
    PROBE --> COMP["Compose<br/>行動差"]
    COMP --> Hstar["採用ハーネス H*"]
  end

  subgraph Level["ハーネス化レベル · domain library"]
    Hstar --> REFL["Reflect + 経験"]
    REFL --> LIB["ドメインライブラリ R"]
    LIB -.->|"次の Propose を導く"| PROP
  end

  Q["タスク qₜ"] --> EXE
  Hstar --> OUT["成果物 + summary.json"]
```

予算は `--k` に比例：**R=4k** rollouts · **P=3k** improver セッション（[API 契約](docs/API_CONTRACT.md)）· オフライン検証：`make self-evolution` · `make check` · [実証](#実証)。

### 並列は広く · 直列は深く

モード FAQ: [並列 vs 直列](docs/FAQ.ja.md#parallel-vs-sequential) · オフライン優先: `make self-evolution` · `make check` · `make help` · レシピ: [実験](#実験) · 対照: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["並列 · agg"]
    P1["K 汎用 + K ドメイン候補"] --> P2["同一タスクでプローブ"]
    P2 --> P3["対比から Compose"]
  end
  subgraph Seq["直列 · seq"]
    S1["PPC ステップ 1"] --> S2["PPC ステップ 2"]
    S2 --> S3["… K まで"]
  end
```

フラグ `--modes` · 名前空間 `agg` / `seq` · オフライン優先: `make self-evolution` · `make check` · [FAQ · 並列 vs 直列](docs/FAQ.ja.md#parallel-vs-sequential) · [API 契約](docs/API_CONTRACT.md)。

### パッケージマップ

ツリー ↔ ディレクトリ: [レイアウト](#レイアウト) · モジュール: [`go.mod`](go.mod) · オフライン優先: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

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

[レイアウト](#レイアウト) · モジュール [`go.mod`](go.mod) · オフライン優先 `demo`（`make self-evolution` · `make check`）→ SCH · PROP · LED · [実証](#実証)。

### 8 つの編集可能コンポーネント

方法論文と揃えた、Sculpt が読み書き・検証する面 · [アーキテクチャ](#アーキテクチャ) · [paper notes](docs/papers/README.md)：

| 文脈 (c1–c4) · [アーキテクチャ](#アーキテクチャ) | ツールループ (c5–c6) | オーケストレーション (c7–c8) |
|------|--------------|----------------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · オフライン優先: `make check` · [レイアウト](#レイアウト) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["コンテキスト · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["ツールループ · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["オーケストレーション · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

実装は `core/tree` — [レイアウト](#レイアウト) · オフライン優先: `make self-evolution` · `make check` · 手法面 c1–c8 · [EVAL](docs/EVAL.md) · 対照: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

## 目次

ドキュメント入口: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.ja.md) · [FAQ EN](docs/FAQ.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [オフライン優先](SUPPORT.md#offline-first) · `make self-evolution` · `make check`。

- [なぜファインチューンだけではないのか？](#なぜファインチューンだけではないのか)
- [なぜ Sculpt か](#なぜ-sculpt-か)
- [アーキテクチャ](#アーキテクチャ)
- [実証](#実証)
- [ステータス](#ステータス)
- [インストール](#インストール)
- [クイックスタート](#クイックスタート)
- [ベンチマーク](#ベンチマーク)
- [実験](#実験)
- [レイアウト](#レイアウト)
- [国際化](#国際化)
- [関連](#関連)
- [引用](#引用)
- [コミュニティ](#コミュニティ)
- [貢献](#貢献)
- [ライセンス](#ライセンス)
- [免責](#免責)

## 実証

オフライン再現: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.ja.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [オフライン優先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · 表: [ベンチマーク](#ベンチマーク)。

研究デモ / 実験ガイドと同じ評価形 · [実証](#実証) · [EVAL](docs/EVAL.md)：

1. **ベース失敗** — 正の加算のみの `scripts/summarize.py` が貸方を落とす。 · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **タスクレベル PPC** — `reference_answer.txt` を読まず propose · probe · compose。 · [ブラインド選択](docs/API_CONTRACT.md#blind-selection)
3. **ハーネス化レベル** — 採用ハーネスと経験が `library/` に入り次タスクを導く。 · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| 段階 · [EVAL](docs/EVAL.md) | オフライン契約 |
|------|----------------|
| ベースハーネス | **0%** · オフライン優先: `make check` · [EVAL](docs/EVAL.md) |
| 1 回の PPC 後 | **100%** · オフライン優先: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · オフライン優先: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

ライブベンチの論文ピーク（定性目標、CI ゲートではない）：WorkBuddy **+11.5**、JobBench **+4.5**、LAB partial **+11.8 pp** — [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · オフライン優先](SUPPORT.md#offline-first)。

## ステータス

ローカルゲート: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [オフライン優先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · 出荷: [CHANGELOG](CHANGELOG.md)。

| 領域 · [実証](#実証) | 状態 |
|------|------|
| オフライン demo + Propose–Probe–Compose | ✅ 準備完了 · [実証](#実証) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ 準備完了 · オフライン優先: `make check` · [レイアウト](#レイアウト) |
| Resume / 選択失敗 / rejudge-merge | ✅ 検証済 · オフライン優先: `make check` · [API 契約](docs/API_CONTRACT.md#resume) |
| 自己進化評価（`make self-evolution` · `make check` · `TestSelfEvolution*`） | ✅ オフライン **+100 pt** · [実証](#実証) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Live DeepSeek 修復スモーク | ✅ **100/100** · オフライン優先: `make check` · [実証](#実証) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ 準備完了 · オフライン優先: `make check` · [クイックスタート](#クイックスタート) |
| JobBench / LAB / WorkBuddy アダプタ | ✅ 接続済 · オフライン後: `make check` · [ベンチマーク](#ベンチマーク) |
| OpenCode / Codex による Live Execute | ⏳ checkout + 資格情報が必要 · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| ローカル CI（`make ci-local` · sculpt-check · `scripts/ci-local.*`） | ✅ 準備完了 · オフライン優先: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.ja.md) |
| Dependabot（gomod / Actions / セキュリティ更新） | ✅ 有効 · オフライン優先: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository（`CITATION.cff`） | ✅ 準備完了 · [引用](#引用) |
| 多言語 README + FAQ | ✅ 8 言語 · FAQ 概要 ×8 · オフライン優先: `make check` · （[i18n](docs/i18n/README.md)） |
| Method paper notes | ✅ オフライン優先: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| アーキテクチャ Mermaid（×4） | ✅ PPC · modes · packages · c1–c8 · オフライン優先: `make check` · [アーキテクチャ](#アーキテクチャ) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · オフライン優先: `make check` |
| Discussions · セキュリティ方針 | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · オフライン優先: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ token の `workflow` scope 待ち · オフライン優先: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · ローカル：`make ci-local` |

## インストール

詳細: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.ja.md) · [`--dry-run`/`--seed`](docs/FAQ.ja.md) · [FAQ EN](docs/FAQ.md) · オフライン優先: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · ターゲット: `make help` · [Makefile](Makefile)。

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# 任意: CLI を GOPATH/bin にインストール
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**要件**

- Go **1.22+**
- `PATH` 上の Python **3.x**（demo は **各 run の harness 内**に `scripts/summarize.py` を生成。リポジトリ直下ではない · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)）
- 任意のライブ経路：OpenCode または Codex、データセット、`SCULPT_*` / プロバイダキー · [SETUP](docs/SETUP.md)

詳細は [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.ja.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [オフライン優先](SUPPORT.md#offline-first) · [読書順](docs/papers/README.md#suggested-reading-order)。[`.env.example`](.env.example) を `.env` にコピー — 秘密情報はコミットしないでください。

## クイックスタート

ゼロキー経路: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.ja.md) · [実証](#実証) · [オフライン優先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · ライブ: [SETUP](docs/SETUP.md)。

```bash
# 決定的 Propose–Probe–Compose（オフライン優先；既定 --bench demo）
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# タスクストリームのプレビュー
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# 自己進化の採点：refined + bases → Δ
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --modes parallel
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

事前チェック：

```bash
go run ./cmd/sculpt-check --bench demo --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
# or: make check   # demo bench
```

### CLI マップ

| コマンド · [SETUP](docs/SETUP.md) | 役割 |
|----------|------|
| `sculpt-demo` | オフライン Propose–Probe–Compose · [実証](#実証) |
| `sculpt` | Bench / live runner · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | refined + bases の採点 · オフライン優先: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Δ レポート出力 · オフライン優先: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | 事前チェック · オフライン準備: `make check` · [SETUP](docs/SETUP.md) |

各 CLI は `--help` でフラグと再開セマンティクスを確認できます · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume)。

便利ターゲット（GNU Make）: `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [ローカル CI](scripts/README.md) · [実証](#実証)。

ゼロキー経路：`make self-evolution` · `make check` · [実証](#実証) · [SUPPORT · オフライン優先](SUPPORT.md#offline-first) · [読書順](docs/papers/README.md#suggested-reading-order)。

## ベンチマーク

採点と Δ: [EVAL](docs/EVAL.md) · オフライン優先: `make self-evolution` · `make check` · `make help` · ライブ設定: [SETUP](docs/SETUP.md) · ピーク: [実証](#実証) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

| ベンチマーク · [EVAL](docs/EVAL.md) | 別名 | 焦点 |
|--------------|------|------|
| オフライン demo | `demo` | 決定的 ledger / PPC · `make self-evolution` · `make check` · [実証](#実証) · [オフライン優先](SUPPORT.md#offline-first) |
| JobBench | `jb` | 専門業務 · オフライン後: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | 法律業務 · オフライン後: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · オフライン後: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| フラグ · [SETUP](docs/SETUP.md) | 意味 |
|--------|------|
| `--k K` | 再帰予算（`R=4k` rollouts、`P=3k` improver セッション） · オフライン優先: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ja.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | `agg` / `seq` 名前空間 · オフライン優先: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ja.md) · [アーキテクチャ](#アーキテクチャ) |
| `--substrate oc \| cx` | OpenCode または Codex · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | ドメイン制限 · オフライン優先: `make self-evolution` · `make check` · [アーキテクチャ](#アーキテクチャ) |
| `--max-tasks N` | ドメインあたり上限 · オフライン優先: `make self-evolution` · `make check` · [アーキテクチャ](#アーキテクチャ) |
| `--dry-run` | ストリームプレビューのみ · オフライン優先: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.ja.md) |

judge / report は同じ bench、substrate、`--k`、modes、seed を再利用してください · オフライン優先: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md)。

## 実験

モード FAQ: [並列 vs 直列](docs/FAQ.ja.md#parallel-vs-sequential) · オフライン優先: `make self-evolution` · `make check` · `make help` · [アーキテクチャ](#アーキテクチャ) · 図: [並列は広く · 直列は深く](#並列は広く--直列は深く) · [papers](docs/papers/README.md#sculpt--harness²)。

| オプション · [アーキテクチャ](#アーキテクチャ) | 挙動 |
|------------|------|
| `--k 1` | 1 回の Propose–Probe–Compose · オフライン優先: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | より広い候補を探り、合成 · オフライン優先: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ja.md) · [アーキテクチャ](#アーキテクチャ) |
| `--k K --modes sequential` | `K` 連続ステップでより深く精錬 · オフライン優先: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ja.md) · [アーキテクチャ](#アーキテクチャ) |
| `--substrate cx` | Codex を使用 · オフライン後: `make check` · [SETUP](docs/SETUP.md) |

図 + FAQ：[アーキテクチャ · モード](#並列は広く--直列は深く) · [並列 vs 直列](docs/FAQ.ja.md#parallel-vs-sequential)。

| 環境変数 · [API](docs/API_CONTRACT.md#env) | 役割 |
|----------|------|
| `SCULPT_PHASE_WIDTH` | Propose/rollout 並列度（既定 `2`） · オフライン後: `make check` · [API 契約](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | 転送リトライ（既定 `2`） · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | 改善器モデル id（OpenCode は provider 接頭辞） · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | ライブ実行のソルバモデル · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Live judge モデル id · オフライン後: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | runs ルートの上書き · オフライン優先: `make self-evolution` · `make check` · [API 契約](docs/API_CONTRACT.md#env) |

一覧と プロバイダーキー：[docs/SETUP.md](docs/SETUP.md) · 雛形 [`.env.example`](.env.example)。ライブキーは `make self-evolution` · `make check` · [オフライン優先](SUPPORT.md#offline-first) の後で。

同じコマンドを繰り返すと **再開** します（[API 契約](docs/API_CONTRACT.md#resume)）。モデルやタスク選択を変えるときは新しい出力ルートを使ってください · [Env](docs/API_CONTRACT.md#env)。

## レイアウト

モジュール根: [go.mod](go.mod) · 契約: [API](docs/API_CONTRACT.md) · ツリー: [パッケージマップ](#パッケージマップ) · オフライン優先: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

| パス · [アーキテクチャ](#アーキテクチャ) | 役割 |
|------|------|
| `core/tree` | c1–c8 ハーネス面 · オフライン優先: `make self-evolution` · `make check` · [アーキテクチャ](#アーキテクチャ) |
| `core/spec` | BenchSpec + アダプタシーム · オフライン優先: `make self-evolution` · `make check` · [ベンチマーク](#ベンチマーク) |
| `core/ledger` | `R=4k` / `P=3k` 恒等式 · オフライン優先: `make self-evolution` · `make check` · [API 契約](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | 並列 + 直列 PPC · オフライン優先: `make self-evolution` · `make check` · [アーキテクチャ](#アーキテクチャ) |
| `core/selection` | 盲目選択 + 反省 · オフライン優先: `make self-evolution` · `make check` · [API 契約](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | 名前空間 · ストリーム · ドメイン · オフライン優先: `make self-evolution` · `make check` · [アーキテクチャ](#アーキテクチャ) |
| `core/library` | ドメイン別経験ストア · オフライン優先: `make self-evolution` · `make check` · [API 契約](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | スコアと Δ · オフライン優先: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | 決定的アダプタ / proposer · オフライン優先（`make self-evolution` · `make check`）· [実証](#実証) |
| `runs/` | ローカル出力ルート（gitignored — コミット禁止） · オフライン優先: `make self-evolution` · `make check` · [API 契約](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | プロバイダーキー + `SCULPT_*` 雛形（コピー → `.env`） · オフライン後: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · オフライン後: `make check` · [ベンチマーク](#ベンチマーク) |
| `substrate` | OpenCode / Codex 面（ライブ；`make self-evolution` · `make check` の後） · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLI（既定 `--bench demo` = オフライン優先；`make check`） · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · オフライン優先: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · オフライン優先: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · オフライン優先: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | ローカル CI (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · オフライン優先: `make check` |
| コミュニティ関連 | オフライン優先: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub「Cite this repository」 · オフライン優先: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Issue / PR テンプレート · CODEOWNERS · Dependabot · オフライン優先: `make check` |
| [`docs/`](docs/README.md) | Setup · eval · [FAQ.ja](docs/FAQ.ja.md) · FAQ EN · roadmap · releasing · i18n · 論文ノート · オフライン優先: `make check` |

## 国際化

ロケールと翻訳ルール: [docs/i18n](docs/i18n/README.md) · [用語集](docs/i18n/glossary.md) · FAQ 概要 ×8 · オフライン優先: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order) · カバレッジ: [ステータス](#ステータス)。

| ロケール · [i18n](docs/i18n/README.md) | 入口 |
|----------|------|
| English | オフライン優先: `make check` · [README.md](README.md) |
| 简体中文 | オフライン優先: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | オフライン優先: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | オフライン優先: `make check` · [README.ko.md](README.ko.md) |
| Español | オフライン優先: `make check` · [README.es.md](README.es.md) |
| Français | オフライン優先: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | オフライン優先: `make check` · [README.de.md](README.de.md) |
| Português (BR) | オフライン優先: `make check` · [README.pt-BR.md](README.pt-BR.md) |

ガイド：[docs/i18n/README.md](docs/i18n/README.md) · 用語集：[glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md)。

**規則：** コマンド、パス、フラグ、`SCULPT_*` 名は翻訳しない · [i18n](docs/i18n/README.md)。
ステータスは **多言語 README · 8 言語** · **アーキテクチャ Mermaid（×4）** · オフライン優先（`make self-evolution` · `make check`）として追跡 · [ステータス](#ステータス) · [アーキテクチャ](#アーキテクチャ) · [実証](#実証)。

## 関連

手法: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · ノート: [docs/papers](docs/papers/README.md) · 読書順: [推奨読書順](docs/papers/README.md#suggested-reading-order) · docs: [docs/README.md](docs/README.md) · 計画: [ROADMAP](docs/ROADMAP.md)。

- オフライン優先:  [SUPPORT · オフライン優先](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.ja.md#where-are-the-method-paper-notes) · [読書順](docs/papers/README.md#suggested-reading-order)
- 手法研究: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- ドキュメント: [docs 索引](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [API 契約](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.ja.md) · [FAQ EN](docs/FAQ.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [メンテナー](MAINTAINERS.md) · [ローカル CI](scripts/README.md)

## 引用

機械可読: [CITATION.cff](CITATION.cff) · オフライン優先: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md#how-do-i-cite-sculpt--harness) · ノート: [docs/papers](docs/papers/README.md) · 読書順: [推奨読書順](docs/papers/README.md#suggested-reading-order) · タグ: [RELEASING](docs/RELEASING.md)。

論文ノート：[English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md)。
GitHub「Cite this repository」は [CITATION.cff](CITATION.cff)。

再帰的ハーネス化手法を使う場合は原著を引用してください（[arXiv:2610.14224](https://arxiv.org/abs/2610.14224)）：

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

## コミュニティ

サポート: [SUPPORT.md](SUPPORT.md) · オフライン優先: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · メンテナ: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

Sculpt が役に立ったら [⭐ Star](https://github.com/linuslin-cto/Sculpt) を、不具合・提案は [Issues](https://github.com/linuslin-cto/Sculpt/issues)、質問は [Discussions](https://github.com/linuslin-cto/Sculpt/discussions)（[SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [オフライン優先](SUPPORT.md#offline-first)）。翻訳は [docs/i18n](docs/i18n/README.md)。メンテナー: [MAINTAINERS.md](MAINTAINERS.md)。セキュリティ報告: [SECURITY.md](SECURITY.md)（private advisory、公開 Issue は不可）。

## 貢献

PR 前: `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md) · ガイド: [CONTRIBUTING.md](CONTRIBUTING.md) · 脆弱性: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

[CONTRIBUTING.md](CONTRIBUTING.md) を参照。翻訳は [docs/i18n/README.md](docs/i18n/README.md)。
最初の 1 時間: `make self-evolution` · `make check` · `make help` · [オフライン優先](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。PR 前: `make ci-local`（または `scripts/ci-local.sh` / `.ps1`；`make help` 参照）。

## ライセンス

条件: [LICENSE](LICENSE) · サードパーティ: [NOTICE](NOTICE) · オフライン優先: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · 手法ノート: [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。

Apache **2.0**（`Apache-2.0`）— [LICENSE](LICENSE) · [NOTICE](NOTICE)。オフライン優先: `make check` · `make help` · [FAQ](docs/FAQ.ja.md)。

上流の手法・ベンチ・サードパーティ runner は各自のライセンスを保持します · [NOTICE](NOTICE) · [関連](#関連)。
[harness2](https://github.com/google-research/harness2) 研究ツリーは Sculpt の製品面として再配布しません · [関連](#関連) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)。

## 免責

Sculpt は公開研究に着想を得た独立のオープンソースプロジェクトです · オフライン優先: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ja.md) · [関連](#関連) · [引用](#引用) · [papers](docs/papers/README.md#sculpt--harness²) · [読書順](docs/papers/README.md#suggested-reading-order)。
Google の公式製品ではなく、Google Research との提携もありません · [引用](#引用)。
[NOTICE](NOTICE) と [LICENSE](LICENSE)（`Apache-2.0`）を参照。
