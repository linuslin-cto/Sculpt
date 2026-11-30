<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-Arn%C3%A9s%20recursivo%20de%20agentes-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>Esculpe el harness. Congela los pesos.</b> · <a href="#por-qué-no-solo-fine-tuning">fine-tuning</a><br/>
  Un framework Go de <i>harnessing recursivo de agentes</i> — mejora el sistema alrededor del modelo y recuerda lo que funcionó. Offline <b>+100 pt</b> sin API keys · <a href="#prueba">Prueba</a>.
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20idiomas-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="CI local" /></a>
  <a href="#arquitectura"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Arquitectura Mermaid" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#prueba"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#prueba"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#prueba"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#prueba"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#prueba"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#prueba"><b>bucle offline · cero API keys</b></a>
</p>

<p align="center">
  <a href="#prueba">Prueba</a> ·
  <a href="#estado">Estado</a> ·
  <a href="#instalación">Instalación</a> ·
  <a href="#inicio-rápido">Inicio rápido</a> ·
  <a href="#arquitectura">Arquitectura</a> ·
  <a href="#estructura">Layout</a> ·
  <a href="#cita">Cita</a>
</p>

---

> **En una línea:** pesos fijos. En cada tarea, **Propose → Probe → Compose** un mejor harness y pliega la evidencia en una **library** de dominio.

Un **harness** es todo lo que envuelve a un modelo para que actúe como agente —
prompts, herramientas, memoria, skills, scripts, orquestación · [Arquitectura](#arquitectura).

**Harnessing** es optimizar ese envoltorio **sin tocar los pesos del modelo** · [fine-tuning](#por-qué-no-solo-fine-tuning) · [Prueba](#prueba).

**Sculpt** es un framework Go para **harnessing recursivo de agentes** en un mundo abierto:
los agentes encuentran tareas nunca vistas al diseñar el harness. Mantiene los pesos fijos
y mejora el harness con dos bucles anidados — el mismo método que
[Harness²](https://github.com/google-research/harness2)
([paper](https://arxiv.org/abs/2610.14224)).

| Nivel · [Arquitectura](#arquitectura) | Qué ocurre |
|-------|------------|
| **Tarea** | **Propose → Probe → Compose** contrastivo en la *misma* tarea — **sin feedback de verdad base** en el improver · Offline primero: `make check` · [Arquitectura](#arquitectura) · [selección ciega](docs/API_CONTRACT.md#blind-selection) |
| **Nivel harness** | Persiste el harness adoptado + lecciones con evidencia en una **library** por dominio · Offline primero: `make check` · [Library](docs/API_CONTRACT.md#library) |

### Resultados destacados

Picos y Δ: [Prueba](#prueba) · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md) · contrato de scoring: [EVAL](docs/EVAL.md).

| Señal | Valor |
|-------|-------|
| Autoevolución offline (determinista) | **base 0% → refined 100% (+100 pt)** · 100/100 · [Prueba](#prueba) |
| Smoke Live DeepSeek | **100/100** con el mismo contrato Δ · Offline primero: `make check` · [Prueba](#prueba) |
| Picos del paper (cualitativos) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · Offline primero: `make check` · [EVAL](docs/EVAL.md) |

### ¿Por qué no solo fine-tuning?

Pesos congelados — adapta el harness · [Prueba](#prueba) · [Library](docs/API_CONTRACT.md#library) · método: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

| Enfoque · [Prueba](#prueba) | ¿Toca pesos? | Coste de adaptar un dominio nuevo |
|---------|--------------|-----------------------------------|
| Fine-tuning / RL | Sí | Alto — datos, GPUs, redespliegue · Offline primero: `make check` · [Prueba](#prueba) |
| Solo prompts | No | Bajo — frágil, sin memoria · Offline primero: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt (nivel harness)** | **No** | **Recicla evidencia en una library de dominio** · Offline primero: `make check` · [Prueba](#prueba) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.es.md) |

Columna harnessing, offline: [Prueba](#prueba) · `make self-evolution` · `make check` · **+100 pt** sin tocar pesos.

## Por qué Sculpt

Comparar: [fine-tuning](#por-qué-no-solo-fine-tuning) · prueba: [Prueba](#prueba) · `make self-evolution` · `make check` · `make help` · puntuación: [EVAL](docs/EVAL.md) · método: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

| Capacidad · [Arquitectura](#arquitectura) | Por qué importa |
|-----------|-----------------|
| **Pesos congelados** | Todas las ganancias vienen del sistema *alrededor* del modelo · Offline primero: `make check` · [fine-tuning](#por-qué-no-solo-fine-tuning) |
| **Selección ciega** | El improver (mejorador) no ve al juez — sin fuga de verdad base · `core/selection` · Offline primero: `make check` · [Estructura](#estructura) · [selección ciega](docs/API_CONTRACT.md#blind-selection) |
| **Nativo en Go** | Seams `BenchmarkAdapter`, CLIs mono-binario, tests en segundos · Offline primero: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [Inicio rápido](#inicio-rápido) · [Estructura](#estructura) |
| **Dos modos de recursión** | Paralelo (`agg`) explora · secuencial (`seq`) profundiza · Offline primero: `make check` · [Arquitectura](#paralelo-explora--secuencial-profundiza) · [FAQ](docs/FAQ.es.md#parallel-vs-sequential) |
| **Presupuestos explícitos** | `R=4k` rollouts · `P=3k` sesiones del improver · Offline primero: `make check` · [FAQ](docs/FAQ.es.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **Listo para benches** | JobBench · LAB · WorkBuddy-Bench · demo offline · [Bancos](#bancos) · [EVAL](docs/EVAL.md) · [Prueba](#prueba) |
| **Offline primero** | Demuestra **+100 pt** sin API keys (`make self-evolution` · `make check` · `make help`) · [FAQ](docs/FAQ.es.md) · [Prueba](#prueba) · [orden de lectura](docs/papers/README.md#suggested-reading-order) |

## Arquitectura

Contratos: [API](docs/API_CONTRACT.md) · árbol: [Estructura](#estructura) · Offline primero: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.es.md) · flujo: [Pipeline de extremo a extremo](#pipeline-de-extremo-a-extremo) · método: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

### Pipeline de extremo a extremo

Flujo Propose→Probe→Compose: [Arquitectura](#arquitectura) · Offline primero: `make self-evolution` · `make check` · `make help` · contratos: [API](docs/API_CONTRACT.md) · mapa del método: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["Nivel tarea · PPC · R=4k / P=3k"]
    H0["Harness base H₀"] --> EXE["Ejecutor A"]
    EXE --> E0["Ejecución de referencia e⁰"]
    E0 --> PROP["Propose<br/>edits invariantes + de dominio"]
    PROP --> PROBE["Probe<br/>misma tarea, sin verdad base"]
    PROBE --> COMP["Compose<br/>contrastes de comportamiento"]
    COMP --> Hstar["Harness adoptado H*"]
  end

  subgraph Level["Nivel harnessing · domain library"]
    Hstar --> REFL["Reflect + experiencia"]
    REFL --> LIB["Library de dominio R"]
    LIB -.->|"guía el siguiente Propose"| PROP
  end

  Q["Tarea qₜ"] --> EXE
  Hstar --> OUT["Entregable + summary.json"]
```

Los presupuestos escalan con `--k`: **R=4k** rollouts · **P=3k** sesiones del improver ([contrato API](docs/API_CONTRACT.md)) · verifica offline con `make self-evolution` · `make check` · [Prueba](#prueba).

### Paralelo explora · secuencial profundiza

FAQ de modos: [paralelo vs secuencial](docs/FAQ.es.md#parallel-vs-sequential) · Offline primero: `make self-evolution` · `make check` · `make help` · recetas: [Experimentos](#experimentos) · mapa: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["Paralelo · agg"]
    P1["K generales + K de dominio"] --> P2["Sondear misma tarea"]
    P2 --> P3["Componer desde contrastes"]
  end
  subgraph Seq["Secuencial · seq"]
    S1["PPC paso 1"] --> S2["PPC paso 2"]
    S2 --> S3["… hasta K"]
  end
```

Opción `--modes` · espacios de nombres `agg` / `seq` · Offline primero: `make self-evolution` · `make check` · [FAQ · paralelo vs secuencial](docs/FAQ.es.md#parallel-vs-sequential) · [Contrato API](docs/API_CONTRACT.md).

### Mapa de paquetes

Árbol ↔ dirs: [Estructura](#estructura) · módulo: [`go.mod`](go.mod) · Offline primero: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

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

Ver [Estructura](#estructura) · módulo [`go.mod`](go.mod) · Offline primero `demo` (`make self-evolution` · `make check`) → SCH · PROP · LED · [Prueba](#prueba).

### Ocho componentes editables

Alineados con el paper — la superficie que Sculpt lee, escribe y valida · [Arquitectura](#arquitectura) · [paper notes](docs/papers/README.md):

| Contexto (c1–c4) · [Arquitectura](#arquitectura) | Bucle de herramientas (c5–c6) | Orquestación (c7–c8) |
|----------|------------------------|--------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · Offline primero: `make check` · [Estructura](#estructura) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["Contexto · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["Bucle de herramientas · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["Orquestación · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

Implementado en `core/tree` — ver [Estructura](#estructura) · Offline primero: `make self-evolution` · `make check` · superficie del método c1–c8 · [EVAL](docs/EVAL.md) · mapa: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

## Contenidos

Índice de docs: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.es.md) · [FAQ EN](docs/FAQ.md) · [FAQ.ja](docs/FAQ.ja.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [Offline primero](SUPPORT.md#offline-first) · `make self-evolution` · `make check`.

- [¿Por qué no solo fine-tuning?](#por-qué-no-solo-fine-tuning)
- [Por qué Sculpt](#por-qué-sculpt)
- [Arquitectura](#arquitectura)
- [Prueba](#prueba)
- [Estado](#estado)
- [Instalación](#instalación)
- [Inicio rápido](#inicio-rápido)
- [Bancos](#bancos)
- [Experimentos](#experimentos)
- [Estructura](#estructura)
- [Internacionalización](#internacionalización)
- [Relacionado](#relacionado)
- [Cita](#cita)
- [Comunidad](#comunidad)
- [Contribuir](#contribuir)
- [Licencia](#licencia)
- [Aviso](#aviso)

## Prueba

Reproducir offline: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.es.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [Offline primero](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · tablas: [Bancos](#bancos).

Misma forma de evaluación que el demo / guía de experimentos de la investigación · [Prueba](#prueba) · [EVAL](docs/EVAL.md):

1. **Base falla** — `scripts/summarize.py` solo-positivos omite créditos. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **PPC a nivel de tarea** — propose · probe · compose sin leer `reference_answer.txt`. · [selección ciega](docs/API_CONTRACT.md#blind-selection)
3. **Nivel de harnessing** — harness adoptado + experiencia aterrizan en `library/` para la siguiente tarea. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| Etapa · [EVAL](docs/EVAL.md) | Contrato offline |
|-------|------------------|
| Harness base | **0%** · Offline primero: `make check` · [EVAL](docs/EVAL.md) |
| Tras un paso PPC | **100%** · Offline primero: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · Offline primero: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

Picos del paper en bancos en vivo (objetivos cualitativos, no puertas de CI): WorkBuddy **+11.5**, JobBench **+4.5**, LAB partial **+11.8 pp** — ver [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · Offline primero](SUPPORT.md#offline-first) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

## Estado

Puerta local: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [Offline primero](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · shipped: [CHANGELOG](CHANGELOG.md).

| Área · [Prueba](#prueba) | Estado |
|------|--------|
| Demo offline + Propose–Probe–Compose | ✅ Listo · [Prueba](#prueba) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ Listo · Offline primero: `make check` · [Estructura](#estructura) |
| Resume / fallo de selección / rejudge-merge | ✅ Probado · Offline primero: `make check` · [contrato API](docs/API_CONTRACT.md#resume) |
| Eval de autoevolución (`make self-evolution` · `make check` · `TestSelfEvolution*`) | ✅ Offline **+100 pt** · [Prueba](#prueba) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Smoke Live DeepSeek | ✅ **100/100** · Offline primero: `make check` · [Prueba](#prueba) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ Listo · Offline primero: `make check` · [Inicio rápido](#inicio-rápido) |
| Adapters JobBench / LAB / WorkBuddy | ✅ Cableado · tras Offline: `make check` · [Bancos](#bancos) |
| Live Execute vía OpenCode / Codex | ⏳ Necesita checkouts + credenciales · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| CI local (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ Listo · Offline primero: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.es.md) |
| Dependabot (gomod / Actions / actualizaciones de seguridad) | ✅ Activo · Offline primero: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ Listo · [Cita](#cita) |
| READMEs multilingües + FAQ | ✅ 8 idiomas · FAQ resumen ×8 · Offline primero: `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ Offline primero: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| Mermaid de arquitectura (×4) | ✅ PPC · modes · packages · c1–c8 · Offline primero: `make check` · [Arquitectura](#arquitectura) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · Offline primero: `make check` |
| Discussions · política de seguridad | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Offline primero: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ Espera alcance `workflow` del token · Offline primero: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · Local: `make ci-local` |

## Instalación

Guía completa: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.es.md) · [`--dry-run`/`--seed`](docs/FAQ.es.md) · [FAQ EN](docs/FAQ.md) · Offline primero: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · targets: `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# opcional: instalar CLIs en GOPATH/bin
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**Requisitos**

- Go **1.22+**
- Python **3.x** en `PATH` (el demo materializa `scripts/summarize.py` **dentro del harness de cada run**, no en la raíz del repo · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy))
- Ruta live opcional: OpenCode o Codex, datasets, `SCULPT_*` / keys de proveedor · [SETUP](docs/SETUP.md)

Ver [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.es.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [Offline primero](SUPPORT.md#offline-first) · [orden de lectura](docs/papers/README.md#suggested-reading-order). Copia [`.env.example`](.env.example) → `.env` — nunca commits de secretos.

## Inicio rápido

Ruta sin keys: `make self-evolution` · `make check` · `make help` · [Prueba](#prueba) · [Offline primero](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.es.md) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · live: [SETUP](docs/SETUP.md).

```bash
# Propose–Probe–Compose determinista (Offline primero; por defecto --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# Vista previa del stream de tareas
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# Puntuar autoevolución: refined + bases → Δ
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

### Mapa de CLI

| Comando · [SETUP](docs/SETUP.md) | Rol |
|---------|-----|
| `sculpt-demo` | Propose–Probe–Compose offline · [Prueba](#prueba) |
| `sculpt` | Runner de bench / live · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | Puntuar refined + bases · Offline primero: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Emitir informe Δ · Offline primero: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | Preflight · listo Offline: `make check` · [SETUP](docs/SETUP.md) |

Cada CLI admite `--help` para flags y semántica de reanudación · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

Targets de conveniencia (GNU Make): `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [CI local](scripts/README.md) · [Prueba](#prueba).

Ruta sin claves: `make self-evolution` · `make check` · [Prueba](#prueba) · [SUPPORT · Offline primero](SUPPORT.md#offline-first) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

## Bancos

Puntuación + Δ: [EVAL](docs/EVAL.md) · Offline primero: `make self-evolution` · `make check` · `make help` · setup en vivo: [SETUP](docs/SETUP.md) · picos: [Prueba](#prueba) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

| Banco · [EVAL](docs/EVAL.md) | Alias | Enfoque |
|-----------|-------|---------|
| Demo offline | `demo` | Ledger / PPC determinista · `make self-evolution` · `make check` · [Prueba](#prueba) · [Offline primero](SUPPORT.md#offline-first) |
| JobBench | `jb` | Trabajo profesional · tras Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | Trabajo legal · tras offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · tras Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| Opción · [SETUP](docs/SETUP.md) | Significado |
|------|-------------|
| `--k K` | Presupuesto de recursión (`R=4k` rollouts, `P=3k` sesiones del improver) · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | Espacios de nombres `agg` / `seq` · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md) · [Arquitectura](#arquitectura) |
| `--substrate oc \| cx` | OpenCode o Codex · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | Restringir dominios · Offline primero: `make self-evolution` · `make check` · [Arquitectura](#arquitectura) |
| `--max-tasks N` | Tope por dominio · Offline primero: `make self-evolution` · `make check` · [Arquitectura](#arquitectura) |
| `--dry-run` | Solo vista previa del stream · Offline primero: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.es.md) |

Judge y report deben reutilizar el mismo bench, substrate, `--k`, modes y seed · Offline primero: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## Experimentos

FAQ de modos: [paralelo vs secuencial](docs/FAQ.es.md#parallel-vs-sequential) · Offline primero: `make self-evolution` · `make check` · `make help` · [Arquitectura](#arquitectura) · diagrama: [Paralelo explora](#paralelo-explora--secuencial-profundiza) · [papers](docs/papers/README.md#sculpt--harness²).

| Opción · [Arquitectura](#arquitectura) | Comportamiento |
|--------|----------------|
| `--k 1` | Un paso Propose–Probe–Compose · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | Explora pools más anchos, luego compone · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md) · [Arquitectura](#arquitectura) |
| `--k K --modes sequential` | Refina más profundo en `K` pasos sucesivos · Offline primero: `make self-evolution` · `make check` · [FAQ](docs/FAQ.es.md) · [Arquitectura](#arquitectura) |
| `--substrate cx` | Codex en lugar de OpenCode · tras Offline: `make check` · [SETUP](docs/SETUP.md) |

Diagrama + FAQ: [Arquitectura · modos](#paralelo-explora--secuencial-profundiza) · [paralelo vs secuencial](docs/FAQ.es.md#parallel-vs-sequential).

| Env · [API](docs/API_CONTRACT.md#env) | Rol |
|-----|-----|
| `SCULPT_PHASE_WIDTH` | Concurrencia Propose/rollout (por defecto `2`) · tras Offline: `make check` · [contrato API](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Reintentos de transporte (por defecto `2`) · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | Id del modelo improver (prefijo provider para OpenCode) · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | Modelo solver para execute live · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Id del modelo judge live · tras Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | Sobrescribe la raíz de runs · Offline primero: `make self-evolution` · `make check` · [contrato API](docs/API_CONTRACT.md#env) |

Lista completa y claves de proveedor: [docs/SETUP.md](docs/SETUP.md) · plantilla [`.env.example`](.env.example). Claves live solo tras `make self-evolution` · `make check` · [Offline primero](SUPPORT.md#offline-first).

Repite el mismo comando para **reanudar** ([contrato API](docs/API_CONTRACT.md#resume)). Usa una raíz de salida nueva al cambiar modelos o selección de tareas · [Env](docs/API_CONTRACT.md#env).

## Estructura

Raíz del módulo: [go.mod](go.mod) · contratos: [API](docs/API_CONTRACT.md) · árbol: [Mapa de paquetes](#mapa-de-paquetes) · Offline primero: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.es.md) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

| Ruta · [Arquitectura](#arquitectura) | Rol |
|------|-----|
| `core/tree` | Superficie de harness c1–c8 · Offline primero: `make self-evolution` · `make check` · [Arquitectura](#arquitectura) |
| `core/spec` | BenchSpec + seam del adapter · Offline primero: `make self-evolution` · `make check` · [Bancos](#bancos) |
| `core/ledger` | Identidad `R=4k` / `P=3k` · Offline primero: `make self-evolution` · `make check` · [contrato API](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | PPC paralelo + secuencial · Offline primero: `make self-evolution` · `make check` · [Arquitectura](#arquitectura) |
| `core/selection` | Elección ciega + reflexión · Offline primero: `make self-evolution` · `make check` · [contrato API](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | Espacios de nombres · streams · dominios · Offline primero: `make self-evolution` · `make check` · [Arquitectura](#arquitectura) |
| `core/library` | Almacén de experiencia por dominio · Offline primero: `make self-evolution` · `make check` · [contrato API](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | Puntuaciones y Δ · Offline primero: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | Adapter / proposer determinista · Offline primero (`make self-evolution` · `make check`) · [Prueba](#prueba) |
| `runs/` | Raíces de salida local (gitignored — nunca hacer commit) · Offline primero: `make self-evolution` · `make check` · [contrato API](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | Claves de proveedor + plantilla `SCULPT_*` (copiar → `.env`) · tras Offline: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · tras Offline: `make check` · [Bancos](#bancos) |
| `substrate` | Superficies OpenCode / Codex (live; tras `make self-evolution` · `make check`) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLIs (por defecto `--bench demo` = Offline primero; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · Offline primero: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · Offline primero: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · Offline primero: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | CI local (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · Offline primero: `make check` |
| Meta de comunidad | Offline primero: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub “Cite this repository” · Offline primero: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Plantillas Issue / PR · CODEOWNERS · Dependabot · Offline primero: `make check` |
| [`docs/`](docs/README.md) | Setup · eval · [FAQ.es](docs/FAQ.es.md) · FAQ EN · roadmap · releasing · i18n · notas del paper · Offline primero: `make check` |

## Internacionalización

Locales y reglas de traducción: [docs/i18n](docs/i18n/README.md) · [glosario](docs/i18n/glossary.md) · FAQ stubs ×8 · Offline primero: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order) · cobertura: [Estado](#estado).

| Locale · [i18n](docs/i18n/README.md) | Entrada |
|--------|---------|
| English | Offline primero: `make check` · [README.md](README.md) |
| 简体中文 | Offline primero: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | Offline primero: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | Offline primero: `make check` · [README.ko.md](README.ko.md) |
| Español | Offline primero: `make check` · [README.es.md](README.es.md) |
| Français | Offline primero: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | Offline primero: `make check` · [README.de.md](README.de.md) |
| Português (BR) | Offline primero: `make check` · [README.pt-BR.md](README.pt-BR.md) |

Guía: [docs/i18n/README.md](docs/i18n/README.md) · glosario: [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**Regla:** no traduzcas comandos, rutas, flags ni nombres `SCULPT_*` · [i18n](docs/i18n/README.md).
El estado lo registra como **READMEs multilingües · 8 idiomas** · **Mermaid de arquitectura (×4)** · Offline primero (`make self-evolution` · `make check`) · [Estado](#estado) · [Arquitectura](#arquitectura) · [Prueba](#prueba).

## Relacionado

Método: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · notas: [docs/papers](docs/papers/README.md) · orden de lectura: [orden sugerido](docs/papers/README.md#suggested-reading-order) · docs: [docs/README.md](docs/README.md) · plan: [ROADMAP](docs/ROADMAP.md).

- Offline primero: [SUPPORT · Offline primero](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.es.md#where-are-the-method-paper-notes) · [orden de lectura](docs/papers/README.md#suggested-reading-order)
- Investigación del método: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- Documentación: [índice de docs](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [contrato API](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.es.md) · [FAQ EN](docs/FAQ.md) · [FAQ.ja](docs/FAQ.ja.md) · [FAQ.ko](docs/FAQ.ko.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Mantenedores](MAINTAINERS.md) · [CI local](scripts/README.md)

## Cita

Legible por máquina: [CITATION.cff](CITATION.cff) · Offline primero: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.es.md#how-do-i-cite-sculpt--harness) · notas: [docs/papers](docs/papers/README.md) · orden de lectura: [orden sugerido](docs/papers/README.md#suggested-reading-order) · tags: [RELEASING](docs/RELEASING.md).

Notas del paper: [English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md).
GitHub “Cite this repository” usa [CITATION.cff](CITATION.cff).

Si usas el método de harnessing recursivo, cita el trabajo original ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)):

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

## Comunidad

Rutas de soporte: [SUPPORT.md](SUPPORT.md) · Offline primero: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.es.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · mantenedores: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

Si Sculpt ayuda a tu stack de agentes, [⭐ dale una estrella](https://github.com/linuslin-cto/Sculpt) abre un [issue](https://github.com/linuslin-cto/Sculpt/issues) para bugs/ideas o una [Discussion](https://github.com/linuslin-cto/Sculpt/discussions) para preguntas ([SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [Offline primero](SUPPORT.md#offline-first)). Traducciones: [docs/i18n](docs/i18n/README.md). Mantenedores: [MAINTAINERS.md](MAINTAINERS.md). Seguridad: [SECURITY.md](SECURITY.md) (advisories privados — no issues públicos).

## Contribuir

Antes de un PR: `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.es.md) · guía: [CONTRIBUTING.md](CONTRIBUTING.md) · vulns: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

Ver [CONTRIBUTING.md](CONTRIBUTING.md). Traducciones: [docs/i18n/README.md](docs/i18n/README.md).
Primera hora: `make self-evolution` · `make check` · `make help` · [Offline primero](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order). Antes del PR: `make ci-local` (o `scripts/ci-local.sh` / `.ps1`; ver `make help`).

## Licencia

Términos: [LICENSE](LICENSE) · terceros: [NOTICE](NOTICE) · Offline primero: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · notas del método: [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — ver [LICENSE](LICENSE) · [NOTICE](NOTICE). Offline primero: `make check` · [FAQ](docs/FAQ.es.md).

Método upstream, benches y runners de terceros conservan sus propias licencias · [NOTICE](NOTICE) · [Relacionado](#relacionado).
El árbol de investigación [harness2](https://github.com/google-research/harness2) **no** se redistribuye como superficie de producto de Sculpt · [Relacionado](#relacionado) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## Aviso

Sculpt es un proyecto open-source independiente inspirado en investigación publicada · Offline primero: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.es.md) · [Relacionado](#relacionado) · [Cita](#cita) · [papers](docs/papers/README.md#sculpt--harness²) · [orden de lectura](docs/papers/README.md#suggested-reading-order).
**No** es un producto oficial de Google ni está afiliado a Google Research · [Cita](#cita).
Ver [NOTICE](NOTICE) y [LICENSE](LICENSE) (`Apache-2.0`).
