# Paper notes

Method notes for **Harness²** (Sculpt’s inspiration). Product docs: [docs hub](../README.md) · Offline proof: `make self-evolution` · `make check` · `make help` · [SUPPORT · Offline first](../../SUPPORT.md#offline-first) · contracts: [EVAL](../EVAL.md) · [API](../API_CONTRACT.md) · [FAQ](../FAQ.md#where-are-the-method-paper-notes) · start: [Suggested reading order](#suggested-reading-order).

| Resource | Description |
|----------|-------------|
| [2610.14224_en.md](2610.14224_en.md) | English paper notes / extract |
| [Harness2_zh-CN.md](Harness2_zh-CN.md) | 简体中文笔记 |
| [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) | Canonical preprint |
| [CITATION.cff](../../CITATION.cff) | Cite this repository |
| [Suggested reading order](#suggested-reading-order) | Map → notes → Offline proof (+ first hour) → arXiv |
| [Related](../../README.md#related) | Upstream · releases · Local CI |
| [SETUP](../SETUP.md) · [EVAL](../EVAL.md) · [FAQ](../FAQ.md) | Install · scoring · first-hour Q&A |

## Suggested reading order

1. [Sculpt ↔ Harness²](#sculpt--harness²) — product surface for PPC, `R`/`P`, c1–c8, library, peaks · contracts: [API](../API_CONTRACT.md) · [EVAL](../EVAL.md) · [SETUP](../SETUP.md)
2. [2610.14224_en.md](2610.14224_en.md) / [Harness2_zh-CN.md](Harness2_zh-CN.md) — method notes (PDFs are convenience copies)
3. Offline proof — `make self-evolution` · `make check` · `make help` · [SUPPORT · Offline first](../../SUPPORT.md#offline-first) · [README Proof](../../README.md#proof) · [FAQ dry-run/seed](../FAQ.md#what-is---dry-run-----seed) · [EVAL](../EVAL.md) · first hour: [Contributing](../../README.md#contributing) · [Quick start](../../README.md#quick-start)
4. Canonical preprint — [arXiv:2610.14224](https://arxiv.org/abs/2610.14224) · cite: [CITATION.cff](../../CITATION.cff)

## Sculpt ↔ Harness²

How the Go product surfaces the method (weights stay frozen):

| Method idea | Sculpt surface |
|-------------|----------------|
| Propose–Probe–Compose (task-level) | `core/recursion` · offline [Proof](../../README.md#proof) · `make self-evolution` · `make check` |
| Parallel / sequential recursion | `--modes` · Offline first: `make self-evolution` · `make check` · FAQ [Parallel vs sequential](../FAQ.md#parallel-vs-sequential) · [Architecture Mermaid ×4](../../README.md#architecture) |
| Budgets `R` / `P` | `R=4k` · `P=3k` · Offline first: `make self-evolution` · `make check` · [API · Budget identity](../API_CONTRACT.md#budget-identity) |
| Harness components c1–c8 | `core/tree` · Offline first: `make self-evolution` · `make check` · [Architecture](../../README.md#architecture) · [EVAL](../EVAL.md) |
| Experience / library | `core/library` · [API · Library](../API_CONTRACT.md#library) |
| Live benches (qualitative peaks) | JobBench · LAB · WorkBuddy · [EVAL](../EVAL.md) · not CI gates |
| Offline proof / local CI | `make self-evolution` · `make check` · `make ci-local` (incl. sculpt-check) · [SUPPORT · Offline first](../../SUPPORT.md#offline-first) |
| Discoverability | Offline first mesh (Layout · CLI · Proof · Status · i18n · License · Citation · Disclaimer · make check) · [docs hub](../README.md) · FAQ [paper notes](../FAQ.md#where-are-the-method-paper-notes) · [`--dry-run`/`--seed`](../FAQ.md#what-is---dry-run-----seed) · [reading order](#suggested-reading-order) |

PDFs under this folder are convenience copies; prefer arXiv for the authoritative text.
Upstream method code is **not** redistributed as Sculpt’s product surface · [NOTICE](../../NOTICE).
