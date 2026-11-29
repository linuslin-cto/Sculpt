# Support

## Where to get help

| Need | Where |
|------|--------|
| Bugs, feature ideas | [GitHub Issues](https://github.com/linuslin-cto/Sculpt/issues) (bug / feature templates) |
| Questions / show-and-tell | [GitHub Discussions](https://github.com/linuslin-cto/Sculpt/discussions) |
| Docs / setup | [docs/SETUP.md](docs/SETUP.md) · [docs/EVAL.md](docs/EVAL.md) · [docs/API_CONTRACT.md](docs/API_CONTRACT.md) · [FAQ](docs/FAQ.md) · [FAQ 中文](docs/FAQ.zh-CN.md) · [Roadmap](docs/ROADMAP.md) · [Releasing](docs/RELEASING.md) |
| Releases | [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0) · [all](https://github.com/linuslin-cto/Sculpt/releases) |
| Translations | [docs/i18n/README.md](docs/i18n/README.md) |
| Contributing | [CONTRIBUTING.md](CONTRIBUTING.md) |
| Maintainers | [MAINTAINERS.md](MAINTAINERS.md) |
| Security reports | [SECURITY.md](SECURITY.md) — **not** public issues |
| Community norms | [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |

## Before opening an issue

1. Search existing issues for duplicates.
2. Include Go version (`go version`), OS, and the exact command you ran.
3. Prefer a minimal repro; attach `summary.json` paths when relevant (scrub secrets).
4. For live / paid substrate runs, say which provider (`oc` / `cx` / etc.) without pasting keys.

## Offline first

Most demos and unit tests need **no API keys**:

```bash
go test ./demo -run TestSelfEvolution -count=1
go run ./cmd/sculpt-demo --k 2
```

See [README.md](README.md) for the full CLI map.
