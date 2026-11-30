<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-Harnessing%20r%C3%A9cursif%20d%27agents-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>Sculptez le harness. Gelez les poids.</b> · <a href="#pourquoi-pas-seulement-du-fine-tuning-">fine-tuning</a><br/>
  Un framework Go de <i>harnessing récursif d'agents</i> — affine le système autour du modèle, puis mémorise ce qui a marché. Offline <b>+100 pt</b> sans clé API · <a href="#preuve">Preuve</a>.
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20langues-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="CI locale" /></a>
  <a href="#architecture"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Architecture Mermaid" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#preuve"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#preuve"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#preuve"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#preuve"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#preuve"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#preuve"><b>boucle offline · zéro clé API</b></a>
</p>

<p align="center">
  <a href="#preuve">Preuve</a> ·
  <a href="#état">État</a> ·
  <a href="#installation">Installation</a> ·
  <a href="#démarrage-rapide">Démarrage rapide</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#structure">Layout</a> ·
  <a href="#citation">Citation</a>
</p>

---

> **En une ligne :** poids fixes. À chaque tâche, **Propose → Probe → Compose** un meilleur harness, puis pliez l'évidence dans une **library** de domaine.

Un **harness** est tout ce qui entoure un modèle pour qu'il agisse comme agent —
prompts, outils, mémoire, skills, scripts, orchestration · [Architecture](#architecture).

Le **harnessing** optimise cette enveloppe **sans toucher aux poids du modèle** · [fine-tuning](#pourquoi-pas-seulement-du-fine-tuning-) · [Preuve](#preuve).

**Sculpt** est un framework Go de **harnessing récursif d'agents** en monde ouvert :
les agents rencontrent des tâches jamais vues à la conception du harness. Les poids restent
fixes ; deux boucles imbriquées améliorent le harness — la même méthode que
[Harness²](https://github.com/google-research/harness2)
([paper](https://arxiv.org/abs/2610.14224)).

| Niveau · [Architecture](#architecture) | Ce qui se passe |
|--------|-----------------|
| **Tâche** | **Propose → Probe → Compose** contrastif sur la *même* tâche — **sans feedback de vérité terrain** dans l'improver · Offline d'abord : `make check` · [Architecture](#architecture) · [sélection aveugle](docs/API_CONTRACT.md#blind-selection) |
| **Niveau harness** | Persiste le harness adopté + leçons étayées dans une **library** par domaine · Offline d'abord : `make check` · [Library](docs/API_CONTRACT.md#library) |

### Résultats phares

Pics et Δ : [Preuve](#preuve) · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md) · contrat de scoring : [EVAL](docs/EVAL.md).

| Signal | Valeur |
|--------|--------|
| Auto-évolution offline (déterministe) | **base 0% → refined 100% (+100 pt)** · 100/100 · [Preuve](#preuve) |
| Smoke Live DeepSeek | **100/100** sur le même contrat Δ · Offline d'abord : `make check` · [Preuve](#preuve) |
| Pics du paper (qualitatifs) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · Offline d'abord : `make check` · [EVAL](docs/EVAL.md) |

### Pourquoi pas seulement du fine-tuning ?

Poids figés — adapter le harness · [Preuve](#preuve) · [Library](docs/API_CONTRACT.md#library) · méthode : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

| Approche · [Preuve](#preuve) | Touche les poids ? | Coût d'adapter un nouveau domaine |
|----------|--------------------|------------------------------------|
| Fine-tuning / RL | Oui | Élevé — données, GPUs, redéploiement · Offline d'abord : `make check` · [Preuve](#preuve) |
| Prompts seuls | Non | Faible — fragile, sans mémoire · Offline d'abord : `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt (niveau harness)** | **Non** | **Recycle l'évidence dans une library de domaine** · Offline d'abord : `make check` · [Preuve](#preuve) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.fr.md) |

Colonne harnessing, offline : [Preuve](#preuve) · `make self-evolution` · `make check` · **+100 pt** sans toucher les poids.

## Pourquoi Sculpt

Comparer : [fine-tuning](#pourquoi-pas-seulement-du-fine-tuning-) · preuve : [Preuve](#preuve) · `make self-evolution` · `make check` · `make help` · notation : [EVAL](docs/EVAL.md) · méthode : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

| Capacité · [Architecture](#architecture) | Pourquoi ça compte |
|----------|--------------------|
| **Poids gelés** | Tous les gains viennent du système *autour* du modèle · Offline d'abord : `make check` · [fine-tuning](#pourquoi-pas-seulement-du-fine-tuning-) |
| **Sélection aveugle** | L'improver (améliorateur) ne voit pas le juge — pas de fuite de vérité terrain · `core/selection` · Offline d'abord : `make check` · [Structure](#structure) · [sélection aveugle](docs/API_CONTRACT.md#blind-selection) |
| **Natif Go** | Seams `BenchmarkAdapter`, CLIs mono-binaire, tests en secondes · Offline d'abord : `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [Démarrage rapide](#démarrage-rapide) · [Structure](#structure) |
| **Deux modes de récursion** | Parallèle (`agg`) explore · séquentiel (`seq`) approfondit · Offline d'abord : `make check` · [Architecture](#le-parallèle-explore--le-séquentiel-approfondit) · [FAQ](docs/FAQ.fr.md#parallel-vs-sequential) |
| **Budgets explicites** | `R=4k` rollouts · `P=3k` sessions de l'improver · Offline d'abord : `make check` · [FAQ](docs/FAQ.fr.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **Prêt pour les bancs** | JobBench · LAB · WorkBuddy-Bench · demo offline · [Bancs](#bancs) · [EVAL](docs/EVAL.md) · [Preuve](#preuve) |
| **Offline d'abord** | Prouve **+100 pt** sans clé API (`make self-evolution` · `make check` · `make help`) · [FAQ](docs/FAQ.fr.md) · [Preuve](#preuve) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) |

## Architecture

Contrats : [API](docs/API_CONTRACT.md) · arbre : [Structure](#structure) · Offline d'abord : `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md) · flux : [Pipeline de bout en bout](#pipeline-de-bout-en-bout) · méthode : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

### Pipeline de bout en bout

Flux Propose→Probe→Compose : [Architecture](#architecture) · Offline d'abord : `make self-evolution` · `make check` · `make help` · contrats : [API](docs/API_CONTRACT.md) · carte méthode : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["Niveau tâche · PPC · R=4k / P=3k"]
    H0["Harness de base H₀"] --> EXE["Exécuteur A"]
    EXE --> E0["Exécution de référence e⁰"]
    E0 --> PROP["Propose<br/>édits invariants + domaine"]
    PROP --> PROBE["Probe<br/>même tâche, sans vérité terrain"]
    PROBE --> COMP["Compose<br/>contrastes comportementaux"]
    COMP --> Hstar["Harness adopté H*"]
  end

  subgraph Level["Niveau harnessing · domain library"]
    Hstar --> REFL["Reflect + expérience"]
    REFL --> LIB["Library de domaine R"]
    LIB -.->|"guide le prochain Propose"| PROP
  end

  Q["Tâche qₜ"] --> EXE
  Hstar --> OUT["Livrable + summary.json"]
```

Les budgets suivent `--k` : **R=4k** rollouts · **P=3k** sessions de l'improver ([contrat API](docs/API_CONTRACT.md)) · vérifier hors ligne avec `make self-evolution` · `make check` · [Preuve](#preuve).

### Le parallèle explore · le séquentiel approfondit

FAQ modes : [parallèle vs séquentiel](docs/FAQ.fr.md#parallel-vs-sequential) · Offline d'abord : `make self-evolution` · `make check` · `make help` · recettes : [Expériences](#expériences) · carte : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["Parallèle · agg"]
    P1["K généraux + K domaine"] --> P2["Sonder même tâche"]
    P2 --> P3["Composer depuis contrastes"]
  end
  subgraph Seq["Séquentiel · seq"]
    S1["PPC pas 1"] --> S2["PPC pas 2"]
    S2 --> S3["… jusqu'à K"]
  end
```

Option `--modes` · espaces de noms `agg` / `seq` · Offline d'abord : `make self-evolution` · `make check` · [FAQ · parallèle vs séquentiel](docs/FAQ.fr.md#parallel-vs-sequential) · [Contrat API](docs/API_CONTRACT.md).

### Carte des packages

Arbre ↔ dossiers : [Structure](#structure) · module : [`go.mod`](go.mod) · Offline d'abord: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  CLI["cmd/sculpt*"] --> SCu["core/schedule"]
  SCu --> REC["core/recursion"]
  REC --> PROP["core/proposer"]
  REC --> SEL["core/selection"]
  REC --> TREE["core/tree"]
  REC --> LED["core/ledger"]
  SCu --> LIB["core/library"]
  CLI --> JUD["core/judge + eval + report"]
  SCu --> BENCu["benchmarks/*"]
  BENCu --> SUB["substrate<br/>OpenCode / Codex"]
  DEMO["demo"] --> SCu
  DEMO --> PROP
  DEMO --> LED
```

Voir [Structure](#structure) · module [`go.mod`](go.mod) · Offline d'abord `demo` (`make self-evolution` · `make check`) → SCu · PROP · LED · [Preuve](#preuve).

### uuit composants éditables

Alignés sur le paper — la surface que Sculpt lit, écrit et valide · [Architecture](#architecture) · [paper notes](docs/papers/README.md) :

| Contexte (c1–c4) · [Architecture](#architecture) | Boucle d'outils (c5–c6) | Orchestration (c7–c8) |
|----------|-----------------|---------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · Offline d'abord : `make check` · [Structure](#structure) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["Contexte · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["Boucle d'outils · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["Orchestration · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

Implémenté sous `core/tree` — voir [Structure](#structure) · Offline d'abord : `make self-evolution` · `make check` · surface méthode c1–c8 · [EVAL](docs/EVAL.md) · carte : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

## Sommaire

Hub docs : [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.fr.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [Offline d'abord](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help`.

- [Pourquoi pas seulement du fine-tuning ?](#pourquoi-pas-seulement-du-fine-tuning-)
- [Pourquoi Sculpt](#pourquoi-sculpt)
- [Architecture](#architecture)
- [Preuve](#preuve)
- [État](#état)
- [Installation](#installation)
- [Démarrage rapide](#démarrage-rapide)
- [Bancs](#bancs)
- [Expériences](#expériences)
- [Structure](#structure)
- [Internationalisation](#internationalisation)
- [Liens](#liens)
- [Citation](#citation)
- [Communauté](#communauté)
- [Contribuer](#contribuer)
- [Licence](#licence)
- [Avertissement](#avertissement)

## Preuve

Reproduire offline : `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.fr.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [Offline d'abord](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · tableaux : [Bancs](#bancs).

Même forme d'évaluation que le demo / guide d'expériences de la recherche · [Preuve](#preuve) · [EVAL](docs/EVAL.md) :

1. **La base échoue** — `scripts/summarize.py` additif positif omet les crédits. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **PPC niveau tâche** — propose · probe · compose sans lire `reference_answer.txt`. · [sélection aveugle](docs/API_CONTRACT.md#blind-selection)
3. **Niveau harnessing** — harness adopté + expérience atterrissent dans `library/` pour la suite. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| Étape · [EVAL](docs/EVAL.md) | Contrat offline |
|-------|-----------------|
| Harness de base | **0%** · Offline d'abord : `make check` · [EVAL](docs/EVAL.md) |
| Après un pas PPC | **100%** · Offline d'abord : `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · Offline d'abord : `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

Pics du paper sur bancs live (cibles qualitatives, pas des portes CI) : WorkBuddy **+11.5**, JobBench **+4.5**, LAB partial **+11.8 pp** — voir [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · Offline d'abord](SUPPORT.md#offline-first) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

## État

Porte locale : `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [Offline d'abord](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · livré : [CHANGELOG](CHANGELOG.md).

| Domaine · [Preuve](#preuve) | État |
|---------|------|
| Demo offline + Propose–Probe–Compose | ✅ Prêt · [Preuve](#preuve) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ Prêt · Offline d'abord : `make check` · [Structure](#structure) |
| Resume / échec de sélection / rejudge-merge | ✅ Testé · Offline d'abord : `make check` · [contrat API](docs/API_CONTRACT.md#resume) |
| Eval d'auto-évolution (`make self-evolution` · `make check` · `TestSelfEvolution*`) | ✅ Offline **+100 pt** · [Preuve](#preuve) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Smoke Live DeepSeek | ✅ **100/100** · Offline d'abord : `make check` · [Preuve](#preuve) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ Prêt · Offline d'abord : `make check` · [Démarrage rapide](#démarrage-rapide) |
| Adapters JobBench / LAB / WorkBuddy | ✅ Branché · après Offline : `make check` · [Bancs](#bancs) |
| Live Execute via OpenCode / Codex | ⏳ Checkouts + credentials requis · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| CI local (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ Prêt · Offline d'abord : `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.fr.md) |
| Dependabot (gomod / Actions / mises à jour de sécurité) | ✅ Actif · Offline d'abord : `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ Prêt · [Citation](#citation) |
| READMEs multilingues + FAQ | ✅ 8 langues · FAQ apercu ×8 · Offline d'abord : `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ Offline d'abord : `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| Mermaid d'architecture (×4) | ✅ PPC · modes · packages · c1–c8 · Offline d'abord : `make check` · [Architecture](#architecture) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · Offline d'abord : `make check` |
| Discussions · politique de sécurité | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Offline d'abord : `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ En attente du scope `workflow` du token · Offline d'abord : `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · Local : `make ci-local` |

## Installation

Guide complet : [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.fr.md) · [`--dry-run`/`--seed`](docs/FAQ.fr.md) · [FAQ EN](docs/FAQ.md) · Offline d'abord : `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · cibles : `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# optionnel : installer les CLIs dans GOPATu/bin
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**Prérequis**

- Go **1.22+**
- Python **3.x** sur `PATu` (le demo matérialise `scripts/summarize.py` **dans le harness de chaque run**, pas à la racine du dépôt · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy))
- Chemin live optionnel : OpenCode ou Codex, datasets, `SCULPT_*` / clés fournisseur · [SETUP](docs/SETUP.md)

Voir [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.fr.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [Offline d'abord](SUPPORT.md#offline-first) · [ordre de lecture](docs/papers/README.md#suggested-reading-order). Copiez [`.env.example`](.env.example) → `.env` — ne committez jamais de secrets.

## Démarrage rapide

Chemin zéro clé : `make self-evolution` · `make check` · `make help` · [Preuve](#preuve) · [Offline d'abord](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.fr.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · live : [SETUP](docs/SETUP.md).

```bash
# Propose–Probe–Compose déterministe (Offline d'abord; défaut --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# Aperçu du flux de tâches
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# Scorer l'auto-évolution : refined + bases → Δ
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --modes parallel
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

Préflight :

```bash
go run ./cmd/sculpt-check --bench demo --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
# or: make check   # demo bench
```

### Carte CLI

| Commande · [SETUP](docs/SETUP.md) | Rôle |
|----------|------|
| `sculpt-demo` | Propose–Probe–Compose offline · [Preuve](#preuve) |
| `sculpt` | Runner bench / live · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | Scorer refined + bases · Offline d'abord : `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Émettre le rapport Δ · Offline d'abord : `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | Préflight · prêt offline : `make check` · [SETUP](docs/SETUP.md) |

Chaque CLI accepte `--help` pour les flags et la sémantique de reprise · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

Cibles pratiques (GNU Make) : `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [CI locale](scripts/README.md) · [Preuve](#preuve).

Chemin sans clé : `make self-evolution` · `make check` · [Preuve](#preuve) · [SUPPORT · Offline d'abord](SUPPORT.md#offline-first) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

## Bancs

Score + Δ : [EVAL](docs/EVAL.md) · Offline d'abord : `make self-evolution` · `make check` · `make help` · installation live : [SETUP](docs/SETUP.md) · pics : [Preuve](#preuve) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

| Banc · [EVAL](docs/EVAL.md) | Alias | Cible |
|-----------|-------|-------|
| Demo offline | `demo` | Ledger / PPC déterministe · `make self-evolution` · `make check` · [Preuve](#preuve) · [Offline d'abord](SUPPORT.md#offline-first) |
| JobBench | `jb` | Travail professionnel · après Offline : `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | Travail juridique · après Offline : `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · après Offline : `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| Option · [SETUP](docs/SETUP.md) | Signification |
|------|---------------|
| `--k K` | Budget de récursion (`R=4k` rollouts, `P=3k` sessions de l'improver) · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | Espaces de noms `agg` / `seq` · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md) · [Architecture](#architecture) |
| `--substrate oc \| cx` | OpenCode ou Codex · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | Restreindre les domaines · Offline d'abord : `make self-evolution` · `make check` · [Architecture](#architecture) |
| `--max-tasks N` | Plafond par domaine · Offline d'abord : `make self-evolution` · `make check` · [Architecture](#architecture) |
| `--dry-run` | Aperçu du flux uniquement · Offline d'abord : `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.fr.md) |

Judge et report doivent réutiliser le même bench, substrate, `--k`, modes et seed · Offline d'abord : `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## Expériences

FAQ modes : [parallèle vs séquentiel](docs/FAQ.fr.md#parallel-vs-sequential) · Offline d'abord : `make self-evolution` · `make check` · `make help` · [Architecture](#architecture) · schéma : [Le parallèle explore](#le-parallèle-explore--le-séquentiel-approfondit) · [papers](docs/papers/README.md#sculpt--harness²).

| Option · [Architecture](#architecture) | Comportement |
|--------|--------------|
| `--k 1` | Un pas Propose–Probe–Compose · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | Explore des pools plus larges, puis compose · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md) · [Architecture](#architecture) |
| `--k K --modes sequential` | Affine plus profondément sur `K` pas successifs · Offline d'abord : `make self-evolution` · `make check` · [FAQ](docs/FAQ.fr.md) · [Architecture](#architecture) |
| `--substrate cx` | Codex à la place d'OpenCode · après Offline : `make check` · [SETUP](docs/SETUP.md) |

Diagramme + FAQ : [Architecture · modes](#le-parallèle-explore--le-séquentiel-approfondit) · [parallèle vs séquentiel](docs/FAQ.fr.md#parallel-vs-sequential).

| Env · [API](docs/API_CONTRACT.md#env) | Rôle |
|-----|------|
| `SCULPT_PuASE_WIDTu` | Concurrence Propose/rollout (défaut `2`) · après Offline : `make check` · [contrat API](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Tentatives de transport (défaut `2`) · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | Id modèle improver (préfixe provider pour OpenCode) · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | Modèle solver pour l'execute live · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Id modèle judge live · après Offline : `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | Remplace la racine des runs · Offline d'abord : `make self-evolution` · `make check` · [contrat API](docs/API_CONTRACT.md#env) |

Liste complète et clés fournisseur : [docs/SETUP.md](docs/SETUP.md) · modèle [`.env.example`](.env.example). Clés live seulement après `make self-evolution` · `make check` · [Offline d'abord](SUPPORT.md#offline-first).

Répétez la même commande pour **reprendre** ([contrat API](docs/API_CONTRACT.md#resume)). Utilisez une nouvelle racine de sortie si vous changez modèles ou sélection de tâches · [Env](docs/API_CONTRACT.md#env).

## Structure

Racine du module : [go.mod](go.mod) · contrats : [API](docs/API_CONTRACT.md) · arbre : [Carte des packages](#carte-des-packages) · Offline d'abord : `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

| Chemin · [Architecture](#architecture) | Rôle |
|--------|------|
| `core/tree` | Surface harness c1–c8 · Offline d'abord : `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/spec` | BenchSpec + seam adapter · Offline d'abord : `make self-evolution` · `make check` · [Bancs](#bancs) |
| `core/ledger` | Identité `R=4k` / `P=3k` · Offline d'abord : `make self-evolution` · `make check` · [contrat API](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | PPC parallèle + séquentielle · Offline d'abord : `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/selection` | Choix aveugle + réflexion · Offline d'abord : `make self-evolution` · `make check` · [contrat API](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | Espaces de noms · flux · domaines · Offline d'abord : `make self-evolution` · `make check` · [Architecture](#architecture) |
| `core/library` | Magasin d'expérience par domaine · Offline d'abord : `make self-evolution` · `make check` · [contrat API](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | Notes et Δ · Offline d'abord : `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | Adapter / proposer déterministe · Offline d'abord (`make self-evolution` · `make check`) · [Preuve](#preuve) |
| `runs/` | Racines de sortie locales (gitignored — jamais commit) · Offline d'abord : `make self-evolution` · `make check` · [contrat API](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | Clés fournisseur + modèle `SCULPT_*` (copier → `.env`) · après Offline : `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · après Offline : `make check` · [Bancs](#bancs) |
| `substrate` | Surfaces OpenCode / Codex (live; après `make self-evolution` · `make check`) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLIs (défaut `--bench demo` = Offline d'abord; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · Offline d'abord : `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · Offline d'abord : `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · Offline d'abord : `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | CI local (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · Offline d'abord : `make check` |
| Méta communauté | Offline d'abord : `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub « Cite this repository » · Offline d'abord : `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Modèles Issue / PR · CODEOWNERS · Dependabot · Offline d'abord : `make check` |
| [`docs/`](docs/README.md) | Setup · eval · [FAQ.fr](docs/FAQ.fr.md) · FAQ EN · roadmap · releasing · i18n · notes paper · Offline d'abord : `make check` |

## Internationalisation

Locales et règles de traduction : [docs/i18n](docs/i18n/README.md) · [glossaire](docs/i18n/glossary.md) · FAQ stubs ×8 · Offline d'abord : [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order) · couverture : [État](#état).

| Locale · [i18n](docs/i18n/README.md) | Entrée |
|--------|--------|
| English | Offline d'abord : `make check` · [README.md](README.md) |
| 简体中文 | Offline d'abord : `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | Offline d'abord : `make check` · [README.ja.md](README.ja.md) |
| 한국어 | Offline d'abord : `make check` · [README.ko.md](README.ko.md) |
| Español | Offline d'abord : `make check` · [README.es.md](README.es.md) |
| Français | Offline d'abord : `make check` · [README.fr.md](README.fr.md) |
| Deutsch | Offline d'abord : `make check` · [README.de.md](README.de.md) |
| Português (BR) | Offline d'abord : `make check` · [README.pt-BR.md](README.pt-BR.md) |

Guide : [docs/i18n/README.md](docs/i18n/README.md) · glossaire : [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**Règle :** ne traduisez pas commandes, chemins, flags ni noms `SCULPT_*` · [i18n](docs/i18n/README.md).
L'état le suit comme **READMEs multilingues · 8 langues** · **Mermaid d'architecture (×4)** · Offline d'abord (`make self-evolution` · `make check`) · [État](#état) · [Architecture](#architecture) · [Preuve](#preuve).

## Liens

Méthode : [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · notes : [docs/papers](docs/papers/README.md) · ordre de lecture : [ordre suggéré](docs/papers/README.md#suggested-reading-order) · docs : [docs/README.md](docs/README.md) · plan : [ROADMAP](docs/ROADMAP.md).

- Offline d'abord : [SUPPORT · Offline d'abord](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.fr.md#where-are-the-method-paper-notes) · [ordre de lecture](docs/papers/README.md#suggested-reading-order)
- Recherche méthode : [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- Documentation : [index docs](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [contrat API](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.fr.md) · [FAQ EN](docs/FAQ.md) · [FAQ.es](docs/FAQ.es.md) · [FAQ.ja](docs/FAQ.ja.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Mainteneurs](MAINTAINERS.md) · [CI locale](scripts/README.md)

## Citation

Lisible machine : [CITATION.cff](CITATION.cff) · Offline d'abord : [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md#how-do-i-cite-sculpt--harness) · notes : [docs/papers](docs/papers/README.md) · ordre de lecture : [ordre suggéré](docs/papers/README.md#suggested-reading-order) · tags : [RELEASING](docs/RELEASING.md).

Notes du paper : [English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md).
GitHub « Cite this repository » utilise [CITATION.cff](CITATION.cff).

Si vous utilisez la méthode de harnessing récursif, citez l'œuvre originale ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)) :

<details>
<summary>BibTeX</summary>

```bibtex
@article{xu2026harness2,
  title   = {Harness$^2$: Recursive Agent Harnessing for an Open World},
  author  = {Xu, Ruiyao and Chen, Yanfei and CuiZhu, Zhongying and Dalvi Mishra, Bhavana and Ming, Yifei and Yu, uan and uan, Rujun and Lee, Chen-Yu and Pfister, Tomas},
  journal = {arXiv preprint arXiv:2610.14224},
  year    = {2026},
  url     = {https://arxiv.org/abs/2610.14224}
}
```

</details>

## Communauté

Voies de support : [SUPPORT.md](SUPPORT.md) · Offline d'abord : `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · mainteneurs : [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

Si Sculpt aide votre stack d'agents, [⭐ mettez une étoile](https://github.com/linuslin-cto/Sculpt) ouvrez une [issue](https://github.com/linuslin-cto/Sculpt/issues) pour bugs/idées ou une [Discussion](https://github.com/linuslin-cto/Sculpt/discussions) pour les questions ([SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [Offline d'abord](SUPPORT.md#offline-first)). Traductions : [docs/i18n](docs/i18n/README.md). Mainteneurs : [MAINTAINERS.md](MAINTAINERS.md). Sécurité : [SECURITY.md](SECURITY.md) (advisories privés — pas d'issues publiques).

## Contribuer

Avant une PR : `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md) · guide : [CONTRIBUTING.md](CONTRIBUTING.md) · vulns : [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

Voir [CONTRIBUTING.md](CONTRIBUTING.md). Traductions : [docs/i18n/README.md](docs/i18n/README.md).
Première heure : `make self-evolution` · `make check` · [Offline d'abord](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order). Avant une PR : `make ci-local` (ou `scripts/ci-local.sh` / `.ps1` ; voir `make help`).

## Licence

Conditions : [LICENSE](LICENSE) · tiers : [NOTICE](NOTICE) · Offline d'abord : [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · notes méthode : [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — voir [LICENSE](LICENSE) · [NOTICE](NOTICE). Offline d'abord : `make check` · [FAQ](docs/FAQ.fr.md).

Méthode upstream, benches et runners tiers conservent leurs licences · [NOTICE](NOTICE) · [Liens](#liens).
L'arbre de recherche [harness2](https://github.com/google-research/harness2) n'est **pas** redistribué comme surface produit de Sculpt · [Liens](#liens) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## Avertissement

Sculpt est un projet open-source indépendant inspiré par de la recherche publiée · Offline d'abord : [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.fr.md) · [Liens](#liens) · [Citation](#citation) · [papers](docs/papers/README.md#sculpt--harness²) · [ordre de lecture](docs/papers/README.md#suggested-reading-order).
Ce n'est **pas** un produit officiel Google et il n'est pas affilié à Google Research · [Citation](#citation).
Voir [NOTICE](NOTICE) et [LICENSE](LICENSE) (`Apache-2.0`).
