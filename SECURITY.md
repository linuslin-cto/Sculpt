# Security Policy

Private advisories only — never public issues. Support routes: [SUPPORT.md](SUPPORT.md) · Offline first: `make self-evolution` · `make check` · `make ci-local` · `make help` (sculpt-check) · CLI defaults `--bench demo` · FAQ stubs ×8 · dry-run/seed · paper-notes/cite/ask-for-help anchors · docs: [docs/README.md](docs/README.md) · [papers](docs/papers/README.md#sculpt--harness²) · [reading order](docs/papers/README.md#suggested-reading-order).

## Supported versions

Security fixes are applied on the `main` branch of
[linuslin-cto/Sculpt](https://github.com/linuslin-cto/Sculpt).
The latest tagged release is [v0.1.0](https://github.com/linuslin-cto/Sculpt/releases/tag/v0.1.0). Offline first: `make self-evolution` · `make check` · `make ci-local`.

## Reporting a vulnerability

Please **do not** open a public issue for security-sensitive reports.

**Preferred:** use GitHub’s private advisory form —

https://github.com/linuslin-cto/Sculpt/security/advisories/new

Alternatively, privately message a maintainer listed in [MAINTAINERS.md](MAINTAINERS.md).

Include:

- a short description of the issue
- steps to reproduce (PoC if possible)
- affected commit / release if known
- any suggested remediation

We aim to acknowledge reports within a few days and will coordinate disclosure
after a fix is available.

## Secrets & credentials

Never commit `.env`, API keys, or tokens. Use the gitignored `.env` file and
prefer environment variables in CI. Local run artifacts under `runs/` may contain
task context — treat them as sensitive.

Prove the offline **+100 pt** contract with zero keys before enabling live
substrates — `make self-evolution` · `make check` or `make ci-local` (see `make help`);
[SUPPORT · Offline first](SUPPORT.md#offline-first).
