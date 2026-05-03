---
name: go-init
version: 1.0.0
description: |
  Interactive Go project scaffolding — creates a production-ready Go project from scratch
  with Echo, Cobra CLI, database (MySQL/PostgreSQL/SQLite), Goose migrations, Prometheus
  metrics, Docker, and Makefile. Asks questions to customize the scaffold.
  Use when starting a new Go service/API, creating a Go microservice, or bootstrapping
  a Go project with best practices. Invoke as /go-init.
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
---

# /go-init — Scaffold a New Go Project

Generate a production-ready Go project with standard layout, dependency injection, and tooling.

## Workflow

### Step 1: Gather Requirements

Ask the user these questions (with sensible defaults):

1. **Project name** (default: `myapp`) — used for binary name
2. **Go module path** (default: `github.com/user/myapp`) — full module import path
3. **Database** — `mysql` (default), `postgres`, or `sqlite`
4. **Include CLI tool?** — yes/no (default: yes)
5. **Include migrations?** — yes/no (default: yes)
6. **Include Docker?** — yes/no (default: yes)
7. **Include Prometheus metrics?** — yes/no (default: yes)
8. **Initial feature name** (default: `user`) — first domain/feature to scaffold

### Step 2: Create Directory Structure

```
.
├── cmd/
│   ├── server/
│   │   └── main.go
│   └── cli/
│       ├── main.go
│       └── migrate/
│           ├── root.go
│           ├── up.go
│           └── down.go
├── internal/
│   └── <feature>/
│       ├── handler.go
│       ├── service.go
│       ├── repository.go
│       ├── model.go
│       ├── domain.go
│       ├── errors.go
│       ├── validate.go
│       ├── response.go
│       └── metric.go
├── pkg/
│   ├── db/
│   │   └── connect.go
│   └── logger/
│       └── logger.go
├── configs/
│   ├── config.go
│   ├── app.go
│   ├── http.go
│   └── <db>.go
├── migrations/
│   └── 000001_create_<feature>s_table.sql
├── Dockerfile
├── Makefile
├── .golangci.yml
├── .env.example
└── go.mod
```

### Step 3: Generate Files

Generate files using these patterns:

**cmd/server/main.go** — Server entry point with Echo, graceful shutdown
**cmd/cli/main.go** — Cobra CLI with migrate subcommands
**internal/{feature}/handler.go** — HTTP handlers (Create, Get, Update, Delete)
**internal/{feature}/service.go** — Business logic with validation, bcrypt
**internal/{feature}/repository.go** — SQL data access
**internal/{feature}/model.go** — Database entity
**internal/{feature}/domain.go** — Request/Response DTOs
**internal/{feature}/errors.go** — Sentinel errors
**internal/{feature}/validate.go** — Input validation
**internal/{feature}/response.go** — Model-to-response mapper
**internal/{feature}/metric.go** — Prometheus counters
**pkg/db/connect.go** — Database connection with pooling
**pkg/logger/logger.go** — Structured JSON logger
**configs/config.go** — Config loader with env
**configs/app.go**, **http.go**, **mysql.go|postgres.go|sqlite.go** — Config structs
**cmd/cli/migrate/root.go**, **up.go**, **down.go** — Goose migrations
**Dockerfile** — Multi-stage build
**Makefile** — Build targets
**.golangci.yml** — 68 linters enabled

### Step 4: Initialize Go Module

```bash
cd {{binary}}
go mod init {{module}}
go get github.com/labstack/echo/v4
go get github.com/caarlos0/env/v11
go get github.com/joho/godotenv
go get github.com/spf13/cobra
go get github.com/pressly/goose/v3
go get github.com/go-sql-driver/mysql  # or postgres/sqlite driver
go get github.com/prometheus/client_golang/prometheus  # if metrics
go get golang.org/x/crypto/bcrypt
go mod tidy
```

### Step 5: Validate

```bash
go build ./cmd/server/main.go
go build ./cmd/cli/main.go
```

## Architecture Patterns

### Dependency Injection
```go
repo := user.NewRepository(dbConn)
svc := user.NewService(repo)
handler := user.NewHandler(svc)
```

### Layered Architecture
- **Handler** — HTTP concerns (binding, status codes, JSON)
- **Service** — Business logic, validation, orchestration
- **Repository** — SQL queries, data access

### Makefile Commands
| Command | Description |
|---------|-------------|
| `make build` | Build server binary |
| `make build-cli` | Build CLI binary |
| `make run` | Run server |
| `make test` | Run tests with coverage |
| `make lint` | Run golangci-lint |
| `make migrate-up` | Run pending migrations |
| `make migrate-down` | Rollback last migration |

## Best Practices
- Accept interfaces, return structs
- Wrap errors with `fmt.Errorf("...: %w", err)`
- Keep functions under 50 lines, files under 800 lines
- Always use `context.Context` for timeouts