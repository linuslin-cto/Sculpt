# Evaluation and self-evolution scoring

[English](EVAL.md) · [简体中文](EVAL.zh-CN.md)

Judge → report → Δ. Offline contract: `make self-evolution` · `make check` · `make help` (+100 pt) · CLIs default `--bench demo` · [Proof](../README.md#proof) · [FAQ](FAQ.md#where-are-the-method-paper-notes) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order) · preview with `--dry-run` / `--seed` ([FAQ](FAQ.md#what-is---dry-run-----seed)).

Sculpt follows the upstream experiment pipeline:

1. **Refine** — `sculpt-demo` / `sculpt` runs Propose–Probe–Compose and writes
   task `summary.json` plus adopted harnesses.
2. **Judge refined** — `sculpt-judge` scores selected runs into `judged.json`.
3. **Judge bases** — `sculpt-judge --bases` scores reference executions into
   `base_judged.json`.
4. **Report** — `sculpt-report` prints refined figures and, when bases exist,
   the **base → refined Δ** (self-evolution gain in percentage points).

Ungraded judge failures are excluded from the denominator (never forced to zero).

## Offline demo contract

The deterministic ledger demo is exact-match graded (`n_passed` / `n_criteria`):

| Stage | Expected |
|-------|----------|
| Base harness (positive-only sum) | 0% |
| After one PPC step | 100% |
| Δ | **+100 pt** |

`make self-evolution` · `make check` (or `go test ./demo -run TestSelfEvolution`) covers
adoption/library; `TestSelfEvolutionScored` covers judge → bases → report scoring.
Full local gates: `make ci-local` (fmt · vet · test · self-evolution · sculpt-check; see `make help`) · [FAQ](FAQ.md).

The base harness’s positive-only `scripts/summarize.py` lives under the run
harness tree (not the repo root). See [FAQ.md](FAQ.md) ·
[SUPPORT · Offline first](../SUPPORT.md#offline-first) · `make check` · [reading order](papers/README.md#suggested-reading-order).

## Live paper reference peaks

Qualitative targets from the method paper's reported peaks (not CI gates) · Offline first: `make self-evolution` · `make check` · map: [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order):

| Bench | Peak gain over base |
|-------|---------------------|
| WorkBuddy (`wb`) | +11.5 pt |
| JobBench (`jb`) | +4.5 pt |
| LAB (`lab`) | +11.8 pp partial pass rate |

These live in `eval.PaperGains` and appear in the report delta block when the
bench name matches.

## Related

- [FAQ.md](FAQ.md) — offline keys, harness-local `summarize.py`, budgets, [`--dry-run`/`--seed`](FAQ.md#what-is---dry-run-----seed)
- [SETUP.md](SETUP.md) — install and env
- [API_CONTRACT.md](API_CONTRACT.md) — budget / resume invariants
- [papers/README.md](papers/README.md) — method notes · [Sculpt ↔ Harness² map](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order)
- [SUPPORT · Offline first](../SUPPORT.md#offline-first) — zero-key +100 pt · `make check` · `make ci-local`
- Architecture Mermaid: [README](../README.md#architecture)
