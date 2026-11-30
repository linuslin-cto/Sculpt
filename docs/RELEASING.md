# Releasing

SemVer tag after `make ci-local` (includes Offline-first `make self-evolution` · `make check` · `make help`) · update [CHANGELOG](../CHANGELOG.md) + [CITATION.cff](../CITATION.cff) · [ROADMAP](ROADMAP.md) · [FAQ](FAQ.md) (×8 locales · anchors: dry-run/R=4k/parallel/paper-notes/cite/ask-for-help) · [`--dry-run`/`--seed`](FAQ.md#what-is---dry-run-----seed) · [papers](papers/README.md#sculpt--harness²) · [reading order](papers/README.md#suggested-reading-order).

How to cut a Sculpt release after `v0.1.0`.

## Checklist

1. **Local CI** — `make ci-local` (or `bash scripts/ci-local.sh` /
   `powershell -File scripts/ci-local.ps1`; see `make help`)
   (includes Offline-first `TestSelfEvolution` / +100 pt · `sculpt-check` demo; see [SUPPORT.md#offline-first](../SUPPORT.md#offline-first)).
2. **Changelog** — move bullets from `[Unreleased]` into a new `[x.y.z] - YYYY-MM-DD` section in [CHANGELOG.md](../CHANGELOG.md); add compare links at the bottom.
3. **Version metadata** — update `version` / `date-released` in [CITATION.cff](../CITATION.cff) if needed (Status “Cite this repository” stays Ready).
4. **Badges / Status** — point release badge and Status “Tagged release” row at the new tag (README locales); keep Dependabot / Discussions / SECURITY / Mermaid ×4 / `ci-local` badge rows accurate.
5. **Commit on `main`** — push the docs/metadata commit first.
6. **Tag** — annotated tag matching SemVer:

   ```bash
   git tag -a vX.Y.Z -m "Sculpt vX.Y.Z"
   git push origin vX.Y.Z
   ```

7. **GitHub Release** — `gh release create vX.Y.Z --generate-notes` (or paste Changelog highlights).
8. **Install smoke** — `go install github.com/linuslin-cto/Sculpt/cmd/sculpt-demo@vX.Y.Z` (default `--bench demo` = Offline first) · then `make self-evolution` · `make check` on a clean clone.

## Notes

- Do **not** force-push tags that others may have installed.
- GitHub Actions workflow publish still needs a token with `workflow` scope ([ROADMAP.md](ROADMAP.md)).
- Prefer `@latest` in everyday docs; mention `@vX.Y.Z` for pins. Offline first: `make self-evolution` · `make check` · `make ci-local` before tagging.
- Method notes stay at [papers](papers/README.md#sculpt--harness²) ([reading order](papers/README.md#suggested-reading-order)); Status “Method paper notes” row should keep the map deep-link.
