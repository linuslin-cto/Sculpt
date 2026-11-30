# FAQ

[English](FAQ.md) · [简体中文](FAQ.zh-CN.md)

Short answers for first-hour setup (shared HTML anchors: dry-run / R=4k / parallel / paper-notes / cite / ask-for-help). Locales: [zh-CN](FAQ.zh-CN.md) · [de](FAQ.de.md) · [fr](FAQ.fr.md) · [es](FAQ.es.md) · [ja](FAQ.ja.md) · [ko](FAQ.ko.md) · [pt-BR](FAQ.pt-BR.md). Deeper detail: [SETUP](SETUP.md) · [EVAL](EVAL.md) · [SUPPORT](../SUPPORT.md) · [docs hub](README.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order). Local gate: `make ci-local` · Offline: `make self-evolution` · `make check` · `make help`.

## Do I need API keys?

**No** for the offline demo and most unit tests — [Offline first](../SUPPORT.md#offline-first) / glossary [Offline first](i18n/glossary.md):

```bash
make self-evolution
make check
# or: go test ./demo -run TestSelfEvolution -count=1
make demo
# or: go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7
# also: make help · make ci-local
```

Live benches (`--substrate oc|cx`, paid models) need provider keys in `.env` — start from [`.env.example`](../.env.example) only after Offline proof (`make self-evolution` · `make check` · `make help`) · [reading order](papers/README.md#suggested-reading-order).

Install CLIs with `go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@v0.1.0` (and `sculpt`, `sculpt-judge`, `sculpt-report`, `sculpt-check` the same way — or use `@latest`). Defaults use `--bench demo` (Offline first).

## Where is `scripts/summarize.py`?

It is **not** at the repo root. The offline demo materializes it under each run’s harness tree (e.g. `runs/demo/.../harness/scripts/summarize.py`). The base harness uses a positive-only sum; PPC rewrites it so credits are included — that is the +100 pt contract — prove with `make self-evolution` · `make check` · `make help`.

<a id="what-does-r4k--p3k-mean"></a>
## What does `R=4k` / `P=3k` mean?

Budgets scale with `--k`: roughly **4k** rollouts and **3k** improver sessions for recursion depth `k`. Use `--k 1` for a single Propose–Probe–Compose step. Offline first: `make self-evolution` · `make check` · `make help`.
See the Architecture budget line and Mermaid pipeline in [README](../README.md#architecture) · [API contract](API_CONTRACT.md).

<a id="what-is---dry-run-----seed"></a>
## What is `--dry-run` / `--seed`?

`--dry-run` prints the planned harness steps without calling a live substrate (safe after Offline first). `--seed` fixes RNG for reproducible demo paths (FAQ example uses `--seed 7`). Defaults stay Offline first: `--bench demo`. See [SETUP](SETUP.md) · CLI Usage in the README · `make help`.

<a id="parallel-vs-sequential"></a>
## Parallel vs sequential?

Start Offline first (make self-evolution · make check) before live --modes runs · [reading order](papers/README.md#suggested-reading-order) · `make help`.

| Mode | Flag | Behavior |
|------|------|----------|
| Parallel (`agg`) | `--modes parallel` | Wider candidate pools, then compose |
| Sequential (`seq`) | `--modes sequential` | Deeper refine across `K` steps |

Diagram: [README · Parallel explores · sequential deepens](../README.md#parallel-explores--sequential-deepens) · method map: [Sculpt ↔ Harness²](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

## Why won’t CI run on my fork’s Actions?

Workflows under `.github/workflows/` may be local-only until the publishing token has the `workflow` scope ([ROADMAP](ROADMAP.md)). Run the same gates locally (fmt · vet · test · self-evolution · sculpt-check — or `make check` · `make self-evolution` — [scripts/README.md](../scripts/README.md)):

```bash
make ci-local
# also: make check · make self-evolution · make help · FAQ dry-run/seed
# or: bash scripts/ci-local.sh
# Windows: powershell -File scripts/ci-local.ps1
# also: make help
```

<a id="where-are-the-method-paper-notes"></a>
## Where are the method paper notes?

In-repo index: [docs/papers/README.md](papers/README.md) — start with [Suggested reading order](papers/README.md#suggested-reading-order) (map → notes → Offline proof → arXiv) · English extract · 中文笔记 · [Sculpt ↔ Harness² map](papers/README.md#sculpt--harness²) · [arXiv:2610.14224](https://arxiv.org/abs/2610.14224). Product docs stay on the [docs hub](README.md); Offline proof remains `make self-evolution` · `make check` · first hour: [Contributing](../CONTRIBUTING.md) · `make help`.

<a id="how-do-i-cite-sculpt--harness"></a>
## How do I cite Sculpt / Harness²?

Use GitHub **Cite this repository** ([CITATION.cff](../CITATION.cff) · Offline first: `make self-evolution` · `make check` · `make help` · [paper notes](papers/README.md) · [map](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order)) and the BibTeX block in the README Citation section for the method paper ([arXiv:2610.14224](https://arxiv.org/abs/2610.14224)).

<a id="where-should-i-ask-for-help"></a>
## Where should I ask for help?

See [SUPPORT.md](../SUPPORT.md) (includes a pre-issue checklist: Go / OS / Python /
`make self-evolution` · `make check` · `make ci-local` · `make help`). Prefer [Discussions](https://github.com/linuslin-cto/Sculpt/discussions) for open questions and [Issues](https://github.com/linuslin-cto/Sculpt/issues) for bugs/features.
Security issues go to [SECURITY.md](../SECURITY.md) or a
[private advisory](https://github.com/linuslin-cto/Sculpt/security/advisories/new),
not public issues.
Maintainers are listed in [MAINTAINERS.md](../MAINTAINERS.md).
