# Support

Issues vs Discussions · Offline first (`make self-evolution` · `make check`) · private security. Docs hub: [docs/README.md](docs/README.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

## Where to get help

| Need | Where |
|------|--------|
| Bugs, feature ideas | [GitHub Issues](https://github.com/linuslin-cto/Sculpt/issues) (bug / feature templates) |
| Questions / show-and-tell | [GitHub Discussions](https://github.com/linuslin-cto/Sculpt/discussions) |
| Docs / setup | [docs hub](docs/README.md) · [SETUP](docs/SETUP.md) · [EVAL](docs/EVAL.md) · [API](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.md#where-should-i-ask-for-help) · [FAQ.de](docs/FAQ.de.md#where-should-i-ask-for-help) · [FAQ.fr](docs/FAQ.fr.md#where-should-i-ask-for-help) · [FAQ.es](docs/FAQ.es.md#where-should-i-ask-for-help) · [FAQ.ja](docs/FAQ.ja.md#where-should-i-ask-for-help) · [FAQ.ko](docs/FAQ.ko.md#where-should-i-ask-for-help) · [FAQ.pt-BR](docs/FAQ.pt-BR.md#where-should-i-ask-for-help) (anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help) · [FAQ 中文](docs/FAQ.zh-CN.md#where-should-i-ask-for-help) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) |
| Releases | [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all](https://github.com/linuslin-cto/Sculpt/releases) · [CHANGELOG](CHANGELOG.md) |
| Translations | [docs/i18n/README.md](docs/i18n/README.md) — 8 README locales (en · zh-CN · ja · ko · es · fr · de · pt-BR) |
| Contributing | [CONTRIBUTING.md](CONTRIBUTING.md) |
| Maintainers | [MAINTAINERS.md](MAINTAINERS.md) |
| Security reports | [SECURITY.md](SECURITY.md) · [private advisory](https://github.com/linuslin-cto/Sculpt/security/advisories/new) — **not** public issues |
| Community norms | [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |

## Before opening an issue

1. Search existing issues for duplicates.
2. Include Go version (`go version`), OS, and the exact command you ran.
3. For offline demo / `summarize.py` failures, include `python --version` (or `python3` / `py`)
   and whether `make self-evolution` · `make check` pass.
4. Prefer a minimal repro; attach `summary.json` paths when relevant (scrub secrets).
5. Try local CI when practical: `make ci-local` (fmt · vet · test · self-evolution · sculpt-check; or `bash scripts/ci-local.sh` /
   `powershell -File scripts/ci-local.ps1`; see `make help`).
6. For live / paid substrate runs, say which provider (`oc` / `cx` / etc.) without pasting keys —
   only after Offline first.
7. For Mermaid / Architecture doc drift, note which locale README and which diagram (E2E · modes · packages · c1–c8).

## Offline first

Most demos and unit tests need **no API keys** (prove the **+100 pt** contract with `make self-evolution` · `make check` · `make help` before live benches):

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
make demo
# or: go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7
# also: make help · make ci-local
```

CLI defaults (`sculpt* --bench demo`) stay Offline first · `make self-evolution` · `make check` · `make help`. Prefer `--dry-run` / `--seed` before live substrates ([FAQ](docs/FAQ.md#what-is---dry-run-----seed)). See [README.md](README.md#proof) · [FAQ](docs/FAQ.md#where-should-i-ask-for-help) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order) · glossary term [Offline-first](docs/i18n/glossary.md) · `make help`.
