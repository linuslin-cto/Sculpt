# FAQ（한국어）— 요약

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
# 또한: make check · make self-evolution
# Windows: powershell -File scripts/ci-local.ps1
```

## 그 밖의 질문

키, `summarize.py`, `R=4k`/`P=3k`, `--dry-run`/`--seed`, parallel vs sequential, 인용 → [FAQ.md](FAQ.md)(EN). 도움: [SUPPORT](../SUPPORT.md) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions).