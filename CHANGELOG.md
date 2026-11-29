# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/) once tagged releases start.

## [Unreleased]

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
- `Makefile` shortcuts (`test`, `self-evolution`, `demo`, `check`, `help`, `fmt` via `go fmt`, `vet`) and `.editorconfig`
- [docs/ROADMAP.md](docs/ROADMAP.md) for near-term docs / CI / product priorities
- Document local CI equivalent (`go fmt` · `go vet` · tests) in CONTRIBUTING / FAQ while Actions publish awaits `workflow` scope
- `scripts/ci-local.sh` / `scripts/ci-local.ps1` and `make ci-local` for one-shot local gates
- Status tables note local CI ready vs Actions awaiting `workflow` scope
- [scripts/README.md](scripts/README.md) clarifying repo `scripts/` vs harness-local `summarize.py`
- Go module path `github.com/linuslin-cto/Sculpt` with `go install …@latest` docs
- Offline self-evolution demo and dual-track eval notes (deterministic + live DeepSeek smoke)

### Changed

- pkg.go.dev reference badges after module retarget
- Go language version pinned to **1.22** in `go.mod` for broader install support

## Notes

- Tagged releases will appear here as `[x.y.z]` sections with compare links.
- Method paper: [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) (Harness²).
