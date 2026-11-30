# Sculpt — Offline first: make self-evolution · make check · Local CI: make ci-local · scripts/README.md · docs/README.md · docs/FAQ.md · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order
.PHONY: help test demo check self-evolution fmt vet ci-local

help:
	@echo "Sculpt make targets:"
	@echo "  make help            - show this list"
	@echo "  make test            - go test ./... (Offline first sibling of make check)"
	@echo "  make self-evolution  - offline +100 pt contract (no API keys)"
	@echo "  make demo            - Offline first sculpt-demo --k 1 --seed 7"
	@echo "  make check           - Offline first sculpt-check --bench demo"
	@echo "  make fmt             - go fmt ./... (run before make ci-local)"
	@echo "  make vet             - go vet ./... (run before make ci-local)"
	@echo "  make ci-local        - fmt · vet · test · self-evolution · sculpt-check (bash; Windows: scripts/ci-local.ps1)"
	@echo "Offline first: SUPPORT.md#offline-first · CLIs --bench demo · docs/FAQ.md (stubs ×8 · dry-run/R=4k/parallel/paper-notes/cite/ask-for-help anchors) · docs/papers/README.md#sculpt--harness² · docs/papers/README.md#suggested-reading-order · make self-evolution · make check · make help"

test:  # Offline first sibling of make check · docs/FAQ.md
	go test ./...

self-evolution:  # Offline +100 pt (no API keys); sibling: make check · docs/FAQ.md
	go test ./demo -run TestSelfEvolution -count=1

demo:  # Offline first local adapter · docs/FAQ.md
	go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7

check:  # Offline first readiness (no API keys; docs/FAQ.md)
	go run ./cmd/sculpt-check --bench demo --output runs/check-demo

fmt:  # Offline first sibling · docs/FAQ.md
	go fmt ./...

vet:  # Offline first sibling · docs/FAQ.md
	go vet ./...

ci-local:  # includes Offline first sculpt-check · docs/FAQ.md
	bash scripts/ci-local.sh
