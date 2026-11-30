# Sculpt documentation

Suggested reading order for newcomers · method path: [papers reading order](papers/README.md#suggested-reading-order).
Language switchers on the root READMEs link here as **Docs**.

## 60-second start

Clone → Offline proof (`make self-evolution` · `make check` · `make help`) → then [SETUP](SETUP.md) / [FAQ](FAQ.md) · method: [reading order](papers/README.md#suggested-reading-order).

```bash
git clone https://github.com/linuslin-cto/Sculpt.git && cd Sculpt
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
# also: make help · make ci-local
# or install: go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@v0.1.0
```

Latest release: [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [CHANGELOG](../CHANGELOG.md) · cite: [CITATION.cff](../CITATION.cff) · Languages: [i18n](i18n/README.md) · Help: [Discussions](https://github.com/linuslin-cto/Sculpt/discussions)

## Start here

Pick a first doc by job — overview, install, FAQ, eval contract, Offline first, or [papers](papers/README.md) · [reading order](papers/README.md#suggested-reading-order).

| Doc | Why |
|-----|-----|
| [../README.md](../README.md) | Product overview, Mermaid ×4 architecture, quick start, Offline-first (`make self-evolution` · `make check`) · [reading order](papers/README.md#suggested-reading-order) |
| [SETUP.md](SETUP.md) · [SETUP.zh-CN.md](SETUP.zh-CN.md) | Install, env, substrates · Offline: `make check` · then [reading order](papers/README.md#suggested-reading-order) |
| [FAQ.md](FAQ.md) · [FAQ.zh-CN.md](FAQ.zh-CN.md) · [FAQ.de.md](FAQ.de.md) · [FAQ.fr.md](FAQ.fr.md) · [FAQ.es.md](FAQ.es.md) · [FAQ.ja.md](FAQ.ja.md) · [FAQ.ko.md](FAQ.ko.md) · [FAQ.pt-BR.md](FAQ.pt-BR.md) | First-hour questions (keys, `summarize.py`, `R=4k`/`P=3k`, `--dry-run`/`--seed`, parallel vs sequential, CI; shared HTML anchors incl. paper-notes/cite/ask-for-help) · Offline first: `make check` · `make help` |
| [EVAL.md](EVAL.md) · [EVAL.zh-CN.md](EVAL.zh-CN.md) | Judge / report / +100 pt contract · peaks vs [map](papers/README.md#sculpt--harness²) |
| [../SUPPORT.md#offline-first](../SUPPORT.md#offline-first) | Zero-key path before live benches · `make self-evolution` · `make check` |
| [papers/README.md](papers/README.md#sculpt--harness²) | Method ↔ product map (PPC, `R`/`P`, c1–c8) · [reading order](papers/README.md#suggested-reading-order) |

## Deepen

Contracts, locales, paper notes — after the Offline path works.

| Doc | Why |
|-----|-----|
| [API_CONTRACT.md](API_CONTRACT.md) · [API_CONTRACT.zh-CN.md](API_CONTRACT.zh-CN.md) | Runtime invariants (`R=4k`, resume, library) · after Offline: [reading order](papers/README.md#suggested-reading-order) |
| [i18n/README.md](i18n/README.md) | Locale guide + [glossary](i18n/glossary.md) · Offline: `make check` |
| [papers/](papers/README.md) · [2610.14224_en.md](papers/2610.14224_en.md) · [Harness2_zh-CN.md](papers/Harness2_zh-CN.md) | Method notes + [map](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order) · [arXiv](https://arxiv.org/abs/2610.14224) |

## Project ops

Ship / support / security surfaces. Local gate: `make ci-local` · `make check` · [scripts](../scripts/README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

| Doc | Why |
|-----|-----|
| [ROADMAP.md](ROADMAP.md) | Near-term priorities · Offline: `make check` |
| [RELEASING.md](RELEASING.md) | Cut a SemVer tag · Offline gate: `make check` |
| [../CHANGELOG.md](../CHANGELOG.md) | What shipped |
| [../SUPPORT.md](../SUPPORT.md) | Issues vs Discussions · [Offline first](../SUPPORT.md#offline-first) |
| [../SECURITY.md](../SECURITY.md) | Private vulnerability reports · Offline: `make check` ([advisory form](https://github.com/linuslin-cto/Sculpt/security/advisories/new)) |
| [../CONTRIBUTING.md](../CONTRIBUTING.md) · [../MAINTAINERS.md](../MAINTAINERS.md) · [CODEOWNERS](../.github/CODEOWNERS) | Contribute / maintain |

Offline first: `make self-evolution` · `make check` · CLIs default `--bench demo`. Local CI: `make ci-local` · [`scripts/ci-local.sh`](../scripts/ci-local.sh) / [`.ps1`](../scripts/ci-local.ps1) · `make help` · FAQ [`--dry-run`/`--seed`](FAQ.md#what-is---dry-run-----seed).
