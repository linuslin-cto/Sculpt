# Setup

[English](SETUP.md) · [简体中文](SETUP.zh-CN.md)

How to get Sculpt running locally — [Offline first](../SUPPORT.md#offline-first), then optional live benches.
Docs index: [README.md](README.md) · common questions: [FAQ.md](FAQ.md#where-are-the-method-paper-notes) · [papers · Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order). Local gate: `make ci-local` · [scripts](../scripts/README.md).

## Requirements

| Need | Offline demo | Live benches |
|------|--------------|--------------|
| Go 1.22+ | Required | Required |
| Python 3 on `PATH` (`python`, `python3`, or `py`) | Required | Required |
| OpenCode (`oc`) or Codex (`cx`) | — | Required for `--live` / Execute |
| Dataset / runner checkouts | — | Per bench |
| API credentials in `.env` | — | Required for model calls |

Python is required because the offline demo **materializes** `scripts/summarize.py` inside each run’s harness directory and executes it there — the file is **not** at the repository root. See [FAQ.md](FAQ.md).

Never commit `.env` or API keys.

## Offline install

```bash
git clone https://github.com/linuslin-cto/Sculpt.git
cd Sculpt
make help
make self-evolution   # offline +100 pt · no API keys · also: make help · make check
make demo             # sculpt-demo --k 1 --seed 7 · FAQ dry-run/seed
make check            # sculpt-check demo bench
# also: make test · make fmt · make vet · make ci-local
# or without Make:
#   go test ./...
#   go run ./cmd/sculpt-check --bench demo --output runs/check-demo
#   go run ./cmd/sculpt-demo --output runs/demo --k 1

# optional: install CLIs onto GOPATH/bin (@latest or pin @v0.1.0)
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-judge@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-report@latest
go install github.com/linuslin-cto/Sculpt/cmd/sculpt-check@latest

# one-shot local CI (same gates as the draft Actions workflow)
# make ci-local
# bash scripts/ci-local.sh
# powershell -File scripts/ci-local.ps1
```

Module path: `github.com/linuslin-cto/Sculpt`. CLI defaults use `--bench demo` (Offline first). No cloud login is required for the deterministic demo
([Offline first](../SUPPORT.md#offline-first)).

## Environment variables

Create a local `.env` in the repo root (gitignored). Start from [`.env.example`](../.env.example).
Shell-exported values win over the file. Provider keys are for **live** benches only —
finish `make self-evolution` · `make check` / [Offline first](../SUPPORT.md#offline-first) before enabling them.

| Variable | Purpose |
|----------|---------|
| `DEEPSEEK_API_KEY` / `OPENAI_API_KEY` / `OPENAI_BASE_URL` | Live provider credentials (OpenAI-compatible) |
| `SCULPT_PHASE_WIDTH` | Propose/rollout concurrency (default `2`) |
| `SCULPT_TRANSPORT_ATTEMPTS` | Transport retries (default `2`) |
| `SCULPT_IMPROVER_MODEL` | Improver / OpenCode proposer model |
| `SCULPT_CLAUDE_MODEL` | Claude CLI proposer model |
| `SCULPT_SOLVER_MODEL` | Solver model for live execute |
| `SCULPT_SOLVER_MODEL_CX` | Codex-specific solver override |
| `SCULPT_RUNS_DIR` | Override runs root |
| `SCULPT_DEPENDENCIES` | Dependencies / third-party root |
| `SCULPT_BUN` | Bun binary path (if needed) |
| `SCULPT_CODEX_DIST` | Codex distribution path |
| `SCULPT_JB_RUNNER_DIR` | JobBench runner checkout |
| `SCULPT_JB_OC_RUNNER` / `SCULPT_JB_CX_RUNNER` | JobBench OpenCode / Codex runner entrypoints |
| `SCULPT_JUDGE_MODEL` / `SCULPT_JUDGE_BASE_URL` / `SCULPT_JUDGE_API_KEY` | Live judge (JobBench) |

## Substrates

Offline first: `make self-evolution` · `make check` before live `--substrate` · [SUPPORT](../SUPPORT.md#offline-first).

| Flag | Name | Notes |
|------|------|--------|
| `--substrate oc` | OpenCode | Default · after Offline: `make check` |
| `--substrate cx` | Codex | After Offline `make check`; use when Codex is installed and configured |

Preflight with binaries:

```bash
go run ./cmd/sculpt-check --bench demo --live --output runs/check-demo
go run ./cmd/sculpt-check --bench jb --substrate oc --output runs/check-jb
go run ./cmd/sculpt-check --bench lab --substrate cx
go run ./cmd/sculpt-check --bench wb --substrate oc
```

## Benchmarks

| Alias | Focus | Typical extras |
|-------|--------|----------------|
| `demo` | Offline ledger / PPC | Python only |
| `jb` | JobBench | Runner dir + judge env |
| `lab` | LAB | Dataset / toolchain as required by adapter |
| `wb` | WorkBuddy-Bench | Dataset / Docker or runner as required |

Adapters are wired; full live Execute still needs working substrate checkouts and credentials. Offline first: `make self-evolution` · `make check` · `make help`. Until then, prefer `--dry-run` on `sculpt` and the offline `sculpt-demo` path ([FAQ · dry-run/seed](FAQ.md#what-is---dry-run-----seed)).

```bash
go run ./cmd/sculpt --bench demo --output runs/demo --k 1 --seed 7 --dry-run
```

## Verify

```bash
go test ./...
go test ./demo -run TestSelfEvolution
go run ./cmd/sculpt-demo --output runs/demo --k 1
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1
go run ./cmd/sculpt-judge --bench demo --output runs/demo --k 1 --bases
go run ./cmd/sculpt-report --bench demo --output runs/demo --k 1
```

Expected offline Δ: **base 0% → refined 100% (+100 pt)**. See [EVAL.md](EVAL.md).

## Related

- [FAQ.md](FAQ.md) — first-hour questions · locale stubs [de](FAQ.de.md) · [fr](FAQ.fr.md) · [es](FAQ.es.md) · [ja](FAQ.ja.md) · [ko](FAQ.ko.md) · [pt-BR](FAQ.pt-BR.md) · [zh-CN](FAQ.zh-CN.md) (anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help)
- [ROADMAP.md](ROADMAP.md) — near-term priorities
- [RELEASING.md](RELEASING.md) — cut a tagged release
- [API_CONTRACT.md](API_CONTRACT.md) — runtime invariants
- [EVAL.md](EVAL.md) — judge / report pipeline
- [papers/README.md](papers/README.md#sculpt--harness²) — method notes · map · [reading order](papers/README.md#suggested-reading-order)
- [i18n/README.md](i18n/README.md) — documentation locales
- [SUPPORT · Offline first](../SUPPORT.md#offline-first) — zero-key +100 pt · `make self-evolution` · `make check`
