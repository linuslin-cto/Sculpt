<p align="center">
  <img src="https://img.shields.io/badge/Sculpt-%EC%9E%AC%EA%B7%80%EC%A0%81%20%EC%97%90%EC%9D%B4%EC%A0%84%ED%8A%B8%20%ED%95%98%EB%84%A4%EC%8B%B1-0F766E?style=for-the-badge" alt="Sculpt" />
</p>

<h1 align="center">Sculpt</h1>

<p align="center">
  <b>하네스를 조각하고, 가중치는 동결한다.</b> · <a href="#왜-파인튜닝만-하지-않나">파인튜닝</a><br/>
  Go로 구현한 <i>재귀적 에이전트 하네싱</i> —— 모델 주변 시스템을 다듬고, 효과 있던 것을 기억합니다. 오프라인·API 키 없이 <b>+100 pt</b> 입증 · <a href="#실증">실증</a>.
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
  <a href="docs/i18n/README.md"><img src="https://img.shields.io/badge/i18n-8%20%EC%96%B8%EC%96%B4-0F766E" alt="i18n" /></a>
  <a href="scripts/README.md"><img src="https://img.shields.io/badge/CI-ci--local-0F766E" alt="로컬 CI" /></a>
  <a href="#아키텍처"><img src="https://img.shields.io/badge/mermaid-%C3%974-0F766E" alt="Mermaid 아키텍처" /></a>
  <a href="https://go.dev/"><img src="https://img.shields.io/badge/go-1.22+-00ADD8?logo=go&logoColor=white" alt="Go" /></a>
  <a href="https://pkg.go.dev/github.com/linuslin-cto/Sculpt"><img src="https://pkg.go.dev/badge/github.com/linuslin-cto/Sculpt.svg" alt="Go Reference" /></a>
  <a href="https://arxiv.org/abs/2610.14224"><img src="https://img.shields.io/badge/method-arXiv%3A2610.14224-EA4335?logo=arxiv&logoColor=white" alt="Paper" /></a>
  <a href="docs/EVAL.md"><img src="https://img.shields.io/badge/eval-base%20→%20refined%20Δ-FBBC04" alt="Eval" /></a>
  <a href="#실증"><img src="https://img.shields.io/badge/offline%20Δ-%2B100%20pt-brightgreen" alt="Offline delta" /></a>
</p>

<p align="center">
  <a href="#실증"><code>make self-evolution</code></a>
  &nbsp;·&nbsp;
  <a href="#실증"><code>make check</code></a>
  &nbsp;·&nbsp;
  <a href="#실증"><code>go test ./demo -run TestSelfEvolution</code></a>
  &nbsp;·&nbsp;
  <a href="#실증"><code>go run ./cmd/sculpt-demo --k 2</code></a>
  &nbsp;·&nbsp;
  <a href="#실증"><b>오프라인 루프 · API 키 불필요</b></a>
</p>

<p align="center">
  <a href="#실증">실증</a> ·
  <a href="#상태">상태</a> ·
  <a href="#설치">설치</a> ·
  <a href="#빠른-시작">빠른 시작</a> ·
  <a href="#아키텍처">아키텍처</a> ·
  <a href="#레이아웃">레이아웃</a> ·
  <a href="#인용">인용</a>
</p>

---

> **한 줄:** 가중치는 고정. 매 과제에서 **Propose → Probe → Compose**로 더 나은 하네스를 만들고, 증거를 도메인 **library**에 접어 넣습니다.

**하네스**는 모델이 에이전트로 동작하도록 감싸는 전체 시스템입니다 —
프롬프트, 도구, 메모리, 스킬, 스크립트, 오케스트레이션 · [아키텍처](#아키텍처).

**하네싱**은 **모델 가중치를 건드리지 않고** 그 래퍼를 최적화하는 과정입니다 · [파인튜닝](#왜-파인튜닝만-하지-않나) · [실증](#실증).

**Sculpt**는 개방 세계를 위한 Go 프레임워크입니다. 설계 당시 보지 못한 과제를 만나도
가중치를 고정한 채 두 겹의 재귀로 하네스를 개선합니다 —
[Harness²](https://github.com/google-research/harness2)
([논문](https://arxiv.org/abs/2610.14224))와 같은 방법입니다.

| 수준 · [아키텍처](#아키텍처) | 무엇이 일어나는가 |
|------|-------------------|
| **과제** | 대조적 **Propose → Probe → Compose**: *같은* 과제에서 편집·탐침·합성 — 개선 루프에 **정답 피드백 없음** · 오프라인 우선: `make check` · [아키텍처](#아키텍처) · [블라인드 선택](docs/API_CONTRACT.md#blind-selection) |
| **하네싱** | 채택된 하네스와 근거 있는 교훈을 도메인별 **library**에 남겨 다음 과제를 안내 · 오프라인 우선: `make check` · [Library](docs/API_CONTRACT.md#library) |

### 헤드라인 결과

피크와 Δ: [실증](#실증) · 오프라인 우선: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ko.md) · 채점 계약: [EVAL](docs/EVAL.md).

| 신호 | 값 |
|------|-----|
| 오프라인 자기 진화(결정적) | **base 0% → refined 100% (+100 pt)** · 100/100 · [실증](#실증) |
| Live DeepSeek 수리 스모크 | 동일 Δ 계약에서 **100/100** · 오프라인 우선: `make check` · [실증](#실증) |
| 방법 논문 피크(정성) | WorkBuddy **+11.5** · JobBench **+4.5** · LAB partial **+11.8 pp** · 오프라인 우선: `make check` · [EVAL](docs/EVAL.md) |

### 왜 파인튜닝만 하지 않나?

가중치는 동결 — 하네스를 적응 · [실증](#실증) · [Library](docs/API_CONTRACT.md#library) · 방법: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

| 접근 · [실증](#실증) | 가중치 변경? | 새 도메인 적응 비용 |
|------|--------------|---------------------|
| Fine-tuning / RL | 예 | 높음 — 데이터·GPU·재배포 · 오프라인 우선: `make check` · [실증](#실증) |
| Prompt만 | 아니오 | 낮음 — 취약, 기억 없음 · 오프라인 우선: `make check` · [Library](docs/API_CONTRACT.md#library) |
| **Sculpt 하네싱** | **아니오** | **증거를 도메인 library에 재사용** · 오프라인 우선: `make check` · [실증](#실증) · [Library](docs/API_CONTRACT.md#library)  · [FAQ](docs/FAQ.ko.md) |

하네싱 열은 오프라인으로 검증: [실증](#실증) · `make self-evolution` · `make check` · 가중치 없이 **+100 pt**.

## 왜 Sculpt인가

비교: [파인튜닝](#왜-파인튜닝만-하지-않나) · 실증: [실증](#실증) · `make self-evolution` · `make check` · `make help` · 채점: [EVAL](docs/EVAL.md) · 방법: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

| 역량 · [아키텍처](#아키텍처) | 왜 중요한가 |
|------|-------------|
| **가중치 동결** | 이득은 모두 모델 *주변*에서 · 오프라인 우선: `make check` · `make help` · [파인튜닝](#왜-파인튜닝만-하지-않나) |
| **맹목 선택** | Improver(개선기)는 채점기를 보지 않음 — 참값 누수 없음 · `core/selection` · 오프라인 우선: `make check` · [레이아웃](#레이아웃) · [블라인드 선택](docs/API_CONTRACT.md#blind-selection) |
| **Go 네이티브** | `BenchmarkAdapter` 시임, 단일 바이너리 CLI, 초 단위 테스트 · 오프라인 우선: `make check` · [pkg.go.dev](https://pkg.go.dev/github.com/linuslin-cto/Sculpt) · [빠른 시작](#빠른-시작) · [레이아웃](#레이아웃) |
| **두 가지 재귀 모드** | 병렬(`agg`)은 더 넓게 · 순차(`seq`)는 더 깊게 · 오프라인 우선: `make check` · [아키텍처](#병렬은-넓게--순차는-깊게) · [FAQ](docs/FAQ.ko.md#parallel-vs-sequential) |
| **명시적 예산** | `R=4k` rollouts · `P=3k` improver 세션 · 오프라인 우선: `make check` · [FAQ](docs/FAQ.ko.md#what-does-r4k--p3k-mean) · [Budget identity](docs/API_CONTRACT.md#budget-identity) |
| **벤치 준비** | JobBench · LAB · WorkBuddy-Bench · 오프라인 demo · [벤치마크](#벤치마크) · [EVAL](docs/EVAL.md) · [실증](#실증) |
| **오프라인 우선** | API 키 없이 **+100 pt** 입증 (`make self-evolution` · `make check` · `make help`) · [FAQ](docs/FAQ.ko.md) · [실증](#실증) · [읽는 순서](docs/papers/README.md#suggested-reading-order) |

## 아키텍처

계약: [API](docs/API_CONTRACT.md) · 패키지 트리: [레이아웃](#레이아웃) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md) · 흐름: [엔드투엔드 파이프라인](#엔드투엔드-파이프라인) · 방법: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

### 엔드투엔드 파이프라인

Propose→Probe→Compose 흐름: [아키텍처](#아키텍처) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · 계약: [API](docs/API_CONTRACT.md) · 방법 맵: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart LR
  subgraph Task["과제 수준 · PPC · R=4k / P=3k"]
    H0["베이스 하네스 H₀"] --> EXE["실행기 A"]
    EXE --> E0["참조 실행 e⁰"]
    E0 --> PROP["Propose<br/>불변 + 도메인 편집"]
    PROP --> PROBE["Probe<br/>동일 과제 · 참값 없음"]
    PROBE --> COMP["Compose<br/>행동 대비"]
    COMP --> Hstar["채택 하네스 H*"]
  end

  subgraph Level["하네싱 수준 · domain library"]
    Hstar --> REFL["Reflect + 경험"]
    REFL --> LIB["도메인 라이브러리 R"]
    LIB -.->|"다음 Propose 안내"| PROP
  end

  Q["과제 qₜ"] --> EXE
  Hstar --> OUT["산출물 + summary.json"]
```

예산은 `--k`에 비례: **R=4k** rollouts · **P=3k** improver 세션 ([API 계약](docs/API_CONTRACT.md)) · 오프라인 우선: `make self-evolution` · `make check` · [실증](#실증).

### 병렬은 넓게 · 순차는 깊게

모드 FAQ: [병렬 vs 순차](docs/FAQ.ko.md#parallel-vs-sequential) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · 레시피: [실험](#실험) · 대조: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

```mermaid
flowchart TB
  MODE["--modes parallel | sequential"]
  MODE --> Par
  MODE --> Seq
  subgraph Par["병렬 · agg"]
    P1["K 일반 + K 도메인 후보"] --> P2["동일 과제에서 탐침"]
    P2 --> P3["대비에서 Compose"]
  end
  subgraph Seq["순차 · seq"]
    S1["PPC 1단계"] --> S2["PPC 2단계"]
    S2 --> S3["… K까지"]
  end
```

플래그 `--modes` · 네임스페이스 `agg` / `seq` · 오프라인 우선: `make self-evolution` · `make check` · [FAQ · 병렬 vs 순차](docs/FAQ.ko.md#parallel-vs-sequential) · [API 계약](docs/API_CONTRACT.md).

### 패키지 맵

트리 ↔ 디렉터리: [레이아웃](#레이아웃) · 모듈: [`go.mod`](go.mod) · 오프라인 우선: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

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

[레이아웃](#레이아웃) · 모듈 [`go.mod`](go.mod) · 오프라인 우선 `demo`(`make self-evolution` · `make check`) → SCH · PROP · LED · [실증](#실증).

### 여덟 가지 편집 가능 구성 요소

방법 논문과 정렬 — Sculpt가 읽고 쓰고 검증하는 표면 · [아키텍처](#아키텍처) · [paper notes](docs/papers/README.md):

| 컨텍스트 (c1–c4) · [아키텍처](#아키텍처) | 도구 루프 (c5–c6) | 오케스트레이션 (c7–c8) |
|----------|-----------|----------------|
| c1 system prompt · c2 guardrails · c3 memory · c4 skills | c5 tool guidance · c6 scripts | c7 subagents · c8 plugins · 오프라인 우선: `make check` · [레이아웃](#레이아웃) · [EVAL](docs/EVAL.md) |

```mermaid
flowchart LR
  subgraph C["컨텍스트 · c1–c4"]
    c1["c1 system prompt"] --- c2["c2 guardrails"]
    c2 --- c3["c3 memory"]
    c3 --- c4["c4 skills"]
  end
  subgraph T["도구 루프 · c5–c6"]
    c5["c5 tool guidance"] --- c6["c6 scripts"]
  end
  subgraph O["오케스트레이션 · c7–c8"]
    c7["c7 subagents"] --- c8["c8 plugins"]
  end
  C --- T --- O
```

구현은 `core/tree` — [레이아웃](#레이아웃) · 오프라인 우선: `make self-evolution` · `make check` · 방법 표면 c1–c8 · [EVAL](docs/EVAL.md) · 대조: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

## 목차

문서 허브: [docs/README.md](docs/README.md) · [FAQ](docs/FAQ.ko.md) · [FAQ EN](docs/FAQ.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers · Sculpt ↔ Harness²](docs/papers/README.md#sculpt--harness²) · [오프라인 우선](SUPPORT.md#offline-first) · `make self-evolution` · `make check`.

- [왜 파인튜닝만 하지 않나?](#왜-파인튜닝만-하지-않나)
- [왜 Sculpt인가](#왜-sculpt인가)
- [아키텍처](#아키텍처)
- [실증](#실증)
- [상태](#상태)
- [설치](#설치)
- [빠른 시작](#빠른-시작)
- [벤치마크](#벤치마크)
- [실험](#실험)
- [레이아웃](#레이아웃)
- [국제화](#국제화)
- [관련](#관련)
- [인용](#인용)
- [커뮤니티](#커뮤니티)
- [기여](#기여)
- [라이선스](#라이선스)
- [면책](#면책)

## 실증

오프라인 재현: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.ko.md#what-is---dry-run-----seed) · [EVAL](docs/EVAL.md) · [오프라인 우선](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · 표: [벤치마크](#벤치마크).

연구 데모 / 실험 가이드와 같은 평가 형태 · [실증](#실증) · [EVAL](docs/EVAL.md):

1. **베이스 실패** — 양수만 더하는 `scripts/summarize.py`가 대변을 누락. · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy)
2. **과제 수준 PPC** — `reference_answer.txt`를 읽지 않고 propose · probe · compose. · [블라인드 선택](docs/API_CONTRACT.md#blind-selection)
3. **하네싱 수준** — 채택 하네스와 경험이 `library/`에 들어가 다음 과제를 안내. · [Library](docs/API_CONTRACT.md#library)

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
```

| 단계 · [EVAL](docs/EVAL.md) | 오프라인 계약 |
|------|----------------|
| 베이스 하네스 | **0%** · 오프라인 우선: `make check` · [EVAL](docs/EVAL.md) |
| PPC 1회 후 | **100%** · 오프라인 우선: `make check` · [EVAL](docs/EVAL.md) |
| Δ | **+100 pt** · 오프라인 우선: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) · [Adoption](docs/API_CONTRACT.md#adoption) |

라이브 벤치 논문 피크(정성 목표, CI 게이트 아님): WorkBuddy **+11.5**, JobBench **+4.5**, LAB partial **+11.8 pp** — [docs/EVAL.md](docs/EVAL.md) · [FAQ](docs/FAQ.md) · `make self-evolution` · `make check` · [SUPPORT · 오프라인 우선](SUPPORT.md#offline-first) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

## 상태

로컬 게이트: `make ci-local` · `make self-evolution` · `make check` · `make help` · [scripts/README](scripts/README.md) · [오프라인 우선](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · 출시: [CHANGELOG](CHANGELOG.md).

| 영역 · [실증](#실증) | 상태 |
|------|------|
| 오프라인 demo + Propose–Probe–Compose | ✅ 준비됨 · [실증](#실증) |
| Tree · ledger · recursion · selection · schedule · library · judge | ✅ 준비됨 · 오프라인 우선: `make check` · [레이아웃](#레이아웃) |
| Resume / 선택 실패 / rejudge-merge | ✅ 검증됨 · 오프라인 우선: `make check` · [API 계약](docs/API_CONTRACT.md#resume) |
| 자기 진화 평가(`make self-evolution` · `make check` · `TestSelfEvolution*`) | ✅ 오프라인 **+100 pt** · [실증](#실증) · [Adoption](docs/API_CONTRACT.md#adoption) |
| Live DeepSeek 수리 스모크 | ✅ **100/100** · 오프라인 우선: `make check` · [실증](#실증) |
| CLI: `sculpt` · `sculpt-demo` · `sculpt-judge` · `sculpt-report` · `sculpt-check` | ✅ 준비됨 · 오프라인 우선: `make check` · [빠른 시작](#빠른-시작) |
| JobBench / LAB / WorkBuddy 어댑터 | ✅ 연결됨 · 오프라인 후: `make check` · [벤치마크](#벤치마크) |
| OpenCode / Codex Live Execute | ⏳ checkout + 자격 증명 필요 · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| 로컬 CI (`make ci-local` · sculpt-check · `scripts/ci-local.*`) | ✅ 준비됨 · 오프라인 우선: `make check` · [scripts](scripts/README.md)  · [FAQ](docs/FAQ.ko.md) |
| Dependabot (gomod / Actions / 보안 업데이트) | ✅ 활성 · 오프라인 우선: `make check` · [dependabot.yml](.github/dependabot.yml) |
| Cite this repository (`CITATION.cff`) | ✅ 준비됨 · [인용](#인용) |
| 다국어 README + FAQ | ✅ 8개 언어 · FAQ 요약 ×8 · 오프라인 우선: `make check` · ([i18n](docs/i18n/README.md)) |
| Method paper notes | ✅ 오프라인 우선: `make check` · [docs/papers](docs/papers/README.md) · [map](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) |
| 아키텍처 Mermaid (×4) | ✅ PPC · modes · packages · c1–c8 · 오프라인 우선: `make check` · [아키텍처](#아키텍처) |
| Tagged release | ✅ [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · 오프라인 우선: `make check` |
| Discussions · 보안 정책 | ✅ [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · 오프라인 우선: `make check` · [SECURITY](SECURITY.md) |
| GitHub Actions workflow | ⏳ token `workflow` scope 대기 · 오프라인 우선: `make check` · [FAQ](docs/FAQ.md#why-wont-ci-run-on-my-forks-actions) · 로컬: `make ci-local` |

## 설치

전체 가이드: [docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.ko.md) · [`--dry-run`/`--seed`](docs/FAQ.ko.md) · [FAQ EN](docs/FAQ.md) · 오프라인 우선: `make self-evolution` · `make check` · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · 타깃: `make help` · [Makefile](Makefile).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution
make check
# or: go test ./...
# also: make ci-local

# 선택: CLI를 GOPATH/bin에 설치
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest
```

**요구 사항**

- Go **1.22+**
- `PATH`의 Python **3.x** (demo가 **각 run harness 안**에 `scripts/summarize.py`를 생성. 저장소 루트 아님 · [FAQ](docs/FAQ.md#where-is-scriptssummarizepy))
- 선택적 라이브 경로: OpenCode 또는 Codex, 데이터셋, `SCULPT_*` / 프로바이더 키 · [SETUP](docs/SETUP.md)

[docs/SETUP.md](docs/SETUP.md) · [FAQ](docs/FAQ.ko.md) · [FAQ EN](docs/FAQ.md) · `make self-evolution` · `make check` · [오프라인 우선](SUPPORT.md#offline-first) · [읽는 순서](docs/papers/README.md#suggested-reading-order) 참고. [`.env.example`](.env.example) → `.env` 로 복사 — 비밀은 커밋하지 마세요.

## 빠른 시작

제로 키 경로: `make self-evolution` · `make check` · `make help` · [FAQ dry-run/seed](docs/FAQ.ko.md) · [실증](#실증) · [오프라인 우선](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · 라이브: [SETUP](docs/SETUP.md).

```bash
# 결정적 Propose–Probe–Compose (오프라인 우선; 기본 --bench demo)
go run ./cmd/sculpt-demo --output runs/demo --k 2
go run ./cmd/sculpt-demo --output runs/demo-s7 --k 1 --seed 7
# or: make demo   # --k 1 --seed 7

# 과제 스트림 미리보기
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run

# 자기 진화 점수: refined + bases → Δ
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --modes parallel
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

사전 점검:

```bash
go run ./cmd/sculpt-check --bench demo --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
# or: make check   # demo bench
```

### CLI 맵

| 명령 · [SETUP](docs/SETUP.md) | 역할 |
|------|------|
| `sculpt-demo` | 오프라인 Propose–Probe–Compose · [실증](#실증) |
| `sculpt` | Bench / live runner · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `sculpt-judge` | refined + bases 채점 · 오프라인 우선: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-report` | Δ 리포트 출력 · 오프라인 우선: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `sculpt-check` | 사전 점검 · 오프라인 준비: `make check` · [SETUP](docs/SETUP.md) |

모든 CLI는 `--help`로 플래그와 재개 의미를 확인할 수 있습니다 · [SETUP](docs/SETUP.md) · [Resume](docs/API_CONTRACT.md#resume).

편의 타깃(GNU Make): `make help` · `make test` · `make self-evolution` · `make demo` · `make check` · `make fmt` · `make vet` · `make ci-local` · [Makefile](Makefile) · [로컬 CI](scripts/README.md) · [실증](#실증).

제로 키 경로: `make self-evolution` · `make check` · [실증](#실증) · [SUPPORT · 오프라인 우선](SUPPORT.md#offline-first) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

## 벤치마크

채점과 Δ: [EVAL](docs/EVAL.md) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · 라이브 설정: [SETUP](docs/SETUP.md) · 피크: [실증](#실증) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

| 벤치마크 · [EVAL](docs/EVAL.md) | 별칭 | 초점 |
|----------|------|------|
| 오프라인 demo | `demo` | 결정적 ledger / PPC · `make self-evolution` · `make check` · [실증](#실증) · [오프라인 우선](SUPPORT.md#offline-first) |
| JobBench | `jb` | 전문 업무 · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| LAB | `lab` | 법률 업무 · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |
| WorkBuddy-Bench | `wb` | Office · web · code · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) |

```bash
go run ./cmd/sculpt --bench demo --k 1 --seed 7 --dry-run
go run ./cmd/sculpt --bench jb --substrate oc --k 1 --modes parallel --dry-run
```

| 플래그 · [SETUP](docs/SETUP.md) | 의미 |
|--------|------|
| `--k K` | 재귀 예산 (`R=4k` rollouts, `P=3k` improver 세션) · 오프라인 우선: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ko.md#what-does-r4k--p3k-mean) |
| `--modes parallel,sequential` | `agg` / `seq` 네임스페이스 · 오프라인 우선: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ko.md) · [아키텍처](#아키텍처) |
| `--substrate oc \| cx` | OpenCode 또는 Codex · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `--only-domains …` | 도메인 제한 · 오프라인 우선: `make self-evolution` · `make check` · [아키텍처](#아키텍처) |
| `--max-tasks N` | 도메인당 상한 · 오프라인 우선: `make self-evolution` · `make check` · [아키텍처](#아키텍처) |
| `--dry-run` | 스트림 미리보기만 · 오프라인 우선: `make self-evolution` · `make check` · [SETUP](docs/SETUP.md) · [FAQ](docs/FAQ.ko.md) |

judge와 report는 동일한 bench, substrate, `--k`, modes, seed를 재사용해야 합니다 · 오프라인 우선: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md).

## 실험

모드 FAQ: [병렬 vs 순차](docs/FAQ.ko.md#parallel-vs-sequential) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [아키텍처](#아키텍처) · 다이어그램: [병렬은 넓게 · 순차는 깊게](#병렬은-넓게--순차는-깊게) · [papers](docs/papers/README.md#sculpt--harness²).

| 옵션 · [아키텍처](#아키텍처) | 동작 |
|------|------|
| `--k 1` | Propose–Probe–Compose 1회 · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md#what-does-r4k--p3k-mean) |
| `--k K --modes parallel` | 더 넓은 후보를 탐침한 뒤 합성 · 오프라인 우선: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ko.md) · [아키텍처](#아키텍처) |
| `--k K --modes sequential` | `K`번 연속으로 더 깊게 정제 · 오프라인 우선: `make self-evolution` · `make check` · [FAQ](docs/FAQ.ko.md) · [아키텍처](#아키텍처) |
| `--substrate cx` | Codex 사용 · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |

다이어그램 + FAQ: [아키텍처 · 모드](#병렬은-넓게--순차는-깊게) · [병렬 vs 순차](docs/FAQ.ko.md#parallel-vs-sequential).

| 환경 변수 · [API](docs/API_CONTRACT.md#env) | 역할 |
|-----------|------|
| `SCULPT_PHASE_WIDTH` | Propose/rollout 동시성 (기본 `2`) · 오프라인 후: `make check` · [API 계약](docs/API_CONTRACT.md#env) |
| `SCULPT_TRANSPORT_ATTEMPTS` | 전송 재시도 (기본 `2`) · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_IMPROVER_MODEL` | 개선기 모델 id (OpenCode는 provider 접두사) · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_SOLVER_MODEL` | 라이브 실행 솔버 모델 · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_JUDGE_MODEL` | Live judge 모델 id · 오프라인 후: `make check` · [SETUP](docs/SETUP.md) |
| `SCULPT_RUNS_DIR` | runs 루트 재정의 · 오프라인 우선: `make self-evolution` · `make check` · [API 계약](docs/API_CONTRACT.md#env) |

전체 목록과 프로바이더 키:  [docs/SETUP.md](docs/SETUP.md) · 템플릿 [`.env.example`](.env.example). 라이브 키는 `make self-evolution` · `make check` · [오프라인 우선](SUPPORT.md#offline-first) 이후.

같은 명령을 반복하면 **재개**됩니다 ([API 계약](docs/API_CONTRACT.md#resume)). 모델이나 과제 선택을 바꿀 때는 새 출력 루트를 쓰세요 · [Env](docs/API_CONTRACT.md#env).

## 레이아웃

모듈 루트: [go.mod](go.mod) · 계약: [API](docs/API_CONTRACT.md) · 트리: [패키지 맵](#패키지-맵) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

| 경로 · [아키텍처](#아키텍처) | 역할 |
|------|------|
| `core/tree` | c1–c8 하네스 표면 · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [아키텍처](#아키텍처) |
| `core/spec` | BenchSpec + 어댑터 시임 · 오프라인 우선: `make self-evolution` · `make check` · [벤치마크](#벤치마크) |
| `core/ledger` | `R=4k` / `P=3k` 항등식 · 오프라인 우선: `make self-evolution` · `make check` · [API 계약](docs/API_CONTRACT.md#budget-identity) |
| `core/recursion` | 병렬 + 순차 PPC · 오프라인 우선: `make self-evolution` · `make check` · [아키텍처](#아키텍처) |
| `core/selection` | 맹목 선택 + 성찰 · 오프라인 우선: `make self-evolution` · `make check` · [API 계약](docs/API_CONTRACT.md#blind-selection) |
| `core/schedule` | 네임스페이스 · 스트림 · 도메인 · 오프라인 우선: `make self-evolution` · `make check` · [아키텍처](#아키텍처) |
| `core/library` | 도메인별 경험 저장소 · 오프라인 우선: `make self-evolution` · `make check` · [API 계약](docs/API_CONTRACT.md#library) |
| `core/judge` · `eval` · `report` | 점수와 Δ · 오프라인 우선: `make self-evolution` · `make check` · [EVAL](docs/EVAL.md) |
| `demo` | 결정적 어댑터 / proposer · 오프라인 우선(`make self-evolution` · `make check`) · [실증](#실증) |
| `runs/` | 로컬 출력 루트(gitignored — 커밋 금지) · 오프라인 우선: `make self-evolution` · `make check` · [API 계약](docs/API_CONTRACT.md#env) |
| [`.env.example`](.env.example) | 프로바이더 키 + `SCULPT_*` 템플릿(복사 → `.env`) · 오프라인 후: `make check` |
| `benchmarks/*` | jb · lab · wb · discovery · 오프라인 후: `make check` · [벤치마크](#벤치마크) |
| `substrate` | OpenCode / Codex 표면 (라이브; `make self-evolution` · `make check` 이후) · [SETUP](docs/SETUP.md) |
| `cmd/sculpt*` | CLI (기본 `--bench demo` = 오프라인 우선; `make check`) · [SETUP](docs/SETUP.md) |
| [`go.mod`](go.mod) | Module `github.com/linuslin-cto/Sculpt` · Go **1.22** · 오프라인 우선: `make check` |
| [`.editorconfig`](.editorconfig) | UTF-8 · LF · Go tabs · Markdown/YAML spaces · 오프라인 우선: `make check` |
| [`.gitattributes`](.gitattributes) | Linguist: prefer Go over Markdown docs · 오프라인 우선: `make check` |
| [`Makefile`](Makefile) | `help` · `test` · `self-evolution` · `demo` · `check` · `fmt` · `vet` · `ci-local` |
| [`scripts/`](scripts/README.md) | 로컬 CI (`make ci-local` · sculpt-check · `ci-local.sh` / `.ps1`) · 오프라인 우선: `make check` |
| 커뮤니티 메타 | 오프라인 우선: `make check` · [SUPPORT](SUPPORT.md) · [SECURITY](SECURITY.md) · [CODE_OF_CONDUCT](CODE_OF_CONDUCT.md) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md) · [NOTICE](NOTICE) · [MAINTAINERS](MAINTAINERS.md) · [LICENSE](LICENSE) |
| [`CITATION.cff`](CITATION.cff) | GitHub 「Cite this repository」 · 오프라인 우선: `make check` · `make help` |
| [`.github/`](.github/CODEOWNERS) | Issue / PR 템플릿 · CODEOWNERS · Dependabot · 오프라인 우선: `make check` |
| [`docs/`](docs/README.md) | Setup · eval · [FAQ.ko](docs/FAQ.ko.md) · FAQ EN · roadmap · releasing · i18n · 논문 노트 · 오프라인 우선: `make check` |

## 국제화

로케일과 번역 규칙: [docs/i18n](docs/i18n/README.md) · [용어집](docs/i18n/glossary.md) · FAQ 요약 ×8 · 오프라인 우선: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [papers](docs/papers/README.md#sculpt--harness²) · 범위: [상태](#상태).

| 로케일 · [i18n](docs/i18n/README.md) | 진입점 |
|--------|--------|
| English | 오프라인 우선: `make check` · `make help` · [README.md](README.md) |
| 简体中文 | 오프라인 우선: `make check` · [README.zh-CN.md](README.zh-CN.md) |
| 日本語 | 오프라인 우선: `make check` · [README.ja.md](README.ja.md) |
| 한국어 | 오프라인 우선: `make check` · [README.ko.md](README.ko.md) |
| Español | 오프라인 우선: `make check` · [README.es.md](README.es.md) |
| Français | 오프라인 우선: `make check` · [README.fr.md](README.fr.md) |
| Deutsch | 오프라인 우선: `make check` · [README.de.md](README.de.md) |
| Português (BR) | 오프라인 우선: `make check` · [README.pt-BR.md](README.pt-BR.md) |

가이드: [docs/i18n/README.md](docs/i18n/README.md) · 용어집: [glossary.md](docs/i18n/glossary.md) · [glossary.zh-CN.md](docs/i18n/glossary.zh-CN.md).

**규칙:** 명령, 경로, 플래그, `SCULPT_*` 이름은 번역하지 마세요 · [i18n](docs/i18n/README.md).
상태는 **다국어 README · 8개 언어** · **아키텍처 Mermaid (×4)** · 오프라인 우선(`make self-evolution` · `make check`) 로 추적합니다 · [상태](#상태) · [아키텍처](#아키텍처) · [실증](#실증).

## 관련

방법: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · 노트: [docs/papers](docs/papers/README.md) · 읽는 순서: [권장 읽는 순서](docs/papers/README.md#suggested-reading-order) · docs: [docs/README.md](docs/README.md) · 계획: [ROADMAP](docs/ROADMAP.md).

- 오프라인 우선:  [SUPPORT · 오프라인 우선](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · `make ci-local` · [FAQ](docs/FAQ.ko.md#where-are-the-method-paper-notes) · [읽는 순서](docs/papers/README.md#suggested-reading-order)
- 방법 연구: [Harness²](https://github.com/google-research/harness2) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224)
- Releases: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all releases](https://github.com/linuslin-cto/Sculpt/releases)
- 문서: [docs 색인](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [API 계약](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.ko.md) · [FAQ EN](docs/FAQ.md) · [FAQ.pt-BR](docs/FAQ.pt-BR.md) · [papers](docs/papers/README.md#sculpt--harness²) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) · [i18n](docs/i18n/README.md) · [Changelog](CHANGELOG.md) · [Support](SUPPORT.md) · [Security](SECURITY.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [메인터너](MAINTAINERS.md) · [로컬 CI](scripts/README.md)

## 인용

기계 가독: [CITATION.cff](CITATION.cff) · 오프라인 우선: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md#how-do-i-cite-sculpt--harness) · 노트: [docs/papers](docs/papers/README.md) · 읽는 순서: [권장 읽는 순서](docs/papers/README.md#suggested-reading-order) · 태그: [RELEASING](docs/RELEASING.md).

논문 노트: [English](docs/papers/2610.14224_en.md) · [中文](docs/papers/Harness2_zh-CN.md).
GitHub 「Cite this repository」는 [CITATION.cff](CITATION.cff).

재귀적 하네싱 방법을 사용할 경우 원작을 인용해 주세요 ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)):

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

## 커뮤니티

지원 경로: [SUPPORT.md](SUPPORT.md) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md#where-should-i-ask-for-help) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) · 유지보수: [MAINTAINERS.md](MAINTAINERS.md) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

Sculpt가 도움이 되었다면 [⭐ Star](https://github.com/linuslin-cto/Sculpt) 해 주시고, 버그/아이디어는 [Issues](https://github.com/linuslin-cto/Sculpt/issues), 질문은 [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) ([SUPPORT.md](SUPPORT.md) · `make self-evolution` · `make check` · [오프라인 우선](SUPPORT.md#offline-first)). 번역은 [docs/i18n](docs/i18n/README.md). 메인터너: [MAINTAINERS.md](MAINTAINERS.md). 보안 보고: [SECURITY.md](SECURITY.md) (private advisory — 공개 이슈 금지).

## 기여

PR 전: `make ci-local` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md) · 가이드: [CONTRIBUTING.md](CONTRIBUTING.md) · 취약점: [SECURITY.md](SECURITY.md) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

[CONTRIBUTING.md](CONTRIBUTING.md) 참고. 번역은 [docs/i18n/README.md](docs/i18n/README.md).
첫 시간: `make self-evolution` · `make check` · `make help` · [오프라인 우선](SUPPORT.md#offline-first) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order). PR 전: `make ci-local` (또는 `scripts/ci-local.sh` / `.ps1`; `make help` 참고).

## 라이선스

조건: [LICENSE](LICENSE) · 서드파티: [NOTICE](NOTICE) · 오프라인 우선: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · 방법 노트: [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).

Apache **2.0** (`Apache-2.0`) — [LICENSE](LICENSE) · [NOTICE](NOTICE). 오프라인 우선: `make check` · `make help` · [FAQ](docs/FAQ.ko.md).

업스트림 방법·벤치·서드파티 runner는 각자의 라이선스를 유지합니다 · [NOTICE](NOTICE) · [관련](#관련).
[harness2](https://github.com/google-research/harness2) 연구 트리는 Sculpt 제품 면으로 재배포하지 않습니다 · [관련](#관련) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).

## 면책

Sculpt는 공개 연구에서 영감을 받은 독립 오픈소스 프로젝트입니다 · 오프라인 우선: [SUPPORT](SUPPORT.md#offline-first) · `make self-evolution` · `make check` · `make help` · [FAQ](docs/FAQ.ko.md) · [관련](#관련) · [인용](#인용) · [papers](docs/papers/README.md#sculpt--harness²) · [읽는 순서](docs/papers/README.md#suggested-reading-order).
Google 공식 제품이 아니며 Google Research와 제휴 관계도 없습니다 · [인용](#인용).
[NOTICE](NOTICE) 및 [LICENSE](LICENSE)(`Apache-2.0`)를 참고하세요.
