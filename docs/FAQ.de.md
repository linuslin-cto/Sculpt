# FAQ (Deutsch) — Kurzübersicht · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

Vollständige Antworten (EN): [FAQ.md](FAQ.md) · 中文：[FAQ.zh-CN.md](FAQ.zh-CN.md) · Francais：[FAQ.fr.md](FAQ.fr.md) · Espanol：[FAQ.es.md](FAQ.es.md) · 日本語：[FAQ.ja.md](FAQ.ja.md) · 한국어：[FAQ.ko.md](FAQ.ko.md) · pt-BR：[FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub: [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline first** (keine API-Keys): `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Brauche ich API-Keys?

**Nein** für die Offline-Demo und die meisten Unit-Tests. Bevorzugen Sie Offline-Repros:

```bash
make self-evolution
make check
# oder: go test ./demo -run TestSelfEvolution -count=1
# auch: make help · make ci-local
```

Live-Benchmarks (`--substrate oc|cx`) brauchen Provider-Keys in `.env` — erst nach Offline-Proof · [.env.example](../.env.example).

## Warum läuft Actions CI auf meinem Fork nicht?

`.github/workflows/` kann lokal bleiben, bis das Token `workflow`-Scope hat ([ROADMAP](ROADMAP.md)). Lokal:

```bash
make ci-local
# auch: make check · make self-evolution · make help · FAQ dry-run/seed
# Windows: powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## Was ist `--dry-run` / `--seed`?

`--dry-run` zeigt die geplante Stream-Reihenfolge ohne Live-Substrate. `--seed` fixiert RNG (Beispiel `--seed 7`). Defaults bleiben Offline first: `--bench demo`. Details: englische [FAQ.md](FAQ.md#what-is---dry-run-----seed) · [SETUP](SETUP.md) · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## Was bedeuten `R=4k` / `P=3k`?

Budgets skalieren mit `--k`: grob **4k** Rollouts und **3k** Improver-Sessions bei Rekursionstiefe `k`. `--k 1` = ein Propose–Probe–Compose-Schritt. Offline first: `make self-evolution` · `make check` · `make help`. Detail: [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN).

<a id="parallel-vs-sequential"></a>
## Parallel vs Sequential?

`parallel` (agg) erkundet breiter; `sequential` (seq) vertieft. Offline first: `make self-evolution` · `make check` · `make help`. Detail: [FAQ.md](FAQ.md#parallel-vs-sequential) (EN).
<a id="where-are-the-method-paper-notes"></a>
## Wo sind die Methoden-Paper-Notizen?

In-Repo: [docs/papers/README.md](papers/README.md) — [Lesereihenfolge](papers/README.md#suggested-reading-order) (Karte → Notizen → Offline-Proof → arXiv) · [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). Offline first: `make self-evolution` · `make check` · `make help`.
<a id="how-do-i-cite-sculpt--harness"></a>
## Wie zitiere ich Sculpt / Harness²?

GitHub **Cite this repository** ([CITATION.cff](../CITATION.cff)) · Offline first: `make self-evolution` · `make check` · `make help` · [paper notes](papers/README.md) · [map](papers/README.md#sculpt--harness²) · [Lesereihenfolge](papers/README.md#suggested-reading-order). BibTeX: README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).
<a id="where-should-i-ask-for-help"></a>
## Wo finde ich Hilfe?

Siehe [SUPPORT.md](../SUPPORT.md) (Checkliste vor Issues: Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`). Fragen in [Discussions](https://github.com/linuslin-cto/Sculpt/discussions), Bugs/Features in [Issues](https://github.com/linuslin-cto/Sculpt/issues). Sicherheit: [SECURITY.md](../SECURITY.md).

## Weitere Fragen

Keys, `summarize.py`, Zitation und weitere Themen → englische [FAQ.md](FAQ.md).
