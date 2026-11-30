# Roadmap

Ship Offline first + local CI first; Actions publish waits on `workflow`-scoped auth · [RELEASING](RELEASING.md) · [CHANGELOG](../CHANGELOG.md) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

Near-term priorities for Sculpt (not a commitment schedule).

## Docs & community

- [x] Multilingual READMEs + Mermaid architecture (8 locales; `c1`–`c8` / `--modes` / ledger annotated; captions + Status/hero Mermaid ×4)
- [x] Community health files (`SUPPORT`, `SECURITY`, `CODE_OF_CONDUCT`, `CHANGELOG`, `NOTICE`)
- [x] Private vulnerability advisories preferred; linked from SUPPORT / CoC / FAQ / CONTRIBUTING / Status
- [x] CODEOWNERS + enriched issue/PR templates + Dependabot security updates
- [x] GitHub Discussions enabled (wiki off)
- [x] FAQ (EN / zh-CN)
- [x] FAQ locale stubs matching READMEs (EN · zh-CN · [de](FAQ.de.md) · [fr](FAQ.fr.md) · [es](FAQ.es.md) · [ja](FAQ.ja.md) · [ko](FAQ.ko.md) · [pt-BR](FAQ.pt-BR.md); `--dry-run`/`--seed` + R=4k/parallel + HTML anchors in stubs incl. paper-notes/cite/ask-for-help) · method map: [papers](papers/README.md#sculpt--harness²) · Offline: `make check`
- [x] Offline-first discoverability (SUPPORT · FAQ · EVAL · SETUP · Install · Proof · Quick start · Related · Community · Benchmarks · Status · flags/CLI · locales · SECURITY · MAINTAINERS · RELEASING · glossary · Layout/CLI `--bench demo` · `make self-evolution` · `make check` · `--dry-run`/`--seed`)
- [x] Method papers index (docs/papers/README.md · Sculpt ↔ Harness² map · Contents · Status · Layout · Citation · ops hubs)
- [x] Locale Status/Layout/Benchmarks/Why-teams label pass (Ready · Wired · Offline-first · Local CI · Docs footers)
- [x] Suggested reading order (map → notes → Offline proof → arXiv) linked from hub / FAQ / locales
- [x] Local CI discoverability (`ci-local` hero badge · Related · scripts/README · `make help` · `make ci-local` · PR / issue templates · Dependabot tip)
- [x] First tagged release + Changelog `[0.1.0]` section
- [x] [RELEASING.md](RELEASING.md) checklist for the next tag

## CI & packaging

- [ ] Publish `.github/workflows/ci.yml` once the remote token has `workflow` scope
      (local draft already includes `gofmt` check · `go vet` · `go test` · self-evolution · sculpt-check · prefer `make ci-local` · `make check`)
- [x] Dependabot for Go modules / Actions (+ vulnerability alerts / security updates)
- [x] `make fmt` / `make vet` contributor shortcuts
- [x] Document local CI equivalent in CONTRIBUTING / FAQ
- [x] `scripts/ci-local.sh` + `scripts/ci-local.ps1` (+ `make ci-local` · includes Offline first sculpt-check)
- [ ] Optional GoReleaser / release binaries

## Product surface

- [x] Offline self-evolution demo (+100 pt contract)
- [ ] Broader live-bench smoke docs (credentials scrubbed) · keep Offline first: `make self-evolution` · `make check`
- [ ] More adapter examples beyond jb / lab / wb · benches: [EVAL](EVAL.md) · map: [papers](papers/README.md#sculpt--harness²)

Contributions welcome via [CONTRIBUTING.md](../CONTRIBUTING.md) and [SUPPORT.md](../SUPPORT.md) · Offline first: `make self-evolution` · `make check` · method: [reading order](papers/README.md#suggested-reading-order).
