# FAQ（한국어）— 요약 · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

전체 답변(EN): [FAQ.md](FAQ.md) · 中文: [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch: [FAQ.de.md](FAQ.de.md) · Francais: [FAQ.fr.md](FAQ.fr.md) · Espanol: [FAQ.es.md](FAQ.es.md) · 日本語: [FAQ.ja.md](FAQ.ja.md) · pt-BR: [FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline first**（API 키 불필요）: `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## API 키가 필요한가요?

오프라인 demo와 대부분의 단위 테스트에는 **필요 없습니다**. 가능하면 Offline 재현을 우선하세요:

```bash
make self-evolution
make check
# 또는: go test ./demo -run TestSelfEvolution -count=1
# 또한: make help · make ci-local
```

라이브 벤치(`--substrate oc|cx`)는 `.env` 제공자 키가 필요합니다 — Offline 검증 이후 · [.env.example](../.env.example).

## fork에서 Actions CI가 안 도는 이유는?

`.github/workflows/`는 토큰에 `workflow` 스코프가 생길 때까지 로컬에만 있을 수 있습니다([ROADMAP](ROADMAP.md)). 로컬:

```bash
make ci-local
# 또한: make check · make self-evolution · make help · FAQ dry-run/seed
# Windows: powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## `--dry-run` / `--seed`란?

`--dry-run`은 라이브 substrate 없이 예정 스트림을 보여 줍니다. `--seed`는 RNG를 고정합니다(예: `--seed 7`). 기본값은 오프라인 우선: `--bench demo`. 자세한 내용: [FAQ.md](FAQ.md#what-is---dry-run-----seed)(EN) · [SETUP](SETUP.md) · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## `R=4k` / `P=3k`란?

예산은 `--k`에 비례: 깊이 `k`에서 대략 **4k** 롤아웃과 **3k** improver 세션. `--k 1`은 Propose–Probe–Compose 한 단계. 오프라인 우선: `make self-evolution` · `make check` · `make help`. 상세: [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN).

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential?

`parallel` (agg)는 넓게 탐색, `sequential` (seq)는 깊게 정제. 오프라인 우선: `make self-evolution` · `make check` · `make help`. 상세: [FAQ.md](FAQ.md#parallel-vs-sequential) (EN).
<a id="where-are-the-method-paper-notes"></a>
## 방법 논문 노트는 어디에 있나요?

저장소 안: [docs/papers/README.md](papers/README.md) — [읽는 순서](papers/README.md#suggested-reading-order)(지도 → 노트 → Offline 증명 → arXiv) · [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). 오프라인 우선: `make self-evolution` · `make check` · `make help`.
<a id="how-do-i-cite-sculpt--harness"></a>
## Sculpt / Harness²는 어떻게 인용하나요?

GitHub **Cite this repository**([CITATION.cff](../CITATION.cff)) · 오프라인 우선: `make self-evolution` · `make check` · `make help` · [notes](papers/README.md) · [map](papers/README.md#sculpt--harness²) · [읽는 순서](papers/README.md#suggested-reading-order). BibTeX는 README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).
<a id="where-should-i-ask-for-help"></a>
## 어디에 도움을 요청해야 하나요?

[SUPPORT.md](../SUPPORT.md)를 보세요 (이슈 전 체크: Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`). 질문은 [Discussions](https://github.com/linuslin-cto/Sculpt/discussions), 버그/기능은 [Issues](https://github.com/linuslin-cto/Sculpt/issues). 보안은 [SECURITY.md](../SECURITY.md).

## 그 밖의 질문

키, `summarize.py`, 인용 등 → [FAQ.md](FAQ.md)(EN).
