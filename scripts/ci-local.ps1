# Local CI equivalent (same gates as the draft GitHub Actions workflow):
# gofmt check · go vet · go test ./... · TestSelfEvolution
# Docs: scripts/README.md · CONTRIBUTING.md · docs/FAQ.md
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

Write-Host "OK — local CI passed."
