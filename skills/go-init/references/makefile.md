# Makefile Template

## Variables
- `{{BINARY}}` — Binary name (e.g., `myapp`)

## Template

```makefile
BINARY={{BINARY}}
GOLANGCI_LINT_VERSION?=v1.61.0

dependency: install-golangci-lint install-goimports

install-golangci-lint:
	@echo "Installing golangci-lint..."
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@${GOLANGCI_LINT_VERSION}

install-goimports:
	go install golang.org/x/tools/cmd/goimports@latest

generate:
	go generate ./...

test:
	go test -v -cover -covermode=atomic ./...

build:
	go build -o bin/${BINARY} ./cmd/server/main.go

build-cli:
	go build -o bin/${BINARY}-cli ./cmd/cli/main.go

unittest:
	go test -short -v ./...

clean:
	if [ -d bin ] ; then rm -rf bin ; fi

format:
	go fmt ./...

fix-imports:
	goimports -w ./cmd
	goimports -w ./internal
	goimports -w ./pkg

analyze:
	go vet ./...

lint:
	@echo "Running golangci-lint ..."
	golangci-lint run --config .golangci.yml --out-format code-climate | tee "gl-code-quality-report.json" | jq -r '.[] | "\(.location.path):\(.location.lines.begin) \(.description)"'

install-dependencies:
	go mod download

go-imports:
	goimports -w .

run:
	go run ./cmd/server/main.go

MIGRATION_NAME = ""
MIGRATION_TYPE = "sql"

create-migration:
	migrate create -ext $(MIGRATION_TYPE) -dir ./migrations/mysql $(MIGRATION_NAME)

migrate-up:
	go run ./cmd/cli/main.go migrate up

migrate-down:
	go run ./cmd/cli/main.go migrate down
```
