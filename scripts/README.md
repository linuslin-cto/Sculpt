# Scripts

Helper scripts that are **not** part of the demo harness tree
(`scripts/summarize.py` is materialized per-run under `runs/.../harness/`).

## Local CI

Same gates as the draft GitHub Actions workflow (fmt check · vet · test · self-evolution).

| Entry | When to use |
|-------|-------------|
| [`ci-local.sh`](ci-local.sh) | Unix / macOS / Git Bash |
| [`ci-local.ps1`](ci-local.ps1) | Windows PowerShell |
| `make ci-local` | GNU Make wrapper around the bash script |

```bash
bash scripts/ci-local.sh
# Windows:
powershell -File scripts/ci-local.ps1
```

Exit `0` only when all gates pass; non-zero on gofmt drift, vet/test failures, or a broken self-evolution contract.

Self-evolution gate proves the offline **+100 pt** contract — see [SUPPORT · Offline first](../SUPPORT.md#offline-first) · [README Proof](../README.md#proof).
Also: `make help` · `make self-evolution` · `make ci-local`.

See [CONTRIBUTING.md](../CONTRIBUTING.md) and [docs/FAQ.md](../docs/FAQ.md).
Actions publish still needs a token with `workflow` scope ([docs/ROADMAP.md](../docs/ROADMAP.md)).
