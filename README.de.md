<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-Rekursive%20Agenten%20Harnessing-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>Forme das Harness. Friere die Gewichte.</b> · <a href="#warum-nicht-nur-fine-tuning">Fine-Tuning</a><br/>
  Ein Go-Framework für <i>rekursives Agenten-Harnessing</i> — verbessere das System um das Modell und merke, was funktioniert hat. Offline <b>+100 pt</b> ohne API-Keys · <a href="#nachweis">Nachweis</a>.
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20Sprachen-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="Lokale CI" /></a>
  <a href="#architektur"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Mermaid-Architektur" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#nachweis"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#nachweis"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#nachweis"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#nachweis"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#nachweis"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#nachweis"><b>Offline-Schleife · null API-Keys</b></a>
</p>

<p align="center">
  <a href="#nachweis">Nachweis</a> ·
  <a href="#stand">Stand</a> ·
  <a href="#installation">Installation</a> ·
  <a href="#schnellstart">Schnellstart</a> ·
  <a href="#architektur">Architektur</a> ·
  <a href="#struktur">Layout</a> ·
  <a href="#zitation">Zitation</a>
</p>

---

> **Kurz gesagt:** Gewichte bleiben fest. Pro Task **Propose → Probe → Compose** ein besseres Harness und falte Evidenz in eine Domain-**library**.

Ein **Harness** ist alles um ein Modell herum, damit es als Agent handelt —
Prompts, Tools, Memory, Skills, Scripts, Orchestrierung · [Architektur](#architektur).

**Harnessing** optimiert diese Hülle **ohne Modellgewichte anzufassen** · [Fine-Tuning](#warum-nicht-nur-fine-tuning) · [Nachweis](#nachweis).

**Sculpt** ist ein Go-Framework für **rekursives Agenten-Harnessing** in einer offenen Welt:
Agenten treffen Aufgaben, die beim Harness-Design nie gesehen wurden. Gewichte bleiben
fix; zwei verschachtelte Schleifen verbessern das Harness — dieselbe Methode wie
[Harness²](https://github.com/google-research/harness2)
([Paper](https://arxiv.org/abs/2610.14224)).

| Ebene · [Architektur](#architektur) | Was passiert |
|-------|--------------|
| **Aufgabe** | Kontrastives **Propose → Probe → Compose** auf derselben Aufgabe — **kein Wahrheitslabel-Feedback** im Improver · Offline-zuerst: `make check` · [Architektur](#architektur) · [Blindauswahl](docs/API_CONTRACT.md#blind-selection) |
| **Harnessing-Stufe** | Speichert adoptiertes Harness + evidenzgestützte Lessons in einer domainweisen **library** · Offline-zuerst: `make check` · [Library](docs/API_CONTRACT.md#library) |

### Top-Ergebnisse

Peaks & Δ: [Nachweis](#nachweis) · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md) · Scoring-Vertrag: [EVAL](docs/EVAL.md).

| Signal | Wert |
|--------|------|
| Offline-Selbst-Evolution (deterministisch) | **base 0% → refined 100% (+100 pt)** · 100/100 · [Nachweis](#nachweis) |
| Live-DeepSeek-Repair-Smoke | **100/100** unter demselben Δ-Vertrag · Offline-zuerst: `make check` · [Nachweis](#nachweis) |
| Forschungsspitzen (qualitativ) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · Offline-zuerst: `make check` · [EVAL](docs/EVAL.md) |

### Warum nicht nur Fine-Tuning?

Gewichte bleiben eingefroren — den Harness anpassen · [Nachweis](#nachweis) · [Library](docs/API_CONTRACT.md#library) · Methode: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

| Ansatz · [Nachweis](#nachweis) | Gewichte anfassen? | Kosten für neue Domain |
|--------|--------------------|------------------------|
| Fine-Tuning / RL | Ja | Hoch — Daten, GPUs, Neu-Deploy · Offline-zuerst: `make check` · [Nachweis](#nachweis) |
| Nur Prompts | Nein | Niedrig — spröde, kein Memory · Offline-zuerst: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt (Harnessing-Stufe)** | **Nein** | **Evidenz in Domain-Library wiederverwenden** · Offline-zuerst: `make check` · [Nachweis](#nachweis) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.de.md) |

Harnessing-Spalte offline: [Nachweis](#nachweis) · `make self-evolution` · `make check` · **+100 pt** ohne Gewichtsanpassung.

## Warum Sculpt

Vergleich: [Fine-Tuning](#warum-nicht-nur-fine-tuning) · Nachweis: [Nachweis](#nachweis) · `make self-evolution` · `make check` · `make help` · Bewertung: [EVAL](docs/EVAL.md) · Methode: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

| Fähigkeit · [Architektur](#architektur) | Warum es zählt |
|-----------|----------------|
| **Gewichte eingefroren** | Alle Gewinne kommen vom System *um* das Modell · Offline-zuerst: `make check` · [Fine-Tuning](#warum-nicht-nur-fine-tuning) |
| **Blinde Auswahl** | Der Improver sieht den Bewerter (Judge) nicht — kein GT-Leck · `core/selection` · Offline-zuerst: `make check` · [Struktur](#struktur) · [Blindauswahl](docs/API_CONTRACT.md#blind-selection) |
| **Go-nativ** | `BenchmarkAdapter`-Seams, Single-Binary-CLIs, Tests in Sekunden · Offline-zuerst: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [Schnellstart](#schnellstart) · [Struktur](#struktur) |
| **Zwei Rekursionsmodi** | Parallel (`agg`) exploriert · sequenziell (`seq`) vertieft · Offline-zuerst: `make check` · [Architektur](#parallel-exploriert--sequenziell-vertieft) · [FAQ](docs/FAQ.de.md#parallel-vs-sequential) |
| **Explizite Budgets** | `R=4k` Rollouts · `P=3k` Improver-Sitzungen · Offline-zuerst: `make check` · [FAQ](docs/FAQ.de.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **Bench-bereit** | JobBench · LAB · WorkBuddy-Bench · Offline-Demo · [Messreihen](#messreihen) · [EVAL](docs/EVAL.md) · [Nachweis](#nachweis) |
| **Offline-zuerst** | Beweist **+100 pt** ohne API-Keys (`make self-evolution` · `make check` · `make help`) · [FAQ](docs/FAQ.de.md) · [Nachweis](#nachweis) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) |

## Architektur

Verträge: [API](docs/API_CONTRACT.md) · Paketbaum: [Struktur](#struktur) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.de.md) · Ablauf: [End-to-end-Pipeline](#end-to-end-pipeline) · Methode: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

### End-to-end-Pipeline

Propose→Probe→Compose-Ablauf: [Architektur](#architektur) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · Verträge: [API](docs/API_CONTRACT.md) · Methoden-Map: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["Task-Ebene · PPC · R=4k / P=3k"]
    H0["Basis-Harness H₀"] --> EXE["Executor A"]
    EXE --> E0["Referenzausführung e⁰"]
    E0 --> PROP["Propose<br/>invariante + Domain-Edits"]
    PROP --> PROBE["Probe<br/>gleiche Task, kein Wahrheitslabel"]
    PROBE --> COMP["Compose<br/>Verhaltenskontraste"]
    COMP --> Hstar["Adoptiertes Harness H*"]
  end

  subgraph Level["Harnessing-Ebene · domain library"]
    Hstar --> REFL["Reflect + Erfahrung"]
    REFL --> LIB["Domain-Library R"]
    LIB -.->|"führt nächstes Propose"| PROP
  end

  Q["Task qₜ"] --> EXE
  Hstar --> OUT["Deliverable + summary.json"]
```

Budgets skalieren mit `--k`: **R=4k** Rollouts · **P=3k** Improver-Sitzungen ([API-Vertrag](docs/API_CONTRACT.md)) · offline prüfen mit `make self-evolution` · `make check` · [Nachweis](#nachweis).

### Parallel exploriert · sequenziell vertieft

Modi-FAQ: [parallel vs sequenziell](docs/FAQ.de.md#parallel-vs-sequential) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · Rezepte: [Experimente](#experimente) · Karte: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["Parallel · agg"]
    P1["K allgemein + K Domain"] --> P2["Gleiche Task proben"]
    P2 --> P3["Aus Kontrasten composen"]
  end
  subgraph Seq["Sequenziell · seq"]
    S1["PPC Schritt 1"] --> S2["PPC Schritt 2"]
    S2 --> S3["… bis K"]
  end
```

Schalter `--modes` · Namensräume `agg` / `seq` · Offline-zuerst: `make self-evolution` · `make check` · [FAQ · parallel vs sequenziell](docs/FAQ.de.md#parallel-vs-sequential) · [API-Vertrag](docs/API_CONTRACT.md).

### Paketkarte

Baum ↔ Verzeichnisse: [Struktur](#struktur) · Modul: [`go.mod`](go.mod) · Offline-zuerst: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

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

Siehe [Struktur](#struktur) · Modul [`go.mod`](go.mod) · Offline-zuerst `demo` (`make self-evolution` · `make check`) → SCH · PROP · LED · [Nachweis](#nachweis).

### Acht editierbare Komponenten

Am Methodenpaper ausgerichtet — die Oberfläche, die Sculpt liest, schreibt und validiert · [Architektur](#architektur) · [paper notes](docs/papers/README.md):

| Kontext (c1–c4) · [Architektur](#architektur) | Tool-Loop (c5–c6) | Orchestrierung (c7–c8) |
|---------|-----------|----------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · Offline-zuerst: `make check` · [Struktur](#struktur) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["Kontext · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["Tool-Loop · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["Orchestrierung · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

Umgesetzt unter `core/tree` — siehe [Struktur](#struktur) · Offline-zuerst: `make self-evolution` · `make check` · Methodenfläche c1–c8 · [EVAL](docs/EVAL.md) · Karte: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

## Inhalt

Dokumentation: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.de.md) · [FAQ EN](docs/FAQ.md) · [FAQ.fr](docs/FAQ.fr.md) · [FAQ.es](docs/FAQ.es.md) · [FAQ.ja](docs/FAQ.ja.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [Offline-zuerst](SUPPORT.md#offline-first) · `make self-evolution` · `make check`.

- [Warum nicht nur Fine-Tuning?](#warum-nicht-nur-fine-tuning)
- [Warum Sculpt](#warum-sculpt)
- [Architektur](#architektur)
- [Nachweis](#nachweis)
- [Stand](#stand)
- [Installation](#installation)
- [Schnellstart](#schnellstart)
- [Messreihen](#messreihen)
- [Experimente](#experimente)
- [Struktur](#struktur)
- [Internationalisierung](#internationalisierung)
- [Verwandtes](#verwandtes)
- [Zitation](#zitation)
- [Mitmachen](#mitmachen)
- [Mitwirken](#mitwirken)
- [Lizenz](#lizenz)
- [Haftungsausschluss](#haftungsausschluss)

## Nachweis

Offline reproduzieren: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.de.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [Offline-zuerst](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · Tabellen: [Messreihen](#messreihen).

Gleiche Evaluationsform wie Demo / Experiment-Guide der Forschung · [Nachweis](#nachweis) · [EVAL](docs/EVAL.md):

1. **Basis scheitert** — positiv-additives `scripts/summarize.py` lässt Credits fallen. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **Task-Level-PPC** — propose · probe · compose ohne `reference_answer.txt` zu lesen. · [Blindauswahl](docs/API_CONTRACT.md#blind-selection)
3. **Harnessing-Level** — adoptiertes Harness + Erfahrung landen in `library/` für die nächste Task. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| Stufe · [EVAL](docs/EVAL.md) | Offline-Vertrag |
|-------|-----------------|
| Basis-Harness | **0%** · Offline-zuerst: `make check` · [EVAL](docs/EVAL.md) |
| Nach einem PPC-Schritt | **100%** · Offline-zuerst: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · Offline-zuerst: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

Forschungsspitzen auf Live-Messreihen (qualitative Ziele, keine CI-Tore): WorkBuddy **+11.5**, JobBench **+4.5**, LAB partial **+11.8 pp** — siehe [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · Offline-zuerst](SUPPORT.md#offline-first) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

## Stand

Lokales Gate: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [Offline-zuerst](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · shipped: [CHANGELOG](CHANGELOG.md).

| Bereich · [Nachweis](#nachweis) | Zustand |
|---------|---------|
| Offline-Demo + Propose–Probe–Compose | ✅ Bereit · [Nachweis](#nachweis) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ Bereit · Offline-zuerst: `make check` · [Struktur](#struktur) |
| Resume / Selection-Fehler / rejudge-merge | ✅ Getestet · Offline-zuerst: `make check` · [API-Vertrag](docs/API_CONTRACT.md#resume) |
| Selbst-Evolution-Eval (`make self-evolution` · `make check` · `TestSelfEvolution*`) | ✅ Offline **+100 pt** · [Nachweis](#nachweis) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Live-DeepSeek-Repair-Smoke | ✅ **100/100** · Offline-zuerst: `make check` · [Nachweis](#nachweis) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ Bereit · Offline-zuerst: `make check` · [Schnellstart](#schnellstart) |
| JobBench- / LAB- / WorkBuddy-Adapter | ✅ Angebunden · nach Offline: `make check` · [Messreihen](#messreihen) |
| Live Execute via OpenCode / Codex | ⏳ Braucht Checkouts + Credentials · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| Lokale CI (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ Bereit · Offline-zuerst: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.de.md) |
| Dependabot (gomod / Actions / Sicherheitsupdates) | ✅ Aktiv · Offline-zuerst: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ Bereit · [Zitation](#zitation) |
| Mehrsprachige READMEs + FAQ | ✅ 8 Sprachen · FAQ-Kurz ×8 · Offline-zuerst: `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ Offline-zuerst: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| Architektur-Mermaid (×4) | ✅ PPC · modes · packages · c1–c8 · Offline-zuerst: `make check` · [Architektur](#architektur) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · Offline-zuerst: `make check` |
| Discussions · Sicherheitsrichtlinie | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Offline-zuerst: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ Wartet auf Token-`workflow`-Scope · Offline-zuerst: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · Lokal: `make ci-local` |

## Installation

Vollständige Anleitung: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.de.md) · [`--dry-run`/`--seed`](docs/FAQ.de.md) · [FAQ EN](docs/FAQ.md) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · Ziele: `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# optional: CLIs nach GOPATH/bin installieren
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**Voraussetzungen**

- Go **1.22+**
- Python **3.x** auf `PATH` (Demo materialisiert `scripts/summarize.py` **im Harness jedes Runs**, nicht im Repo-Root · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy))
- Optionaler Live-Pfad: OpenCode oder Codex, Datasets, `SCULPT_*` / Anbieter-Keys · [SETUP](docs/SETUP.md)

Siehe [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.de.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [Offline-zuerst](SUPPORT.md#offline-first) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order). Kopiere [`.env.example`](.env.example) → `.env` — niemals Secrets committen.

## Schnellstart

Pfad ohne Keys: `make self-evolution` · `make check` · `make help` · [Nachweis](#nachweis) · [Offline-zuerst](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.de.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · live: [SETUP](docs/SETUP.md).

```bash
# Deterministisches Propose–Probe–Compose (Offline-zuerst; Standard --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# Task-Stream vorschauen
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# Selbst-Evolution scoren: refined + bases → Δ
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

### CLI-Karte

| Befehl · [SETUP](docs/SETUP.md) | Rolle |
|--------|-------|
| `sculpt-demo` | Offline Propose–Probe–Compose · [Nachweis](#nachweis) |
| `sculpt` | Bench- / Live-Runner · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | Refined + Bases bewerten · Offline-zuerst: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Δ-Report ausgeben · Offline-zuerst: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | Preflight · Offline-bereit: `make check` · [SETUP](docs/SETUP.md) |

Jeder CLI unterstützt `--help` für Flags und Resume-Semantik · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

Komfort-Targets (GNU Make): `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [Lokale CI](scripts/README.md) · [Nachweis](#nachweis).

Pfad ohne Keys: `make self-evolution` · `make check` · [Nachweis](#nachweis) · [SUPPORT · Offline-zuerst](SUPPORT.md#offline-first) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

## Messreihen

Bewertung + Δ: [EVAL](docs/EVAL.md) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · Live-Setup: [SETUP](docs/SETUP.md) · Peaks: [Nachweis](#nachweis) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

| Messreihe · [EVAL](docs/EVAL.md) | Alias | Fokus |
|-----------|-------|-------|
| Offline-Demo | `demo` | Deterministisches Ledger / PPC · `make self-evolution` · `make check` · [Nachweis](#nachweis) · [Offline-zuerst](SUPPORT.md#offline-first) |
| JobBench | `jb` | Professionelle Arbeit · nach Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | Juristische Arbeit · nach Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · nach Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| Schalter · [SETUP](docs/SETUP.md) | Bedeutung |
|------|-----------|
| `--k K` | Rekursionsbudget (`R=4k` Rollouts, `P=3k` Improver-Sitzungen) · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | Namensräume `agg` / `seq` · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md) · [Architektur](#architektur) |
| `--substrate oc \| cx` | OpenCode oder Codex · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | Domains einschränken · Offline-zuerst: `make self-evolution` · `make check` · [Architektur](#architektur) |
| `--max-tasks N` | Cap pro Domain · Offline-zuerst: `make self-evolution` · `make check` · [Architektur](#architektur) |
| `--dry-run` | Nur Stream-Vorschau · Offline-zuerst: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.de.md) |

Judge und Report müssen denselben Bench, Substrate, `--k`, Modes und Seed wiederverwenden · Offline-zuerst: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## Experimente

Modi-FAQ: [parallel vs sequenziell](docs/FAQ.de.md#parallel-vs-sequential) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · [Architektur](#architektur) · Diagramm: [Parallel exploriert](#parallel-exploriert--sequenziell-vertieft) · [papers](docs/papers/README.md#sculpt--harness²).

| Option · [Architektur](#architektur) | Verhalten |
|--------|-----------|
| `--k 1` | Ein Propose–Probe–Compose-Schritt · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | Breitere Kandidatenpools, dann Compose · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md) · [Architektur](#architektur) |
| `--k K --modes sequential` | Tiefer über `K` aufeinanderfolgende Schritte · Offline-zuerst: `make self-evolution` · `make check` · [FAQ](docs/FAQ.de.md) · [Architektur](#architektur) |
| `--substrate cx` | Codex statt OpenCode · nach Offline: `make check` · [SETUP](docs/SETUP.md) |

Diagramm + FAQ: [Architektur · Modi](#parallel-exploriert--sequenziell-vertieft) · [parallel vs sequenziell](docs/FAQ.de.md#parallel-vs-sequential).

| Env · [API](docs/API_CONTRACT.md#env) | Rolle |
|-----|-------|
| `SCULPT_PHASE_WIDTH` | Propose/Rollout-Parallelität (Standard `2`) · nach Offline: `make check` · [API-Vertrag](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Transport-Retries (Standard `2`) · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | Improver-Modell-ID (Provider-Präfix für OpenCode) · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | Solver-Modell für Live-Execute · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Live-Judge-Modell-ID · nach Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | Überschreibt Runs-Root · Offline-zuerst: `make self-evolution` · `make check` · [API-Vertrag](docs/API_CONTRACT.md#env) |

Volle Liste + Anbieter-Keys: [docs/SETUP.md](docs/SETUP.md) · Vorlage [`.env.example`](.env.example). Live-Schlüssel erst nach `make self-evolution` · `make check` · [Offline-zuerst](SUPPORT.md#offline-first).

Denselben Befehl wiederholen zum **Fortsetzen** ([API-Vertrag](docs/API_CONTRACT.md#resume)). Bei Modell- oder Task-Änderungen neue Ausgabe-Root nutzen · [Env](docs/API_CONTRACT.md#env).

## Struktur

Modulwurzel: [go.mod](go.mod) · Verträge: [API](docs/API_CONTRACT.md) · Baum: [Paketkarte](#paketkarte) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.de.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

| Pfad · [Architektur](#architektur) | Rolle |
|------|-------|
| `core/tree` | c1–c8 Harness-Oberfläche · Offline-zuerst: `make self-evolution` · `make check` · [Architektur](#architektur) |
| `core/spec` | BenchSpec + Adapter-Seam · Offline-zuerst: `make self-evolution` · `make check` · [Messreihen](#messreihen) |
| `core/ledger` | `R=4k` / `P=3k`-Identität · Offline-zuerst: `make self-evolution` · `make check` · [API-Vertrag](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | Paralleles + sequenzielles PPC · Offline-zuerst: `make self-evolution` · `make check` · [Architektur](#architektur) |
| `core/selection` | Blinde Wahl + Reflexion · Offline-zuerst: `make self-evolution` · `make check` · [API-Vertrag](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | Namensräume · Streams · Domänen · Offline-zuerst: `make self-evolution` · `make check` · [Architektur](#architektur) |
| `core/library` | Domainweiser Erfahrungs-Store · Offline-zuerst: `make self-evolution` · `make check` · [API-Vertrag](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | Punktzahlen und Δ · Offline-zuerst: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | Deterministischer Adapter / Proposer · Offline-zuerst (`make self-evolution` · `make check`) · [Nachweis](#nachweis) |
| `runs/` | Lokale Ausgabe-Roots (gitignored — nie committen) · Offline-zuerst: `make self-evolution` · `make check` · [API-Vertrag](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | Anbieter-Keys + `SCULPT_*`-Vorlage (kopieren → `.env`) · nach Offline: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · nach Offline: `make check` · [Messreihen](#messreihen) |
| `substrate` | OpenCode- / Codex-Oberflächen (live; nach `make self-evolution` · `make check`) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLIs (Standard `--bench demo` = Offline-zuerst; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · Offline-zuerst: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · Offline-zuerst: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · Offline-zuerst: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | Lokale CI (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · Offline-zuerst: `make check` |
| Community-Meta | Offline-zuerst: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub „Cite this repository“ · Offline-zuerst: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Issue-/PR-Vorlagen · CODEOWNERS · Dependabot · Offline-zuerst: `make check` |
| [`docs/`](docs/README.md) | Setup · Eval · [FAQ.de](docs/FAQ.de.md) · FAQ EN · Roadmap · Releasing · i18n · Paper-Notes · Offline-zuerst: `make check` |

## Internationalisierung

Locales und Übersetzungsregeln: [docs/i18n](docs/i18n/README.md) · [Glossar](docs/i18n/glossary.md) · FAQ stubs ×8 · Offline-zuerst: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order) · Abdeckung: [Stand](#stand).

| Locale · [i18n](docs/i18n/README.md) | Einstieg |
|--------|----------|
| English | Offline-zuerst: `make check` · [README.md](README.md) |
| 简体中文 | Offline-zuerst: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | Offline-zuerst: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | Offline-zuerst: `make check` · [README.ko.md](README.ko.md) |
| Español | Offline-zuerst: `make check` · [README.es.md](README.es.md) |
| Français | Offline-zuerst: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | Offline-zuerst: `make check` · [README.de.md](README.de.md) |
| Português (BR) | Offline-zuerst: `make check` · [README.pt-BR.md](README.pt-BR.md) |

Guide: [docs/i18n/README.md](docs/i18n/README.md) · Glossar: [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**Regel:** Befehle, Pfade, Flags und `SCULPT_*`-Namen nicht übersetzen · [i18n](docs/i18n/README.md).
Der Stand führt dies als **Mehrsprachige READMEs · 8 Sprachen** · **Architektur-Mermaid (×4)** · Offline-zuerst (`make self-evolution` · `make check`) · [Stand](#stand) · [Architektur](#architektur) · [Nachweis](#nachweis).

## Verwandtes

Methode: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · Notizen: [docs/papers](docs/papers/README.md) · Lesereihenfolge: [empfohlene Reihenfolge](docs/papers/README.md#suggested-reading-order) · Docs: [docs/README.md](docs/README.md) · Plan: [ROADMAP](docs/ROADMAP.md).

- Offline-zuerst: [SUPPORT · Offline-zuerst](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.de.md#where-are-the-method-paper-notes) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order)
- Methoden-Forschung: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- Dokumentation: [Docs-Index](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [API-Vertrag](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.de.md) · [FAQ EN](docs/FAQ.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Maintainer](MAINTAINERS.md) · [Lokale CI](scripts/README.md)

## Zitation

Maschinenlesbar: [CITATION.cff](CITATION.cff) · Offline-zuerst: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.de.md#how-do-i-cite-sculpt--harness) · Notizen: [docs/papers](docs/papers/README.md) · Lesereihenfolge: [empfohlene Reihenfolge](docs/papers/README.md#suggested-reading-order) · Tags: [RELEASING](docs/RELEASING.md).

Paper-Notes: [English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md).
GitHub „Cite this repository“ nutzt [CITATION.cff](CITATION.cff).

Wenn du die rekursive Harnessing-Methode nutzt, zitiere bitte die Originalarbeit ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)):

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

## Mitmachen

Support-Wege: [SUPPORT.md](SUPPORT.md) · Offline-zuerst: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.de.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Maintainer: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

Wenn Sculpt deinem Agent-Stack hilft, [⭐ gib dem Repo einen Stern](https://github.com/linuslin-cto/Sculpt) öffne ein [Issue](https://github.com/linuslin-cto/Sculpt/issues) für Bugs/Ideen oder eine [Discussion](https://github.com/linuslin-cto/Sculpt/discussions) für Fragen ([SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [Offline-zuerst](SUPPORT.md#offline-first)). Übersetzungen: [docs/i18n](docs/i18n/README.md). Maintainer: [MAINTAINERS.md](MAINTAINERS.md). Sicherheit: [SECURITY.md](SECURITY.md) (private Advisories — keine öffentlichen Issues).

## Mitwirken

Vor einem PR: `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.de.md) · Leitfaden: [CONTRIBUTING.md](CONTRIBUTING.md) · Vulns: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

Siehe [CONTRIBUTING.md](CONTRIBUTING.md). Übersetzungen: [docs/i18n/README.md](docs/i18n/README.md).
Erste Stunde: `make self-evolution` · `make check` · `make help` · [Offline-zuerst](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order). Vor dem PR: `make ci-local` (oder `scripts/ci-local.sh` / `.ps1`; siehe `make help`).

## Lizenz

Bedingungen: [LICENSE](LICENSE) · Drittanbieter: [NOTICE](NOTICE) · Offline-zuerst: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · Methodnotiz: [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — siehe [LICENSE](LICENSE) · [NOTICE](NOTICE). Offline-zuerst: `make check` · [FAQ](docs/FAQ.de.md).

Upstream-Methode, Benches und Third-Party-Runner behalten eigene Lizenzen · [NOTICE](NOTICE) · [Verwandtes](#verwandtes).
Der [harness2](https://github.com/google-research/harness2)-Forschungsbaum wird **nicht** als Sculpt-Produktfläche redistribuiert · [Verwandtes](#verwandtes) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## Haftungsausschluss

Sculpt ist ein unabhängiges Open-Source-Projekt, inspiriert von veröffentlichter Forschung · Offline-zuerst: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.de.md) · [Verwandtes](#verwandtes) · [Zitation](#zitation) · [papers](docs/papers/README.md#sculpt--harness²) · [Lesereihenfolge](docs/papers/README.md#suggested-reading-order).
Es ist **kein** offizielles Google-Produkt und nicht mit Google Research affiliert · [Zitation](#zitation).
Siehe [NOTICE](NOTICE) und [LICENSE](LICENSE) (`Apache-2.0`).
