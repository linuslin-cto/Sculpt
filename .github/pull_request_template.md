Before opening: Offline `make self-evolution` · `make check` · `make help` · gate `make ci-local` · guide [CONTRIBUTING.md](../CONTRIBUTING.md) · [FAQ dry-run/seed](../docs/FAQ.md#what-is---dry-run-----seed) · [cite](../docs/FAQ.md#how-do-i-cite-sculpt--harness) · method [papers](../docs/papers/README.md#sculpt--harness²) · [reading order](../docs/papers/README.md#suggested-reading-order).

## Summary

<!-- What changed and why (1–3 bullets). -->

-

## Test plan

- [ ] `go test ./...`
- [ ] `go test ./demo -run TestSelfEvolution -count=1` · `make check` ([Offline first](../SUPPORT.md#offline-first))
- [ ] Local CI: `make ci-local` (fmt · vet · test · self-evolution · sculpt-check; or `scripts/ci-local.sh` / `.ps1`; see `make help`)
- [ ] Docs updated (English first; locales if user-facing; keep Mermaid ×4 in sync)
- [ ] [CHANGELOG.md](../CHANGELOG.md) **Unreleased** note if user-visible

## Notes

<!-- Substrate (`oc` / `cx`), seeds, or screenshots. Never paste secrets. Prefer Offline: make self-evolution · make check before live notes. -->
