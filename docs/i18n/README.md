# Internationalization (i18n)

Eight locales share one English source of truth. Offline first: `make self-evolution` · `make check` · `make help` · FAQ ×8 anchors (dry-run / R=4k / parallel / paper-notes / cite / ask-for-help) · [docs hub](../README.md) · [glossary](glossary.md) · [papers](../papers/README.md#sculpt--harness²) · [reading order](../papers/README.md#suggested-reading-order).

Sculpt documentation is maintained with a **primary English tree** and
locale-specific entry points that stay in sync for user-facing pages.

## Languages

Canonical READMEs + dual-language supporting docs. New locale? see [How to add a language](#how-to-add-a-language).

| Locale | Code | Entry | Status |
|--------|------|-------|--------|
| English | `en` | [README.md](../../README.md) | Canonical · Offline first: `make check` |
| 简体中文 | `zh-CN` | [README.zh-CN.md](../../README.zh-CN.md) | Maintained · FAQ stub |
| 日本語 | `ja` | [README.ja.md](../../README.ja.md) | Maintained · FAQ stub |
| 한국어 | `ko` | [README.ko.md](../../README.ko.md) | Maintained · FAQ stub |
| Español | `es` | [README.es.md](../../README.es.md) | Maintained · FAQ stub |
| Français | `fr` | [README.fr.md](../../README.fr.md) | Maintained · FAQ stub |
| Deutsch | `de` | [README.de.md](../../README.de.md) | Maintained · FAQ stub |
| Português (BR) | `pt-BR` | [README.pt-BR.md](../../README.pt-BR.md) | Maintained · FAQ stub |

### Supporting docs

| Topic | English | 简体中文 |
|-------|---------|----------|
| Docs index | [README.md](../README.md) | — |
| Setup | [SETUP.md](../SETUP.md) | [SETUP.zh-CN.md](../SETUP.zh-CN.md) |
| Evaluation | [EVAL.md](../EVAL.md) | [EVAL.zh-CN.md](../EVAL.zh-CN.md) |
| API contract | [API_CONTRACT.md](../API_CONTRACT.md) | [API_CONTRACT.zh-CN.md](../API_CONTRACT.zh-CN.md) |
| FAQ | [FAQ.md](../FAQ.md) | [FAQ.zh-CN.md](../FAQ.zh-CN.md) · [FAQ.de.md](../FAQ.de.md) · [FAQ.fr.md](../FAQ.fr.md) · [FAQ.es.md](../FAQ.es.md) · [FAQ.ja.md](../FAQ.ja.md) · [FAQ.ko.md](../FAQ.ko.md) · [FAQ.pt-BR.md](../FAQ.pt-BR.md) |
| Roadmap | [ROADMAP.md](../ROADMAP.md) | — (English) |
| Releasing | [RELEASING.md](../RELEASING.md) | — (English) |
| Glossary | [glossary.md](glossary.md) | [glossary.zh-CN.md](glossary.zh-CN.md) |
| Paper notes | [papers/README.md](../papers/README.md#sculpt--harness²) | — (EN index + map + zh notes + [reading order](../papers/README.md#suggested-reading-order)) |

FAQ stubs now cover all eight README locales (`FAQ.md` · `FAQ.zh-CN.md` · de · fr · es · ja · ko · pt-BR); deepen as translators land. Other supporting docs may still fall back to English until translated. Offline first: `make self-evolution` · `make check`.

## How to add a language

1. Copy `README.md` → `README.<locale>.md` (BCP-47, e.g. `it`, `ru`). Keep Offline first beats (`make self-evolution` · `make check`). Also stub `docs/FAQ.<locale>.md` from `docs/FAQ.md` (see FAQ ×8).
2. Translate prose only. **Do not** translate:
   - commands (`go run ./cmd/sculpt-demo`)
   - flags (`--k`, `--modes`, `--dry-run`)
   - env vars (`SCULPT_*`)
   - package / file paths
   - code fences and BibTeX
3. Keep the shared language switcher at the top of every localized README:
   ```md
   <a href="README.md">English</a> ·
   <a href="README.zh-CN.md">简体中文</a> ·
   <a href="README.ja.md">日本語</a> ·
   <a href="README.ko.md">한국어</a> ·
   <a href="README.es.md">Español</a> ·
   <a href="README.fr.md">Français</a> ·
   <a href="README.de.md">Deutsch</a> ·
   <a href="README.pt-BR.md">Português (BR)</a> ·
   <a href="docs/README.md">Docs</a> · <a href="docs/i18n/README.md">i18n</a>
   ```
4. Add a row to the table above and link from [README.md](../../README.md).
5. Prefer Mermaid diagrams over binary screenshots so locales share one source.
   Keep all **four** diagrams plus captions (Proof / FAQ / Layout / `core/tree`).
   Hero **Docs** → [docs/README.md](../README.md); hero **i18n** → this page;
   hero **CI** → [scripts/README.md](../../scripts/README.md).

## Style

Keep Offline-first beats, Mermaid ×4, hero jump links, FAQ `--dry-run`/`--seed` · `make help` discoverability, and localized Status/Layout/Benchmarks labels identical in intent across locales.

- Lead with what the reader can **run in 60 seconds**.
- Hero command strip: `make self-evolution` · `make check` · `go test …TestSelfEvolution` · `go run ./cmd/sculpt-demo --k 2` · offline / zero-keys beat.
- Why-teams Offline-first + Proof snippets lead with `make self-evolution` · `make check` (go test as alternate).
- Architecture budget caption · Benchmarks Offline demo · Install footer · Contributing first-hour also mention `make self-evolution` · tip [Suggested reading order](../papers/README.md#suggested-reading-order) on method blurbs · localize Parallel FAQ / `--modes` / Scoring labels.
- Put badges and language links above the fold.
- Hero **jump links** (localized labels, matching TOC anchors): Proof · Status · Install · Quick start · Architecture · Layout · Citation.
- **Four Mermaid diagrams**: end-to-end pipeline (subgraph titles note PPC · `R=4k`/`P=3k` · domain library; budget line → Proof) · parallel vs sequential (from `--modes`; caption → FAQ Parallel vs sequential + `agg`/`seq` + API_CONTRACT; FAQ links back to Architecture) · package map (incl. `core/ledger`; caption → Layout + `go.mod` + Offline first `demo` → SCH/PROP/LED · Proof) · eight components (`c1`…`c8`; caption → `core/tree` + Layout + EVAL).
- Keep these beats in every locale: one-liner · headline results · fine-tune comparison · Why-teams (incl. Offline-first) · Proof before Status (paper peaks + EVAL/FAQ + [SUPPORT · Offline first](../../SUPPORT.md#offline-first); Status incl. 8-locale + Mermaid ×4 + CITATION rows) · CLI map · Experiments modes → Architecture/FAQ · env table (+ SETUP / `.env.example` pointer) · Internationalization (locale table + Status “8 locales · Mermaid ×4” note + dual glossary links EN/zh-CN) · Related (Offline first · `make self-evolution` · method · releases · pkg.go.dev · docs · Local CI) · Community CTA (incl. SECURITY + Offline-first · `make self-evolution` · `make check`) · Contributing first-hour Offline-first · Citation / `CITATION.cff` · License with SPDX `Apache-2.0` · Disclaimer → NOTICE · LICENSE.
- Hero badges include security + i18n-8-locales linking [this page](README.md) + local CI (`ci-local` → [scripts/README.md](../../scripts/README.md)) + Mermaid ×4 → Architecture anchor (percent-encode `×` as `%C3%97`).
- Percent-encode non-ASCII in shields.io badge URLs.
- Mirror section order across locales so anchors stay predictable.
- Layout “Community meta” cells should be markdown links (not backticks-only): SUPPORT · SECURITY · CoC · CHANGELOG · CONTRIBUTING · NOTICE · MAINTAINERS · LICENSE.
- Prefer linked Layout paths for `go.mod`, `Makefile`, `scripts/`, `.editorconfig`, `.gitattributes`, `.env.example`, `CITATION.cff`, `docs/`, `.github/` (→ CODEOWNERS).

## Ownership

Do not invent flags or env vars in locales — mirror English semantics · [API_CONTRACT](../API_CONTRACT.md).

English is the source of truth for behavior and flag semantics.
Locales may adapt metaphors and examples, but must not invent APIs.
