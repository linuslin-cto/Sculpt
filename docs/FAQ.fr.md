# FAQ (Français) — aperçu

Reponses completes (EN) : [FAQ.md](FAQ.md) · 中文 : [FAQ.zh-CN.md](FAQ.zh-CN.md) · Deutsch : [FAQ.de.md](FAQ.de.md) · Espanol : [FAQ.es.md](FAQ.es.md) · 日本語 : [FAQ.ja.md](FAQ.ja.md) · 한국어 : [FAQ.ko.md](FAQ.ko.md) · pt-BR : [FAQ.pt-BR.md](FAQ.pt-BR.md) · Hub : [docs/README.md](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

**Offline d'abord** (sans clés API) : `make self-evolution` · `make check` · [SUPPORT · Offline first](../SUPPORT.md#offline-first).

## Ai-je besoin de clés API ?

**Non** pour la demo hors ligne et la plupart des tests unitaires. Preferer les repros Offline :

```bash
make self-evolution
make check
# ou : go test ./demo -run TestSelfEvolution -count=1
# aussi : make help · make ci-local
```

Les benches live (`--substrate oc|cx`) exigent des clés dans `.env` — seulement apres la preuve Offline · [.env.example](../.env.example).

## Pourquoi Actions CI ne tourne pas sur mon fork ?

`.github/workflows/` peut rester local tant que le token n'a pas le scope `workflow` ([ROADMAP](ROADMAP.md)). En local :

```bash
make ci-local
# aussi : make check · make self-evolution
# Windows : powershell -File scripts/ci-local.ps1
```

## Autres questions

Clés, `summarize.py`, `R=4k`/`P=3k`, `--dry-run`/`--seed`, parallel vs sequential, citation → [FAQ.md](FAQ.md) (EN). Aide : [SUPPORT](../SUPPORT.md) · [Discussions](https://github.com/linuslin-cto/Sculpt/discussions).