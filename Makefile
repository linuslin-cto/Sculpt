# Sculpt — Offline first: make self-evolution · Local CI: make ci-local · scripts/README.md · docs/README.md · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order
.PHONY: help test demo check self-evolution fmt vet ci-local

help:
	@echo "Sculpt make targets:"
	@echo "  make help            - show this list"
	@echo "  make test            - go test ./..."
	@echo "  make self-evolution  - offline +100 pt contract (no API keys)"
	@echo "  make demo            - sculpt-demo --k 1 --seed 7"
	@echo "  make check           - sculpt-check for demo bench"
	@echo "  make fmt             - go fmt ./..."
	@echo "  make vet             - go vet ./..."
	@echo "  make ci-local        - fmt · vet · test · self-evolution (bash; Windows: scripts/ci-local.ps1)"
	@echo "Offline first: SUPPORT.md#offline-first · CLIs --bench demo · docs/FAQ.md · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order · make self-evolution"

test:
	go test ./...

self-evolution:
	go test ./demo -run TestSelfEvolution -count=1

demo:
	go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7

check:  # Offline first readiness (no API keys)
	go run ./cmd/sculpt-check --bench demo --output runs/check-demo

fmt:
	go fmt ./...

vet:
	go vet ./...

ci-local:
	bash scripts/ci-local.sh
