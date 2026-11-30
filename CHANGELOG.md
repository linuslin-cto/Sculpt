# Changelog

Release how-to: [RELEASING.md](docs/RELEASING.md) · cite: [CITATION.cff](CITATION.cff) · docs hub: [docs/README.md](docs/README.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

#### Docs & README (i18n)
- FAQ.zh header · core/benchmarks Offline make check godocs
- FAQ Offline code block make check · eval/judge/report/config godoc
- SUPPORT Offline block make check · judge/report/DemoReady tips
- sculpt/demo CLI tips · PR/bug Offline make check
- SETUP/glossary/i18n + preflight godoc Offline make check
- CONTRIBUTING/FAQ/SUPPORT/scripts/ROADMAP · sculpt-check Ready tip
- EVAL/SECURITY/MAINTAINERS/papers-map Offline make check
- Locale zero-key seconds · API/papers/CoC/CITATION make check
- Docs hub + remaining locale zero-key paths make check
- Quick start / zero-key paths Offline make check (×8)
- Proof Offline intros make check (×8) · API Related Offline/ci-local
- EVAL Related/gates · Community Support routes Offline first (×8)
- Layout scripts row · SECURITY: ci-local sculpt-check (verified locally)
- Why-teams Offline first make check (×8)
- RELEASING/SUPPORT/MAINTAINERS/papers: ci-local sculpt-check note
- FAQ/CONTRIBUTING/issue Local CI contact: sculpt-check gate
- glossary/Status/FAQ/ROADMAP/PR: ci-local includes sculpt-check
- Benchmarks Offline demo make check (×8) · ci-local sculpt-check gate
- Status Local gate make check (×8) · docs hub ops
- Install Offline first intros (×8) · papers header make check
- Makefile Offline first header/help · demo/check target notes
- Condensed Unreleased Offline discoverability bullets; restored Community & security section
- pt-BR/ko Status-i18n make check · locale i18n Offline SUPPORT intros
- Status/i18n Offline make check beats (×8)
- Citation Offline first (×8) · ci-local headers make check
- Disclaimer Offline first (×8) · feature_request/gitattributes Offline tips
- locale License Offline first (×7) · bug_report Offline tip
- PR template/i18n package-map caption/EN License/Dependabot Offline tips
- package-map Offline first caption (×8) · issues/ROADMAP Offline tips
- locale Community/Contributing make check (zh/ja/ko/es/fr/de/pt)
- zh Arch + EN Community/Contributing + glossary self-evolution make check
- ja Related + FAQ.zh + Architecture Offline make check
- Prior Offline first / make check / Layout / godoc / locale discoverability pass (condensed; see git history since v0.1.0)


#### Community & security

- SECURITY private advisories linked from templates / SUPPORT / CoC / MAINTAINERS / CONTRIBUTING / FAQ / Community / hero
- [MAINTAINERS.md](MAINTAINERS.md); Discussions; [CODEOWNERS](.github/CODEOWNERS); Dependabot security updates
- Topics: `apache2` · `harnessing` · `offline-first` · `mermaid`; description mentions offline +100 pt and 8 locales
- Issue/PR templates: Offline-first + Mermaid ×4 checklist hints; feature area `architecture / Mermaid`; SUPPORT Mermaid-drift tip; MAINTAINERS Offline-first; condensed Unreleased docs bullets
- CONTRIBUTING / i18n how-to: Mermaid ×4 + caption sync; hero CI → scripts/README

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
