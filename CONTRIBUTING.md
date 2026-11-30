# Contributing to Sculpt

First hour: `make self-evolution` · `make check` · before a PR: `make ci-local` · [SUPPORT · Offline first](SUPPORT.md#offline-first) · [FAQ dry-run/seed](docs/FAQ.md#what-is---dry-run-----seed) · [ask for help](docs/FAQ.md#where-should-i-ask-for-help) · [scripts](scripts/README.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

Thanks for helping improve Sculpt. This project is a Go implementation of
recursive agent harnessing ideas; keep the surface small, tested, and named
`sculpt` / `SCULPT_*`.

## Development setup

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make test
make self-evolution
make check
# or: go test ./... && go test ./demo -run TestSelfEvolution -count=1
# also: make ci-local
```

Go module path: `github.com/linuslin-cto/Sculpt`. CLIs default to `--bench demo` (Offline first). Offline-first demo and most unit
tests need Go + Python 3 on `PATH` — start [Offline first](SUPPORT.md#offline-first) (`make self-evolution` · `make check`)
before live substrates. Do not commit `.env`, API keys, or run artifacts under
`runs/`.

## Workflow

1. Prefer a focused change (one concern per PR). Offline first: `make self-evolution` · `make check` before live-bench work.
2. Match existing package layout and error/resume semantics in `docs/API_CONTRACT.md`.
3. Add or update tests next to the code you touch.
4. Run the local CI equivalent (GitHub Actions workflow is pending `workflow`
   token scope — see [docs/ROADMAP.md](docs/ROADMAP.md)):

   ```bash
   make ci-local   # fmt · vet · test · self-evolution · sculpt-check
   # or: bash scripts/ci-local.sh
   # Windows: powershell -File scripts/ci-local.ps1
   # also: make help
   ```

5. Update docs when behavior or flags change — English first, then locales
   (see [docs/i18n/README.md](docs/i18n/README.md)). Note user-facing
   highlights in [CHANGELOG.md](CHANGELOG.md) under **Unreleased**.

## Code style

- Follow [`.editorconfig`](.editorconfig) (UTF-8 · LF · Go tabs · Markdown/YAML spaces).
- Keep public names and CLI flags stable; rename only with a clear migration note.
- Prefer small helpers over deep abstraction.
- Never log or persist secrets; scrub env in judge/score paths when dumping context.
- Dependency bumps may arrive via Dependabot (`.github/dependabot.yml`); keep PRs focused.

## Documentation & translations

- `README.md` is the source of truth (English). Keep Offline first beats (`make self-evolution` · `make check`) in every locale · `make help`.
- Localized READMEs: `README.<locale>.md` (e.g. `README.zh-CN.md`). FAQ stubs: `docs/FAQ.<locale>.md` (de · fr · es · ja · ko · pt-BR; anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help) · [`--dry-run`/`--seed`](docs/FAQ.md#what-is---dry-run-----seed) · Offline: `make check` · `make help`.
- Keep section order aligned across languages.
- Do **not** translate commands, paths, flag names, or `SCULPT_*` variables.
- Architecture Mermaid ×4 (E2E · modes · packages · c1–c8) and their captions must stay in sync across locales — see [docs/i18n/README.md](docs/i18n/README.md).

## Issues & PRs

- See [SUPPORT.md](SUPPORT.md) for where to ask questions vs. report bugs. Prefer Offline proof (`make self-evolution` · `make check`) in bug reports.
- Issues use the GitHub forms under `.github/ISSUE_TEMPLATE/`.
- PRs use [`.github/pull_request_template.md`](.github/pull_request_template.md)
  — fill Summary + Test plan checkboxes.
- Describe the problem or goal, what you changed, and how you tested.
- Link related issues when applicable.
- For live-bench work, say which substrate (`oc` / `cx`) and whether credentials
  were required (never paste secrets).

## Code of conduct

Please follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Security

See [SECURITY.md](SECURITY.md) or open a
[private advisory](https://github.com/linuslin-cto/Sculpt/security/advisories/new).
Never paste secrets into issues or PRs.

## Maintainers

See [MAINTAINERS.md](MAINTAINERS.md) and [`.github/CODEOWNERS`](.github/CODEOWNERS).
Maintainers cutting a release should follow [docs/RELEASING.md](docs/RELEASING.md).

## License

By contributing, you agree that your contributions are licensed under the
Apache License 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
