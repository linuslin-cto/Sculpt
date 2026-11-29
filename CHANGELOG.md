# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

#### Docs & README (i18n)

- Hero: jump links (Proof · Status · Install · Quick start · Architecture · Layout · Citation), security + i18n-8 badges, language label `Português (BR)`
- Status: Discussions · SECURITY · CITATION.cff · 8-locale READMEs · Dependabot · release tag
- Why-teams: Offline-first / +100 pt; License: SPDX `Apache-2.0`; Proof / Quick start / Install: `make self-evolution` · `make demo` · `make check` · `make help` · `ci-local`
- Mermaid: `--modes` root · `core/ledger` · `c1`…`c8` · PPC budgets / domain library subgraph titles · `R=4k`/`P=3k` note
- Layout: linked `go.mod` · `Makefile` · `scripts/` · `.editorconfig` · `.gitattributes` · `.env.example` · `CITATION.cff` · `docs/` · `.github/` (CODEOWNERS); Community meta + LICENSE; `runs/`
- Docs index / SETUP / EVAL / FAQ / API_CONTRACT / RELEASING / i18n style / SUPPORT translations (8 locales) / CONTRIBUTING (`ci-local`, CODEOWNERS, `.editorconfig`)
- `go install` for five `cmd/sculpt*` CLIs; `@v0.1.0` pin; Related → release · pkg.go.dev · arXiv homepage
- Disclaimer sections point at NOTICE · LICENSE (`Apache-2.0`); i18n style lists that beat
- Internationalization sections note Status “8 locales” tracking; i18n style lists that beat
- Glossary: Offline-first term (EN / zh-CN); Internationalization dual-links both glossaries
- Proof: align paper-peak footer + link [SUPPORT · Offline first](SUPPORT.md#offline-first); SUPPORT Offline-first lists `make self-evolution` / `make demo`
- FAQ / docs index: Offline-first ↔ SUPPORT + glossary cross-links
- Install / EVAL / CONTRIBUTING: Offline-first SUPPORT pointer
- Quick start CLI map: zero-key → Proof + SUPPORT; SETUP / ROADMAP Offline-first discoverability
- Mermaid parallel/seq: caption with `--modes` · `agg`/`seq` · FAQ Parallel vs sequential (FAQ ↔ Architecture)
- Mermaid package map: caption → Layout + `go.mod`
- Mermaid E2E budget line → Proof; c1–c8 caption → `core/tree` + Layout
- Community / Contributing: Offline-first first-hour; scripts/README self-evolution → SUPPORT + Proof
- Status: Architecture Mermaid (×4) row; GitHub topic `offline-first`
- Internationalization: Status note also tracks Mermaid ×4
- Hero: `ci-local` badge → scripts/README.md
- Related: Local CI → scripts/README.md; GitHub topic `mermaid`
- Glossary: Architecture Mermaid (×4); ci-local notes hero badge; RELEASING Status/badge checklist
- FAQ / API_CONTRACT: R=4k/P=3k → Architecture Mermaid

#### Community & security

- SECURITY private advisories linked from issue-template / SUPPORT / CoC / MAINTAINERS / CONTRIBUTING / FAQ / docs / Community CTAs / hero badge
- [MAINTAINERS.md](MAINTAINERS.md); Discussions + badge; [CODEOWNERS](.github/CODEOWNERS); enriched bug/feature templates; topics `apache2` · `harnessing`
- Dependabot vulnerability alerts / security updates; repo description mentions offline +100 pt and 8 locales

## [0.1.0] - 2026-11-29

First public tagged release of Sculpt on GitHub.

### Added

- Community health docs: `SUPPORT.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, `CHANGELOG.md`, `NOTICE`
- `.gitattributes` so GitHub language stats favor Go over Markdown docs
- GitHub issue templates (bug / feature) under `.github/ISSUE_TEMPLATE/`
- Pull request template under `.github/pull_request_template.md`
- Multilingual READMEs (`en`, `zh-CN`, `ja`, `ko`, `es`, `fr`, `de`, `pt-BR`) with shared Mermaid architecture diagrams
- English i18n glossary (`docs/i18n/glossary.md`) as the canonical term list
- `CITATION.cff` for GitHub “Cite this repository” (software + preferred Harness² paper)
- Expanded `.env.example` aligned with `docs/SETUP.md` (provider keys + optional `SCULPT_*`)
- Dependabot (`.github/dependabot.yml`) for Go modules and GitHub Actions
- [docs/FAQ.md](docs/FAQ.md) / [docs/FAQ.zh-CN.md](docs/FAQ.zh-CN.md) for first-hour questions; SETUP/EVAL/API_CONTRACT cross-link FAQ
- `Makefile` shortcuts (`test`, `self-evolution`, `demo`, `check`, `help`, `fmt` via `go fmt`, `vet`, `ci-local`) and `.editorconfig`
- [docs/ROADMAP.md](docs/ROADMAP.md) for near-term docs / CI / product priorities
- Local CI scripts: `scripts/ci-local.sh` / `scripts/ci-local.ps1` (+ [scripts/README.md](scripts/README.md))
- Go module path `github.com/linuslin-cto/Sculpt` with `go install …@latest` docs
- Offline self-evolution demo and dual-track eval notes (deterministic + live DeepSeek smoke)

### Changed

- pkg.go.dev reference badges after module retarget
- Go language version pinned to **1.22** in `go.mod` for broader install support

### Known gaps

- GitHub Actions workflow publish still needs a token with `workflow` scope
- Live benches need substrate checkouts + credentials

## Notes

- Method paper: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) (Harness²).

[Unreleased]: https://github.com/linuslin-cto/Sculpt/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0
