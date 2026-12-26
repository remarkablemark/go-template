BINARY := go-template
ARGS   ?=
GO     ?= go
LINT   ?= golangci-lint

.PHONY: build run test lint fmt clean

build:
	$(GO) build -o bin/$(BINARY) .

run:
	$(GO) run . $(ARGS)

test:
	$(GO) test -race -cover ./...

lint:
	$(LINT) run

fmt:
	$(GO) fmt ./...

clean:
	rm -rf bin
