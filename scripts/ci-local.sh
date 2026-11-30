#!/usr/bin/env bash
# Local CI equivalent (same gates as the draft GitHub Actions workflow):
# gofmt check · go vet · go test ./... · TestSelfEvolution (+100 pt offline)
# Prefer: make ci-local · make help · make self-evolution · make check
# Docs: scripts/README.md · SUPPORT.md#offline-first · CONTRIBUTING.md · docs/FAQ.md · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order
set -euo pipefail
cd "$(dirname "$0")/.."

echo "==> go fmt"
test -z "$(gofmt -l $(go list -f '{{.Dir}}' ./...))"

echo "==> go vet"
go vet ./...

echo "==> go test ./..."
go test ./...

echo "==> self-evolution"
go test ./demo -run TestSelfEvolution -count=1

echo "OK — local CI passed."
