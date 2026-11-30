# Scripts

Prefer `make ci-local` before a PR · [CONTRIBUTING](../CONTRIBUTING.md) · Offline first: `make self-evolution` · `make check` · `make help` · [FAQ anchors](../docs/FAQ.md) · [papers](../docs/papers/README.md#sculpt--harness²) · [reading order](../docs/papers/README.md#suggested-reading-order).

Helper scripts that are **not** part of the demo harness tree
(`scripts/summarize.py` is materialized per-run under `runs/.../harness/`).

## Local CI

Run the same gates offline that the draft Actions workflow intends.

Same gates as the draft GitHub Actions workflow (fmt check · vet · test · self-evolution · sculpt-check demo). After green: [reading order](../docs/papers/README.md#suggested-reading-order) for method context.

| Entry | When to use |
|-------|-------------|
| `make ci-local` | Preferred · GNU Make wrapper (see `make help`) |
| [`ci-local.sh`](ci-local.sh) | Unix / macOS / Git Bash |
| [`ci-local.ps1`](ci-local.ps1) | Windows PowerShell |

```bash
make ci-local
# or: bash scripts/ci-local.sh
# Windows: powershell -File scripts/ci-local.ps1
# also: make help
```

Exit `0` only when all gates pass; non-zero on gofmt drift, vet/test failures, a broken self-evolution contract, or sculpt-check failures.

Self-evolution gate proves the offline **+100 pt** contract — see [SUPPORT · Offline first](../SUPPORT.md#offline-first) · [README Proof](../README.md#proof). CLIs default to `--bench demo` (Offline first).
Also: `make help` · `make self-evolution` · `make check` · `make ci-local`.

See [CONTRIBUTING.md](../CONTRIBUTING.md) · [docs/FAQ.md](../docs/FAQ.md) · [`--dry-run`/`--seed`](../docs/FAQ.md#what-is---dry-run-----seed) · method: [papers reading order](../docs/papers/README.md#suggested-reading-order).
Actions publish still needs a token with `workflow` scope ([docs/ROADMAP.md](../docs/ROADMAP.md)).
