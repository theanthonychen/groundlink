.PHONY: all build test race fuzz lint fmt proto proto-lint clean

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

proto:
	buf generate

proto-lint:
	buf lint

clean:
	rm -rf bin/