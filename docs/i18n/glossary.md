# Glossary (English)

Offline-first path: `make self-evolution` · `make check` · `make help` · [FAQ](../FAQ.md#where-are-the-method-paper-notes) · [SUPPORT](../../SUPPORT.md#offline-first) · [i18n hub](README.md) · [papers](../papers/README.md#sculpt--harness²) · [reading order](../papers/README.md#suggested-reading-order).

Canonical term list for translators and contributors.
Do **not** translate commands, paths, flags, or `SCULPT_*` names in localized docs.

| Term | Meaning | Notes |
|------|---------|-------|
| harness | Everything around a model so it can act as an agent (prompts, tools, memory, skills, scripts, orchestration) | Keep English; optional gloss on first use |
| harnessing | Optimizing the harness **without** changing model weights | Process name; keep English |
| Propose–Probe–Compose (PPC) | Task-level contrastive improvement loop | Prefer the English acronym |
| task-level recursion | PPC on the *same* task; improvers never see the grader | |
| harnessing-level recursion | Persist adopted harness + lessons into a domain library for later tasks | |
| improver | Agent that proposes / probes / composes harness edits | Not “improver person” |
| proposer | Model or agent that drafts harness candidates | |
| rollout | One execution attempt counted against the `R=4k` budget | |
| substrate | Live execution backend | `oc` = OpenCode · `cx` = Codex · after Offline first (Layout) |
| parallel / sequential | Recursion modes | Namespaces stay `agg` / `seq` · Offline first: `make self-evolution` · `make check` |
| experience library | Per-domain store of adopted harness evidence | Path remains `library/` · Offline first: `make check` |
| adoption | Choosing a composed harness as `H*` | Offline first: `make self-evolution` · `make check` |
| blind selection | Improver cannot see ground truth / grader | |
| dry-run / seed | Stream preview + RNG pin | Flags `--dry-run`/`--seed` untranslated · [FAQ](../FAQ.md#what-is---dry-run-----seed) |
| judge | Scoring refined + bases | CLI `sculpt-judge` |
| report | Emit Δ / summary report | CLI `sculpt-report` |
| self-evolution | Offline demo proving base → refined Δ | `make self-evolution` · `make check` · test `TestSelfEvolution` |
| base / refined | Baseline harness vs post-PPC harness | Report Δ as points or pp |
| ledger | Demo task data shape under `core/ledger` | |
| guardrails | Constraint files in the harness tree | Filename untranslated |
| tool guidance | Tool-use instructions component | |
| domain stream | Ordered tasks within a domain | |
| resume | Continue a prior run root | |
| preflight | Environment / dependency check | CLI `sculpt-check` · default `--bench demo` = Offline first |
| transport attempts | Retry budget for substrate calls | `SCULPT_TRANSPORT_ATTEMPTS` |
| dependencies | Third-party / dataset checkout root | `SCULPT_DEPENDENCIES` |
| private advisory | GitHub Security Advisories form for vulnerability reports | Prefer over public issues; see [SECURITY.md](../../SECURITY.md) |
| ci-local | Local CI matching draft Actions gates (fmt · vet · test · self-evolution · sculpt-check) | `make ci-local` · `scripts/ci-local.*` · `make help` · hero badge → [scripts/README.md](../../scripts/README.md) |
| Offline-first | Prove the +100 pt contract without API keys before live benches | `make self-evolution` · `make check` · Layout demo/CLI · Why-teams / Status Ready / Proof beats  · FAQ stubs ×8  · `make help` |
| Architecture Mermaid (×4) | Shared diagrams: E2E PPC · `--modes` · package map · c1–c8 | Status / Internationalization beat; keep Mermaid source in sync across locales |
| paper notes / Harness² | In-repo method notes + Sculpt↔paper map · reading order | [docs/papers/README.md](../papers/README.md#sculpt--harness²) · [reading order](../papers/README.md#suggested-reading-order) · arXiv:2610.14224 · not redistributed upstream code |

Locale glossaries (e.g. [glossary.zh-CN.md](glossary.zh-CN.md)) should mirror this table, not invent APIs.
