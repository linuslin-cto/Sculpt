# FAQ (Español) — resumen · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

Respuestas completas (EN): [FAQ.md](FAQ.md) · 中文: [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch: [FAQ.de.md](FAQ.de.md) · Francais: [FAQ.fr.md](FAQ.fr.md) · 日本語: [FAQ.ja.md](FAQ.ja.md) · 한국어: [FAQ.ko.md](FAQ.ko.md) · pt-BR: [FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline primero** (sin claves API): `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Necesito claves API?

**No** para la demo offline y la mayoria de tests unitarios. Prefiera repros Offline:

```bash
make self-evolution
make check
# o: go test ./demo -run TestSelfEvolution -count=1
# también: make help · make ci-local
```

Los benches live (`--substrate oc|cx`) requieren claves en `.env` — solo despues de la prueba Offline · [.env.example](../.env.example).

## Por que no corre Actions CI en mi fork?

`.github/workflows/` puede quedar local hasta que el token tenga scope `workflow` ([ROADMAP](ROADMAP.md)). En local:

```bash
make ci-local
# también: make check · make self-evolution · make help · FAQ dry-run/seed
# Windows: powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## Qué son `--dry-run` / `--seed`?

`--dry-run` muestra el flujo previsto sin substrate en vivo. `--seed` fija el RNG (ej. `--seed 7`). Default Offline primero: `--bench demo`. Detalle: [FAQ.md](FAQ.md#what-is---dry-run-----seed) (EN) · [SETUP](SETUP.md) · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## Qué significan `R=4k` / `P=3k`?

Los presupuestos escalan con `--k`: unos **4k** rollouts y **3k** sesiones improver para profundidad `k`. `--k 1` = un paso Propose–Probe–Compose. Offline primero: `make self-evolution` · `make check` · `make help`. Detalle: [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN).

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential?

`parallel` (agg) explora más ancho; `sequential` (seq) profundiza. Offline primero: `make self-evolution` · `make check` · `make help`. Detalle: [FAQ.md](FAQ.md#parallel-vs-sequential) (EN).
<a id="where-are-the-method-paper-notes"></a>
## Dónde están las notas del paper de método?

En el repo: [docs/papers/README.md](papers/README.md) — [orden de lectura](papers/README.md#suggested-reading-order) (mapa → notas → prueba Offline → arXiv) · [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). Offline primero: `make self-evolution` · `make check` · `make help`.
<a id="how-do-i-cite-sculpt--harness"></a>
## Cómo cito Sculpt / Harness²?

GitHub **Cite this repository** ([CITATION.cff](../CITATION.cff)) · Offline primero: `make self-evolution` · `make check` · `make help` · [notas](papers/README.md) · [mapa](papers/README.md#sculpt--harness²) · [orden de lectura](papers/README.md#suggested-reading-order). BibTeX: README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).
<a id="where-should-i-ask-for-help"></a>
## ¿Dónde pedir ayuda?

Ver [SUPPORT.md](../SUPPORT.md) (checklist antes de issues: Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`). Preguntas → [Discussions](https://github.com/linuslin-cto/Sculpt/discussions); bugs/features → [Issues](https://github.com/linuslin-cto/Sculpt/issues). Seguridad: [SECURITY.md](../SECURITY.md).

## Más preguntas

Claves, `summarize.py`, cita y más → [FAQ.md](FAQ.md) (EN).
