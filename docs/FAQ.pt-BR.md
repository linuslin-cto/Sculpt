# FAQ (Portugues Brasil) — resumo · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

Respostas completas (EN): [FAQ.md](FAQ.md) · 中文: [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch: [FAQ.de.md](FAQ.de.md) · Francais: [FAQ.fr.md](FAQ.fr.md) · Espanol: [FAQ.es.md](FAQ.es.md) · 日本語: [FAQ.ja.md](FAQ.ja.md) · 한국어: [FAQ.ko.md](FAQ.ko.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline primeiro** (sem chaves de API): `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Preciso de chaves de API?

**Nao** para a demo offline e a maioria dos testes unitarios. Prefira repros Offline:

```bash
make self-evolution
make check
# ou: go test ./demo -run TestSelfEvolution -count=1
# também: make help · make ci-local
```

Benches live (`--substrate oc|cx`) precisam de chaves em `.env` — so depois da prova Offline · [.env.example](../.env.example).

## Por que o Actions CI nao roda no meu fork?

`.github/workflows/` pode ficar so local ate o token ter scope `workflow` ([ROADMAP](ROADMAP.md)). Localmente:

```bash
make ci-local
# também: make check · make self-evolution · make help · FAQ dry-run/seed
# Windows: powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## O que são `--dry-run` / `--seed`?

`--dry-run` mostra o fluxo planejado sem substrate ao vivo. `--seed` fixa o RNG (ex. `--seed 7`). Padrão Offline primeiro: `--bench demo`. Detalhe: [FAQ.md](FAQ.md#what-is---dry-run-----seed) (EN) · [SETUP](SETUP.md) · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## O que significam `R=4k` / `P=3k`?

Orçamentos escalam com `--k`: cerca de **4k** rollouts e **3k** sessões improver na profundidade `k`. `--k 1` = um passo Propose–Probe–Compose. Offline primeiro: `make self-evolution` · `make check` · `make help`. Detalhe: [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN).

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential?

`parallel` (agg) explora mais largo; `sequential` (seq) aprofunda. Offline primeiro: `make self-evolution` · `make check` · `make help`. Detalhe: [FAQ.md](FAQ.md#parallel-vs-sequential) (EN).
<a id="where-are-the-method-paper-notes"></a>
## Onde estão as notas do paper de método?

No repo: [docs/papers/README.md](papers/README.md) — [ordem de leitura](papers/README.md#suggested-reading-order) (mapa → notas → prova Offline → arXiv) · [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). Offline primeiro: `make self-evolution` · `make check` · `make help`.
<a id="how-do-i-cite-sculpt--harness"></a>
## Como cito Sculpt / Harness²?

GitHub **Cite this repository** ([CITATION.cff](../CITATION.cff)) · Offline primeiro: `make self-evolution` · `make check` · `make help` · [notas](papers/README.md) · [mapa](papers/README.md#sculpt--harness²) · [ordem de leitura](papers/README.md#suggested-reading-order). BibTeX: README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).
<a id="where-should-i-ask-for-help"></a>
## Onde pedir ajuda?

Veja [SUPPORT.md](../SUPPORT.md) (checklist antes de issues: Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`). Perguntas → [Discussions](https://github.com/linuslin-cto/Sculpt/discussions); bugs/features → [Issues](https://github.com/linuslin-cto/Sculpt/issues). Segurança: [SECURITY.md](../SECURITY.md).

## Mais perguntas

Chaves, `summarize.py`, citação e mais → [FAQ.md](FAQ.md) (EN).
