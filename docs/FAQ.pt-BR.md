# FAQ (Portugues Brasil) — resumo

Respostas completas (EN): [FAQ.md](FAQ.md) · 中文: [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch: [FAQ.de.md](FAQ.de.md) · Francais: [FAQ.fr.md](FAQ.fr.md) · Espanol: [FAQ.es.md](FAQ.es.md) · 日本語: [FAQ.ja.md](FAQ.ja.md) · 한국어: [FAQ.ko.md](FAQ.ko.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline primeiro** (sem chaves de API): `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Preciso de chaves de API?

**Nao** para a demo offline e a maioria dos testes unitarios. Prefira repros Offline:

```bash
make self-evolution
make check
# ou: go test ./demo -run TestSelfEvolution -count=1
# tambem: make help · make ci-local
```

Benches live (`--substrate oc|cx`) precisam de chaves em `.env` — so depois da prova Offline · [.env.example](../.env.example).

## Por que o Actions CI nao roda no meu fork?

`.github/workflows/` pode ficar so local ate o token ter scope `workflow` ([ROADMAP](ROADMAP.md)). Localmente:

```bash
make ci-local
# tambem: make check · make self-evolution
# Windows: powershell -File scripts/ci-local.ps1
```

## Mais perguntas

Chaves, `summarize.py`, `R=4k`/`P=3k`, `--dry-run`/`--seed`, parallel vs sequential, citacao → [FAQ.md](FAQ.md) (EN). Ajuda: [SUPPORT](../SUPPORT.md) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions).