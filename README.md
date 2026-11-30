<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-Recursive%20Agent%20Harnessing-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>Sculpt the harness. Freeze the weights.</b> · <a href="#why-not-just-fine-tune">fine-tune</a><br/>
  A Go framework for <i>recursive agent harnessing</i> — improve the system around a model, then remember what worked. Offline <b>+100 pt</b> with zero API keys · <a href="#proof">Proof</a>.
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20locales-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="Local CI" /></a>
  <a href="#architecture"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Mermaid architecture" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="#proof"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#proof"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#proof"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#proof"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#proof"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#proof"><b>offline loop · zero API keys</b></a>
</p>

<p align="center">
  <a href="#proof">Proof</a> ·
  <a href="#status">Status</a> ·
  <a href="#install">Install</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#layout">Layout</a> ·
  <a href="#citation">Citation</a>
</p>

---

> **One-liner:** keep model weights fixed. Let agents **Propose → Probe → Compose** a better harness on each task, then fold evidence into a domain **library** for the next one.

A **harness** is everything wrapped around a model so it can act as an agent —
prompts, tools, memory, skills, scripts, orchestration · [Architecture](#architecture).

**Harnessing** is optimizing that wrapper **without touching model weights** · [fine-tune](#why-not-just-fine-tune) · [Proof](#proof).

**Sculpt** brings [Harness²](https://github.com/google-research/harness2)-style
**recursive agent harnessing** ([paper](https://arxiv.org/abs/2610.14224)) to Go:
typed seams, fast tests, resume-safe CLIs, and a measurable base → refined **Δ** · [Proof](#proof) · [EVAL](docs/EVAL.md) · [Quick start](#quick-start).

| Level · [Architecture](#architecture) | What happens |
|-------|----------------|
| **Task** | Contrastive **Propose → Probe → Compose** on the *same* task — **no ground-truth feedback** in the improver loop · Offline first: `make check` · [Architecture](#architecture) · [Blind selection](docs/API_CONTRACT.md#blind-selection)  · [FAQ](docs/FAQ.md) |
| **Harnessing** | Persist adopted harness + evidence-backed lessons in a per-domain **library** that guides the next task · Offline first: `make check` · [Library](docs/API_CONTRACT.md#library) |

### Headline results

Peaks & Δ: [Proof](#proof) · Offline first: `make self-evolution` · `make check` · [FAQ](docs/FAQ.md) · scoring contract: [EVAL](docs/EVAL.md).

| Signal | Value |
|--------|-------|
| Offline self-evolution (deterministic) | **base 0% → refined 100% (+100 pt)** · 100/100 · [Proof](#proof) |
| Live DeepSeek repair smoke | **100/100** on the same Δ contract · Offline first: `make check` · [Proof](#proof) |
| Method paper peaks (qualitative) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · Offline first: `make check` · [EVAL](docs/EVAL.md) |

### Why not just fine-tune?

Weights stay frozen — adapt the harness instead · [Proof](#proof) · [Library](docs/API_CONTRACT.md#library) · method: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

| Approach · [Proof](#proof) | Touches weights? | Cost to adapt to a new domain |
|----------|------------------|-------------------------------|
| Fine-tuning / RL | Yes | High — data, GPUs, redeploy · Offline first: `make check` · [Proof](#proof) |
| Prompt-only edits | No | Low — but brittle, no memory · Offline first: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt harnessing** | **No** | **Recycle evidence into a domain library** · Offline first: `make check` · [Proof](#proof) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.md) |

Harnessing column, offline: [Proof](#proof) · `make self-evolution` · `make check` · **+100 pt** without touching weights.

## Why teams pick Sculpt

Compare approaches: [fine-tune](#why-not-just-fine-tune) · prove offline: [Proof](#proof) · `make self-evolution` · `make check` · `make help` · scoring: [EVAL](docs/EVAL.md) · method: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

| Capability · [Architecture](#architecture) | Why it matters |
|------------|----------------|
| **Weights frozen** | All gains come from the system *around* the model · Offline first: `make check` · [fine-tune](#why-not-just-fine-tune) |
| **Blind selection** | Improvers (refinement models) never see the grader — no ground-truth leakage · `core/selection` · Offline first: `make check` · [Layout](#layout) · [Blind selection](docs/API_CONTRACT.md#blind-selection) |
| **Go-native** | `BenchmarkAdapter` seams, single-binary CLIs, seconds-not-minutes tests · Offline first: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [Quick start](#quick-start) · [Layout](#layout) |
| **Two recursion modes** | Parallel (`agg`) explores wider · sequential (`seq`) refines deeper · Offline first: `make check` · [Architecture](#parallel-explores--sequential-deepens) · [FAQ](docs/FAQ.md#parallel-vs-sequential) |
| **Explicit budgets** | `R=4k` rollouts · `P=3k` improver sessions · Offline first: `make check` · [FAQ](docs/FAQ.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **Bench-ready** | JobBench · LAB · WorkBuddy-Bench · offline demo · [Benchmarks](#benchmarks) · [EVAL](docs/EVAL.md) · [Proof](#proof) |
| **Offline first** | Prove **+100 pt** with zero API keys (`make self-evolution` · `make check` · `make help`) · [Proof](#proof) · [FAQ](docs/FAQ.md) · [reading order](docs/papers/README.md#suggested-reading-order) |

## Architecture

Contracts: [API](docs/API_CONTRACT.md) · package tree: [Layout](#layout) · Offline first: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md) · flow: [End-to-end pipeline](#end-to-end-pipeline) · method: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

### End-to-end pipeline

Propose→Probe→Compose flow: [Architecture](#architecture) · Offline first: `make self-evolution` · `make check` · `make help` · contracts: [API](docs/API_CONTRACT.md) · method map: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["Task-level · PPC · R=4k / P=3k"]
    H0["Base harness H₀"] --> EXE["Executor A"]
    EXE --> E0["Reference execution e⁰"]
    E0 --> PROP["Propose<br/>invariant + domain edits"]
    PROP --> PROBE["Probe<br/>same task · no GT"]
    PROBE --> COMP["Compose<br/>behavioral contrasts"]
    COMP --> Hstar["Adopted harness H*"]
  end

  subgraph Level["Harnessing-level · domain library"]
    Hstar --> REFL["Reflect + experience"]
    REFL --> LIB["Domain library R"]
    LIB -.->|"guides next Propose"| PROP
  end

  Q["Task qₜ"] --> EXE
  Hstar --> OUT["Deliverable + summary.json"]
```

Budgets scale with `--k`: **R=4k** rollouts · **P=3k** improver sessions ([API contract](docs/API_CONTRACT.md)) · verify offline with `make self-evolution` · `make check` · [Proof](#proof).

### Parallel explores · sequential deepens

Modes FAQ: [Parallel vs sequential](docs/FAQ.md#parallel-vs-sequential) · Offline first: `make self-evolution` · `make check` · `make help` · recipes: [Experiments](#experiments) · map: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["Parallel · agg"]
    P1["K general + K domain candidates"] --> P2["Probe on same task"]
    P2 --> P3["Compose from contrasts"]
  end
  subgraph Seq["Sequential · seq"]
    S1["PPC step 1"] --> S2["PPC step 2"]
    S2 --> S3["… through K"]
  end
```

Flag `--modes` · namespaces `agg` / `seq` · Offline first: `make self-evolution` · `make check` · [FAQ · Parallel vs sequential](docs/FAQ.md#parallel-vs-sequential) · [API contract](docs/API_CONTRACT.md).

### Package map

Tree ↔ dirs: [Layout](#layout) · module: [`go.mod`](go.mod) · Offline first: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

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

See [Layout](#layout) · module [`go.mod`](go.mod) · Offline first `demo` (`make self-evolution` · `make check`) → SCH · PROP · LED · [Proof](#proof).

### Eight editable components

The surface Sculpt reads, writes, and validates (aligned with the method paper) · [Architecture](#architecture) · [paper notes](docs/papers/README.md):

| Context (c1–c4) · [Architecture](#architecture) | Tool loop (c5–c6) | Orchestration (c7–c8) |
|---------|-----------|---------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · Offline first: `make check` · [Layout](#layout) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["Context · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["Tool loop · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["Orchestration · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

Implemented under `core/tree` — see [Layout](#layout) · Offline first: `make self-evolution` · `make check` · method surface c1–c8 · [EVAL](docs/EVAL.md) · map: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

## Contents

Docs hub: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.md) · [FAQ.de](docs/FAQ.de.md) · [FAQ.fr](docs/FAQ.fr.md) · [FAQ.es](docs/FAQ.es.md) · [FAQ.ja](docs/FAQ.ja.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [Offline first](SUPPORT.md#offline-first) · `make self-evolution` · `make check`.

- [Why not just fine-tune?](#why-not-just-fine-tune)
- [Why teams pick Sculpt](#why-teams-pick-sculpt)
- [Architecture](#architecture)
- [Proof](#proof)
- [Status](#status)
- [Install](#install)
- [Quick start](#quick-start)
- [Benchmarks](#benchmarks)
- [Experiments](#experiments)
- [Layout](#layout)
- [Internationalization](#internationalization)
- [Related](#related)
- [Citation](#citation)
- [Community](#community)
- [Contributing](#contributing)
- [License](#license)
- [Disclaimer](#disclaimer)

## Proof

Reproduce offline: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [Offline first](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · tables: [Benchmarks](#benchmarks).

Same evaluation shape as the research demo · [Proof](#proof) · [EVAL](docs/EVAL.md):

1. **Base fails** — positive-only `scripts/summarize.py` drops credits. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **Task-level PPC** — propose · probe · compose without reading `reference_answer.txt`. · [Blind selection](docs/API_CONTRACT.md#blind-selection)
3. **Harnessing-level** — adopted harness + experience land in `library/` for the next task. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
# Offline first: sculpt-check --bench demo
```

| Stage · [EVAL](docs/EVAL.md) | Offline contract |
|-------|------------------|
| Base harness | **0%** · Offline first: `make check` · [EVAL](docs/EVAL.md) |
| After one PPC step | **100%** · Offline first: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · Offline first: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

Method-paper peaks on live benches (qualitative targets, not CI gates): WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** — [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · Offline first](SUPPORT.md#offline-first) · [reading order](docs/papers/README.md#suggested-reading-order).

## Status

Local gate: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [Offline first](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · shipped: [CHANGELOG](CHANGELOG.md).

| Area · [Proof](#proof) | State |
|------|--------|
| Offline demo + Propose–Probe–Compose | ✅ Ready · [Proof](#proof) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ Ready · Offline first: `make check` · [Layout](#layout) |
| Resume / selection failure / rejudge-merge | ✅ Tested · Offline first: `make check` · [API contract](docs/API_CONTRACT.md#resume) |
| Self-evolution eval (`make self-evolution` · `make check` · `TestSelfEvolution*`) | ✅ **+100 pt** offline · [Proof](#proof) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Live DeepSeek repair smoke | ✅ **100/100** · Offline first: `make check` · [Proof](#proof) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ Ready · Offline first: `make check` · [Quick start](#quick-start) |
| JobBench / LAB / WorkBuddy adapters | ✅ Wired · after Offline: `make check` · [Benchmarks](#benchmarks) |
| Live Execute via OpenCode / Codex | ⏳ Needs checkouts + credentials · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| Local CI (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ Ready · Offline first: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.md) |
| Dependabot (gomod / Actions / security updates) | ✅ Enabled · Offline first: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ Ready · [Citation](#citation) |
| Multilingual READMEs + FAQ | ✅ 8 locales · FAQ stubs ×8 · Offline first: `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ Offline first: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| Architecture Mermaid (×4) | ✅ PPC · modes · packages · c1–c8 · Offline first: `make check` · [Architecture](#architecture) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · Offline first: `make check` |
| Discussions · security policy | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Offline first: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ Awaits token `workflow` scope · Offline first: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · Local: `make ci-local` |

## Install

Full guide: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.md) · [`--dry-run`/`--seed`](docs/FAQ.md#what-is---dry-run-----seed) · Offline first: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · targets: `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# optional: install CLIs onto GOPATH/bin (@latest or @v0.1.0)
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**Requirements:** Go **1.22+** · Python **3.x** on `PATH` (demo materializes `scripts/summarize.py` **inside each run harness**, not at repo root · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)) · optional live path: OpenCode / Codex + `SCULPT_*` / provider keys · [SETUP](docs/SETUP.md).

See [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [Offline first](SUPPORT.md#offline-first) · [reading order](docs/papers/README.md#suggested-reading-order). Copy [`.env.example`](.env.example) → `.env` — never commit secrets.

## Quick start

Zero-key path: `make self-evolution` · `make check` · `make help` · [Proof](#proof) · [Offline first](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.md#what-is---dry-run-----seed) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · live: [SETUP](docs/SETUP.md).

```bash
# Deterministic Propose–Probe–Compose (Offline first; defaults --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# Preview the task stream
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# Score self-evolution: refined + bases → Δ
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --modes parallel
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

Preflight:

```bash
go run ./cmd/sculpt-check --bench demo --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
# or: make check   # demo bench
```

### CLI map

| Command · [SETUP](docs/SETUP.md) | Role |
|---------|------|
| `sculpt-demo` | Offline Propose–Probe–Compose · [Proof](#proof) |
| `sculpt` | Bench / live runner · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | Score refined + bases · Offline first: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Emit Δ report · Offline first: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | Preflight · Offline readiness: `make check` · [SETUP](docs/SETUP.md) |

Every CLI supports `--help` for flags and resume semantics · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

Convenience targets (GNU Make): `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [Local CI](scripts/README.md) · [Proof](#proof).

Zero-key path: `make self-evolution` · `make check` · [Proof](#proof) · [SUPPORT · Offline first](SUPPORT.md#offline-first) · [reading order](docs/papers/README.md#suggested-reading-order).

## Benchmarks

Scoring + Δ: [EVAL](docs/EVAL.md) · Offline first: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md) · live setup: [SETUP](docs/SETUP.md) · peaks: [Proof](#proof) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

| Benchmark · [EVAL](docs/EVAL.md) | Alias | Focus |
|-----------|-------|--------|
| Offline demo | `demo` | Deterministic ledger / PPC · `make self-evolution` · `make check` · [Proof](#proof) · [Offline first](SUPPORT.md#offline-first) |
| JobBench | `jb` | Professional work · after Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | Legal work · after Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · after Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| Flag · [SETUP](docs/SETUP.md) | Meaning |
|------|---------|
| `--k K` | Recursion budget (`R=4k` rollouts, `P=3k` improver sessions) · Offline first: `make self-evolution` · `make check` · [FAQ](docs/FAQ.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | `agg` / `seq` namespaces · Offline first: `make self-evolution` · `make check` · [FAQ](docs/FAQ.md) · [Architecture](#architecture) |
| `--substrate oc \| cx` | OpenCode or Codex · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | Restrict domains · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `--max-tasks N` | Cap per domain · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `--dry-run` | Stream preview only · Offline first: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.md#what-is---dry-run-----seed) |

Judge and report must reuse the same bench, substrate, `--k`, modes, and seed · Offline first: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## Experiments

Modes FAQ: [Parallel vs sequential](docs/FAQ.md#parallel-vs-sequential) · Offline first: `make self-evolution` · `make check` · `make help` · [Architecture](#architecture) · diagram: [Parallel explores](#parallel-explores--sequential-deepens) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

| Option · [Architecture](#architecture) | Behavior |
|--------|----------|
| `--k 1` | One Propose–Probe–Compose step · Offline first: `make self-evolution` · `make check` · [FAQ](docs/FAQ.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | Explore wider candidate pools, then compose · Offline first: `make self-evolution` · `make check` · [FAQ](docs/FAQ.md) · [Architecture](#architecture) |
| `--k K --modes sequential` | Refine deeper across `K` successive steps · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `--substrate cx` | Codex instead of OpenCode · after Offline: `make check` · [SETUP](docs/SETUP.md) |

Diagram + FAQ: [Architecture · modes](#parallel-explores--sequential-deepens) · [Parallel vs sequential](docs/FAQ.md#parallel-vs-sequential).

| Env · [API](docs/API_CONTRACT.md#env) | Role |
|-----|------|
| `SCULPT_PHASE_WIDTH` | Propose/rollout concurrency (default `2`) · after Offline: `make check` · [API contract](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Transport retries (default `2`) · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | Improver model id (provider-prefixed for OpenCode) · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | Solver model for live execute · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Live judge model id · after Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | Override runs root · Offline first: `make self-evolution` · `make check` · [API contract](docs/API_CONTRACT.md#env) |

Full list + provider keys: [docs/SETUP.md](docs/SETUP.md) · starter [`.env.example`](.env.example). Live keys only after `make self-evolution` · `make check` · [Offline first](SUPPORT.md#offline-first).

Repeat the same command to **resume** ([API contract](docs/API_CONTRACT.md#resume)). Use a fresh output root when changing models or task selection · [Env](docs/API_CONTRACT.md#env).

## Layout

Module root: [`go.mod`](go.mod) · contracts: [API](docs/API_CONTRACT.md) · tree: [Package map](#package-map) · Offline first: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

| Path · [Architecture](#architecture) | Role |
|------|------|
| `core/tree` | c1–c8 harness surface · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/spec` | BenchSpec + adapter seam · Offline first: `make self-evolution` · `make check` · [Benchmarks](#benchmarks) |
| `core/ledger` | `R=4k` / `P=3k` identity · Offline first: `make self-evolution` · `make check` · [API contract](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | parallel + sequential PPC · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/selection` | Blind choice + reflection · Offline first: `make self-evolution` · `make check` · [API contract](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | Namespaces · streams · domains · Offline first: `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/library` | Per-domain experience store · Offline first: `make self-evolution` · `make check` · [API contract](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | Scores and Δ · Offline first: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | Deterministic adapter / proposer · Offline first (`make self-evolution` · `make check`) · [Proof](#proof) |
| `runs/` | Local output roots (gitignored — never commit) · Offline first: `make self-evolution` · `make check` · [API contract](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | Provider keys + `SCULPT_*` starter (copy → `.env`) · after Offline: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · after Offline: `make check` · [Benchmarks](#benchmarks) |
| `substrate` | OpenCode / Codex surfaces (live; after `make self-evolution` · `make check`) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLIs (default `--bench demo` = Offline first; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · Offline first: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · Offline first: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · Offline first: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | Local CI (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · Offline first: `make check` |
| Community meta | Offline first: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub “Cite this repository” · Offline first: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Issue / PR templates · CODEOWNERS · Dependabot · Offline first: `make check` |
| [`docs/`](docs/README.md) | Setup · eval · FAQ · roadmap · releasing · i18n · paper notes · Offline first: `make check` |

## Internationalization

Locales and translation rules: [docs/i18n](docs/i18n/README.md) · [glossary](docs/i18n/glossary.md) · FAQ stubs ×8 · Offline first: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · coverage: [Status](#status).

| Locale · [i18n](docs/i18n/README.md) | Entry |
|--------|--------|
| English | Offline first: `make check` · [README.md](README.md) |
| 简体中文 | Offline first: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | Offline first: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | Offline first: `make check` · [README.ko.md](README.ko.md) |
| Español | Offline first: `make check` · [README.es.md](README.es.md) |
| Français | Offline first: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | Offline first: `make check` · [README.de.md](README.de.md) |
| Português (BR) | Offline first: `make check` · [README.pt-BR.md](README.pt-BR.md) |

Contributor guide: [docs/i18n/README.md](docs/i18n/README.md) · glossary: [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**Rule:** keep commands, paths, flags, and `SCULPT_*` names untranslated · [i18n](docs/i18n/README.md).
Status tracks this as **Multilingual READMEs · 8 locales** · **Architecture Mermaid (×4)** · Offline first (`make self-evolution` · `make check`) · [Status](#status) · [Architecture](#architecture) · [Proof](#proof).

## Related

Method: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · notes: [docs/papers](docs/papers/README.md) · map: [Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · reading order: [Suggested reading order](docs/papers/README.md#suggested-reading-order) · docs hub: [docs/README.md](docs/README.md) · plan: [ROADMAP](docs/ROADMAP.md).

- Offline first: [SUPPORT · Offline first](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ dry-run/seed](docs/FAQ.md#what-is---dry-run-----seed) · [reading order](docs/papers/README.md#suggested-reading-order)
- Method research: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- Go docs: [pkg.go.dev/github.com/linuslin-cto/Sculpt](https://pkg.go.dev/github.com/linuslin-cto/Sculpt)
- Project docs: [docs index](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [API contract](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Maintainers](MAINTAINERS.md) · [Local CI](scripts/README.md)

## Citation

Machine-readable: [CITATION.cff](CITATION.cff) · Offline first: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md#how-do-i-cite-sculpt--harness) · notes: [docs/papers](docs/papers/README.md) · map: [Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · reading order: [Suggested reading order](docs/papers/README.md#suggested-reading-order) · tags: [RELEASING](docs/RELEASING.md).

Paper notes in-repo: [English markdown](docs/papers/2610.14224_en.md) · [中文整理](docs/papers/Harness2_zh-CN.md).
GitHub “Cite this repository” uses [CITATION.cff](CITATION.cff).

If you use the recursive harnessing method, please cite the original work ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)):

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

## Community

Support routes: [SUPPORT.md](SUPPORT.md) · Offline first: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · maintainers: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

If Sculpt helps your agent stack, [⭐ star the repo](https://github.com/linuslin-cto/Sculpt), open an [issue](https://github.com/linuslin-cto/Sculpt/issues) for bugs/ideas, or start a [Discussion](https://github.com/linuslin-cto/Sculpt/discussions) for questions (see [SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [Offline first](SUPPORT.md#offline-first)). Translations welcome via [docs/i18n](docs/i18n/README.md). Maintainers: [MAINTAINERS.md](MAINTAINERS.md). Security reports: [SECURITY.md](SECURITY.md) (private advisories — not public issues).

## Contributing

Before a PR: `make ci-local` · `make check` · `make help` · guide: [CONTRIBUTING.md](CONTRIBUTING.md) · [FAQ](docs/FAQ.md) · vulns: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

See [CONTRIBUTING.md](CONTRIBUTING.md). For translations, follow [docs/i18n/README.md](docs/i18n/README.md).
First hour: `make self-evolution` · `make check` · `make help` · [Offline first](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order). Before a PR: `make ci-local` (or `scripts/ci-local.sh` / `.ps1`; see `make help`).

## License

Terms: [LICENSE](LICENSE) · third-party: [NOTICE](NOTICE) · Offline first: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · method notes: [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — see [LICENSE](LICENSE) · [NOTICE](NOTICE). Offline first: `make check` · `make help` · [FAQ](docs/FAQ.md).

Upstream method, benchmarks, and third-party runners keep their own licenses · [NOTICE](NOTICE) · [Related](#related).
The [harness2](https://github.com/google-research/harness2) research tree is **not** redistributed as Sculpt’s product surface · [Related](#related) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## Disclaimer

Sculpt is an independent open-source project inspired by published research · Offline first: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.md) · [Related](#related) · [Citation](#citation) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).
It is **not** an official Google product and is not affiliated with Google Research · [Citation](#citation).
See [NOTICE](NOTICE) and [LICENSE](LICENSE) (`Apache-2.0`).
