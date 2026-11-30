# Changelog

Release how-to: [RELEASING.md](docs/RELEASING.md) · Offline first: `make self-evolution` · `make check` · cite: [CITATION.cff](CITATION.cff) · docs hub: [docs/README.md](docs/README.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

#### Docs & README (i18n)
- FAQ.pt-BR stub completes 8-locale FAQ set; ROADMAP FAQ stubs checked
- FAQ.ko stub + hub/i18n/SUPPORT/README.ko locale cross-links
- FAQ.ja stub + hub/i18n/SUPPORT/README.ja locale cross-links
- FAQ.es stub + hub/i18n/SUPPORT/README.es locale cross-links
- FAQ.fr stub + hub/i18n/SUPPORT/FAQ locale cross-links
- FAQ.de stub + hub/i18n/README.de/FAQ locale cross-links; Makefile Offline target comments
- CLI flag Offline make check tips; SETUP substrate rows; issue config Offline about
- FAQ Actions Offline gate + bug_report repro; feature Alternatives Offline tip
- .gitignore / ROADMAP CI Offline make check siblings
- Layout CITATION · PR/MAINTAINERS · CONTRIBUTING/SECURITY · .env/RELEASING Offline mesh
- CLI Usage Offline banners · Makefile/SUPPORT · locale Status/Proof/flags make check mesh (×8)
- Prior Offline first / make check / locale discoverability pass (condensed; see git history since v0.1.0)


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
