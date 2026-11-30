# Local CI equivalent (same gates as the draft GitHub Actions workflow):
# gofmt check · go vet · go test ./... · TestSelfEvolution (+100 pt offline) · sculpt-check demo
# Prefer: make ci-local · make help · make self-evolution · make check
# Docs: scripts/README.md · SUPPORT.md#offline-first · CONTRIBUTING.md · docs/FAQ.md (dry-run/seed) · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order
$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

Write-Host "==> go fmt"
$dirs = go list -f '{{.Dir}}' ./...
$dirty = gofmt -l $dirs
if ($dirty) {
  Write-Error "gofmt needed:`n$dirty"
}

Write-Host "==> go vet"
go vet ./...
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> go test ./..."
go test ./...
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> self-evolution"
go test ./demo -run TestSelfEvolution -count=1
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> sculpt-check (Offline first demo)"
go run ./cmd/sculpt-check --bench demo --output runs/check-ci-local
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "OK — local CI passed (Offline first: make self-evolution · make check)."
