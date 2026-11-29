.PHONY: test demo check self-evolution

test:
	go test ./...

self-evolution:
	go test ./demo -run TestSelfEvolution -count=1

demo:
	go run ./cmd/sculpt-demo --output runs/demo --k 1 --seed 7

check:
	go run ./cmd/sculpt-check --bench demo --output runs/check-demo
