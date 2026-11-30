# Sculpt API contract

[English](API_CONTRACT.md) · [简体中文](API_CONTRACT.zh-CN.md)

Runtime invariants (`R=4k`/`P=3k`, resume, library). Offline-first proof: `make self-evolution` · `make check` · `make help` · CLIs default `--bench demo` · [EVAL](EVAL.md) · [FAQ](FAQ.md#where-are-the-method-paper-notes) · [papers · Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order) · preview [`--dry-run`/`--seed`](FAQ.md#what-is---dry-run-----seed).

Critical invariants for the Go framework (aligned with the recursive harnessing method):

1. **Budget identity** — each mode runs with `R = 4k` rollouts and `P = 3k`
   improver sessions per task.
2. **Propose–Probe–Compose** — candidates are probed on the same task; selection
   is blind to ground truth (leak globs filtered from context).
3. **Adoption** — chosen harness is materialised under `harnesses/<label>/` and
   recorded in `reflection/*/adoption.json`.
4. **Library** — successful experience is stored per domain/mode and prefixed
   into later tasks in the stream.
5. **Resume** — completed summaries are cache hits unless adopted artifacts are
   corrupted or modes are re-requested.
6. **Env** — deployment knobs use `SCULPT_*` (for example `SCULPT_PHASE_WIDTH`,
   `SCULPT_IMPROVER_MODEL`, `SCULPT_RUNS_DIR`).

## Budget identity

Each mode runs with `R = 4k` rollouts and `P = 3k` improver sessions per task (invariant 1). Implemented in `core/ledger`. Offline first: `make self-evolution` · `make check`. See also [FAQ](FAQ.md#what-does-r4k--p3k-mean).

## Adoption

Chosen harnesses are materialised under `harnesses/<label>/` and recorded in `reflection/*/adoption.json` (invariant 3). Offline adoption is exercised by `make self-evolution` · `make check` — see [EVAL](EVAL.md#offline-demo-contract).

## Blind selection

Candidates are probed on the same task; selection is blind to ground truth, with leak globs filtered from context (invariant 2). Implemented in `core/selection`. Offline first: `make self-evolution` · `make check`.

## Library

Offline first: `make self-evolution` · `make check` · [SUPPORT](../SUPPORT.md#offline-first). Successful experience is stored per domain/mode and prefixed into later tasks in the stream (invariant 4). Implemented in `core/library`.

## Env

Offline first: `make self-evolution` · `make check` before live `SCULPT_*`. Deployment knobs use the `SCULPT_*` prefix (invariant 6), including `SCULPT_PHASE_WIDTH`, `SCULPT_IMPROVER_MODEL`, and `SCULPT_RUNS_DIR`. See [SETUP](SETUP.md).

## Resume

Offline first: `make self-evolution` · `make check` · then live resume. Completed summaries are **cache hits** unless adopted artifacts are corrupted or modes are re-requested (invariant 5). Selection-failure and rejudge-merge paths are covered by in-tree regression tests — see [EVAL](EVAL.md).
## Related

- [SETUP.md](SETUP.md) · [EVAL.md](EVAL.md) · [FAQ.md](FAQ.md) · [`--dry-run`/`--seed`](FAQ.md#what-is---dry-run-----seed) · [RELEASING.md](RELEASING.md)
- Architecture Mermaid (PPC · modes · packages · c1–c8): [README](../README.md#architecture)
- Method notes: [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order)
- Locale guide: [i18n/README.md](i18n/README.md) · glossary: [i18n/glossary.md](i18n/glossary.md)
- Offline first: `make self-evolution` · `make check` · [SUPPORT](../SUPPORT.md#offline-first)
- Local CI: `make ci-local` (incl. sculpt-check) · [`scripts/ci-local.*`](../scripts/README.md) · `make help`
