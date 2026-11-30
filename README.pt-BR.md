<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-Harnessing%20recursivo%20de%20agentes-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>Esculpa o harness. Congele os pesos.</b> · <a href="#por-que-não-só-fine-tuning">fine-tuning</a><br/>
  Um framework Go de <i>harnessing recursivo de agentes</i> — refine o sistema ao redor do modelo e lembre o que funcionou. Offline <b>+100 pt</b> sem API keys · <a href="#prova">Prova</a>.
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
  <a href="#arquitetura"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Arquitetura Mermaid" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#prova"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#prova"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#prova"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#prova"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#prova"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#prova"><b>loop offline · zero API keys</b></a>
</p>

<p align="center">
  <a href="#prova">Prova</a> ·
  <a href="#estado">Estado</a> ·
  <a href="#instalação">Instalação</a> ·
  <a href="#início-rápido">Início rápido</a> ·
  <a href="#arquitetura">Arquitetura</a> ·
  <a href="#estrutura">Layout</a> ·
  <a href="#citação">Citação</a>
</p>

---

> **Em uma linha:** pesos fixos. Em cada tarefa, **Propose → Probe → Compose** um harness melhor e dobre a evidência numa **library** de domínio.

Um **harness** é tudo o que envolve um modelo para que ele atue como agente —
prompts, ferramentas, memória, skills, scripts, orquestração · [Arquitetura](#arquitetura).

**Harnessing** é otimizar esse wrapper **sem tocar nos pesos do modelo** · [fine-tuning](#por-que-não-só-fine-tuning) · [Prova](#prova).

**Sculpt** é um framework Go de **harnessing recursivo de agentes** em mundo aberto:
agentes encontram tarefas nunca vistas no desenho do harness. Mantém pesos fixos
e melhora o harness com dois loops aninhados — o mesmo método de
[Harness²](https://github.com/google-research/harness2)
([paper](https://arxiv.org/abs/2610.14224)).

| Nível · [Arquitetura](#arquitetura) | O que acontece |
|-------|----------------|
| **Tarefa** | **Propose → Probe → Compose** contrastivo na *mesma* tarefa — **sem feedback de verdade de base** no improver · Offline primeiro: `make check` · [Arquitetura](#arquitetura) · [seleção cega](docs/API_CONTRACT.md#blind-selection) |
| **Nível harness** | Persiste o harness adotado + lições com evidência numa **library** por domínio · Offline primeiro: `make check` · [Library](docs/API_CONTRACT.md#library) |

### Resultados em destaque

Picos e Δ: [Prova](#prova) · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md) · contrato de scoring: [EVAL](docs/EVAL.md).

| Sinal | Valor |
|-------|-------|
| Autoevolução offline (determinística) | **base 0% → refined 100% (+100 pt)** · 100/100 · [Prova](#prova) |
| Smoke Live DeepSeek | **100/100** no mesmo contrato Δ · Offline primeiro: `make check` · [Prova](#prova) |
| Picos do paper (qualitativos) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · Offline primeiro: `make check` · [EVAL](docs/EVAL.md) |

### Por que não só fine-tuning?

Pesos congelados — adapte o harness · [Prova](#prova) · [Library](docs/API_CONTRACT.md#library) · método: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

| Abordagem · [Prova](#prova) | Mexe nos pesos? | Custo de adaptar um novo domínio |
|-----------|-----------------|----------------------------------|
| Fine-tuning / RL | Sim | Alto — dados, GPUs, reimplantação · Offline primeiro: `make check` · [Prova](#prova) |
| Só prompts | Não | Baixo — frágil, sem memória · Offline primeiro: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt (nível harness)** | **Não** | **Recicla evidência numa library de domínio** · Offline primeiro: `make check` · [Prova](#prova) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.pt-BR.md) |

Coluna harnessing, offline: [Prova](#prova) · `make self-evolution` · `make check` · **+100 pt** sem tocar nos pesos.

## Por que Sculpt

Comparar: [fine-tuning](#por-que-não-só-fine-tuning) · prova: [Prova](#prova) · `make self-evolution` · `make check` · `make help` · pontuação: [EVAL](docs/EVAL.md) · método: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

| Capacidade · [Arquitetura](#arquitetura) | Por que importa |
|------------|-----------------|
| **Pesos congelados** | Todos os ganhos vêm do sistema *ao redor* do modelo · Offline primeiro: `make check` · [fine-tuning](#por-que-não-só-fine-tuning) |
| **Seleção cega** | O improver (melhorador) não vê o juiz — sem vazamento de verdade de base · `core/selection` · Offline primeiro: `make check` · [Estrutura](#estrutura) · [seleção cega](docs/API_CONTRACT.md#blind-selection) |
| **Nativo em Go** | Seams `BenchmarkAdapter`, CLIs mono-binário, testes em segundos · Offline primeiro: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [Início rápido](#início-rápido) · [Estrutura](#estrutura) |
| **Dois modos de recursão** | Paralelo (`agg`) explora · sequencial (`seq`) aprofunda · Offline primeiro: `make check` · [Arquitetura](#paralelo-explora--sequencial-aprofunda) · [FAQ](docs/FAQ.pt-BR.md#parallel-vs-sequential) |
| **Orçamentos explícitos** | `R=4k` rollouts · `P=3k` sessões do improver · Offline primeiro: `make check` · [FAQ](docs/FAQ.pt-BR.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **Pronto para benches** | JobBench · LAB · WorkBuddy-Bench · demo offline · [Bancos](#bancos) · [EVAL](docs/EVAL.md) · [Prova](#prova) |
| **Offline primeiro** | Prova **+100 pt** sem API keys (`make self-evolution` · `make check` · `make help`) · [FAQ](docs/FAQ.pt-BR.md) · [Prova](#prova) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) |

## Arquitetura

Contratos: [API](docs/API_CONTRACT.md) · árvore: [Estrutura](#estrutura) · Offline primeiro: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md) · fluxo: [Pipeline ponta a ponta](#pipeline-ponta-a-ponta) · método: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

### Pipeline ponta a ponta

Fluxo Propose→Probe→Compose: [Arquitetura](#arquitetura) · Offline primeiro: `make self-evolution` · `make check` · `make help` · contratos: [API](docs/API_CONTRACT.md) · mapa do método: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["Nível tarefa · PPC · R=4k / P=3k"]
    H0["Harness base H₀"] --> EXE["Executor A"]
    EXE --> E0["Execução de referência e⁰"]
    E0 --> PROP["Propose<br/>edits invariantes + de domínio"]
    PROP --> PROBE["Probe<br/>mesma tarefa, sem verdade de base"]
    PROBE --> COMP["Compose<br/>contrastes comportamentais"]
    COMP --> Hstar["Harness adotado H*"]
  end

  subgraph Level["Nível harnessing · domain library"]
    Hstar --> REFL["Reflect + experiência"]
    REFL --> LIB["Library de domínio R"]
    LIB -.->|"guia o próximo Propose"| PROP
  end

  Q["Tarefa qₜ"] --> EXE
  Hstar --> OUT["Entregável + summary.json"]
```

Orçamentos escalam com `--k`: **R=4k** rollouts · **P=3k** sessões do improver ([contrato da API](docs/API_CONTRACT.md)) · verifique offline com `make self-evolution` · `make check` · [Prova](#prova).

### Paralelo explora · sequencial aprofunda

FAQ de modos: [paralelo vs sequencial](docs/FAQ.pt-BR.md#parallel-vs-sequential) · Offline primeiro: `make self-evolution` · `make check` · `make help` · receitas: [Experimentos](#experimentos) · mapa: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["Paralelo · agg"]
    P1["K gerais + K de domínio"] --> P2["Sondar mesma tarefa"]
    P2 --> P3["Compor a partir de contrastes"]
  end
  subgraph Seq["Sequencial · seq"]
    S1["PPC passo 1"] --> S2["PPC passo 2"]
    S2 --> S3["… até K"]
  end
```

Opção `--modes` · espaços de nomes `agg` / `seq` · Offline primeiro: `make self-evolution` · `make check` · [FAQ · paralelo vs sequencial](docs/FAQ.pt-BR.md#parallel-vs-sequential) · [Contrato da API](docs/API_CONTRACT.md).

### Mapa de pacotes

Árvore ↔ dirs: [Estrutura](#estrutura) · módulo: [`go.mod`](go.mod) · Offline primeiro: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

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

Veja [Estrutura](#estrutura) · módulo [`go.mod`](go.mod) · Offline primeiro `demo` (`make self-evolution` · `make check`) → SCH · PROP · LED · [Prova](#prova).

### Oito componentes editáveis

Alinhados ao paper — a superfície que o Sculpt lê, escreve e valida · [Arquitetura](#arquitetura) · [paper notes](docs/papers/README.md):

| Contexto (c1–c4) · [Arquitetura](#arquitetura) | Loop de ferramentas (c5–c6) | Orquestração (c7–c8) |
|----------|---------------------|--------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · Offline primeiro: `make check` · [Estrutura](#estrutura) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["Contexto · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["Loop de ferramentas · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["Orquestração · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

Implementado em `core/tree` — veja [Estrutura](#estrutura) · Offline primeiro: `make self-evolution` · `make check` · superfície do método c1–c8 · [EVAL](docs/EVAL.md) · mapa: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

## Conteúdo

Hub de docs: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.pt-BR.md) · [FAQ EN](docs/FAQ.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [Offline primeiro](SUPPORT.md#offline-first) · `make self-evolution` · `make check`.

- [Por que não só fine-tuning?](#por-que-não-só-fine-tuning)
- [Por que Sculpt](#por-que-sculpt)
- [Arquitetura](#arquitetura)
- [Prova](#prova)
- [Estado](#estado)
- [Instalação](#instalação)
- [Início rápido](#início-rápido)
- [Bancos](#bancos)
- [Experimentos](#experimentos)
- [Estrutura](#estrutura)
- [Internacionalização](#internacionalização)
- [Relacionado](#relacionado)
- [Citação](#citação)
- [Comunidade](#comunidade)
- [Contribuir](#contribuir)
- [Licença](#licença)
- [Aviso](#aviso)

## Prova

Reproduzir offline: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.pt-BR.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [Offline primeiro](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · tabelas: [Bancos](#bancos).

Mesma forma de avaliação do demo / guia de experimentos da pesquisa · [Prova](#prova) · [EVAL](docs/EVAL.md):

1. **Base falha** — `scripts/summarize.py` só-positivo deixa créditos de fora. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **PPC no nível da tarefa** — propose · probe · compose sem ler `reference_answer.txt`. · [seleção cega](docs/API_CONTRACT.md#blind-selection)
3. **Nível de harnessing** — harness adotado + experiência caem em `library/` para a próxima tarefa. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| Etapa · [EVAL](docs/EVAL.md) | Contrato offline |
|-------|------------------|
| Harness base | **0%** · Offline primeiro: `make check` · [EVAL](docs/EVAL.md) |
| Após um passo PPC | **100%** · Offline primeiro: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · Offline primeiro: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

Picos do paper em bancos ao vivo (alvos qualitativos, não portas de CI): WorkBuddy **+11.5**, JobBench **+4.5**, LAB partial **+11.8 pp** — veja [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · Offline primeiro](SUPPORT.md#offline-first) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

## Estado

Porta local: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [Offline primeiro](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · shipped: [CHANGELOG](CHANGELOG.md).

| Área · [Prova](#prova) | Estado |
|------|--------|
| Demo offline + Propose–Probe–Compose | ✅ Pronto · [Prova](#prova) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ Pronto · Offline primeiro: `make check` · [Estrutura](#estrutura) |
| Resume / falha de seleção / rejudge-merge | ✅ Testado · Offline primeiro: `make check` · [contrato da API](docs/API_CONTRACT.md#resume) |
| Eval de autoevolução (make self-evolution · make check · TestSelfEvolution*) | ✅ Offline **+100 pt** · [Prova](#prova) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Smoke Live DeepSeek | ✅ **100/100** · Offline primeiro: `make check` · [Prova](#prova) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ Pronto · Offline primeiro: `make check` · [Início rápido](#início-rápido) |
| Adapters JobBench / LAB / WorkBuddy | ✅ Conectado · após Offline: `make check` · [Bancos](#bancos) |
| Live Execute via OpenCode / Codex | ⏳ Precisa de checkouts + credenciais · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| CI local (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ Pronto · Offline primeiro: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.pt-BR.md) |
| Dependabot (gomod / Actions / atualizações de segurança) | ✅ Ativo · Offline primeiro: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ Pronto · [Citação](#citação) |
| READMEs multilíngues + FAQ | ✅ 8 idiomas · FAQ resumo ×8 · Offline primeiro: `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ Offline primeiro: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| Mermaid de arquitetura (×4) | ✅ PPC · modes · packages · c1–c8 · Offline primeiro: `make check` · [Arquitetura](#arquitetura) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · Offline primeiro: `make check` |
| Discussions · política de segurança | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · Offline primeiro: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ Aguarda escopo `workflow` do token · Offline primeiro: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · Local: `make ci-local` |

## Instalação

Guia completo: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.pt-BR.md) · [`--dry-run`/`--seed`](docs/FAQ.pt-BR.md) · [FAQ EN](docs/FAQ.md) · Offline primeiro: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · targets: `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# opcional: instalar CLIs em GOPATH/bin
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**Requisitos**

- Go **1.22+**
- Python **3.x** no `PATH` (o demo materializa `scripts/summarize.py` **dentro do harness de cada run**, não na raiz do repo · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy))
- Caminho live opcional: OpenCode ou Codex, datasets, `SCULPT_*` / keys de provedor · [SETUP](docs/SETUP.md)

Veja [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.pt-BR.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [Offline primeiro](SUPPORT.md#offline-first) · [ordem de leitura](docs/papers/README.md#suggested-reading-order). Copie [`.env.example`](.env.example) → `.env` — nunca faça commit de segredos.

## Início rápido

Caminho sem chaves: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.pt-BR.md) · [Prova](#prova) · [Offline primeiro](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · live: [SETUP](docs/SETUP.md).

```bash
# Propose–Probe–Compose determinístico (Offline primeiro; padrão --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# Prévia do stream de tarefas
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# Pontuar autoevolução: refined + bases → Δ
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

| Comando · [SETUP](docs/SETUP.md) | Papel |
|---------|-------|
| `sculpt-demo` | Propose–Probe–Compose offline · [Prova](#prova) |
| `sculpt` | Runner de bench / live · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | Pontuar refined + bases · Offline primeiro: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Emitir relatório Δ · Offline primeiro: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | Preflight · pronto offline: `make check` · [SETUP](docs/SETUP.md) |

Todo CLI aceita `--help` para flags e semântica de retomada · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

Alvos práticos (GNU Make): `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [CI local](scripts/README.md) · [Prova](#prova).

Caminho sem chaves: `make self-evolution` · `make check` · [Prova](#prova) · [SUPPORT · Offline primeiro](SUPPORT.md#offline-first) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

## Bancos

Pontuação + Δ: [EVAL](docs/EVAL.md) · Offline primeiro: `make self-evolution` · `make check` · `make help` · setup ao vivo: [SETUP](docs/SETUP.md) · picos: [Prova](#prova) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

| Banco · [EVAL](docs/EVAL.md) | Apelido | Foco |
|-----------|-------|------|
| Demo offline | `demo` | Ledger / PPC determinístico · `make self-evolution` · `make check` · [Prova](#prova) · [Offline primeiro](SUPPORT.md#offline-first) |
| JobBench | `jb` | Trabalho profissional · após Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | Trabalho jurídico · após Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · após Offline: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| Flag · [SETUP](docs/SETUP.md) | Significado |
|------|-------------|
| `--k K` | Orçamento de recursão (`R=4k` rollouts, `P=3k` sessões improver) · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | Espaços de nomes `agg` / `seq` · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md) · [Arquitetura](#arquitetura) |
| `--substrate oc \| cx` | OpenCode ou Codex · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | Restringir domínios · Offline primeiro: `make self-evolution` · `make check` · [Arquitetura](#arquitetura) |
| `--max-tasks N` | Teto por domínio · Offline primeiro: `make self-evolution` · `make check` · [Arquitetura](#arquitetura) |
| `--dry-run` | Só prévia do stream · Offline primeiro: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.pt-BR.md) |

Judge e report devem reutilizar o mesmo bench, substrate, `--k`, modes e seed · Offline primeiro: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## Experimentos

FAQ de modos: [paralelo vs sequencial](docs/FAQ.pt-BR.md#parallel-vs-sequential) · Offline primeiro: `make self-evolution` · `make check` · `make help` · [Arquitetura](#arquitetura) · diagrama: [Paralelo explora](#paralelo-explora--sequencial-aprofunda) · [papers](docs/papers/README.md#sculpt--harness²).

| Opção · [Arquitetura](#arquitetura) | Comportamento |
|-------|---------------|
| `--k 1` | Um passo Propose–Probe–Compose · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | Explora pools mais largos, depois compõe · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md) · [Arquitetura](#arquitetura) |
| `--k K --modes sequential` | Refina mais fundo em `K` passos sucessivos · Offline primeiro: `make self-evolution` · `make check` · [FAQ](docs/FAQ.pt-BR.md) · [Arquitetura](#arquitetura) |
| `--substrate cx` | Codex em vez de OpenCode · após Offline: `make check` · [SETUP](docs/SETUP.md) |

Diagrama + FAQ: [Arquitetura · modos](#paralelo-explora--sequencial-aprofunda) · [paralelo vs sequencial](docs/FAQ.pt-BR.md#parallel-vs-sequential).

| Env · [API](docs/API_CONTRACT.md#env) | Papel |
|-----|-------|
| `SCULPT_PHASE_WIDTH` | Concorrência Propose/rollout (padrão `2`) · após Offline: `make check` · [contrato da API](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Retentativas de transporte (padrão `2`) · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | Id do modelo improver (prefixo provider para OpenCode) · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | Modelo solver para execute live · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Id do modelo judge live · após Offline: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | Sobrescreve a raiz de runs · Offline primeiro: `make self-evolution` · `make check` · [contrato da API](docs/API_CONTRACT.md#env) |

Lista completa e chaves de provedor: [docs/SETUP.md](docs/SETUP.md) · modelo [`.env.example`](.env.example). Chaves live só após `make self-evolution` · `make check` · [Offline primeiro](SUPPORT.md#offline-first).

Repita o mesmo comando para **retomar** ([contrato da API](docs/API_CONTRACT.md#resume)). Use uma nova raiz de saída ao mudar modelos ou seleção de tarefas · [Env](docs/API_CONTRACT.md#env).

## Estrutura

Raiz do módulo: [go.mod](go.mod) · contratos: [API](docs/API_CONTRACT.md) · árvore: [Mapa de pacotes](#mapa-de-pacotes) · Offline primeiro: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

| Caminho · [Arquitetura](#arquitetura) | Papel |
|---------|-------|
| `core/tree` | Superfície de harness c1–c8 · Offline primeiro: `make self-evolution` · `make check` · [Arquitetura](#arquitetura) |
| `core/spec` | BenchSpec + seam do adapter · Offline primeiro: `make self-evolution` · `make check` · [Bancos](#bancos) |
| `core/ledger` | Identidade `R=4k` / `P=3k` · Offline primeiro: `make self-evolution` · `make check` · [contrato da API](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | PPC paralelo + sequencial · Offline primeiro: `make self-evolution` · `make check` · [Arquitetura](#arquitetura) |
| `core/selection` | Escolha cega + reflexão · Offline primeiro: `make self-evolution` · `make check` · [contrato da API](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | Espaços de nomes · streams · domínios · Offline primeiro: `make self-evolution` · `make check` · [Arquitetura](#arquitetura) |
| `core/library` | Armazém de experiência por domínio · Offline primeiro: `make self-evolution` · `make check` · [contrato da API](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | Pontuações e Δ · Offline primeiro: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | Adapter / proposer determinístico · Offline primeiro (`make self-evolution` · `make check`) · [Prova](#prova) |
| `runs/` | Raízes de saída local (gitignored — nunca faça commit) · Offline primeiro: `make self-evolution` · `make check` · [contrato da API](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | Chaves de provedor + modelo `SCULPT_*` (copiar → `.env`) · após Offline: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · após Offline: `make check` · [Bancos](#bancos) |
| `substrate` | Superfícies OpenCode / Codex (live; após `make self-evolution` · `make check`) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLIs (padrão `--bench demo` = Offline primeiro; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · Offline primeiro: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · Offline primeiro: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · Offline primeiro: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | CI local (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · Offline primeiro: `make check` |
| Meta da comunidade | Offline primeiro: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub “Cite this repository” · Offline primeiro: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Modelos Issue / PR · CODEOWNERS · Dependabot · Offline primeiro: `make check` |
| [`docs/`](docs/README.md) | Setup · eval · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · FAQ EN · roadmap · releasing · i18n · notas do paper · Offline primeiro: `make check` |

## Internacionalização

Locales e regras de tradução: [docs/i18n](docs/i18n/README.md) · [glossário](docs/i18n/glossary.md) · FAQ stubs ×8 · Offline primeiro: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order) · cobertura: [Estado](#estado).

| Locale · [i18n](docs/i18n/README.md) | Entrada |
|--------|---------|
| English | Offline primeiro: `make check` · [README.md](README.md) |
| 简体中文 | Offline primeiro: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | Offline primeiro: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | Offline primeiro: `make check` · [README.ko.md](README.ko.md) |
| Español | Offline primeiro: `make check` · [README.es.md](README.es.md) |
| Français | Offline primeiro: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | Offline primeiro: `make check` · [README.de.md](README.de.md) |
| Português (BR) | Offline primeiro: `make check` · [README.pt-BR.md](README.pt-BR.md) |

Guia: [docs/i18n/README.md](docs/i18n/README.md) · glossário: [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**Regra:** não traduza comandos, caminhos, flags nem nomes `SCULPT_*` · [i18n](docs/i18n/README.md).
O estado registra isso como **READMEs multilíngues · 8 idiomas** · **Mermaid de arquitetura (×4)** · Offline primeiro (`make self-evolution` · `make check`) · [Estado](#estado) · [Arquitetura](#arquitetura) · [Prova](#prova).

## Relacionado

Método: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · notas: [docs/papers](docs/papers/README.md) · ordem de leitura: [ordem sugerida](docs/papers/README.md#suggested-reading-order) · docs: [docs/README.md](docs/README.md) · plano: [ROADMAP](docs/ROADMAP.md).

- Offline primeiro: [SUPPORT · Offline primeiro](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.pt-BR.md#where-are-the-method-paper-notes) · [ordem de leitura](docs/papers/README.md#suggested-reading-order)
- Pesquisa do método: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- Documentação: [índice de docs](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [contrato da API](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.pt-BR.md) · [FAQ EN](docs/FAQ.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Mantenedores](MAINTAINERS.md) · [CI local](scripts/README.md)

## Citação

Legível por máquina: [CITATION.cff](CITATION.cff) · Offline primeiro: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md#how-do-i-cite-sculpt--harness) · notas: [docs/papers](docs/papers/README.md) · ordem de leitura: [ordem sugerida](docs/papers/README.md#suggested-reading-order) · tags: [RELEASING](docs/RELEASING.md).

Notas do paper: [English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md).
GitHub “Cite this repository” usa [CITATION.cff](CITATION.cff).

Se você usa o método de harnessing recursivo, cite o trabalho original ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)):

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

## Comunidade

Rotas de suporte: [SUPPORT.md](SUPPORT.md) · Offline primeiro: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · mantenedores: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

Se o Sculpt ajuda seu stack de agentes, [⭐ dê uma estrela](https://github.com/linuslin-cto/Sculpt) abra uma [issue](https://github.com/linuslin-cto/Sculpt/issues) para bugs/ideias ou uma [Discussion](https://github.com/linuslin-cto/Sculpt/discussions) para perguntas ([SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [Offline primeiro](SUPPORT.md#offline-first)). Traduções: [docs/i18n](docs/i18n/README.md). Mantenedores: [MAINTAINERS.md](MAINTAINERS.md). Segurança: [SECURITY.md](SECURITY.md) (advisories privados — sem issues públicas).

## Contribuir

Antes de um PR: `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md) · guia: [CONTRIBUTING.md](CONTRIBUTING.md) · vulns: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

Veja [CONTRIBUTING.md](CONTRIBUTING.md). Traduções: [docs/i18n/README.md](docs/i18n/README.md).
Primeira hora: `make self-evolution` · `make check` · `make help` · [Offline primeiro](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order). Antes do PR: `make ci-local` (ou `scripts/ci-local.sh` / `.ps1`; ver `make help`).

## Licença

Termos: [LICENSE](LICENSE) · terceiros: [NOTICE](NOTICE) · Offline primeiro: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · notas do método: [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — veja [LICENSE](LICENSE) · [NOTICE](NOTICE). Offline primeiro: `make check` · [FAQ](docs/FAQ.pt-BR.md).

Método upstream, benches e runners de terceiros mantêm as próprias licenças · [NOTICE](NOTICE) · [Relacionado](#relacionado).
A árvore de pesquisa [harness2](https://github.com/google-research/harness2) **não** é redistribuída como superfície de produto do Sculpt · [Relacionado](#relacionado) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## Aviso

Sculpt é um projeto open-source independente inspirado em pesquisa publicada · Offline primeiro: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.pt-BR.md) · [Relacionado](#relacionado) · [Citação](#citação) · [papers](docs/papers/README.md#sculpt--harness²) · [ordem de leitura](docs/papers/README.md#suggested-reading-order).
**Não** é um produto oficial do Google e não é afiliado ao Google Research · [Citação](#citação).
Veja [NOTICE](NOTICE) e [LICENSE](LICENSE) (`Apache-2.0`).
