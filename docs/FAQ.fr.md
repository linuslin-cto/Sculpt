# FAQ (Français) — aperçu · anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help

Reponses completes (EN) : [FAQ.md](FAQ.md) · 中文 : [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch : [FAQ.de.md](FAQ.de.md) · Espanol : [FAQ.es.md](FAQ.es.md) · 日本語 : [FAQ.ja.md](FAQ.ja.md) · 한국어 : [FAQ.ko.md](FAQ.ko.md) · pt-BR : [FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub : [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline d'abord** (sans clés API) : `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Ai-je besoin de clés API ?

**Non** pour la démo hors ligne et la plupart des tests unitaires. Préférer les repros Offline :

```bash
make self-evolution
make check
# ou : go test ./demo -run TestSelfEvolution -count=1
# aussi : make help · make ci-local
```

Les benches live (`--substrate oc|cx`) exigent des clés dans `.env` — seulement après la preuve Offline · [.env.example](../.env.example).

## Pourquoi Actions CI ne tourne pas sur mon fork ?

`.github/workflows/` peut rester local tant que le token n'a pas le scope `workflow` ([ROADMAP](ROADMAP.md)). En local :

```bash
make ci-local
# aussi : make check · make self-evolution · make help · FAQ dry-run/seed
# Windows : powershell -File scripts/ci-local.ps1
```

<a id="what-is---dry-run-----seed"></a>
## Que sont `--dry-run` / `--seed` ?

`--dry-run` affiche le flux prévu sans substrate live. `--seed` fixe le RNG (ex. `--seed 7`). Défaut Offline d'abord : `--bench demo`. Détail : [FAQ.md](FAQ.md#what-is---dry-run-----seed) (EN) · [SETUP](SETUP.md) · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## Que signifient `R=4k` / `P=3k` ?

Les budgets scalent avec `--k` : environ **4k** rollouts et **3k** sessions improver pour la profondeur `k`. `--k 1` = une étape Propose–Probe–Compose. Offline d'abord : `make self-evolution` · `make check` · `make help`. Détail : [FAQ.md](FAQ.md#what-does-r4k--p3k-mean) (EN).

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential ?

`parallel` (agg) explore plus large ; `sequential` (seq) approfondit. Offline d'abord : `make self-evolution` · `make check` · `make help`. Détail : [FAQ.md](FAQ.md#parallel-vs-sequential) (EN).
<a id="where-are-the-method-paper-notes"></a>
## Où sont les notes de l'article méthode ?

Dans le dépôt : [docs/papers/README.md](papers/README.md) — [ordre de lecture](papers/README.md#suggested-reading-order) (carte → notes → preuve Offline → arXiv) · [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). Offline d'abord : `make self-evolution` · `make check` · `make help`.
<a id="how-do-i-cite-sculpt--harness"></a>
## Comment citer Sculpt / Harness² ?

GitHub **Cite this repository** ([CITATION.cff](../CITATION.cff)) · Offline d'abord : `make self-evolution` · `make check` · `make help` · [notes](papers/README.md) · [carte](papers/README.md#sculpt--harness²) · [ordre de lecture](papers/README.md#suggested-reading-order). BibTeX : README Citation · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224).
<a id="where-should-i-ask-for-help"></a>
## Où demander de l'aide ?

Voir [SUPPORT.md](../SUPPORT.md) (checklist avant issue : Go / OS / Python / `make self-evolution` · `make check` · `make ci-local` · `make help`). Questions → [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) ; bugs/features → [Issues](https://github.com/linuslin-cto/Sculpt/issues). Sécurité : [SECURITY.md](../SECURITY.md).

## Autres questions

Clés, `summarize.py`, citation et autres → [FAQ.md](FAQ.md) (EN).
