# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Install docs note `@v0.1.0` pin beside `@latest`; Status tables link the release
- Document `go install` for all five `cmd/sculpt*` CLIs in README / SETUP
- Related / SUPPORT link the [v0.1.0 release](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0); repo homepage → arXiv method paper
- [MAINTAINERS.md](MAINTAINERS.md); Related links to pkg.go.dev; Community / FAQ / CONTRIBUTING point at maintainers
- [docs/RELEASING.md](docs/RELEASING.md) checklist for cutting the next SemVer tag; Layout / SUPPORT / CONTRIBUTING link it
- GitHub Discussions enabled; Community / FAQ / SUPPORT route questions there
- Discussions badge + issue-template contact link for Q&A
- [docs/README.md](docs/README.md) documentation index / reading order (hero **Docs** · **i18n** links; 60-second start)
- Hero language label `Português (BR)` aligned with the i18n table
- SECURITY.md prefers GitHub private advisories; issue-template / SUPPORT / CoC / MAINTAINERS / CONTRIBUTING / FAQ / docs index link the advisory form
- Layout “Community meta” rows link SUPPORT / SECURITY / CoC / CHANGELOG / CONTRIBUTING / NOTICE / MAINTAINERS across all README locales
- Status tables note Discussions + SECURITY policy; PR template includes `ci-local` checkbox
- Hero security badge (private advisories) on all README locales; ROADMAP notes advisory links
- `.github/CODEOWNERS`; glossary terms for private advisory + ci-local (EN / zh-CN)
- Bug template: Python version + local-CI checkboxes; feature template: Area + CONTRIBUTING ack
- GitHub topics: add `apache2`, `harnessing`
- Hero jump links (Proof / Status / Install / Quick start / Architecture / Citation) on all README locales
- i18n style guide covers jump links + linked community-meta; Makefile help notes Windows `ci-local.ps1`; CONTRIBUTING links CODEOWNERS
- SUPPORT pre-issue checklist: Python version + try `ci-local`
- Proof blocks show `make self-evolution` beside the `go test` one-liner; EVAL docs match
- Community CTAs point at SECURITY private advisories across locales
- Enable Dependabot vulnerability alerts / automated security updates; clarify `ci-local` gate list + exit semantics
- API_CONTRACT Related links: RELEASING · glossary · local CI
- License sections show SPDX `Apache-2.0` id across README locales; docs index / i18n style updated
- Status tables list `CITATION.cff` / Cite this repository
- Package-map Mermaid includes `core/ledger` (linked from recursion + demo); i18n / RELEASING notes updated
- Parallel/sequential Mermaid roots from `--modes` choice node across locales
- Eight-component Mermaid + table use paper ids `c1`…`c8`; Layout `core/tree` uses en-dash `c1–c8`
- Architecture notes `R=4k` / `P=3k` under the end-to-end Mermaid (+ API contract link)
- Quick start shows `make demo` / `make check` shortcuts beside CLI one-liners; SETUP mirrors them
- End-to-end Mermaid subgraph titles include PPC budgets + domain library hint
- FAQ / i18n note `make self-evolution` · `make demo` beside offline one-liners
- Install blocks hint `make help` · `make self-evolution` · `make ci-local`
- Contributing sections remind `ci-local` before opening a PR
- Layout tables list `.github/` (templates · CODEOWNERS · Dependabot); docs index links CODEOWNERS
- GitHub repo description mentions offline +100 pt and 8 locales
- Hero i18n badge (8 locales → docs/i18n) on all README locales
- “Why teams pick Sculpt” adds Offline-first / +100 pt row across locales
- Status tables list multilingual READMEs (8 locales); i18n style guide notes Offline-first + hero badges
- Layout tables link `go.mod` · `Makefile` · `.editorconfig` · `.gitattributes` · `.env.example` · `CITATION.cff` · `docs/` · `.github/` (CODEOWNERS); Community meta includes LICENSE; list `runs/`; i18n guide lists linked Layout paths
- Hero jump links include Layout across locales
- SUPPORT translations row lists the eight README locales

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
