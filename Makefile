.PHONY: all build test race fuzz lint fmt proto proto-lint proto-breaking proto-check clean

all: fmt lint test build

build:
	go build -o bin/ ./cmd/...

test:
	go test ./...

race:
	go test -race ./...

lint:
	go vet ./...
	golangci-lint run

fmt:
	gofmt -w .

# Regenerate gen/ from proto/. Generated code is committed on purpose: see gen/README.md.
proto:
	go tool -modfile=tools/buf.mod buf generate
	go mod tidy

proto-lint:
	go tool -modfile=tools/buf.mod buf lint

# Fail if the API changed in a way that breaks existing clients.
proto-breaking:
	go tool -modfile=tools/buf.mod buf breaking --against '.git#branch=main'

# Fail if gen/ is out of date with proto/.
proto-check: proto
	@test -z "$$(git status --porcelain gen/ go.mod go.sum)" || (echo "gen/ is stale: run make proto and commit"; git status --porcelain gen/ go.mod go.sum; exit 1)

clean:
	rm -rf bin/
